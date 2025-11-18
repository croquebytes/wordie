# Sprite Creation Guide for WordBound

## Quick Start: Adding Sprites to Your Game

The asset system is already implemented and ready to use! This guide will help you create and add sprites to make your game visually appealing.

## Folder Structure

Create these folders in your project:

```
wordbound-love2d/
├── assets/
│   ├── sprites/
│   │   ├── heroes/      (64x64 or 128x128 recommended)
│   │   ├── enemies/     (64x64 recommended)
│   │   ├── ui/          (card frames, UI elements)
│   │   └── effects/     (particle effects, animations)
│   ├── fonts/           (TTF font files)
│   └── sounds/          (WAV or OGG files)
```

## Priority Sprites (Start Here)

### 1. Hero Portraits (16 total)

**Dimensions:** 64x64 pixels
**Format:** PNG with transparency
**Location:** `assets/sprites/heroes/`

**Files needed:**
- `pyra.png` - Fire hero (reds/oranges)
- `mira.png` - Water hero (blues/aquas)
- `thorne.png` - Earth/nature hero (greens/browns)
- `kael.png` - Lightning hero (yellows/electric blue)
- `vex.png` - Curse/dark hero (purples/blacks)
- `solara.png` - Light/holy hero (whites/golds)
- `arcan.png` - Arcane hero (purples/blues)
- `brann.png` - Physical warrior (grays/silvers)
- `glacia.png` - Ice hero (light blues/whites)
- `rook.png` - Stone/earth hero (browns/grays)
- `sable.png` - Shadow hero (dark purples/blacks)
- `zeph.png` - Wind hero (light blues/whites)
- `lyra.png` - Rune/support hero (blues/silvers)
- `toxin.png` - Poison hero (greens/purples)
- `aegis.png` - Defense hero (silvers/blues)
- `chrona.png` - Time hero (blues/golds)

**Art style suggestions:**
- **Pixel art:** 64x64, retro style, easy to create
- **Icons:** Simple symbolic icons representing each element
- **Portraits:** Character faces or busts
- **Silhouettes:** Clean shapes with element colors

### 2. Card Frames (4 total)

**Dimensions:** 100x140 pixels (or 200x280 for high-res)
**Format:** PNG with transparency
**Location:** `assets/sprites/ui/`

**Files needed:**
- `card_common.png` - Gray/silver border
- `card_uncommon.png` - Green border with slight glow
- `card_rare.png` - Blue border with stronger glow
- `card_legendary.png` - Orange/gold border with intense glow

**Design tips:**
- Include a central rectangle for card content (leave 10px border)
- Add decorative corners or edges
- Use gradients for the glow effects
- Keep the center area mostly transparent

### 3. Enemy Sprites (Start with basics)

**Dimensions:** 64x64 pixels
**Format:** PNG with transparency
**Location:** `assets/sprites/enemies/`

**Initial set:**
- `slime.png` - Blob/slime creature
- `goblin.png` - Small green humanoid
- `skeleton.png` - Undead warrior
- `dragon.png` - Flying dragon (can be larger, 128x128)

## Creating Sprites (Tools & Techniques)

### Free Tools

1. **Aseprite** (paid but worth it) - Best for pixel art
2. **GIMP** - Free, powerful image editor
3. **Krita** - Free painting software
4. **Piskel** - Free online pixel art tool
5. **Pixilart** - Free online pixel art maker

### Quick Methods

#### Method 1: Simple Colored Shapes
1. Create 64x64 canvas
2. Draw simple geometric shape (circle, square, triangle)
3. Fill with element color
4. Add basic details (eyes, highlights)
5. Export as PNG

#### Method 2: AI-Generated (then edit)
1. Use AI image generator (Stable Diffusion, Midjourney)
2. Generate based on hero description
3. Resize to 64x64
4. Clean up in image editor
5. Export as PNG

#### Method 3: Icon Fonts
1. Find element-themed icon font (Font Awesome, etc.)
2. Type icon character at large size
3. Screenshot/export
4. Resize and colorize
5. Export as PNG

#### Method 4: Emoji/Unicode
1. Copy emoji that fits theme: 🔥💧🌿⚡🌙☀️✨
2. Paste into image editor at large size
3. Resize to 64x64
4. Apply effects/recolor
5. Export as PNG

### Color Palette Reference

Use these colors for element-based sprites (from `assets.lua`):

