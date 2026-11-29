# LIB_CONFIG: plan (29 Nov 2026)

The owner, 29 Nov: "We have LIB_CONFIG yet? Looks like we'll need that, might be overdue." Built small the same
day: get / set / folder. First user: LIB_SCREENS (full screen + window size remembered in every game).

## Settings kept elsewhere today (candidates, NOT moved: his look first)

| Where | What | Kept by |
|---|---|---|
| `AppData/Vibecode3D/data_root.txt` | the Data folder's place | LIB_DATA (on purpose outside the Data folder) |
| `AppData/Vibecode3D/igame3d_xt.txt`, `igame3d_xt_layout.txt`, `igame3d_xt_skins_folder.txt` | iGame3D XT window layout, skins folder | LIB_EDITOR/iGame3D_XT |
| `Documents/My Games/Vibecode3D/play_record.txt`, `<game>/last.state` | play record, last level (records, not settings) | LIB_LOADING_SCREEN |
| `Documents/Data/Games/ComfyGames/ratings.tsv` | star ratings | LIB_COMFY |
| the Data folder (LIB_INPUT profiles) | key bindings per profile | LIB_INPUT |
| game scripts (DeepDive's Dive.Prefs) | one game's own prefs | the game |

Questions for him, when he wants: move the iGame3D XT files here? Should a game's own prefs use
`Config.Set "<game>", ...`? Per-user sections (LIB_USERS) later?
