if not game:IsLoaded() then game.Loaded:Wait() end

local _A=game:GetService("Players")
local _B=game:GetService("UserInputService")
local _C=_A.LocalPlayer
local _D=_C:WaitForChild("PlayerGui")

local _E=14
local _F=2
local _G={}
local _H=nil

local function _I()
    local _J={}
    for _,o in ipairs(workspace:GetDescendants()) do
        if o:IsA("BasePart") and o.Name=="starterblockforplayers" then table.insert(_J,o) end
    end
    table.clear(_G)
    for i=1,math.min(_E,#_J) do _G[i]=_J[i] end
end

task.spawn(function()
    while true do
        pcall(_I)
        task.wait(_F)
    end
end)

local function _K(i)
    local c=_C.Character
    if not c then return end
    local h=c:FindFirstChild("HumanoidRootPart")
    if not h then return end
    local b=_G[i]
    if not b or not b.Parent then return end
    _H=h.CFrame
    h.CFrame=b.CFrame+Vector3.new(0,3,0)
end

local function _L()
    local c=_C.Character
    if not c or not _H then return end
    local h=c:FindFirstChild("HumanoidRootPart")
    if not h then return end
    h.CFrame=_H
    _H=nil
end

local function _M()
    local c=_C.Character
    if not c then return end
    local h=c:FindFirstChild("HumanoidRootPart")
    if not h then return end
    local p={
        Vector3.new(458,120,107),
        Vector3.new(477,134,204),
        Vector3.new(401,99,588)
    }
    for _,v in ipairs(p) do
        if not c.Parent then return end
        h.CFrame=CFrame.new(v)
        task.wait(1)
    end
end

local function _N()
    if _D:FindFirstChild("TeleportGUI") then _D.TeleportGUI:Destroy() end
    local _O=math.ceil((_E+2)/2)
    local _P=30+_O*40
    local _Q=Instance.new("ScreenGui")
    _Q.Name="TeleportGUI"
    _Q.ResetOnSpawn=false
    _Q.Parent=_D

    local _R=Instance.new("Frame")
    _R.Size=UDim2.new(0,440,0,_P)
    _R.Position=UDim2.new(0.05,0,0.2,0)
    _R.BackgroundColor3=Color3.new(0,0,0)
    _R.BorderColor3=Color3.new(1,1,1)
    _R.BorderSizePixel=2
    _R.Parent=_Q

    local _S=Instance.new("TextLabel")
    _S.Size=UDim2.new(1,0,0,30)
    _S.BackgroundColor3=Color3.new(0,0,0)
    _S.BorderColor3=Color3.new(1,1,1)
    _S.BorderSizePixel=2
    _S.Text="TELEPORT HUB"
    _S.TextColor3=Color3.new(1,1,1)
    _S.TextScaled=true
    _S.Parent=_R

    local _T=Instance.new("Frame")
    _T.Position=UDim2.new(0,0,0,30)
    _T.Size=UDim2.new(1,0,1,-30)
    _T.BackgroundTransparency=1
    _T.Parent=_R

    local _U=Instance.new("UIGridLayout")
    _U.CellSize=UDim2.new(0,220,0,35)
    _U.CellPadding=UDim2.new(0,0,0,5)
    _U.HorizontalAlignment=Enum.HorizontalAlignment.Right
    _U.Parent=_T

    local function _V(txt,cb)
        local b=Instance.new("TextButton")
        b.Text=txt
        b.BackgroundColor3=Color3.new(0,0,0)
        b.BorderColor3=Color3.new(1,1,1)
        b.BorderSizePixel=2
        b.TextColor3=Color3.new(1,1,1)
        b.Parent=_T
        b.MouseButton1Click:Connect(cb)
    end

    for i=1,_E do
        _V("S"..i,function() _K(i) end)
    end

    _V("Auto Obby",_M)
    _V("Volver",_L)

    local _W,_X,_Y
    _R.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
            _W=true
            _X=i.Position
            _Y=_R.Position
        end
    end)

    _B.InputChanged:Connect(function(i)
        if _W and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then
            local d=i.Position-_X
            _R.Position=UDim2.new(_Y.X.Scale,_Y.X.Offset+d.X,_Y.Y.Scale,_Y.Y.Offset+d.Y)
        end
    end)

    _B.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
            _W=false
        end
    end)
end

_N()
