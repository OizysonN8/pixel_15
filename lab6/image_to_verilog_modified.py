#!/usr/bin/env python3
'''*****************************************************************************
Original Authors:         Haytham Shaban, Sam Waddell
Modified By:              Timmy Yang, Brenden Page, Justin Hsia
------------------------------------------------------------------------
Project:        image_to_verilog.py
------------------------------------------------------------------------
Description:    Converts an image and outputs 4-bit palette-index data
                for a 256x128 pixel region of the screen to stdout.
                Output can be in the form of MIF file or SystemVerilog array.
                To save the output to a file, use -o / --output flag.
                Only tested with PNG files so far.
------------------------------------------------------------------------
Requires:       The Pillow image processing library.
*****************************************************************************'''
from PIL import Image
import argparse
import sys
import io

# Target display region dimensions
REGION_WIDTH  = 256
REGION_HEIGHT = 128
# Number of bits per word (one palette index per pixel)
PIXEL_BITS = 4

# Palette: index -> (R, G, B)
#   0  = D9C9F0  Light purple
#   1  = A07DC4  Soft purple
#   2  = 6B4FA0  Medium purple
#   3  = 4B2E83  UW Spirit purple (dark)
#   4  = F5EFDC  Light gold/cream
#   5  = E0CFA9  Soft gold
#   6  = C9B687  Medium gold
#   7  = B7A57A  UW Husky gold (dark)
#   8  = FDE8F6  Very light pink (near white-pink)
#   9  = F4A8DC  Soft pink (clearly pastel)
#  10  = EE68C0  Medium pink (vivid mid)
#  11  = E93CAC  UW Accent pink (full neon)
#  12  = DEFAF9  Very light teal (near white-teal)
#  13  = 86E8E4  Soft teal (clearly pastel)
#  14  = 2AD2C9  UW Accent teal (full neon)
#  15  = FFFFFF  White
PALETTE = [
    (0xD9, 0xC9, 0xF0),  #  0  Light purple
    (0xA0, 0x7D, 0xC4),  #  1  Soft purple
    (0x6B, 0x4F, 0xA0),  #  2  Medium purple
    (0x4B, 0x2E, 0x83),  #  3  UW Spirit purple (dark)
    (0xF5, 0xEF, 0xDC),  #  4  Light gold/cream
    (0xE0, 0xCF, 0xA9),  #  5  Soft gold
    (0xC9, 0xB6, 0x87),  #  6  Medium gold
    (0xB7, 0xA5, 0x7A),  #  7  UW Husky gold (dark)
    (0xFD, 0xE8, 0xF6),  #  8  Very light pink (near white-pink)
    (0xF4, 0xA8, 0xDC),  #  9  Soft pink (clearly pastel)
    (0xEE, 0x68, 0xC0),  # 10  Medium pink (vivid mid)
    (0xE9, 0x3C, 0xAC),  # 11  UW Accent pink (full neon)
    (0xDE, 0xFA, 0xF9),  # 12  Very light teal (near white-teal)
    (0x86, 0xE8, 0xE4),  # 13  Soft teal (clearly pastel)
    (0x2A, 0xD2, 0xC9),  # 14  UW Accent teal (full neon)
    (0xFF, 0xFF, 0xFF),  # 15  White
]


def nearest_palette_index(r, g, b):
    """Return the index of the closest palette entry by squared Euclidean RGB distance."""
    best_idx  = 0
    best_dist = float('inf')
    for idx, (pr, pg, pb) in enumerate(PALETTE):
        dist = (r - pr) ** 2 + (g - pg) ** 2 + (b - pb) ** 2
        if dist < best_dist:
            best_dist = dist
            best_idx  = idx
    return best_idx


def img_to_verilog(img_name, arr_name="", invert=False, out_file=None):
    # Always write as ASCII with LF line endings, regardless of platform/shell encoding
    if out_file:
        f = open(out_file, 'w', encoding='ascii', newline='\n')
    else:
        f = io.TextIOWrapper(sys.stdout.buffer, encoding='ascii', newline='\n')

    def emit(line=""):
        f.write(line + '\n')

    # Load image as RGB (drop alpha channel if present)
    img = Image.open(img_name, 'r').convert('RGB')

    width, height = img.size
    if width != REGION_WIDTH or height != REGION_HEIGHT:
        raise ValueError(f"Expected {REGION_WIDTH}x{REGION_HEIGHT} image, got {width}x{height}")

    pixel_count = width * height   # 256 * 128 = 32768 words
    data        = list(img.getdata())
    bit_fmt     = f'0{PIXEL_BITS}b'
    addr_digits = len(str(pixel_count - 1))

    if not arr_name:
        emit(f"WIDTH={PIXEL_BITS};")
        emit(f"DEPTH={pixel_count};")
        emit()
        emit("ADDRESS_RADIX=UNS;")
        emit("DATA_RADIX=BIN;")
        emit()
        emit("CONTENT BEGIN")

    for i in range(pixel_count):
        r, g, b = data[i]
        idx = nearest_palette_index(r, g, b)

        if invert:
            idx = len(PALETTE) - 1 - idx

        if arr_name:
            emit(f"{arr_name}[{str(i).rjust(addr_digits)}] = {PIXEL_BITS}'b{format(idx, bit_fmt)};")
        else:
            emit(f"    {str(i).rjust(addr_digits)} \t: {format(idx, bit_fmt)};")

    if not arr_name:
        emit("END;")

    if out_file:
        f.close()


def main():
    parser = argparse.ArgumentParser(
        description=(
            f"Convert image data to {PIXEL_BITS}-bit palette-index format "
            f"for a {REGION_WIDTH}x{REGION_HEIGHT} display region in SystemVerilog"
        )
    )
    parser.add_argument("-i", "--invert",
                        help="invert output (mirrors palette index order)",
                        action="store_true")
    parser.add_argument("-a", "--array",
                        type=str,
                        help="array name (converts output to SystemVerilog array instead of MIF)")
    parser.add_argument("-o", "--output",
                        type=str,
                        help="output filename (recommended over shell redirect on Windows)")
    parser.add_argument("image",
                        type=str,
                        help="name of image file")
    args = parser.parse_args()

    img_to_verilog(args.image, args.array, args.invert, args.output)


if __name__ == '__main__':
    main()
