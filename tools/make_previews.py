"""Generate README preview images from the GameMaker Studio 2 sprite PNGs.

Usage (from the repository root):
    uv run --with pillow tools/make_previews.py

Outputs:
    docs/sprites_contact_sheet.png  - first frame of every sprite, labelled
    docs/wyler_fly.gif              - Wyler (the player wyvern) flight cycle
    docs/wyler_all_frames.png       - every frame of spr_wyler (fly, attacks, damage)

Frame order comes from the "frames" array of each sprite's .yy file
(GMS 2.3 format: trailing commas are stripped before JSON parsing).
Upscaling uses NEAREST so the pixel art stays crisp.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
SPRITES = ROOT / "sprites"
DOCS = ROOT / "docs"

BG = (24, 20, 28, 255)
LABEL = (230, 220, 200, 255)


def load_yy(path: Path) -> dict:
    text = path.read_text(encoding="utf-8")
    text = re.sub(r",(\s*[}\]])", r"\1", text)  # GMS 2.3 uses trailing commas
    return json.loads(text)


def sprite_frames(name: str) -> tuple[list[Image.Image], dict]:
    folder = SPRITES / name
    meta = load_yy(folder / f"{name}.yy")
    frames = []
    for fr in meta.get("frames", []):
        fid = fr.get("name") or fr["compositeImage"]["FrameId"]["name"]
        png = folder / f"{fid}.png"
        if png.exists():
            frames.append(Image.open(png).convert("RGBA"))
    return frames, meta


def on_bg(img: Image.Image) -> Image.Image:
    out = Image.new("RGBA", img.size, BG)
    out.alpha_composite(img)
    return out


def upscale(img: Image.Image, factor: int) -> Image.Image:
    return img.resize((img.width * factor, img.height * factor), Image.NEAREST)


def contact_sheet(path: Path, cell: int = 96, cols: int = 10) -> None:
    names = sorted(p.name for p in SPRITES.iterdir() if (p / f"{p.name}.yy").exists())
    font = ImageFont.load_default()
    label_h = 14
    rows = (len(names) + cols - 1) // cols
    sheet = Image.new("RGBA", (cols * cell, rows * (cell + label_h)), BG)
    draw = ImageDraw.Draw(sheet)
    for i, name in enumerate(names):
        frames, _ = sprite_frames(name)
        if not frames:
            continue
        img = frames[0]
        bbox = img.getbbox()
        if bbox:
            img = img.crop(bbox)
        factor = max(1, min((cell - 8) // max(img.width, 1), (cell - 8) // max(img.height, 1)))
        img = upscale(img, factor)
        if img.width > cell - 4 or img.height > cell - 4:
            img.thumbnail((cell - 4, cell - 4), Image.NEAREST)
        cx, cy = (i % cols) * cell, (i // cols) * (cell + label_h)
        sheet.alpha_composite(img, (cx + (cell - img.width) // 2, cy + (cell - img.height) // 2))
        label = name.removeprefix("spr_")[:16]
        tw = draw.textlength(label, font=font)
        draw.text((cx + (cell - tw) / 2, cy + cell), label, fill=LABEL, font=font)
    sheet.convert("RGB").save(path, optimize=True)
    print(f"wrote {path.relative_to(ROOT)} ({len(names)} sprites)")


def wyler_gif(path: Path, strip: Path, scale: int = 4) -> None:
    frames, meta = sprite_frames("spr_wyler")
    fps = meta.get("sequence", {}).get("playbackSpeed", 10) or 10
    # obj_dragon_breed: flapping uses frames 0-5, gliding 6-9 (state "fly")
    fly = [upscale(on_bg(f), scale).convert("P", palette=Image.ADAPTIVE) for f in frames[:10]]
    fly[0].save(path, save_all=True, append_images=fly[1:], duration=int(1000 / fps), loop=0, disposal=2)
    print(f"wrote {path.relative_to(ROOT)} ({len(fly)} frames @ {fps} fps)")

    w, h = frames[0].size
    cols = 8
    rows = (len(frames) + cols - 1) // cols
    sheet = Image.new("RGBA", (cols * w, rows * h), BG)
    for i, f in enumerate(frames):
        sheet.alpha_composite(f, ((i % cols) * w, (i // cols) * h))
    upscale(sheet, 3).convert("RGB").save(strip, optimize=True)
    print(f"wrote {strip.relative_to(ROOT)} ({len(frames)} frames)")


def main() -> None:
    DOCS.mkdir(exist_ok=True)
    contact_sheet(DOCS / "sprites_contact_sheet.png")
    wyler_gif(DOCS / "wyler_fly.gif", DOCS / "wyler_all_frames.png")


if __name__ == "__main__":
    main()
