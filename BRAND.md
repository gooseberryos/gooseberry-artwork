# Gooseberry OS brand

One identity across the desktop, boot, installer and website. Every asset is generated from the
SVG sources in `src/` by `build.sh`. Do not edit generated files in `build/`.

## Name

- **Gooseberry OS**: always two words, capital G and OS.
- Short form in running text: Gooseberry.
- Technical id: `gooseberry` (packages, os-release `ID`). GitHub org: `gooseberryos`.
- Tagline: *A light, modern desktop on a Debian base.*
- Gooseberry OS is an independent project. It is not affiliated with or endorsed by Debian or
  SliTaz. Say "based on Debian"; never use the Debian or SliTaz logos in Gooseberry branding.

## Logo

| File | Use |
|---|---|
| `src/logo.svg` | Main mark: a translucent gooseberry with fine veins and its dried calyx. 48 px and larger. |
| `src/symbol.svg` | Small mark, redrawn for 16–32 px: fills the square, three bold veins. Favicons, small icons. |
| `src/logo-mono.svg` | One colour (`currentColor`), veins cut out. Symbolic icons, footers, embossing. |

- Keep clear space around the mark of at least 1/4 of its width.
- Do not recolour the berry, rotate it, add effects, or put it on a busy background.
- On photos or wallpapers, use the mono mark in white or in ink.

## Colour

Berry (accent):

| Token | Hex | Use |
|---|---|---|
| berry-100 | `#e8f6dc` | tinted backgrounds (light mode) |
| berry-300 | `#9ad673` | accent and links in **dark** mode; buttons in dark mode (ink-950 text) |
| berry-500 | `#55a845` | illustrations, focus rings, large graphics only (not body text) |
| berry-600 | `#3d8b3a` | hover state of berry-700; large text only |
| berry-700 | `#2f7432` | accent and links in **light** mode; buttons in light mode (white text) |
| calyx | `#6b4220` | the calyx; rare warm detail |

Neutrals (ink):

| Token | Hex | Use |
|---|---|---|
| paper | `#f7f9f6` | light background |
| ink-200 | `#d6dce1` | body text in dark mode; borders in light mode |
| ink-300 | `#9aa3ad` | secondary text in dark mode |
| ink-500 | `#5d6670` | secondary text in light mode |
| ink-800 | `#1e2328` | body text in light mode; raised surfaces in dark mode |
| ink-900 | `#161b20` | dark background |
| ink-950 | `#0f1316` | deepest dark |

Contrast (WCAG 2.x, checked):

| Pair | Ratio |
|---|---|
| berry-700 on paper | 5.41 |
| white on berry-700 | 5.73 |
| berry-300 on ink-900 | 10.10 |
| ink-950 on berry-300 | 10.88 |
| ink-500 on paper | 5.51 |
| ink-300 on ink-900 | 6.78 |
| ink-800 on paper | 14.96 |

These pairs pass AA for normal text. berry-600 on paper (4.01) and ink-400 on paper (4.43) do
not, so do not use them for body text.

## Type

- **Cantarell** (SIL Open Font License) for the interface, the website and the wordmark. It is
  the GNOME default, so the desktop and the website match.
- Wordmark: "Gooseberry" in Cantarell Bold plus "OS" in Cantarell Regular, letter-spacing
  −0.01em.
- Scale: fluid, with `clamp()` on the web; 11 pt interface text on the desktop.

## Shape and motion

- Corner radius: 10 px everywhere (windows via picom, dock, cards, buttons). 999 px for pills.
- Spacing: 8 px grid (4 px half-steps for tight controls).
- Shadows: soft and low (for example `0 8px 24px rgb(0 0 0 / 0.12)` light,
  `0 8px 24px rgb(0 0 0 / 0.4)` dark).
- Motion: 150–200 ms, ease-out. Respect `prefers-reduced-motion`.

## Generated assets (`./build.sh`)

- `build/icons/hicolor/<size>/apps/gooseberry.png` for sizes 16, 22, 24, 32 (from the symbol) and
  48, 64, 128, 256, 512 (from the logo), plus `scalable/apps/gooseberry.svg` and
  `symbolic/apps/gooseberry-symbolic.svg`
- `build/web/`: `favicon.ico` (16, 32, 48), `favicon.svg`, `apple-touch-icon.png` (180),
  `icon-192.png`, `icon-512.png`, `logo.svg`, `social.png` and `social.webp` (1200×630)
