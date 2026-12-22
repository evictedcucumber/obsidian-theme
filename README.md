# Custom Dracula

My personal, dark-only [Obsidian](https://obsidian.md) theme: a modified fork of [AnuPpuccin](https://github.com/AnubisNekhet/AnuPpuccin) by Anubis, fixed to the [Dracula](https://draculatheme.com) palette. It needs Obsidian 1.15 or later and has no Style Settings options.

Text and interface use Inter and code uses OpenMono, if installed. Obsidian's interface and code font settings override them; its text font setting doesn't apply in notes.

## Build

```bash
nix develop -c just build
```

This compiles `src/base.scss` to `theme.css`, which is committed. With [direnv](https://direnv.net), run `direnv allow` once to load the dev shell automatically, then use `just build`. Without Nix, install [Dart Sass](https://sass-lang.com/dart-sass) and [just](https://just.systems) and run `just build`.

Run `just --list` in the dev shell to see every recipe.

`nix build` puts `theme.css` and `manifest.json` in `./result`.

## Install

```bash
nix develop -c just install "/path/to/vault"
```

This builds the theme and copies it to `.obsidian/themes/Custom Dracula/` in the vault. Then select **Custom Dracula** under Settings → Appearance.

To skip the path, put `export VAULT := "/path/to/vault"` in an untracked `local.just`.

## Usage

### Checkboxes and speech bubbles

| Syntax  | Meaning     | Syntax  | Meaning     | Syntax          | Meaning        |
| ------- | ----------- | ------- | ----------- | --------------- | -------------- |
| `- [ ]` | Unchecked   | `- [n]` | Note        | `- ["]`         | Quote          |
| `- [x]` | Checked     | `- [l]` | Location    | `- [u]`         | Up             |
| `- [>]` | Rescheduled | `- [i]` | Information | `- [d]`         | Down           |
| `- [<]` | Scheduled   | `- [I]` | Idea        | `- [w]`         | Win            |
| `- [!]` | Important   | `- [S]` | Amount      | `- [k]`         | Key            |
| `- [-]` | Cancelled   | `- [p]` | Pro         | `- [f]`         | Fire           |
| `- [/]` | In progress | `- [c]` | Con         | `- [0]`–`- [9]` | Speech bubbles |
| `- [?]` | Question    | `- [b]` | Bookmark    |                 |                |
| `- [*]` | Star        |         |             |                 |                |

### Note classes

Add these to a note's `cssclasses` property.

| Class                                | Effect                               |
| ------------------------------------ | ------------------------------------ |
| `hide-metadata`                      | Hides the Properties block           |
| `col-alt`, `checkered`, `table-full` | Extra table styles                   |
| `table-disable`                      | Turns off table styling for the note |

## License

[GPL-3.0](LICENSE), like [upstream](https://github.com/AnubisNekhet/AnuPpuccin). AnuPpuccin is © Anubis, who asks that redistributions keep this link: [buymeacoffee.com/anubisnekhet](https://www.buymeacoffee.com/anubisnekhet). See the [upstream README](https://github.com/AnubisNekhet/AnuPpuccin#readme) for its other credits.
