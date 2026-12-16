#!/usr/bin/env python3
"""Write PNGs of the game's graphics to gfx/.

Run from the repository root: python3 tools/gfx_png.py
Colours that the game sets per character or per object at run time are fixed here, see CHAR_COLOUR
and SPRITE_COLOUR.
"""
import os
from PIL import Image

# VICE "colodore" palette
PALETTE = [
    (0x00, 0x00, 0x00), (0xff, 0xff, 0xff), (0x96, 0x28, 0x2e), (0x5b, 0xd6, 0xce),
    (0x9f, 0x2d, 0xad), (0x41, 0xb9, 0x36), (0x27, 0x24, 0xc4), (0xef, 0xf3, 0x47),
    (0x9f, 0x48, 0x15), (0x5e, 0x35, 0x00), (0xda, 0x5f, 0x66), (0x47, 0x47, 0x47),
    (0x78, 0x78, 0x78), (0x91, 0xff, 0x84), (0x68, 0x64, 0xff), (0xae, 0xae, 0xae),
]
TRANSPARENT = (0, 0, 0, 0)

# multicolour text mode everywhere ($d016 = $18); background colours as the IRQ sets them
PLAY_BG = (0x03, 0x01, 0x00)      # play_bg_colours: $d021, $d022, $d023
HUD_BG = (0x00, 0x0e, 0x01)       # hud_bg_colours
CHAR_COLOUR = 0x05                # stand-in for the per-character colour RAM value (bit 3 = multicolour)

# all sprites are multicolour; play_sprites block: $d025 = 1, $d026 = 0, sprite colour per object
SPRITE_MC = (0x01, 0x00)
SPRITE_COLOUR = 0x02
SPRITE_FIRST_POINTER = 0x60       # sprites.bin starts at $5800 in VIC bank 1

SCALE = 2


def rgb(c):
    return PALETTE[c & 15] + (255,)


def mc_pixels(byte, colours):
    """Four double-wide pixels of a multicolour byte; colours[0..3] for bit pairs 00..11."""
    return [colours[(byte >> s) & 3] for s in (6, 4, 2, 0) for _ in (0, 1)]


