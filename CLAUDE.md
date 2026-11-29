# LIB_CONFIG: notes for AI models

- One library, `livecode/lib_config.livecodescript` (stack LIB_CONFIG). Keep it small: get, set, folder.
- Tests point at their own folder with `Config.UseFolder` before anything reads or writes; never write the
  user's real Config folder from a test.
- Hosts find it upward from their files (the Game Player's Player.FindLib); everything must work when it is
  missing (the installed copies on V: until they are refreshed).
- Do not move other projects' settings here without the owner's word (PLAN.md lists them).
