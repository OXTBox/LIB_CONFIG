script "LIB_CONFIG"
######################################################################################
## LIBRARY: lib_config  (LIB_CONFIG, 29 Nov 2026)
## The user's settings, kept between runs: one small text file a section, "key<tab>value" lines
## (UTF-8, the house shape: iGame3D XT's layout file), in one folder for every game and app:
##   Documents/My Games/Vibecode3D/Config/<section>.txt
## (the owner, 18 Nov: settings go in the standard Documents/My Games; the release pass settles outer
## folders later, so the folder is decided in Config.Folder() alone).
##
##   Config.Get(pSection, pKey, pDefault)   the value, else pDefault
##   Config.Set pSection, pKey, pValue      saved at once; an empty value removes the key
##   Config.Clear pSection                  the whole section gone: its file deleted
##   Config.Keys(pSection)                  the keys of a section, one a line
##   Config.Folder()                        where the files are
##   Config.UseFolder pPath                 this session only (tests); empty = the normal folder
##   Config.File(pSection)                  the file of a section
##   Config.GamesFolder()                   the user's own things for a game, and the games saved as another:
##                                          Documents/Vibecode3D/Data/Games/<Game>/. What can go to another computer is
##                                          there; what the program keeps by itself (settings, logs, a game's state) is in
##                                          Documents/My Games/Vibecode3D (the owner, 19 Dec 2026)
##   Config.SavedGames()                    the saved games, a line each: name <tab> the game it is made from
##   Config.BaseGame(pName)                 the game a saved one is made from; empty: not a saved game
######################################################################################

local sFolder      -- Config.UseFolder (tests), else empty
local sCache       -- [section][key] = value, read once a section
local sRead        -- [section] = true once read

function Config.Folder
   local tDocs
   if sFolder is not empty then return sFolder
   put specialFolderPath("documents") into tDocs
   if tDocs is empty then put $HOME into tDocs
   return tDocs & "/My Games/Vibecode3D/Config"
end Config.Folder

-- beside the settings' folder, or under it, when a test set that one
function Config.GamesFolder
   local tPath
   if sFolder is empty then
      put specialFolderPath("documents") into tPath
      if tPath is empty then put $HOME into tPath
      return tPath & "/Vibecode3D/Data/Games"
   end if
   put sFolder into tPath
   if tPath ends with "/Config" then return char 1 to -8 of tPath & "/Games"
   return tPath & "/Games"
end Config.GamesFolder

-- a saved game is a folder with a game.txt: "base<tab>BatDuel"
function Config.BaseGame pName
   local tFile, tLine
   if pName is empty or pName contains "/" or pName contains "\" or pName contains ".." then return empty
   put Config.GamesFolder() & "/" & pName & "/game.txt" into tFile
   if there is not a file tFile then return empty
   set the itemDelimiter to tab
   repeat for each line tLine in textDecode(url ("binfile:" & tFile), "UTF-8")
      if item 1 of tLine is "base" then return word 1 to -1 of item 2 of tLine
   end repeat
   return empty
end Config.BaseGame

function Config.SavedGames
   local tNames, tName, tBase, tOut
   if there is not a folder Config.GamesFolder() then return empty
   put folders(Config.GamesFolder()) into tNames
   sort lines of tNames
   repeat for each line tName in tNames
      if tName begins with "." then next repeat
      put Config.BaseGame(tName) into tBase
      if tBase is not empty then put tName & tab & tBase & return after tOut
   end repeat
   return char 1 to -2 of tOut
end Config.SavedGames

command Config.UseFolder pPath
   put pPath into sFolder
   put empty into sCache
   put empty into sRead
end Config.UseFolder

-- a section's name as a file name: letters, digits, - and _ kept, anything else becomes _
function Config.File pSection
   local tName, tChar
   repeat for each char tChar in pSection
      if tChar is among the chars of "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_" then
         put tChar after tName
      else
         put "_" after tName
      end if
   end repeat
   if tName is empty then put "general" into tName
   return Config.Folder() & "/" & tName & ".txt"
end Config.File

function Config.Get pSection, pKey, pDefault
   Config.Read pSection
   if pKey is among the keys of sCache[pSection] then return sCache[pSection][pKey]
   return pDefault
end Config.Get

command Config.Set pSection, pKey, pValue
   if pKey is empty then exit Config.Set
   Config.Read pSection
   replace tab with space in pValue
   replace return with space in pValue
   if pValue is empty then
      delete variable sCache[pSection][pKey]
   else
      put pValue into sCache[pSection][pKey]
   end if
   Config.Write pSection
end Config.Set

-- every value of a section forgotten, its file deleted
command Config.Clear pSection
   local tFile
   put Config.File(pSection) into tFile
   delete variable sCache[pSection]
   put true into sRead[pSection]
   if there is a file tFile then delete file tFile
end Config.Clear

function Config.Keys pSection
   local tKeys
   Config.Read pSection
   put the keys of sCache[pSection] into tKeys
   sort lines of tKeys
   return tKeys
end Config.Keys

command Config.Read pSection
   local tFile, tText, tLine
   if sRead[pSection] is true then exit Config.Read
   put true into sRead[pSection]
   put Config.File(pSection) into tFile
   if there is not a file tFile then exit Config.Read
   put textDecode(url ("binfile:" & tFile), "UTF-8") into tText
   set the itemDelimiter to tab
   repeat for each line tLine in tText
      if item 1 of tLine is empty or char 1 of tLine is "#" then next repeat
      put item 2 to -1 of tLine into sCache[pSection][item 1 of tLine]
   end repeat
end Config.Read

command Config.Write pSection
   local tFile, tText, tKey, tKeys
   Config.MakeFolder Config.Folder()
   put Config.File(pSection) into tFile
   put the keys of sCache[pSection] into tKeys
   sort lines of tKeys
   repeat for each line tKey in tKeys
      put tKey & tab & sCache[pSection][tKey] & return after tText
   end repeat
   put textEncode(tText, "UTF-8") into url ("binfile:" & tFile)
end Config.Write

-- the folder and every folder above it that is missing
command Config.MakeFolder pPath
   local tSoFar, tPart
   if there is a folder pPath then exit Config.MakeFolder
   set the itemDelimiter to "/"
   repeat for each item tPart in pPath
      if tSoFar is empty and tPart is empty then
         put "/" into tSoFar
         next repeat
      end if
      if tSoFar is empty or char -1 of tSoFar is "/" then
         put tPart after tSoFar
      else
         put "/" & tPart after tSoFar
      end if
      if tSoFar is not empty and there is not a folder tSoFar then create folder tSoFar
   end repeat
end Config.MakeFolder
