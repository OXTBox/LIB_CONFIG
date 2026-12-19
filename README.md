# LIB_CONFIG

Sunday, November 29, 2026. The user's settings, kept between runs, in one place for every game and app:
`Documents/My Games/Vibecode3D/Config/<section>.txt`, one `key<tab>value` line a setting.

## Use

    start using stack "<path>/LIB_CONFIG/livecode/lib_config.livecodescript"
    put Config.Get("screens", "scale", 1) into tScale       -- the saved value, else 1
    Config.Set "screens", "scale", 1.15                      -- saved at once; empty removes it

| Handler | Does |
|---|---|
| `Config.Get(section, key, default)` | the saved value, else the default |
| `Config.Set section, key, value` | saves at once (tabs and returns become spaces); empty removes the key |
| `Config.Clear section` | the whole section forgotten, its file deleted |
| `Config.Keys(section)` | the keys, one a line |
| `Config.Folder()` / `Config.File(section)` | where the files are |
| `Config.GamesFolder()` | the user's own drawings for a game, and the games saved as another (`Documents/Vibecode3D/Data/Games/<Game>/`) |
| `Config.SavedGames()` / `Config.BaseGame(name)` | the saved games; the game one is made from |
| `Config.UseFolder path` | this session only (tests); empty = the normal folder |

First user: the Game Player's **... > Options** (LIB_SCREENS): full screen and window size, remembered for
every game. Files are plain text: a user may read or delete them; a deleted file means the defaults.

The folder is decided in `Config.Folder()` alone (the owner, 18 Nov: Documents/My Games for now; the release
pass settles outer folders). Other places that keep settings today are listed in `PLAN.md`, not moved yet.

Test: `python3 -I ~/projects/OXT-BEYOND/tests/oxt_headless.py --engine both tests/t86_config.txt`

License: GPL-3.0 (see LICENSE).
