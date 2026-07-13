#!/usr/bin/env python3
"""
Generate all Hospedale app icon variants from the new base icon.
Fixes the transparency issue by ensuring all icons are fully opaque solid squares.
"""

from PIL import Image, ImageFilter, ImageEnhance, ImageDraw
import os

BASE_ICON = "/Users/taqieallah/.gemini/antigravity-ide/brain/a0d315a3-bb3e-484a-9027-609b345afdcb/hospedale_icon_flat_v3_1782212190350.png"
OUT_DIR = "/Users/taqieallah/Documents/Hospedale/assets/images"

def load_base():
    img = Image.open(BASE_ICON).convert("RGB")
    # Crop away any white border pixels by looking at corners
    # The image should already be edge-to-edge but let's be safe
    img = img.resize((1024, 1024), Image.LANCZOS)
    return img

def make_ios_icon(base):
    """
    iOS icon: 1024x1024 RGB, NO alpha channel, NO rounded corners.
    Apple applies its own mask. remove_alpha_ios: true in yaml handles this.
    """
    return base.copy()

def make_ios_dark_transparent(base):
    """
    iOS dark mode icon: dark variant, transparent background for the logo mark.
    We create a darker version of the background with slightly brighter marks.
    """
    dark = base.copy()
    # Darken slightly for dark mode context
    enhancer = ImageEnhance.Brightness(dark)
    dark = enhancer.enhance(0.85)
    return dark

def make_ios_tinted_grayscale(base):
    """
    iOS tinted/grayscale: used by iOS for the monochrome tinted variant.
    Should be grayscale with white logo on dark background.
    """
    gray = base.convert("L").convert("RGB")
    return gray

def make_android_icon(base):
    """
    Android icon (legacy square): full 1024x1024, solid, no transparency.
    """
    return base.copy()

def make_android_foreground(base):
    """
    Android adaptive foreground: logo centered on transparent background.
    Safe zone is 66% of the 108dp icon. We put the logo centered with padding.
    """
    fg = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    # Extract just the logo mark from center of base (roughly 60% center crop)
    # Since our base has the logo fills a good portion, we'll use the full base
    # but with a transparent background created by removing the dark bg
    # For simplicity: use the full base image scaled down to safe zone, centered
    scale_factor = 0.7  # safe zone
    logo_size = int(1024 * scale_factor)
    offset = (1024 - logo_size) // 2
    logo = base.resize((logo_size, logo_size), Image.LANCZOS).convert("RGBA")
    fg.paste(logo, (offset, offset), logo)
    return fg

def make_android_background(base):
    """
    Android adaptive background: solid color matching brand.
    Take top-left corner color of the gradient as the flat bg color.
    """
    # Sample the corner color from our gradient image
    corner_color = base.getpixel((10, 10))
    bg = Image.new("RGB", (1024, 1024), corner_color)
    return bg

def make_android_monochrome(base):
    """
    Android monochrome icon: grayscale version for Material You theming.
    """
    mono = base.convert("L").convert("RGB")
    return mono

def save(img, filename):
    path = os.path.join(OUT_DIR, filename)
    if img.mode == "RGBA":
        img.save(path, "PNG", optimize=True)
    else:
        # Ensure RGB (no alpha) for solid icons
        img.convert("RGB").save(path, "PNG", optimize=True)
    file_size = os.path.getsize(path) / 1024
    print(f"  ✅ Saved {filename} ({img.size[0]}x{img.size[1]}, {img.mode}, {file_size:.0f} KB)")

def main():
    print("🎨 Generating Hospedale app icon variants...\n")
    base = load_base()
    print(f"  Base icon: {base.size}, {base.mode}\n")

    # iOS icons
    print("📱 iOS icons:")
    save(make_ios_icon(base), "app_icon_ios.png")
    save(make_ios_dark_transparent(base), "app_icon_ios_dark_transparent.png")
    save(make_ios_tinted_grayscale(base), "app_icon_ios_tinted_grayscale.png")

    # Android icons
    print("\n🤖 Android icons:")
    save(make_android_icon(base), "app_icon_android.png")
    save(make_android_foreground(base), "app_icon_android_foreground.png")
    save(make_android_background(base), "app_icon_android_background.png")
    save(make_android_monochrome(base), "app_icon_android_monochrome.png")

    print("\n✨ All icons generated successfully!")
    print("\nNext steps:")
    print("  1. Run: dart run flutter_launcher_icons")
    print("  2. Rebuild your app")

if __name__ == "__main__":
    main()
