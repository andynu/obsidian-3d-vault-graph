# Vault Graph

[![Personal Software](https://andynu.com/personalsoftware/badge.svg)](https://andynu.com/personalsoftware/)

Watch a folder of linked Markdown notes grow, from its first note to its last.
It's made for [Obsidian](https://obsidian.md) vaults, but any folder of notes
with `[[wikilinks]]` or Markdown links works.

![A finished graph turning in 3D, coloured by region](docs/rotation.gif)

Vault Graph only reads your notes. It never changes them, and nothing leaves
your computer.

## Install

You need a Mac with Apple silicon and macOS 15 or later.

1. Download [Vault-Graph-macos-arm64.zip](https://github.com/andynu/obsidian-3d-vault-graph/releases/latest/download/Vault-Graph-macos-arm64.zip)
   and unzip it.
2. Drag **Vault Graph** to Applications and open it. macOS will refuse, because
   the app isn't notarized by Apple.
3. Open **System Settings > Privacy & Security**, scroll down, and click
   **Open Anyway**. You only need to do this once per download.

To build it yourself instead, install [Blood](https://github.com/anomalyco/blood)
and run `./make-app.sh` in a copy of this repository.

## Use

Open the app and pick a vault from the list, or choose any folder. Vault Graph
lays out the graph, then plays its growth.

| To | Do this |
| --- | --- |
| Play or pause | Space |
| Step back or forward | Left or Right arrow |
| Turn the 3D graph | Drag |
| Move the graph | Shift-drag in 3D, drag in 2D |
| Zoom | Scroll |
| Fit the graph to the window | F |
| Show or hide tags | T |
| Start or stop the slow rotation | R |
| See a note's name and neighbours | Point at it |

**View** switches between 2D and 3D, and splits the graph into regions around
its most linked notes. Click a region's name to see it alone.

**Share** saves an image, a GIF of the growth, or a GIF of one full turn in 3D.

![A flat graph split into eight regions](docs/graph.png)

### Before you share

- Images and GIFs leave out note names unless you turn on **Include note names**.
  They always show the date and the number of notes, links and tags.
- `.vgraph` files and HTML pages contain the title of every note in the graph.
  Don't share one unless you're happy to share those titles.

### How notes are dated and coloured

A note's date is the earliest of the date in its file name (`2024-12-18` or
`20241218`), its `created` property, and the time the file was last modified.

Colours come from the groups in Obsidian's graph settings. If there are none,
the biggest folders get a colour each. Obsidian's excluded files and `path:`,
`file:` and `tag:#` graph filters apply too; the app tells you about any filter
it can't apply.

## Command line

```sh
blood pkg fetch                           # once, to download the libraries
blood build -o vaultgraph

./vaultgraph open ~/notes                 # open the app on a folder
./vaultgraph bake ~/notes notes.vgraph    # save the animation to a file
./vaultgraph view notes.vgraph            # play it in 2D
./vaultgraph view3d notes.vgraph          # play it in 3D
./vaultgraph html notes.vgraph notes.html # make a web page that plays it
```

Run the tests with `blood test`.

To publish a release, set the same version in `package.blood` and `make-app.sh`,
then push a tag such as `v0.1.0`. GitHub Actions builds the app and attaches it.

## Licence

[MIT](LICENSE)
