local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Rayfield Example Window",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Rayfield Interface Suite",
   LoadingSubtitle = "by Sirius",
   ShowText = "Rayfield", -- for mobile users to unhide Rayfield, change if you'd like
   Theme = "Default", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false, -- Prevents Rayfield from emitting warnings when the script has a version mismatch with the interface.

   -- ScriptID = "sid_xxxxxxxxxxxx", -- Your Script ID from developer.sirius.menu — enables analytics, managed keys, and script hosting

   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "Big Hub"
   },

   Discord = {
      Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "noinvitelink", -- The Discord invite code, do not include Discord.gg/. E.g. Discord.gg/ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the Discord every time they load it up
   },

   KeySystem = false, -- Set this to true to use our key system
   KeySettings = {
      Title = "Key System By qvrezik",
      Subtitle = "",
      Note = "[EN] you can get key in telegram bot - @qvrauth_bot \n [RU] Ты можешь получить ключ в телеграм боте - @qvrauth_bot", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique, as other scripts using Rayfield may overwrite your key file
      SaveKey = false, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"hello"}
   }
})

local Tab = Window:CreateTab("Main", 4483362458) -- Title, Image
local Section = Tab:CreateSection("Section")
local Player = game.Players.LocalPlayer.Character

local Button = Tab:CreateButton({
   Name = "Delete Left Arm",
   Callback = function()
      local Player = game.Players.LocalPlayer.Character
      Player["Left Arm"]:Destroy()
   end,
})

local Button1 = Tab:CreateButton({
   Name = "Delete Right Arm",
   Callback = function()
      local Player = game.Players.LocalPlayer.Character
      Player["Right Arm"]:Destroy()
   end,
})

local Button2 = Tab:CreateButton({
   Name = "Delete Left Leg",
   Callback = function()
      local Player = game.Players.LocalPlayer.Character
      Player["Left Leg"]:Destroy()
   end,
})

local Button3 = Tab:CreateButton({
   Name = "Delete Right Leg",
   Callback = function()
      local Player = game.Players.LocalPlayer.Character
      Player["Right Leg"]:Destroy()
   end,
})

local Button4 = Tab:CreateButton({
   Name = "Close UI",
   Callback = function()
      Rayfield:Destroy()
   end,
})

local Button5 = Tab:CreateButton({
   Name = "Telegram",
   Callback = function()
      setclipboard("https://t.me/qvrezikk")
   end,
})