```
Fire:       RGB(255, 77, 26)   - #FF4D1A
Water:      RGB(51, 128, 255)  - #3380FF
Earth:      RGB(128, 204, 77)  - #80CC4D
Lightning:  RGB(255, 255, 77)  - #FFFF4D
Ice:        RGB(153, 230, 255) - #99E6FF
Dark:       RGB(102, 51, 128)  - #663380
Light:      RGB(255, 255, 204) - #FFFFCC
Arcane:     RGB(204, 77, 255)  - #CC4DFF
Physical:   RGB(179, 179, 179) - #B3B3B3
Poison:     RGB(128, 255, 77)  - #80FF4D
Protection: RGB(204, 204, 102) - #CCCC66
Time:       RGB(153, 204, 230) - #99CCE6
Air:        RGB(230, 255, 255) - #E6FFFF
```

## Step-by-Step: Creating Your First Sprite

### Example: Pyra (Fire Hero)

1. **Open your image editor**
2. **Create new image: 64x64 pixels**
3. **Fill background with transparency**
4. **Draw base shape:**
   - Use circle tool (or ellipse)
   - Fill with fire color (#FF4D1A)
5. **Add details:**
   - Draw two small circles for eyes (white)
   - Add pupils (black)
   - Add flame-like hair on top (brighter orange)
6. **Add shading (optional):**
   - Darker red on bottom
   - Brighter yellow/white highlights on top
7. **Export:**
   - File → Export As PNG
   - Name: `pyra.png`
   - Save to: `assets/sprites/heroes/`
8. **Test in game!**

## Testing Your Sprites

1. Add sprite file to correct folder
2. Run game: `love .`
3. Go to hero select
4. Your sprite should appear (if not, you'll see colored circle placeholder)

**Common issues:**
- Wrong filename: Must match hero ID exactly
- Wrong location: Check folder path
- Wrong format: Must be PNG
- Too large: Game will scale it, but may look pixelated

## Card Frame Template

Create this structure for card frames:

```
┌─────────────────────┐  ← Decorative top border (10px)
│  ╔═══════════════╗  │
│  ║               ║  │  ← Main card area (80x120px)
│  ║    CONTENT    ║  │     (this stays transparent)
│  ║     AREA      ║  │
│  ║               ║  │
│  ╚═══════════════╝  │
└─────────────────────┘  ← Decorative bottom (10px)
```

**Layers (from bottom to top):**
1. Outer glow (blurred, extends 5px beyond border)
2. Solid border (3-5px thick)
3. Inner shadow (subtle, 1-2px)
4. Corner decorations (optional gems/runes)

## Placeholder System

**Good news:** You don't need sprites right away! The game has fallbacks:

- **No hero sprite?** → Shows colored circle
- **No card frame?** → Shows colored rectangle with border
- **No enemy sprite?** → Shows colored square

This lets you:
- Test gameplay without art
- Add sprites incrementally
- Replace placeholders one by one

## Batch Creation Script (Python)

Save this as `create_placeholders.py`:

```python
from PIL import Image, ImageDraw

heroes = {
    "pyra": (255, 77, 26),
    "mira": (51, 128, 255),
    "thorne": (128, 204, 77),
    # ... add all 16
}

for name, color in heroes.items():
    img = Image.new('RGBA', (64, 64), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)
    draw.ellipse([8, 8, 56, 56], fill=color)
    img.save(f'assets/sprites/heroes/{name}.png')
```

Run: `python create_placeholders.py`

## Animation Support (Future)

The asset system can be extended for animations:

```lua
-- Load sprite sheet
Assets:loadSprite("fire_anim", "assets/sprites/effects/fire_sheet.png")

-- Create animation frames
local anim = {
  sprite = Assets:getSprite("fire_anim"),
  frames = {
    {x=0, y=0, w=32, h=32},
    {x=32, y=0, w=32, h=32},
    {x=64, y=0, w=32, h=32},
  },
  current = 1,
  timer = 0,
  speed = 0.1
}
```

## Resources

### Free Sprite Sources (for prototyping)
- **OpenGameArt.org** - Free game assets
- **Itch.io** - Many free sprite packs
- **Kenney.nl** - Massive free asset library
- **Game-Icons.net** - 4000+ free game icons

### Tutorials
- **Pixel Art Tutorial** - YouTube: Search "pixel art for beginners"
- **Aseprite Basics** - Official docs
- **GIMP Game Art** - YouTube tutorials

## License Note

If using downloaded sprites:
- Check license (most require attribution)
- Add credits to README
- For commercial use, ensure license allows it

For this prototype, placeholder art is totally fine! Focus on gameplay first, polish later. 🎨

---

## Quick Wins

Start with these 3 things for immediate visual improvement:

1. **Hero Icons** - Even simple colored circles with text
2. **Card Backgrounds** - Just colored rectangles with borders
3. **One Enemy** - Just a basic slime shape

Then iterate and improve as you go!
