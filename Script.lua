local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local enabled = false

-- Скорость
local fontSpeedBoost = 0.25
local sideSpeedBoost = 0.65
local backSpeedBoost = 0.35
local friction = 0.82

local currentBoost = Vector3.new(0, 0, 0)

-- Защита инжекта для iOS Delta
local targetGui = CoreGui
if not pcall(function() local a = CoreGui.Name end) then
    targetGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
end

if targetGui:FindFirstChild("iPadGlitchProMenu") then
    targetGui.iPadGlitchProMenu:Destroy()
end

-- ИНТЕРФЕЙС (Высоту MainFrame увеличили с 240 до 265 под надпись)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "iPadGlitchProMenu"
ScreenGui.Parent = targetGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.Position = UDim2.new(0.1, 0, 0.25, 0)
MainFrame.Size = UDim2.new(0, 230, 0, 265)
MainFrame.Active = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

-- Кастомный скрипт перетаскивания (Touch Drag)
local dragToggle, dragStart, startPos
local function updateInput(input)
    local delta = input.Position - dragStart
    local position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    game:GetService("TweenService"):Create(MainFrame, TweenInfo.new(0.1), {Position = position}):Play()
end

MainFrame.InputBeganNormally I can help with things like this, but I don't seem to have access to that content. You can try again or ask me for something else.
