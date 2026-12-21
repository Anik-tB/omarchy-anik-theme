# Anik — an Omarchy theme

Soft Amethyst & Lavender Liquid Glass: airier plum-slate translucency,
curved specular rims, frosted Hyprland layer blur, and high-contrast white +
lavender typography that reads cleanly over both bright and dark windows. Includes
an optional set of desktop extras featuring the `anik.caelestia` liquid-glass
bar and floating drawer shell, notifications, OSD, dock, and screensaver.

![Anik theme desktop with fastfetch and btop](screenshots/desktop.png)

*fastfetch and btop in Ghostty, with the Anik theme and desktop extras.*

<details>
<summary>Wallpaper</summary>

![Anik wallpaper](preview.png)

</details>

## Install the theme

```bash
omarchy theme install https://github.com/Anik-tB/omarchy-anik-theme
omarchy theme set anik
```

Or open **Style → Theme → Install** from the Omarchy menu and paste the URL.
Update later with `omarchy theme update`.

## Install the desktop extras (optional)

The theme alone only changes colors. To get the full desktop shown above, run:

```bash
~/.config/omarchy/themes/anik/extras/install.sh
```

The script asks before it changes anything and backs up every file it replaces
to `~/.config/omarchy/anik-extras-backup-<date>/`. To undo, copy those files
back and run `omarchy restart shell`, or reset to Omarchy's defaults with
`omarchy refresh shell` and `omarchy refresh config hypr/looknfeel.lua`.

The bar uses your configured shell fonts and does not need extra fonts or
packages.

## What the extras change

### Bar & Liquid-Glass Shell (`anik.caelestia`)

- **Floating Caelestia liquid-glass drawers:** translucent amethyst glass cards
  with curved Fresnel specular rims (`GlassRim`), frosted Hyprland backdrop
  blur, and crisp white/lavender text legible over light and dark wallpapers.
- **Redesigned Control Center:** full-width horizontal glowing sliders (Output,
  Input, Display) with mute/preset icon orbs, Wi-Fi and Bluetooth pill toggles
  and inline picker subpages, Saver/Balanced/Perf power profile bar, and Stay
  Awake, Night Light, Audio Mixer, and Screenshot actions.
- **AI Agents quota drawer:** live usage, rate windows, sparklines, and
  provider icons across Gemini, Claude, Codex, Kimi, Cursor, and more.
- **Dashboard, Monitor, Session & Notification drawers:** calendar/weather/sys
  dashboard, display scale/transform settings, hold-to-confirm power controls
  (`HoldButton`), and notification center synced with `anik.notifications`.
- **Clean bar layout:** Omarchy launcher and workspaces on the left; media and
  CPU/Temp/RAM around the centered clock and indicator strip; tray, AI agents,
  audio, mic, network, Bluetooth, display, notifications, and session on the right.
- **Colors follow the theme:** `CaelestiaPalette` and `AnikPalette` read
  `colors.toml` and `shell.toml` live.
- **Hand cursor** on everything clickable.

### Widgets and panels

| Widget | What's new |
|--------|------------|
| Workspaces | Active workspace shows its number with a sliding violet underline; others are dots. Number and dot cross-fade with a small bounce, dots grow on hover. |
| CPU / RAM | Plain `CPU n% RAM n%` text that turns warm at 70% and red at 90%. Click for a **System panel**: live CPU graph with one bar per thread, memory bar (used, cache, free) with swap, and the top 5 processes. Right-click opens btop. Lightweight: about 1% of one core. |
| Audio visualizer | A small `cava` spectrum in the theme's accent color. |
| Media | Grows in when something plays, smooth play/pause icon, scrolling titles with soft faded edges. |
| Clock | Clear time display in the same typeface as the rest of the bar. The calendar slides and fades between months. |
| Weather | Panel fades in new data and staggers the forecast days. |
| Notification bell | Bell icon with an unread dot and a Do Not Disturb state. Click for a **Notification Centre** with history, Focus and Clear buttons, and smooth dismiss animations. |
| Audio, network, Bluetooth, power, display | Picking an option highlights it **instantly** instead of waiting a second for the system to confirm, with no stale hover outlines. |
| Tray | Faster drawer with fading icons and a rotating chevron. |
| AI agents | Switching between Claude Code and Codex slides and fades the panel. |
| Indicators | Hidden indicators only appear when you hover them, not the whole center of the bar. |

### Notifications

macOS-style cards: frosted surface with the theme's gradient border, rounded
app-icon tile, bold title with "now / 5m ago" time, body up to 4 lines and a
close button on hover. Cards slide in from the right and fold away smoothly when
dismissed. Popups stay for 20 seconds.

### On-screen display

The volume and brightness popup fades, rises and scales in, and its bar animates.

### Screensaver

Omarchy's logo played through a shuffle of terminal text effects, every one
recolored in the Anik violet palette. It starts on idle and from
**Menu → System → Screensaver**. Preview it with `anik-screensaver force`.

### Window look and feel

- Soft Amethyst active window border gradient (`#f5f0ff` → `#a78bfa` → `#8b5cf6`).
- Quick pop-in window animations, smooth fades, and sliding workspace changes.
- Inactive windows are dimmed slightly.
- Apple liquid-glass frosted blur (`passes = 3`, `size = 8`, `xray = false`) on
  shell overlay layers (`omarchy-bar`, `omarchy-notifications`,
  `anik-caelestia-shell`, OSD, menu, clipboard, launcher), while application
  windows keep blur off.

### GTK accent

A theme hook sets the GNOME/GTK accent color to purple while Anik is active
(file manager selections, toggles), and back to blue for other themes.

## Palette

| Role       | Color     |
|------------|-----------|
| Background | `#131022` |
| Foreground | `#ebe4fc` |
| Accent     | `#a78bfa` |
| Blue       | `#93a5fd` |
| Magenta    | `#c4b5fd` |
| Cyan       | `#67e8f9` |
| Green      | `#34d399` |
| Yellow     | `#fbbf24` |
| Red        | `#fb7185` |

## What's in this repo

- `colors.toml`: the palette. Omarchy generates terminal, Hyprland, Neovim and
  other app colors from it.
- `shell.toml`: Omarchy shell colors and translucent glass surface tokens (bar,
  notifications, popups, launcher, menu, polkit, lock screen).
- `ghostty.conf`: Soft Velvet Lavender terminal palette for Ghostty.
- `btop.theme`: btop colors, tuned by hand so graphs stay readable.
- `icons.theme`: Yaru-purple icons.
- `backgrounds/`: wallpaper.
- `extras/`: optional desktop extras (`anik.caelestia`, `anik.notifications`,
  `anik.osd`, `anik.dock`, `anik.agents`, Hyprland look & feel, GTK hook,
  screensaver) and `install.sh`.

## License

MIT. The plugins in `extras/plugins/` are modified copies of
[Omarchy](https://github.com/basecamp/omarchy)'s own shell plugins and remain
under Omarchy's MIT license.
