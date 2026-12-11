<p align="center">
  <img src="docs/images/lddpsplash.jpg" alt="LDDesignPad – the smarter LDraw notepad" width="340">
</p>

# LDraw Design Pad (LDDP)

**LDraw Design Pad** – also written *LDDesignPad*, or *LDDP* for short – is an open-source
text editor for hand-editing [LDraw](https://www.ldraw.org) files, the plain-text format
used to describe LEGO® parts and models.

It is far more than a notepad: LDDP understands the LDraw line types, highlights them,
checks parts for errors and can fix many of them automatically, and it hands your file to
the viewers and tools you already use with a single click.

> LDDesignPad was mainly written because I am a reviewer in the parts tracker and I needed
> a tool to re-edit some files in a comfortable way. With ongoing use I expanded the
> program with more and more features.
>
> — from the original project website

## Project status

The current version is **2.1.1**, released in December 2026, which fixes a crash on
startup in 2.1.0. Version 2.1.0, released in November 2026, is the first version built
with Lazarus and Free Pascal instead of Delphi, and the first that runs on Linux as well
as on Windows.

This repository is the complete history of LDDP, migrated from the project's Subversion
repository on SourceForge, where development ran from April 2003 to November 2011.

## Screenshots

These screenshots come from the project website and show an early release.

| Editing a part file | Editor options | Error check |
| :---: | :---: | :---: |
| [![Editor with context menu](docs/images/lddp_shot1.jpg)](docs/images/lddp_shot1.jpg) | [![Syntax highlighting options](docs/images/lddp_shot2.jpg)](docs/images/lddp_shot2.jpg) | [![Error list below the editor](docs/images/lddp_shot3.jpg)](docs/images/lddp_shot3.jpg) |
| Syntax highlighting and the context menu with header insertion, commenting, trimming and inlining | Colors and fonts are configurable per LDraw line type | Double-click a message in the error list to jump to the offending line |

## Features

### Editor

- Fully customizable editor with syntax highlighting for LDraw files
- Several files open at the same time
- Unlimited undo and redo
- Code snippets you can define yourself
- Search and replace, sorting on various criteria, trimming blank lines,
  commenting and uncommenting
- Standard part header, history and BFC statements at the click of a menu entry
- A customizable META command menu (BFC, LSynth, LPub, MLCad, L3P and more), driven by
  an INI file

### Tools for part authors

- **Error check** – finds problems such as identical lines, bad vertex sequences,
  all-zero rows and columns and collinear lines, and fixes many of them automatically,
  one at a time or all at once (in the versions up to 2.0.4; not available since 2.1.0)
- **Inlining** of parts and subparts, also for a multi-line selection
- **Replace color**, with a color toolbar, and randomize the colors of a selection
- **Reverse winding** of a polygon, and **combine two triangles into a quad**
- **Mirror** lines on the X, Y or Z axis
- **Move and rotate** by grid steps (coarse, medium, fine or custom) and snap to grid
- **Auto rounding** of a selection, with a configurable number of decimal places
- **Bendable object generator** for flexible hoses, ribbed hoses, flexible axles and
  flex-system hoses: place the two end points, select them, and LDDP generates the
  segments in between
- **Subfile selection**

### Working with other LDraw programs

- Opens the current file in **LDView** or **MLCad**
- Processes the current text through **LSynth**
- Any number of user-defined external programs
- **Polling** – LDDP writes your unsaved text to a temporary file at a fixed or custom
  interval, or on demand, so that LDView shows a live preview while you edit

### Plugins

LDDP can be extended with plugins written in Delphi or C++. Plugins are DLLs placed in
the `Plugins` directory next to the executable; each one appears in the *Plugins* menu,
optionally with its own 16×16 icon.

Plugins are a Windows feature. The plugins written for earlier versions are 32-bit DLLs,
and only the 32-bit Windows build of LDDP can load them.

Sample plugins with source are in [plugins/](plugins/), together with
[notes for plugin authors](plugins/plugins-readme.txt).

Plugins published by the community include:

| Plugin | Author | What it does | Download |
| --- | --- | --- | --- |
| DeSubPart | Orion Pobursky | Inlines all subparts, but leaves part files alone | [pluginDeSubPart.zip](https://www.pobursky.com/common/files/pluginDeSubPart.zip) |
| Minifig Generator | Orion Pobursky | Builds a minifig for you | [PluginMinifig.zip](https://www.pobursky.com/common/files/PluginMinifig.zip) |
| Wheel Generator | Niels Karsdorp | Creates aligned combinations of wheel holder, wheels and tyres | no longer available |
| Track Generator | Niels Karsdorp | Lays track and sleepers, also in curves | no longer available |
| Bracelet Generator | Niels Karsdorp | Creates Scala jewelry bracelets and tiles | no longer available |
| Rewind | Niels Karsdorp | Rewinds triangles and quads | no longer available |

The downloads are on Orion Pobursky's website. The site that offered Niels Karsdorp's
plugins is gone.

## Installation

LDDP needs no installer. Download the archive for your system from the
[releases page](https://github.com/c-schmitz/lddp/releases), unpack it into a directory
of your choice and start `LDDesignPad`.

| Archive | For |
| --- | --- |
| `LDDP-2.1.1-win64.zip` | Windows, 64-bit |
| `LDDP-2.1.1-win32.zip` | Windows, 32-bit: the version that can load plugins written for earlier versions |
| `LDDP-2.1.1-linux-x86_64.tar.gz` | Linux, 64-bit; needs the GTK 2 libraries |

The earlier versions, from 1.4.0 to 2.0.4, are on the releases page as well. They are
Windows programs.

LDDP stores its settings, including the paths to your LDraw directory and to external
programs, in `LDDP.ini`. On Windows that file is in `%APPDATA%\LDDP`, on Linux in
`~/.config/LDDP`.

LDDP needs an LDraw parts library. It looks for one in the directory the environment
variable `LDRAWDIR` names and in the usual places, such as `/usr/share/ldraw`, where the
`ldraw-parts` package of Debian and Ubuntu installs it. Any other location is set under
*Tools > Options > Program Paths*.

The interface takes its size from the font of your desktop, and its icons come in a
variant for dark themes. Both the interface size and the size of the toolbar icons can
be changed under *Tools > Options > Configuration Values > Interface*.

## Building from source

LDDP is written in Object Pascal and builds with [Lazarus](https://www.lazarus-ide.org/)
and Free Pascal, on Windows and on Linux. Lazarus 3.0 with Free Pascal 3.2.2 was used
for the port. Nothing else is needed: the editor is SynEdit, which comes with Lazarus.

Open [Projects/LDDesignPad.lpi](Projects/LDDesignPad.lpi) in Lazarus and choose
*Run > Build*, or build from the command line:

```
lazbuild Projects/LDDesignPad.lpi
```

That is a build with debug information. For a small program without it, as for a
release, choose the build mode *Release* or add `--bm=Release`.

The program is written to [Current Build/](Current%20Build/), next to the
`uiconfig.ini` it reads at start. More detail is in
[docs/how to compile this.txt](docs/how%20to%20compile%20this.txt).

The icons are SVG files in [gfx/icons/](gfx/icons/). Lazarus cannot render SVG, so
[gfx/icons/render.sh](gfx/icons/render.sh) renders them in several sizes into
`Source/Units/lddpicons.res`, which is part of the repository. The script is only
needed after an icon has changed.

Until 2011 LDDP was a Delphi program. The last Delphi sources, which need Delphi XE2,
JVCL, JCL and DScintilla, are in the history at commit
[a646552](https://github.com/c-schmitz/lddp/tree/a646552b4d19e1db0d88f857622dc7c3fd7f673c).

## Repository layout

| Path | Contents |
| --- | --- |
| [Source/](Source/) | The application: forms in `Forms`, units in `Units` |
| [DAT Tools/](DAT%20Tools/) | The LDraw library: model, math, error check and fixing, colors |
| [Projects/](Projects/) | The Lazarus project |
| [plugins/](plugins/) | Sample plugins in Delphi and C++, and notes for plugin authors |
| [Current Build/](Current%20Build/) | Where the program is built, with the `uiconfig.ini` it needs |
| [gfx/](gfx/) | The program icon and, in `icons`, the toolbar icons as SVG |
| [docs/](docs/) | The original readme with the full version history, build notes and the license |

## History

| Version | Date | Highlights |
| --- | --- | --- |
| 2.1.1 | December 2026 | Fixes the access violation on startup after the fine, medium or custom grid was chosen; the options are kept when LDDP is updated |
| 2.1.0 | November 2026 | Built with Lazarus and Free Pascal; runs on Linux and on 64-bit Windows; new icons, also for dark themes; interface scales with the desktop font |
| 2.0 | January 2009 | Completely retooled and restructured |
| 1.5.6 | November 2004 | Color replace toolbar, several user-defined programs, subfile selection |
| 1.54 | February 2004 | Customizable META menu, triangles to quad, randomize colors |
| 1.52 | December 2003 | LSynth, bendable object generator, auto rounding |
| 1.5b | July 2003 | Rewrite; built-in error check; settings moved to `LDraw.ini`; reverse winding |
| 1.5a | May 2003 | Published as open source |
| 1.4 | January 2003 | Automatic fixing of L3P error messages |
| 1.0 | July 2002 | Printing, working plugin samples |
| 0.3 | February 2002 | First version |

The complete list of changes is in [docs/readme.txt](docs/readme.txt).

## Credits

LDDP was created by **Carsten Schmitz** and later maintained by **Orion Pobursky**.

The original readme thanks:

- **Lars C. Hassing** – the error check is derived from his L3 project
- **Fredrik Glöckner** – the bendable object generator is derived from his Emacs LDraw
  major mode
- **Philippe "Philo" Hurbain** – plane normal and collinear line checks, and a few icons
- **Roland Melkert** – translated the Delphi plugin sample to C++
- **Tore Eriksson** – help with inlining
- **Willy Tschager** – primary beta tester, color palette updates
- **Anders Isaksson** (testing), **Kevin Clague** (inspiration) and
  **Stephan Schonberg** (former project contributor)

## License

LDDP is free software, distributed under the
[GNU General Public License, version 2](docs/GNU%20Public%20Licence.txt) or, at your
option, any later version.

## Links

- [Project page on GitHub](https://github.com/c-schmitz/lddp), with
  [releases](https://github.com/c-schmitz/lddp/releases) and the
  [issue tracker](https://github.com/c-schmitz/lddp/issues)
- [Former project page on SourceForge](https://sourceforge.net/projects/lddp/), with the
  old trackers and forums
- [LDraw.org](https://www.ldraw.org)

---

LEGO® is a trademark of the LEGO Group, which does not sponsor, authorize or endorse
this project.
