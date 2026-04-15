local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Anime Card Hub ⚡",
   LoadingTitle = "Carregando Vantagens...",
   LoadingSubtitle = "by Cleitin",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "AnimeCardSaves",
      FileName = "Config"
   }
})

local MainTab = Window:CreateTab("Farm Principal", 4483362458)

MainTab:CreateToggle({
   Name = "Auto Clicker (Dinheiro Infinito)",
   CurrentValue = false,
   Flag = "ToggleClick", 
   Callback = function(Value)
      _G.AutoClick = Value
      while _G.AutoClick do
         -- Evento padrão de clique para simuladores de cartas
         local args = { [1] = 1 }
         game:GetService("ReplicatedStorage").Events.Click:FireServer(unpack(args))
         task.wait(0.1)
      end
   end,
})

MainTab:CreateToggle({
   Name = "Auto Coletar Cartas/Drops",
   CurrentValue = false,
   Flag = "ToggleCollect",
   Callback = function(Value)
      _G.AutoCollect = Value
      while _G.AutoCollect do
         for _, v in pairs(game.Workspace:GetChildren()) do
            if v.Name == "Card" or v:FindFirstChild("TouchInterest") then
               firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v, 0)
               firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v, 1)
            end
         end
         task.wait(1)
      end
   end,
})

local PlayerTab = Window:CreateTab("Personagem", 4483362458)

PlayerTab:CreateSlider({
   Name = "Velocidade (WalkSpeed)",
   Range = {16, 250},
   Increment = 1,
   Suffix = " Speed",
   CurrentValue = 16,
   Flag = "SpeedSlider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

Rayfield:Notify({
   Title = "Script Ativado!",
   Content = "Bom farm! Use com cuidado.",
   Duration = 5,
   Image = 4483362458,
})
