-- [[ SIGMA PROJECT V1 ]] --

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local SIGMA = {}
local TargetRemote = "AntiCheatEvent"

-- // 1. DRAG SYSTEM LOGIC // --
local function MakeDraggable(gui)
    local dragging, dragInput, dragStart, startPos
    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = gui.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    gui.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- // 2. UI SETUP // --
SIGMA["Base"] = Instance.new("ScreenGui", CoreGui)
SIGMA["Main"] = Instance.new("Frame", SIGMA["Base"])
SIGMA["Main"].Size = UDim2.new(0, 600, 0, 380)
SIGMA["Main"].Position = UDim2.new(0.5, -300, 0.5, -190)
SIGMA["Main"].BackgroundColor3 = Color3.fromRGB(25, 25, 25)
SIGMA["Main"].BorderSizePixel = 0
Instance.new("UICorner", SIGMA["Main"])

-- Aktifkan Fitur Drag
MakeDraggable(SIGMA["Main"])

-- Header Ungu
local Header = Instance.new("Frame", SIGMA["Main"])
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(100, 0, 160)
Instance.new("UICorner", Header)

local Title = Instance.new("TextLabel", Header)
Title.Text = "Sigma Project - Server Side"
Title.Size = UDim2.new(1, 0, 1, 0)
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 22
Title.Font = "GothamBold"
Title.BackgroundTransparency = 1

-- Editor Box (Gray) - TEXT SIZE 20
local Editor = Instance.new("TextBox", SIGMA["Main"])
Editor.Size = UDim2.new(1, -30, 0, 220)
Editor.Position = UDim2.new(0, 15, 0, 65)
Editor.BackgroundColor3 = Color3.fromRGB(160, 160, 160)
Editor.Text = "----Enter your Require-----"
Editor.TextColor3 = Color3.new(0, 0, 0)
Editor.TextSize = 20 -- Ukuran Teks Sesuai Permintaan
Editor.Font = "Code"
Editor.MultiLine = true
Editor.TextXAlignment = "Left"
Editor.TextYAlignment = "Top"
Editor.ClearTextOnFocus = false
Instance.new("UICorner", Editor)

-- // 3. BUTTONS // --
local function CreateButton(name, x, color, fn)
    local b = Instance.new("TextButton", SIGMA["Main"])
    b.Text = name
    b.Size = UDim2.new(0, 150, 0, 55)
    b.Position = UDim2.new(0, x, 1, -75)
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 20
    b.Font = "GothamBold"
    Instance.new("UICorner", b)
    b.MouseButton1Down:Connect(fn)
    return b
end

CreateButton("Execute", 15, Color3.fromRGB(100, 0, 160), function()
    local remote = game:FindFirstChild(TargetRemote, true)
    if remote then 
        remote:FireServer(Editor.Text) 
    else
        LocalPlayer:Kick("Not Backdoored Game Bro! Error Code 67")
    end
end)

CreateButton("Clear", 180, Color3.fromRGB(50, 50, 50), function()
    Editor.Text = ""
end)

-- Tombol Floating Toggle (Biar bisa dibuka tutup)
local Toggle = Instance.new("ImageButton", SIGMA["Base"])
Toggle.Size = UDim2.new(0, 50, 0, 50)
Toggle.Position = UDim2.new(0, 10, 0, 10)
Toggle.BackgroundColor3 = Color3.fromRGB(100, 0, 160)
Toggle.Image = "rbxassetid://15622283033"
Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 2)
Toggle.MouseButton1Down:Connect(function()
    SIGMA["Main"].Visible = not SIGMA["Main"].Visible
end)
