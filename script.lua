print("V21 CLEAN Loaded")

local plr = game.Players.LocalPlayer
local RunService = game:GetService("RunService")

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = plr:WaitForChild("PlayerGui")

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,400,0,300)
main.Position = UDim2.new(0.5,-200,0.5,-150)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)

local text = Instance.new("TextLabel", main)
text.Size = UDim2.new(1,0,1,0)
text.BackgroundTransparency = 1
text.TextColor3 = Color3.new(1,1,1)
text.TextXAlignment = Enum.TextXAlignment.Left
text.TextYAlignment = Enum.TextYAlignment.Top

-- AUTO TAG
local function autoTag()
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("Part") then
            local n = string.lower(v.Name)
            if n:find("food") or n:find("fuel") or n:find("bolt") then
                if not v:FindFirstChild("ResourceTag") then
                    Instance.new("BoolValue", v).Name = "ResourceTag"
                end
            end
        end
    end
end

-- LOOP
RunService.RenderStepped:Connect(function()
    local char = plr.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end

    autoTag()

    local txt=""
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("Part") and v:FindFirstChild("ResourceTag") then
            local dist = math.floor((v.Position - char.HumanoidRootPart.Position).Magnitude)
            txt = txt..v.Name.." ["..dist.."]\n"
        end
    end

    text.Text = txt
end)
