-- ModuleScript: Emit
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Special/ScreenFlipbook/Emit

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local CoreGui = game:GetService("CoreGui");
local Shared = require(script.Parent.Parent.Parent:WaitForChild("Shared"));
local TimeUtils = Shared.TimeUtils;
local MathUtils = Shared.MathUtils;
local u1 = {};
local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
local UDim2_fromScale_ret2 = UDim2.fromScale(0.5, 0.5);
local Vector2_new_ret = Vector2.new(0.5, 0.5);
local u2 = {
    Destroy = function() -- Line: 46, Name: Destroy
    end,

    IsAlive = function() -- Line: 46, Name: IsAlive
        return false;
    end
};
local u3 = nil;

local function GetHostParent() -- Line: 50
    -- upvalues: RunService (copy), CoreGui (copy), Players (copy)
    if not RunService:IsRunning() then
        return CoreGui;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        return LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5);
    end;

    return nil;
end;

local function GetHost() -- Line: 57
    -- upvalues: u3 (ref), RunService (copy), CoreGui (copy), Players (copy)
    if u3 and u3.Parent ~= nil then
        return u3;
    end;

    local v4;

    if RunService:IsRunning() then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            v4 = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5);
        else
            v4 = nil;
        end;
    else
        v4 = CoreGui;
    end;

    if not v4 then
        return nil;
    end;

    local VermillionScreenFlipbook = v4:FindFirstChild("VermillionScreenFlipbook");

    if VermillionScreenFlipbook and VermillionScreenFlipbook:IsA("ScreenGui") then
        u3 = VermillionScreenFlipbook;

        return VermillionScreenFlipbook;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "VermillionScreenFlipbook";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = v4;
    u3 = ScreenGui;

    return ScreenGui;
end;

local function IsFrameArray(p5) -- Line: 76
    local v6;

    if type(p5) == "table" then
        v6 = type(p5[1]) == "string";
    else
        v6 = false;
    end;

    return v6;
end;

function u1.ResolveFrames(p7: table) -- Line: 80
    if p7.Frames and #p7.Frames > 0 then
        return p7.Frames;
    end;

    return nil;
end;

function u1.ResolveConfig(p8: any, p9: table?) -- Line: 85
    local v10;

    if type(p8) == "table" then
        v10 = type(p8[1]) == "string";
    else
        v10 = false;
    end;

    if not v10 then
        return p8 or {};
    end;

    local v11 = not p9 and {} or table.clone(p9);
    v11.Frames = p8;

    return v11;
end;

function u1.ResolveDuration(p12: table, p13: number) -- Line: 94
    if p12.Duration and p12.Duration > 0 then
        return p12.Duration;
    end;

    return (p12.Mode or "OneShot") ~= "OneShot" and 1 or p13 / ((not p12.Framerate or p12.Framerate <= 0) and 12 or p12.Framerate);
end;

function u1.FrameIndex(p14: string, p15: number, p16: number, p17: number, p18: number) -- Line: 104
    -- upvalues: MathUtils (copy)
    local v19;

    if p18 > 0 then
        v19 = p18 <= p16;
    else
        v19 = false;
    end;

    if p17 <= 1 then
        return 1, v19;
    end;

    local math_floor_ret = math.floor(p16 * p15);

    if p14 == "Loop" then
        return MathUtils.Wrap(math_floor_ret, 0, p17) + 1, v19;
    end;

    if p14 == "PingPong" then
        return MathUtils.PingPong(math_floor_ret, p17 - 1) + 1, v19;
    end;

    return math.min(math_floor_ret, p17 - 1) + 1, v19;
end;

