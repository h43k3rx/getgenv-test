local team = getgenv().Team
if not team or (team ~= "Pirates" and team ~= "Marines" and team ~= "Marine") then return end
if team == "Marine" then team = "Marines" end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local Remotes = ReplicatedStorage:WaitForChild("Remotes", 15)
local CommF = Remotes and Remotes:WaitForChild("CommF_", 15)

if CommF then
    while not LocalPlayer.Team or LocalPlayer.Team.Name ~= team do
        pcall(function()
            CommF:InvokeServer("SetTeam", team)
        end)
        task.wait(0.5)
    end
end
