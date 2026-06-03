#!/usr/bin/env python3
'''*****************************************************************************
Original Authors:         Haytham Shaban, Sam Waddell
Modified By:              Timmy Yang, Brenden Page, Justin Hsia
Colour (RGB888) Update:   Modified to support full 24-bit RGB colour output.
                          Each pixel is stored as a 24-bit binary word (R8G8B8).
                          MIF WIDTH is set to 24, DEPTH equals total pixel count.
                          For a 3x8-bit bus ROM (separate R, G, B busses), use
                          --separate-channels to output three MIF files instead.
------------------------------------------------------------------------
Project:        image_to_verilog_rgb888.py
------------------------------------------------------------------------
Description:    Converts a colour image and outputs RGB888 (24-bit) pixel data.
                Output can be in the form of MIF file or SystemVerilog array.
                Optionally outputs three separate MIF files (R, G, B channels)
                for use with a ROM that has three independent 8-bit wide busses.
                To save the output to a file, use a pipe or --output flag.
                Tested with PNG and JPEG files.
------------------------------------------------------------------------
Requires:       The Pillow image processing library.
*****************************************************************************'''
from PIL import Image
import argparse
import sys
import os


def img_to_verilog_rgb888(img_name, arr_name="", separate_channels=False, output_prefix=""):
    # Load image and convert to RGB (strips alpha if present)
    img = Image.open(img_name, 'r').convert("RGB")

    # Get image data
    width, height = img.size
    pixel_count = width * height
    w_digits = len(str(pixel_count - 1))
    data = list(img.getdata())

    if separate_channels:
        # --- Output three separate MIF files (R, G, B) for a 3x8-bit bus ROM ---
        prefix = output_prefix if output_prefix else os.path.splitext(img_name)[0]
        channels = {"R": 0, "G": 1, "B": 2}
        for ch_name, ch_idx in channels.items():
            fname = f"{prefix}_{ch_name}.mif"
            with open(fname, 'w') as f:
                f.write(f"WIDTH=8;\n")
                f.write(f"DEPTH={pixel_count};\n\n")
                f.write(f"ADDRESS_RADIX=UNS;\n")
                f.write(f"DATA_RADIX=BIN;\n\n")
                f.write(f"CONTENT BEGIN\n")
                for i, pixel in enumerate(data):
                    val = pixel[ch_idx]
                    f.write(f"    {i} \t: {val:08b};\n")
                f.write(f"END;\n")
            print(f"Written: {fname}")

    elif arr_name:
        # --- SystemVerilog array output (24-bit packed RGB per row) ---
        w_row_digits = len(str(height - 1))
        for row in range(height):
            row_pixels = data[row * width:(row + 1) * width]
            print(f"{arr_name}[{repr(row).rjust(w_row_digits)}] = {width * 24}'b", end="")
            for r, g, b in row_pixels:
                print(f"{r:08b}{g:08b}{b:08b}", end="")
            print(";")

    else:
        # --- Single MIF file, 24-bit RGB888 (one pixel per address) ---
        print(f"WIDTH=24;")
        print(f"DEPTH={pixel_count};\n")
        print(f"ADDRESS_RADIX=UNS;")
        print(f"DATA_RADIX=BIN;\n")
        print(f"CONTENT BEGIN")
        for i, (r, g, b) in enumerate(data):
            packed = f"{r:08b}{g:08b}{b:08b}"
            print(f"    {i} \t: {packed};")
        print(f"END;")


def main():
    parser = argparse.ArgumentParser(
        description="Convert a colour image to RGB888 (24-bit) format for use in SystemVerilog / ROM"
    )
    parser.add_argument(
        "-a", "--array",
        type=str,
        help="Array name — outputs a SystemVerilog array instead of a MIF file"
    )
    parser.add_argument(
        "-s", "--separate-channels",
        action="store_true",
        help="Output three separate MIF files (one per channel: R, G, B) for a 3x8-bit bus ROM"
    )
    parser.add_argument(
        "-o", "--output-prefix",
        type=str,
        default="",
        help="Output filename prefix when using --separate-channels (default: image filename)"
    )
    parser.add_argument(
        "image",
        type=str,
        help="Path to the input image file (PNG, JPEG, BMP, etc.)"
    )
    args = parser.parse_args()

    if args.array and args.separate_channels:
        print("Error: --array and --separate-channels cannot be used together.", file=sys.stderr)
        sys.exit(1)

    img_to_verilog_rgb888(args.image, args.array, args.separate_channels, args.output_prefix)


if __name__ == '__main__':
    main()
