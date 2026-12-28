# Cheat sheet — nvim + tmux

Open this anytime with `<leader>?`  (leader = Space)

## Finding help yourself
| Where        | Key                 | Shows                                        |
|--------------|---------------------|----------------------------------------------|
| nvim         | `<leader>fk`        | Search EVERY keymap by name (fuzzy)          |
| nvim         | `<leader>` + wait   | which-key popup of leader keys               |
| file picker  | `F1`                | All picker keys                              |
| file tree    | `g?`                | All tree keys                                |
| tmux         | `prefix ?`          | All tmux keys (`/` to search, `q` to quit)   |

## Moving around
| Key                  | Does                                              |
|----------------------|---------------------------------------------------|
| `Ctrl-h/j/k/l`       | Move between nvim splits AND tmux panes           |
| `<leader>j` + 2 chars | Flash jump anywhere on screen                    |
| `<leader>J`          | Select a whole code block                         |
| `gt` / `gT`          | Next / previous tab                               |
| `Ctrl-\`, `Alt-v` or `Ctrl-\|` | Split side by side               |
| `Ctrl-s`, `Alt-s` or `Ctrl-_` | Split above/below (stacked)         |
| `<leader>q`          | Close the current split                           |
| `Alt-h/j/k/l`        | Move the split divider (nvim splits + tmux panes) |
| (mouse)              | Drag any divider                                  |
| `<leader>gv`         | Open the file path under the cursor in a side split |

## Files
| Key                  | Does                                              |
|----------------------|---------------------------------------------------|
| `Ctrl-^` (Ctrl-6)    | Flip between this file and the last one           |
| `Space Space`        | Switch open file (recent first; `Enter` = previous file) |
| `<leader>ff`         | Find files      (`<leader>fg` grep, `fb` buffers, `fr` recent) |
| `<leader>fw`         | Grep the word under the cursor across the project |
| `<leader>/`          | Search lines in the current file                  |
| `<leader>fd`         | List errors/warnings in this file                 |
| `<leader>fh`         | Search nvim's help                                |
| `<leader>e`          | Toggle file tree (`<leader>E` reveal current file)|
| In picker / tree: `Ctrl-\` or `Alt-v` | Open in side-by-side split     |
| In picker / tree: `Ctrl-s` or `Alt-s` | Open in split below (stacked)  |
| In picker / tree: `Ctrl-t`| Open in new tab                              |
| In picker: `Tab`     | Mark several files, then open them all            |

## Sessions
Quit normally → files saved. Run plain `nvim` in the same folder → restored.
| `<leader>sr` restore | `<leader>sl` pick a session | `<leader>sd` don't save this time |

## Git (in a git repo)
| `]h` / `[h` next/prev change | `<leader>gp` preview | `<leader>gr` undo change |
| `<leader>gs` stage | `<leader>gb` blame line | `<leader>gB` inline blame | `<leader>gd` diff |

## Code (LSP)
| `gd` definition | `K` docs | `<leader>rn` rename | `<leader>ca` code action |
| `<leader>k` error under cursor | `]d` / `[d` next/prev error | `grr` references |

## Editing
| `<leader>w` save | `<leader>q` close split |
| `Ctrl-n` multicursor next match (`<leader>ma` all) | `<leader>ms` skip match | `<leader>mx` remove cursor | `Esc` clear cursors |
| `Ctrl-Up` / `Ctrl-Down` add cursor above/below | `Ctrl-click` add cursor | `Ctrl-q` block select (Ctrl-v is paste) |
| `<leader>y` / `<leader>p` Windows clipboard | `J`/`K` in visual: move lines |

## tmux (prefix = Ctrl-b)
| Key                  | Does                                              |
|----------------------|---------------------------------------------------|
| `prefix f`           | Fuzzy-pick a ~/dev project → its own session      |
| `prefix t`           | Floating scratch terminal                         |
| `prefix s`           | Switch session                                    |
| `prefix \|` / `prefix v` | Split right / split below                     |
| `prefix H/J/K/L`     | Resize pane (hold to repeat)                      |
| `prefix z`           | Zoom pane full-screen (again to unzoom)           |
| `Alt-1..9`           | Jump to window                                    |
| `prefix [`           | Scroll/copy mode: `v` select, `y` copy, `q` quit  |
| `prefix r`           | Reload ~/.tmux.conf                               |
| `prefix Ctrl-l`      | Clear the shell screen                            |

## Shell (zsh)
| Key / alias          | Does                                              |
|----------------------|---------------------------------------------------|
| `Ctrl-R`             | Fuzzy search command history                      |
| `→` / `End`          | Accept the grey suggestion                        |
| `Tab`                | Fuzzy completion menu (previews folders for cd)   |
| `Ctrl-T`             | Insert a file path                                |
| `Alt-C`              | cd into a folder                                  |
| `Ctrl-X Ctrl-E`      | Edit the current command in nvim (`:wq` runs it)  |
| `copypath`           | Copy this folder's path to the clipboard          |
| `v` / `dev`          | nvim / cd ~/dev                                   |
| `ls` `ll` `la` `lt`  | Icons list / details+git / +hidden / tree         |
| `cat file`           | Syntax-highlighted (bat). `\cat` = plain cat      |
| `gst` `gco` `gd` ... | oh-my-zsh git shortcuts (`alias \| grep git` lists them) |
