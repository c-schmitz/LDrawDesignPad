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
> — from the [project website](https://lddp.sourceforge.net/)

## Project status

This repository is the complete history of LDDP, migrated from the project's Subversion
repository on SourceForge. Development there ran from April 2003 to November 2011; the
last version in the tree is **2.1.0**. See [About this repository](#about-this-repository)
for the details of the migration.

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
  one at a time or all at once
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

Sample plugins with source are in [plugins/](plugins/), together with
[notes for plugin authors](plugins/plugins-readme.txt).

Plugins published by the community include:

| Plugin | Author | What it does |
| --- | --- | --- |
| DeSubPart | Orion Pobursky | Inlines all subparts, but leaves part files alone |
| Minifig Generator | Orion Pobursky | Builds a minifig for you |
| Wheel Generator | Niels Karsdorp | |
| Track Generator | Niels Karsdorp | |
| Bracelet Generator | Niels Karsdorp | |
| Rewind | Niels Karsdorp | |

The download locations given on the project's
[plugins page](https://lddp.sourceforge.net/plugins.htm) date from the time the page was
written and may no longer work.

## Installation

LDDP is a Windows program and needs no installer: unzip a release into a directory of
your choice and start `LDDesignPad.exe`.

Releases are on the
[SourceForge files page](https://sourceforge.net/projects/lddp/files/). The last build
committed to the source tree is in [Current Build/](Current%20Build/), together with the
`SciLexer.dll` it needs.

LDDP stores its settings, including the paths to your LDraw directory and to external
programs, in the `LDraw.ini` file.

## Building from source

LDDP is written in Delphi. The last revisions were developed with **Embarcadero Delphi
XE2**. You also need these component suites:

- [JVCL and JCL](http://jvcl.sourceforge.net) – JVCL 3.45 and JCL 2.4.0 were used.
  JVCL 2.x and older do not work.
- DScintilla
- [Scintilla](https://www.scintilla.org/) – use the `SciLexer.dll` from
  [Current Build/](Current%20Build/). The LDraw lexer that goes into it is in
  [Package Modifications/scintilla/](Package%20Modifications/scintilla/).

Then open [Projects/LDDP.groupproj](Projects/LDDP.groupproj). The original instructions
are in [docs/how to compile this.txt](docs/how%20to%20compile%20this.txt).

## Repository layout

| Path | Contents |
| --- | --- |
| [Source/](Source/) | The application: forms in `Forms`, units in `Units` |
| [DAT Tools/](DAT%20Tools/) | The LDraw library: model, math, error check and fixing, colors |
| [Projects/](Projects/) | Delphi project and project group files |
| [Package Modifications/](Package%20Modifications/) | The LDraw lexer for Scintilla |
| [plugins/](plugins/) | Sample plugins in Delphi and C++, and notes for plugin authors |
| [Current Build/](Current%20Build/) | The last committed build |
| [gfx/](gfx/) | Icons and toolbar bitmaps |
| [docs/](docs/) | The original readme with the full version history, build notes and the license |

## History

| Version | Date | Highlights |
| --- | --- | --- |
| 0.3 | February 2002 | First version |
| 1.0 | July 2002 | Printing, working plugin samples |
| 1.4 | January 2003 | Automatic fixing of L3P error messages |
| 1.5a | May 2003 | Published as open source |
| 1.5b | July 2003 | Rewrite; built-in error check; settings moved to `LDraw.ini`; reverse winding |
| 1.52 | December 2003 | LSynth, bendable object generator, auto rounding |
| 1.54 | February 2004 | Customizable META menu, triangles to quad, randomize colors |
| 1.5.6 | November 2004 | Color replace toolbar, several user-defined programs, subfile selection |
| 2.0 | | Completely retooled and restructured |
| 2.1.0 | | Another major update, preparing for a cross-platform build with Lazarus and Free Pascal |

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

## About this repository

The history was converted from `https://svn.code.sf.net/p/lddp/code` with `git svn`.
Before Subversion, the project used CVS, which is why the oldest commits mention
`cvs2svn`.

- All 388 Subversion revisions are here, with their original dates and messages.
- `main` is the former `trunk`.
- The `GNU` branch and the `pre15` tag are carried over as they were. They hold the
  first check-in of the 1.5 sources from May 2003 and share no history with `main`.
- Authors appear under their SourceForge user names, except for Carsten Schmitz, whose
  commits are mapped to his GitHub account.
- The Subversion `svn:ignore` properties and one empty directory
  (`Current Build/Plugins`) are not represented, because git has no equivalent of the
  first and cannot store the second.

## License

LDDP is free software, distributed under the
[GNU General Public License, version 2](docs/GNU%20Public%20Licence.txt) or, at your
option, any later version.

## Links

- [Project website](https://lddp.sourceforge.net/)
- [SourceForge project page](https://sourceforge.net/projects/lddp/), with downloads,
  trackers and forums
- [LDraw.org](https://www.ldraw.org)

---

LEGO® is a trademark of the LEGO Group, which does not sponsor, authorize or endorse
this project.
