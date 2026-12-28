# n3curses

Idiomatic [C3](https://c3-lang.org) bindings and ergonomic wrappers for the **ncurses** / **ncursesw** terminal UI library.

## Features

- **Complete C ABI bindings (`n3curses.c3i`)**: ~600 functions, constants (`KEY_*`, `COLOR_*`, `ERR`, `OK`), structures (`Mevent`), and global variables (`stdscr`, `lines`, `cols`) parsed directly from `<curses.h>`.
- **Full UTF-8 / Wide-character support**: Links against `ncursesw` out of the box on Linux and BSD systems.
- **Macro replacements (`n3curses.c3`)**: Type-safe `@inline` functions for C macros (`color_pair`, `get_max_yx`, `get_yx`, `get_beg_yx`, `mvw*`, `mv*`), text attributes (`A_BOLD`, `A_REVERSE`, `A_UNDERLINE`, etc.), and box-drawing characters (`acs_*`).
- **Idiomatic C3 methods**: Call window and screen functions directly via dot syntax (`win.refresh()`, `win.box(0, 0)`, `win.mvprintw(...)`, `scr.cbreak()`).
- **Pure C3 binding generator**: Includes a zero-dependency generator script written in pure C3 (`scripts/gen_n3curses.c3`).

## Prerequisites

Make sure the `ncurses` development library with wide-character support is installed on your system:

- **Debian / Ubuntu:**

```bash
sudo apt install libncurses-dev
```

- **Arch Linux:**

```bash
sudo pacman -S ncurses
```

- **Fedora / RHEL:**

```bash
sudo dnf install ncurses-devel
```

- **macOS (Homebrew):**

```bash
brew install ncurses
```

## Installation & Setup

1. Clone or place the `n3curses.c3l` directory into your local C3 libraries folder (e.g., `../n3curses.c3l` or your project's `lib/` directory).
2. Add `n3curses` to your application's `project.json`:

```json
{
  "sources": [ "src/**" ],
  "output": "build",
  "dependency-search-paths": [ ".." ],
  "dependencies": [ "n3curses" ],
  "targets": {
    "my_tui_app": {
      "type": "executable"
    }
  }
}
```

*(If `n3curses.c3l` is placed inside `lib/` in your project root, `dependency-search-paths` can be omitted.)*

## Quick Start

> **Important:** Call `setlocale(LC_ALL, "")` **before** `initscr()` if your application outputs UTF-8 characters (such as Cyrillic or box-drawing glyphs).

```c
module my_tui_app;
import n3curses;

const int LC_ALL = 6;
extern fn char* setlocale(int category, char* locale);

fn int main(String[] args)
{
    setlocale(LC_ALL, "");

    Window* std_win = n3curses::initscr();
    defer n3curses::endwin();

    n3curses::cbreak();
    n3curses::noecho();
    std_win.keypad(true);
    n3curses::curs_set(0);

    if (n3curses::has_colors())
    {
        n3curses::start_color();
        n3curses::use_default_colors();
        n3curses::init_pair(1, n3curses::COLOR_CYAN, -1);
    }

    int max_y, max_x;
    n3curses::get_max_yx(std_win, &max_y, &max_x);

    Window* box_win = n3curses::newwin(7, 42, (max_y - 7) / 2, (max_x - 42) / 2);
    defer box_win.delwin();

    box_win.attron(n3curses::color_pair(1));
    box_win.box(0, 0);
    box_win.mvprintw(0, 2, " n3curses (%dx%d) ", max_x, max_y);
    box_win.attroff(n3curses::color_pair(1));

    box_win.mvprintw(3, 4, "Hello from C3! Press any key...");
    box_win.refresh();
    box_win.getch();

    return 0;
}
```

## Regenerating Bindings

Pre-generated `n3curses.c3i` and `n3curses.c3` files are already included in the repository. If you want to regenerate them from your system's `/usr/include/curses.h`, run the built-in pure C3 generator script from the `n3curses.c3l` root:

```bash
c3c compile-run scripts/gen_n3curses.c3
rm -f gen_n3curses
```

## Credits & Acknowledgments

- Created and maintained by **stalker57241**.
- Designed, debugged, and co-developed with **Google Gemini** (architecture of the pure C3 `<curses.h>` binding generator, macro-to-`@inline` translation, and idiomatic `Window*` / `Screen*` method wrappers).

## License

See the [LICENSE](LICENSE) file for details.
