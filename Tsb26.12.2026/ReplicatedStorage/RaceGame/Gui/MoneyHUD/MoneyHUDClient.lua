-- LocalScript: MoneyHUDClient
-- Path: ReplicatedStorage/RaceGame/Gui/MoneyHUD/MoneyHUDClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local KartShared = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("KartShared");
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 244, 150);
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local HUD = script_Parent:WaitForChild("HUD");
local ScreenScale = HUD:WaitForChild("ScreenScale");
local Amount = HUD:WaitForChild("Amount");
local Pop = Amount:WaitForChild("Pop");
local Text = Amount:WaitForChild("Text");
local Shadow = Amount:WaitForChild("Shadow");
local Icon = HUD:WaitForChild("Icon");
local Pop2 = Icon:WaitForChild("Pop");
local Position = Icon.Position;
RaceHud.follow(HUD);

local function rescale() -- Line: 29
    -- upvalues: ScreenScale (copy), script_Parent (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local v1 = workspace_CurrentCamera.ViewportSize.Y / script_Parent:GetAttribute("ReferenceHeight");
        ScreenScale.Scale = math.min(v1, workspace_CurrentCamera.ViewportSize.X / 1200) * script_Parent:GetAttribute("Scale");
    end;
end;

local u2 = nil;

local function watchCamera() -- Line: 37
    -- upvalues: u2 (ref), rescale (copy), ScreenScale (copy), script_Parent (copy)
    if u2 then
        u2:Disconnect();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
    end;

    u2 = workspace_CurrentCamera;
    local workspace_CurrentCamera2 = workspace.CurrentCamera;

    if workspace_CurrentCamera2 then
        local v3 = workspace_CurrentCamera2.ViewportSize.Y / script_Parent:GetAttribute("ReferenceHeight");
        ScreenScale.Scale = math.min(v3, workspace_CurrentCamera2.ViewportSize.X / 1200) * script_Parent:GetAttribute("Scale");
    end;
end;

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera);
script_Parent:GetAttributeChangedSignal("ReferenceHeight"):Connect(rescale);
script_Parent:GetAttributeChangedSignal("Scale"):Connect(rescale);

if u2 then
    u2:Disconnect();
end;

local workspace_CurrentCamera = workspace.CurrentCamera;
local v4 = workspace_CurrentCamera and workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
u2 = v4;
local workspace_CurrentCamera2 = workspace.CurrentCamera;

if workspace_CurrentCamera2 then
    local v5 = workspace_CurrentCamera2.ViewportSize.Y / script_Parent:GetAttribute("ReferenceHeight");
    ScreenScale.Scale = math.min(v5, workspace_CurrentCamera2.ViewportSize.X / 1200) * script_Parent:GetAttribute("Scale");
end;

local u6 = nil;

local function pop() -- Line: 51
    -- upvalues: u6 (ref), RunService (copy), Pop (copy), Text (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), Pop2 (copy), Icon (copy), Position (copy)
    if u6 then
        u6:Disconnect();
    end;

    local os_clock_ret = os.clock();
    u6 = RunService.RenderStepped:Connect(function() -- Line: 56
        -- upvalues: os_clock_ret (copy), Pop (ref), Text (ref), Color3_fromRGB_ret (ref), Color3_new_ret (ref), Pop2 (ref), Icon (ref), Position (ref), u6 (ref)
        local v7 = (os.clock() - os_clock_ret) / 0.35;
        local math_min_ret = math.min(v7, 1);
        local v8 = math.sin(3.141592653589793 * math_min_ret ^ 0.6) * (1 - math_min_ret * 0.3);
        Pop.Scale = v8 * 0.22 + 1;
        Text.TextColor3 = Color3_fromRGB_ret:Lerp(Color3_new_ret, math_min_ret * math_min_ret);
        Pop2.Scale = v8 * 0.14 + 1;
        Icon.Position = Position - UDim2.fromOffset(0, v8 * 12);

        if math_min_ret >= 1 then
            u6:Disconnect();
            u6 = nil;
        end;
    end);
end;

local u9 = LocalPlayer:GetAttribute("Gingerbread") or 0;

local function show() -- Line: 71
    -- upvalues: LocalPlayer (copy), Text (copy), Shadow (copy), u9 (ref), u6 (ref), RunService (copy), Pop (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), Pop2 (copy), Icon (copy), Position (copy)
    local v10 = LocalPlayer:GetAttribute("Gingerbread") or 0;
    Text.Text = tostring(v10);
    Shadow.Text = Text.Text;

    if u9 < v10 then
        if u6 then
            u6:Disconnect();
        end;

        local os_clock_ret = os.clock();
        u6 = RunService.RenderStepped:Connect(function() -- Line: 56
            -- upvalues: os_clock_ret (copy), Pop (ref), Text (ref), Color3_fromRGB_ret (ref), Color3_new_ret (ref), Pop2 (ref), Icon (ref), Position (ref), u6 (ref)
            local v11 = (os.clock() - os_clock_ret) / 0.35;
            local math_min_ret = math.min(v11, 1);
            local v12 = math.sin(3.141592653589793 * math_min_ret ^ 0.6) * (1 - math_min_ret * 0.3);
            Pop.Scale = v12 * 0.22 + 1;
            Text.TextColor3 = Color3_fromRGB_ret:Lerp(Color3_new_ret, math_min_ret * math_min_ret);
            Pop2.Scale = v12 * 0.14 + 1;
            Icon.Position = Position - UDim2.fromOffset(0, v12 * 12);

            if math_min_ret >= 1 then
                u6:Disconnect();
                u6 = nil;
            end;
        end);
    end;

    u9 = v10;
end;

LocalPlayer:GetAttributeChangedSignal("Gingerbread"):Connect(show);
local v13 = LocalPlayer:GetAttribute("Gingerbread") or 0;
Text.Text = tostring(v13);
Shadow.Text = Text.Text;

if u9 < v13 then
    if u6 then
        u6:Disconnect();
    end;

    local os_clock_ret = os.clock();
    u6 = RunService.RenderStepped:Connect(function() -- Line: 56
        -- upvalues: os_clock_ret (copy), Pop (copy), Text (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), Pop2 (copy), Icon (copy), Position (copy), u6 (ref)
        local v14 = (os.clock() - os_clock_ret) / 0.35;
        local math_min_ret = math.min(v14, 1);
        local v15 = math.sin(3.141592653589793 * math_min_ret ^ 0.6) * (1 - math_min_ret * 0.3);
        Pop.Scale = v15 * 0.22 + 1;
        Text.TextColor3 = Color3_fromRGB_ret:Lerp(Color3_new_ret, math_min_ret * math_min_ret);
        Pop2.Scale = v15 * 0.14 + 1;
        Icon.Position = Position - UDim2.fromOffset(0, v15 * 12);

        if math_min_ret >= 1 then
            u6:Disconnect();
            u6 = nil;
        end;
    end);
end;

u9 = v13;