function u1.Build(p20: table) -- Line: 116
    -- upvalues: u1 (copy), GetHost (copy), Vector2_new_ret (copy), UDim2_fromScale_ret2 (copy), UDim2_fromScale_ret (copy)
    local v21 = u1.ResolveFrames(p20);

    if not v21 then
        return nil;
    end;

    local v22 = GetHost();

    if not v22 then
        return nil;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Flipbook";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = p20.AnchorPoint or Vector2_new_ret;
    ImageLabel.Position = p20.Position or UDim2_fromScale_ret2;
    ImageLabel.Size = p20.Size or UDim2_fromScale_ret;
    ImageLabel.ZIndex = p20.ZIndex or 1;
    ImageLabel.ImageColor3 = p20.ImageColor or Color3.fromRGB(255, 255, 255);
    ImageLabel.Image = v21[1];
    ImageLabel.ImageTransparency = (p20.FadeIn or 0) > 0 and 1 or (p20.ImageTransparency or 0);
    ImageLabel.Parent = v22;
    local u23 = false;

    return {
        Image = ImageLabel,
        Frames = v21,

        Destroy = function() -- Line: 135, Name: Destroy
            -- upvalues: u23 (ref), ImageLabel (copy)
            if u23 then
                return;
            end;

            u23 = true;
            ImageLabel:Destroy();
        end
    };
end;

function u1.Play(p24: table, p25: table, u26: number, u27: function) -- Line: 144
    -- upvalues: TimeUtils (copy), u1 (copy), MathUtils (copy)
    local Image = p24.Image;
    local Frames = p24.Frames;
    local u28 = #Frames;
    local u29 = (not p25.Framerate or p25.Framerate <= 0) and 12 or p25.Framerate;
    local u30 = p25.Mode or "OneShot";
    local u31 = p25.ImageTransparency or 0;
    local u32 = p25.FadeIn or 0;
    local u33 = p25.FadeOut or 0;
    local u34 = 0;

    return TimeUtils.ScheduleHot(function(p35: number, p36: number) -- Line: 155
        -- upvalues: Image (copy), u27 (copy), u1 (ref), u30 (copy), u29 (copy), u28 (copy), u26 (copy), u34 (ref), Frames (copy), u32 (copy), u31 (copy), MathUtils (ref), u33 (copy)
        if Image.Parent == nil then
            u27();

            return false;
        end;

        local v37, v38 = u1.FrameIndex(u30, u29, p36, u28, u26);

        if v37 ~= u34 then
            Image.Image = Frames[v37];
            u34 = v37;
        end;

        if u32 > 0 and p36 < u32 then
            Image.ImageTransparency = u31 + (1 - u31) * (1 - MathUtils.Clamp01(p36 / u32));
        elseif u26 > 0 and (u33 > 0 and u26 - u33 < p36) then
            Image.ImageTransparency = u31 + (1 - u31) * MathUtils.Clamp01((p36 - (u26 - u33)) / u33);
        else
            Image.ImageTransparency = u31;
        end;

        if not v38 then
            return nil;
        end;

        u27();

        return false;
    end);
end;

function u1.Emit(p39: any, p40: table?) -- Line: 183
    -- upvalues: u1 (copy), u2 (copy)
    local v41 = u1.ResolveConfig(p39, p40);
    local u42 = u1.Build(v41);

    if not u42 then
        return u2;
    end;

    local u43 = false;
    local u44 = nil;
    local v45 = u1.ResolveDuration(v41, #u42.Frames);
    u44 = u1.Play(u42, v41, v45, function() -- Line: 192, Name: Teardown
        -- upvalues: u43 (ref), u44 (ref), u42 (copy)
        if u43 then
            return;
        end;

        u43 = true;

        if u44 and u44:IsAlive() then
            u44:Cancel();
        end;

        u42.Destroy();
    end);

    return {
        Destroy = function(p46) -- Line: 202, Name: Destroy
            -- upvalues: u43 (ref), u44 (ref), u42 (copy)
            if u43 then
                return;
            end;

            u43 = true;

            if u44 and u44:IsAlive() then
                u44:Cancel();
            end;

            u42.Destroy();
        end,

        IsAlive = function(p47) -- Line: 203, Name: IsAlive
            -- upvalues: u43 (ref)
            return not u43;
        end
    };
end;

return u1;