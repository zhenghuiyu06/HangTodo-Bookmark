# HangTodo · Bookmark Edition

> 🌐 **Languages**: [简体中文](../../README.md) | **English** | [日本語](./README.ja.md) | [한국어](./README.ko.md)

A lightweight, aesthetically crafted native macOS **bookmark clothesline to-do** app (Apple Silicon · SwiftUI + AppKit · 100% local storage).  
Turn your daily tasks into handcrafted paper bookmarks—complete with metal eyelets, quadrant-colored side ribbons, and classic swallowtail V-notches—hanging from a woven hemp rope along the top edge of your screen. **Rest your cursor on the menu bar for 0.3 seconds or press `Option + T` to reveal; click anywhere blank to tuck it away.**

> Customized and extended from the MIT-licensed open-source project [HangTodo](https://github.com/miles-zha0/HangTodo) (derived from [Tendedero](https://github.com/alejandrobujan/tendedero)), retaining all upstream MIT license terms and attribution notices. See [LICENSE](../../LICENSE) and [NOTICE](../../NOTICE) for details.

---

## Key Features & Enhancements

### 1. Handcrafted Bookmark Aesthetics & Woven Hemp Rope
- **Swallowtail Bookmark Cards (`BookmarkShape`)**: Warm frosted-paper backdrop, left four-quadrant ribbon color strip, delicate dashed stitching, and a classic V-shaped swallowtail notch at the bottom, automatically adapting to macOS Light and Dark Modes.
- **Metal Eyelet & Colored Cord Knot (`BookmarkHanger`)**: Every bookmark hangs from a warm parabolic woven hemp rope via a metallic grommet ring and silk cord knot.

### 2. Dynamic Rope Ambience Engine (`Ambience.swift`)
Built-in GPU-accelerated 60fps particle and lighting canvas that **automatically pauses rendering when the rope is hidden (0% background CPU/GPU overhead)** and respects the macOS "Reduce Motion" accessibility setting. Cycle modes instantly from the top bar or pin your favorite theme in Settings:

| Ambience Mode | Visual Effect | Auto Seasonal Trigger |
| :--- | :--- | :---: |
| **Auto Seasonal / Festive (Default)** | Automatically switches seasonal & holiday effects based on the current date | Enabled by default |
| **❄️ Christmas First Snow** | Multi-layer depth-of-field snowfall (with foreground hexagonal snow crystals) + breathing Christmas fairy lights draped along the rope + cute snow caps resting on top of each bookmark | December |
| **🏮 New Year Sparks** | Gently swaying mini red lanterns along the rope + softly rising, twinkling warm-gold sparks | Jan – Feb 20 |
| **🌸 Spring Sakura Breeze** | Cherry blossom petals fluttering in the spring breeze + pale pink buds along the hemp rope | Mar – May |
| **✨ Summer Night Fireflies** | Warm yellow and pale emerald fireflies drifting and glowing softly around bookmarks + subtle dew sparkles on the rope | Jun – Aug |
| **🍁 Autumn Falling Leaves** | Crimson maple and amber-gold leaves swirling gently downward | Sep – Nov |
| **🌌 Aurora Stardust** | Flowing northern lights curtains along the top edge + softly twinkling starlight (crafted for late-night focus sessions) | Manual switch |
| **○ Pure / No Effects** | Minimalist zero-effect mode | Manual switch |

### 3. Tactile Micro-Interaction Physics
- **Breeze-Swept Bookmark Sway**: Sweeping your cursor horizontally across a row of bookmarks triggers realistic spring-physics swaying based on cursor direction and velocity—like brushing past wind chimes—while falling snow and petals gently deflect with the breeze.
- **Completion Starburst & Confetti**: Clicking the check circle in the top-left corner of a bookmark bursts seasonal celebration particles right at the card (gold/silver/red/green starbursts for Christmas, pink-and-white petal showers for Sakura), with an 8-second undo window.

### 4. External JSON Hot-Reload (Seamless AI Agent & Script Integration)
- Tasks are stored locally in plain JSON at `~/Library/Application Support/HangTodo/tasks.json`.
- Whenever the rope is revealed—or upon receiving the distributed notification `app.hangtodo.reload` via `DistributedNotificationCenter`—the app checks file modification timestamps and **hot-reloads bookmarks seamlessly** without restarting. Ideal for syncing daily schedules from AI study/productivity agents or local automation scripts.

---

## Build & Run

Requires an Apple Silicon Mac, macOS 14.0+, and the Swift 5.9+ toolchain (Xcode or Command Line Tools):

```bash
git clone https://github.com/zhenghuiyu06/HangTodo-Bookmark.git
cd HangTodo-Bookmark
bash scripts/build-app.sh release
cp -R build/HangTodo.app /Applications/HangTodo.app
open /Applications/HangTodo.app
```

To run the unit test suite via Swift Package Manager:

```bash
swift test
```

---

## Everyday Controls

| Action | Result |
| :--- | :--- |
| Rest cursor on the top menu bar for 0.3s | Reveal the bookmark clothesline (can be toggled in Settings) |
| `Option + T` | Toggle reveal / hide anytime (customizable in Settings) |
| Click the rightmost ambience icon on the top bar (e.g. `❄️`) | Cycle live through dynamic ambience modes / Auto Seasonal / Pure mode |
| Sweep cursor across a row of bookmarks | Trigger breeze ripple swaying |
| Click the circle at a bookmark's top-left corner | Complete task with seasonal confetti burst (undoable within 8 seconds) |
| Drag a bookmark card | Reorder within the same quadrant, or drop onto top quadrants / Completed / bottom categories to reassign |
| Scroll horizontally or vertically on the panel | Scroll smoothly through bookmarks along the clothesline |
| Menu bar icon → Settings… | Adjust bookmark size, ambience theme, breeze sway, Chinese/English UI, full-screen visibility, and Launch at Login |

---

## Project Structure

```text
HangTodo-Bookmark/
├── Package.swift                 # SwiftPM manifest (macOS 14+, HangTodo & HangTodoTests)
├── Sources/Tendedero/
│   ├── main.swift                # Application entry point & single-instance bootstrap
│   ├── AppDelegate.swift         # Panel lifecycle, menu bar hot-zone, distributed reload & monitors
│   ├── Ambience.swift            # Seasonal/festive GPU particle & rope lighting engine
│   ├── LineView.swift            # Clothesline layout, top controls & celebration overlay
│   ├── PeggedView.swift          # Swallowtail BookmarkShape, BookmarkHanger & card rendering
│   ├── LinePanel.swift           # Non-activating floating top-edge AppKit panel
│   ├── Line.swift                # Scroll state, visible indices & wind velocity model
│   ├── CardMetrics.swift         # Dynamic text height measurement & per-card spring motion profile
│   ├── TaskStore.swift           # Local JSON persistence (tasks.json) & mtime hot-reload
│   ├── TaskEditor.swift          # Task creation & editing modal
│   ├── TaskDrag.swift            # Drag-and-drop reordering & quadrant/category drop handling
│   ├── CategoryManager.swift     # Custom task category management
│   ├── AppPreferences.swift      # UserDefaults-backed app settings
│   ├── SettingsWindow.swift      # Native preferences window
│   ├── HotKey.swift              # Global keyboard shortcut registration
│   ├── Localization.swift        # Built-in Simplified Chinese & English localization
│   ├── FullScreen.swift          # Full-screen space detection policy
│   ├── SingleInstance.swift      # Single-instance guard & reveal notification
│   └── WindowTracking.swift      # Foreground window switch tracking
├── Tests/HangTodoTests/          # Unit tests for interactions, drag-drop, shortcuts, menu & store
├── scripts/
│   ├── build-app.sh              # Builds the native Apple Silicon HangTodo.app bundle
│   ├── make-dmg.sh               # Packages HangTodo.app into a distributable DMG
│   ├── make-dmg-background.swift # Generates DMG installer background artwork
│   └── make-todo-icon.swift      # Generates the app icon asset
└── docs/
    └── HangTodo-validation.md    # Validation notes and verification checklist
```

---

## Credits & License

- Released under the [MIT License](../../LICENSE).
- Derived from [miles-zha0/HangTodo](https://github.com/miles-zha0/HangTodo) (MIT) and Alejandro Buján's [Tendedero](https://github.com/alejandrobujan/tendedero) (MIT). Full upstream copyright notices are preserved in [NOTICE](../../NOTICE).
