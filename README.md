<div align="center">
  <img align="center" src=".github/media/logo.png?raw=true" alt="Logo" width="200">
</div>

<h1 align="center">pathtoolkit.fish</h1>

<p align="center">Smart PATH management toolkit for Fish Shell.</p>

<div align="center">

[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![License][license-shield]][license-url]

</div>

## Table of Contents <!-- omit in toc -->

- [About](#about)
- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
  - [Interactive Menu](#interactive-menu)
  - [Flags / Commands](#flags--commands)
  - [Example output](#example-output)
- [Contributing](#contributing)
- [Changelog](#changelog)
- [License](#license)

## About

Managing your `$PATH` can be tedious and error-prone. Duplicate entries, invalid directories, or forgotten modifications can break scripts or slow down your terminal startup.

`pathtoolkit.fish` provides a **comprehensive set of commands** to view, clean, modify, backup, and restore your PATH environment in Fish Shell — all safely and interactively.

It helps you **keep your PATH clean, consistent, and reversible** without manually editing config files.

<p align="right">(<a href="#top">back to top</a>)</p>

## Features

- 🌐 Pretty-print `$PATH` entries with indices
- ⚠ Detect duplicate PATH entries
- ❌ Detect invalid/non-existent directories
- 🧪 Dry-run PATH cleaning
- ✅ Apply PATH cleaning and remove duplicates
- 🗑 Remove specific PATH entries
- 💾 Backup and restore PATH
- ⏪ Undo previous PATH modifications
- 🐚 Fully native Fish Shell script, no dependencies
- 🔁 Interactive menu for easy PATH management
- 💡 Tips and hints embedded for safer usage

<p align="right">(<a href="#top">back to top</a>)</p>

## Requirements

- [Fish Shell][fishshell-url] v3.0+
- Unix-like environment (Linux/macOS)

<p align="right">(<a href="#top">back to top</a>)</p>

## Installation

Install with [Fisher][fisher-url]:

```console
fisher install demartini/pathtoolkit.fish
````

<p align="right">(<a href="#top">back to top</a>)</p>

## Usage

### Interactive Menu

Launch the interactive PATH management menu:

```console
path_toolkit
```

Sample interactive menu:

```console
===============================
   Fish PATH Toolkit Interactive
===============================

Last actions:
  1) clean PATH applied
  2) removed: /home/user/old_bin

1) Print PATH nicely
2) Check duplicate/invalid PATH entries
3) Dry-run clean
4) Apply clean
5) Remove PATH entry
6) Backup current PATH
7) Restore PATH from backup
8) Undo modifications
9) Exit

Enter a number (1-9):
```

> 💡 Tip: After executing a command, press `Enter` to return to the menu.

### Flags / Commands

| Command                           | Description                          |
| --------------------------------- | ------------------------------------ |
| `path_toolkit`                    | Open interactive menu                |
| `path_toolkit --pretty`           | Print PATH nicely                    |
| `path_toolkit --check-duplicates` | Check duplicate/invalid PATH entries |
| `path_toolkit --clean`            | Dry-run clean                        |
| `path_toolkit --clean-apply`      | Apply clean                          |
| `path_toolkit --remove <path>`    | Remove PATH entry                    |
| `path_toolkit --backup`           | Backup current PATH                  |
| `path_toolkit --restore`          | Restore PATH from backup             |
| `path_toolkit --undo`             | Undo modifications                   |
| `path_toolkit --help`             | Show this help                       |
| `path_toolkit --version`          | Print version information            |

> 💡 Tip: You can also use an alias `ptk` for `path_toolkit`.

### Example output

```console
🌐 PATH entries:
  1. /usr/local/bin
  2. /usr/bin
  3. /bin

🧑‍💻 fish_user_paths entries:
  1. /home/user/.local/bin

⚠ Found 1 duplicate PATH entries:
  1. /usr/local/bin

✗ Found 1 invalid directories:
  1. /home/user/old_bin

🧪 Dry-run mode — showing what would change:
Old PATH:
  /usr/local/bin:/usr/bin:/bin:/usr/local/bin:/home/user/old_bin

New PATH:
  /usr/local/bin:/usr/bin:/bin

✔ PATH cleaned successfully.
```

<p align="right">(<a href="#top">back to top</a>)</p>

## Contributing

If you want to help, check our [contribution guidelines][contributing-url] and open an [issue][issues-url] or [pull request][pull-request-url].

<p align="right">(<a href="#top">back to top</a>)</p>

## Changelog

See [CHANGELOG][changelog-url] for a human-readable history of changes.

<p align="right">(<a href="#top">back to top</a>)</p>

## License

Distributed under the MIT License. See [LICENSE][license-url] for more information.

<p align="right">(<a href="#top">back to top</a>)</p>

[changelog-url]: https://github.com/demartini/pathtoolkit.fish/blob/main/CHANGELOG.md
[contributing-url]: https://github.com/demartini/.github/blob/main/CONTRIBUTING.md
[pull-request-url]: https://github.com/demartini/pathtoolkit.fish/pulls
[contributors-shield]: https://img.shields.io/github/contributors/demartini/pathtoolkit.fish.svg?style=for-the-badge&color=8bd5ca&labelColor=181926
[contributors-url]: https://github.com/demartini/pathtoolkit.fish/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/demartini/pathtoolkit.fish.svg?style=for-the-badge&color=8bd5ca&labelColor=181926
[forks-url]: https://github.com/demartini/pathtoolkit.fish/network/members
[issues-shield]: https://img.shields.io/github/issues/demartini/pathtoolkit.fish.svg?style=for-the-badge&color=8bd5ca&labelColor=181926
[issues-url]: https://github.com/demartini/pathtoolkit.fish/issues
[license-shield]: https://img.shields.io/github/license/demartini/pathtoolkit.fish.svg?style=for-the-badge&color=8bd5ca&labelColor=181926
[license-url]: https://github.com/demartini/pathtoolkit.fish/blob/main/LICENSE
[stars-shield]: https://img.shields.io/github/stars/demartini/pathtoolkit.fish.svg?style=for-the-badge&color=8bd5ca&labelColor=181926
[stars-url]: https://github.com/demartini/pathtoolkit.fish/stargazers
[fishshell-url]: https://fishshell.com
[fisher-url]: https://github.com/jorgebucaran/fisher