def charset_sheet(data, bg, name, cols=16):
    colours = [rgb(bg[0]), rgb(bg[1]), rgb(bg[2]), rgb(CHAR_COLOUR)]
    n = len(data) // 8
    rows = (n + cols - 1) // cols
    img = Image.new('RGBA', (cols * 9 + 1, rows * 9 + 1), rgb(0x0b))
    for ch in range(n):
        x0, y0 = 1 + (ch % cols) * 9, 1 + (ch // cols) * 9
        for y in range(8):
            for x, c in enumerate(mc_pixels(data[ch * 8 + y], colours)):
                img.putpixel((x0 + x, y0 + y), c)
    save(img, name)


def sprite_sheet(data, name, cols=16):
    colours = [TRANSPARENT, rgb(SPRITE_MC[0]), rgb(SPRITE_COLOUR), rgb(SPRITE_MC[1])]
    n = len(data) // 64
    rows = (n + cols - 1) // cols
    img = Image.new('RGBA', (cols * 25 + 1, rows * 22 + 1), rgb(0x0b))
    for s in range(n):
        x0, y0 = 1 + (s % cols) * 25, 1 + (s // cols) * 22
        for y in range(21):
            for b in range(3):
                for x, c in enumerate(mc_pixels(data[s * 64 + y * 3 + b], colours)):
                    img.putpixel((x0 + b * 8 + x, y0 + y), c)
    save(img, name)


def koala(bitmap, screen, colour, bg, name):
    img = Image.new('RGBA', (320, 200))
    for cell in range(1000):
        cx, cy = cell % 40 * 8, cell // 40 * 8
        colours = [rgb(bg), rgb(screen[cell] >> 4), rgb(screen[cell]), rgb(colour[cell])]
        for y in range(8):
            for x, c in enumerate(mc_pixels(bitmap[cell * 8 + y], colours)):
                img.putpixel((cx + x, cy + y), c)
    save(img, name)


def blank(w, h):
    return Image.new('RGBA', (w, h), TRANSPARENT)


def char_shape(charset, data, w, h):
    """A character object: w*h character codes (drawn as code + $24, blit_object's blit_add),
    then w*h colour RAM values (bit 3 set = multicolour)."""
    img = blank(w * 8, h * 8)
    for i in range(w * h):
        code, col = (data[i] + 0x24) & 0xff, data[w * h + i]
        mc = col & 8
        colours = [TRANSPARENT, rgb(PLAY_BG[1]), rgb(PLAY_BG[2]), rgb(col & 7)]
        for y in range(8):
            b = charset[code * 8 + y]
            if mc:
                px = mc_pixels(b, colours)
            else:
                px = [rgb(col) if b & (0x80 >> x) else TRANSPARENT for x in range(8)]
            for x, c in enumerate(px):
                if c[3]:
                    img.putpixel((i % w * 8 + x, i // w * 8 + y), c)
    return img


def sprite_image(sprites, ptr, colour, expand):
    img = blank(24, 21)
    if ptr == 0x8b:                       # the game's blank sprite pointer
        return img
    colours = [TRANSPARENT, rgb(SPRITE_MC[0]), rgb(colour), rgb(SPRITE_MC[1])]
    base = (ptr - SPRITE_FIRST_POINTER) * 64
    for y in range(21):
        for b in range(3):
            for x, c in enumerate(mc_pixels(sprites[base + y * 3 + b], colours)):
                img.putpixel((b * 8 + x, y), c)
    if expand:
        img = img.resize((48, 42), Image.NEAREST)
    return img


def sprite_shape(sprites, data, w, h, colour, expand):
    """A sprite object: w*h sprite numbers (pointer = number + $8c), placed as draw_object_shape does:
    21 pixels apart, or expanded (frame < 4) 48 across and 42 down."""
    dx, dy = (48, 42) if expand else (21, 21)
    img = blank((w - 1) * dx + (48 if expand else 24), (h - 1) * dy + (42 if expand else 21))
    for i in range(w * h):
        spr = sprite_image(sprites, (data[i] + 0x8c) & 0xff, colour, expand)
        img.alpha_composite(spr, (i % w * dx, i // w * dy))
    return img


def frames(shapes, at):
    """Frame headers of a shape: width, height, data offset, colour; ended by $ff or by the first data."""
    out = []
    p = at
    while shapes[p] != 0xff and (not out or p < at + out[0][2]):
        w, h, lo, hi, col = shapes[p:p + 5]
        out.append((w, h, lo | hi << 8, col))
        p += 5
    return out


def object_sheet(images, name):
    """Frames side by side, bottom aligned like on the road, on the playfield background."""
    gap = 8
    width = sum(i.width for i in images) + gap * (len(images) + 1)
    height = max(i.height for i in images) + 2 * gap
    sheet = Image.new('RGBA', (width, height), rgb(PLAY_BG[0]))
    x = gap
    for i in images:
        sheet.alpha_composite(i, (x, height - gap - i.height))
        x += i.width + gap
    save(sheet, os.path.join('objects', name))


def save(img, name):
    img = img.resize((img.width * SCALE, img.height * SCALE), Image.NEAREST)
    path = os.path.join('gfx', name)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.save(path)
    print(path)


def read(path):
    with open(path, 'rb') as f:
        return f.read()


def main():
    os.makedirs('gfx', exist_ok=True)
    play = read('game/charset_play.bin')
    charset_sheet(play, PLAY_BG, 'charset_play.png')
    # the last $70 bytes of the play charset are replaced by the level's own characters
    for lv in (1, 2):
        charset_sheet(play[:0x780] + read('game/level%d_chars.bin' % lv), PLAY_BG,
                      'charset_play_level%d.png' % lv)
    charset_sheet(read('game/charset_hud.bin'), HUD_BG, 'charset_hud.png')
    sprite_sheet(read('game/sprites.bin'), 'sprites.png')
    # end picture: bitmap, then screen at +$1f40 and colours at +$2328 (Koala layout), black background
    end = read('game/end_picture.bin')
    koala(end[:8000], end[0x1f40:0x1f40 + 1000], end[0x2328:0x2328 + 1000], 0, 'end_picture.png')
    lv1 = play[:0x780] + read('game/level1_chars.bin')
    lv2 = play[:0x780] + read('game/level2_chars.bin')
    objects(read('game/shapes.bin'), read('game/sprites.bin'), {1: lv1, 2: lv2})
    koala(read('pic/pic_bitmap.bin'), read('pic/pic_screen.bin'), read('pic/pic_colours.bin'), 0,
          'loading_picture.png')


# shape offsets in shapes.bin, by what uses them (obj_shape_table, level_shape_table)
CHAR_SHAPES = {
    'player_car': 0x000,            # type $14; frames 3 and 5 are the wide crash frames
    'building_small': 0x156,          # type 8
    'house': 0x181,          # type 9
    'building_yellow': 0x1b6,          # type 5
    'building_brown': 0x450,          # types 6, 7
    'cable_car': 0x90b,                # type $0f
    'car': 0x9a7,             # types $15 (rival), $19 (traffic)
}
SPRITE_SHAPES = {
    'bushes': 0xe00, 'street_lamp': 0xe19, 'bollard': 0xe36, 'tree': 0xe4f,
    'sign_left': 0xe6c, 'sign_right': 0xe8f, 'start_lights': 0xeb2,
}
SPRITE_TABLES = {                   # defined in the game code, not in shapes.bin
    'ramp_stop': (bytes([4, 1, 0x14, 0, 2] * 4) + bytes([0xff]), bytes([0x40, 0x41, 0x42, 0x43])),
    'checkpoint_goal': (bytes([4, 1, 0x14, 0, 2] * 4) + bytes([0xff]), bytes([0x3c, 0x3d, 0x3e, 0x3f])),
    'bonus_marker_check': (bytes([5, 1, 0x14, 0, 3] * 4) + bytes([0xff]), bytes([0x37, 0x38, 0x39, 0x3a, 0x3b])),
}


def objects(shapes, sprites, charsets):
    play = charsets[1]
    for name, at in CHAR_SHAPES.items():
        object_sheet([char_shape(play, shapes[at + o:], w, h) for w, h, o, _ in frames(shapes, at)],
                     name + '.png')
    for lv, at in ((1, 0xa58), (2, 0x9f4)):
        object_sheet([char_shape(charsets[lv], shapes[at + o:], w, h) for w, h, o, _ in frames(shapes, at)],
                     'slow_patch_level%d.png' % lv)
    # backdrop (type $16): one 32 x 8 character block, drawn behind the road
    w, h = shapes[0xa83], shapes[0xa84]
    object_sheet([char_shape(play, shapes[0xa85:], w, h)], 'backdrop.png')

    def sprite_frames(head, data, base):
        for expand in (False, True):
            yield [sprite_shape(sprites, data[o - base:], w, h, col, expand) for w, h, o, col in frames(head, 0)]
    for name, at in SPRITE_SHAPES.items():
        for expand, imgs in zip(('', '_near'), sprite_frames(shapes[at:], shapes[at:], 0)):
            object_sheet(imgs, name + expand + '.png')
    for name, (head, data) in SPRITE_TABLES.items():
        for expand, imgs in zip(('', '_near'), sprite_frames(head, data, 0x14)):
            object_sheet(imgs, name + expand + '.png')


if __name__ == '__main__':
    main()
