-- ModuleScript: BeamEmit
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/BeamEmit

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local u1 = {};
local u2 = nil;
local CFrame_new = CFrame.new;
local CFrame_Angles = CFrame.Angles;
local math_rad = math.rad;
local Thrown = workspace:WaitForChild("Thrown");
local TweenInfo_new = TweenInfo.new;
local Debris = require(script.Parent.Debris);
local math_random = math.random;

local function GenerateInRange(p3) -- Line: 15
    -- upvalues: math_random (copy)
    return not p3 and 0 or math_random(p3.Min, p3.Max);
end;

local function EnsureLoop() -- Line: 20
    -- upvalues: u2 (ref), RunService (copy), u1 (copy), CFrame_Angles (copy), math_rad (copy)
    if u2 then
        return;
    end;

    u2 = true;
    RunService:BindToRenderStep("BeamEmit", Enum.RenderPriority.Character.Value + 1, function(p4) -- Line: 23
        -- upvalues: u1 (ref), CFrame_Angles (ref), math_rad (ref), u2 (ref), RunService (ref)
        for i, v in pairs(u1) do
            if i.Parent then
                if v[2] then
                    local Weld = i.Weld;
                    Weld.C0 = v[3].Value * Weld.C0.Rotation * CFrame_Angles(0, 0, (math_rad(v[1] * 60 * p4)));
                else
                    i.CFrame = i.CFrame * CFrame_Angles(0, 0, (math_rad(v[1] * 60 * p4)));
                end;
            else
                u1[i] = nil;
            end;
        end;

        if next(u1) == nil and u2 then
            RunService:UnbindFromRenderStep("BeamEmit");
            u2 = nil;
        end;
    end);
end;

return function(p5: userdata, u6: any, p7: any) -- Line: 46
    -- upvalues: CFrame_new (copy), CFrame_Angles (copy), math_random (copy), math_rad (copy), Thrown (copy), TweenInfo_new (copy), TweenService (copy), u1 (copy), u2 (ref), RunService (copy), Debris (copy)
    local FollowPart = u6.FollowPart;

    if typeof(p7) ~= "CFrame" and not FollowPart then
        p7 = p7.CFrame;
    end;

    local u8 = p5:Clone();

    if FollowPart then
        u8.Anchored = false;
        u8.Massless = true;
        local Weld = Instance.new("Weld");
        local v9 = CFrame_new(u8:GetAttribute("Offset") or Vector3.new(0, 0, 0));
        local Attribute = u8:GetAttribute("RotationX");
        local v10 = math_rad(not Attribute and 0 or math_random(Attribute.Min, Attribute.Max));
        local Attribute2 = u8:GetAttribute("RotationY");
        local v11 = math_rad(not Attribute2 and 0 or math_random(Attribute2.Min, Attribute2.Max));
        local Attribute3 = u8:GetAttribute("RotationZ");
        Weld.C0 = v9 * CFrame_Angles(v10, v11, (math_rad(not Attribute3 and 0 or math_random(Attribute3.Min, Attribute3.Max))));
        Weld.Part0 = p7;
        Weld.Part1 = u8;
        Weld.Parent = u8;
    else
        local v12 = (p7 or u8.CFrame) * CFrame_new(u8:GetAttribute("Offset") or Vector3.new(0, 0, 0));
        local Attribute = u8:GetAttribute("RotationX");
        local v13 = math_rad(not Attribute and 0 or math_random(Attribute.Min, Attribute.Max));
        local Attribute2 = u8:GetAttribute("RotationY");
        local v14 = math_rad(not Attribute2 and 0 or math_random(Attribute2.Min, Attribute2.Max));
        local Attribute3 = u8:GetAttribute("RotationZ");
        p7 = v12 * CFrame_Angles(v13, v14, (math_rad(not Attribute3 and 0 or math_random(Attribute3.Min, Attribute3.Max))));
        u8.CFrame = p7;
    end;

    u8.Parent = Thrown;
    local v15 = TweenInfo_new(u6.Duration, Enum.EasingStyle[u6.Easing], Enum.EasingDirection[u6.EasingDirection]);

    for _, v in u8:QueryDescendants("Beam") do
        v.Enabled = true;
        TweenService:Create(v, v15, u6.Properties):Play();
    end;

    local v16 = nil;

    if FollowPart then
        v16 = Instance.new("CFrameValue");
        local Weld = u8.Weld;
        v16.Value = Weld.C0;
        TweenService:Create(v16, v15, {
            Value = Weld.C0 * u6.Offset
        }):Play();
        local u17 = nil;
        local u18 = nil;
        u17 = u8.AncestryChanged:Connect(function(p19, p20) -- Line: 101
            -- upvalues: u17 (ref), u18 (ref)
            if p20 == nil then
                if u17 ~= nil then
                    u17:Disconnect();
                end;

                u17 = nil;

                if u18 ~= nil then
                    u18:Disconnect();
                end;

                u18 = nil;
            end;
        end);
        u18 = p7.AncestryChanged:Connect(function(p21, p22) -- Line: 113
            -- upvalues: u17 (ref), u18 (ref), u8 (copy), Weld (copy), u1 (ref), u6 (copy)
            if p22 == nil then
                if u17 ~= nil then
                    u17:Disconnect();
                end;

                u17 = nil;

                if u18 ~= nil then
                    u18:Disconnect();
                end;

                u18 = nil;

                if u8 ~= nil and u8.Parent ~= nil then
                    Weld:Destroy();
                    u8.Anchored = true;

                    if u1[u8] then
                        u1[u8] = { u6.RotationSpeed };
                    end;
                end;
            end;
        end);
    else
        TweenService:Create(u8, v15, {
            Position = (p7 * u6.Offset).Position
        }):Play();
    end;

    u1[u8] = { u6.RotationSpeed, FollowPart, v16 };

    if not u2 then
        u2 = true;
        RunService:BindToRenderStep("BeamEmit", Enum.RenderPriority.Character.Value + 1, function(p23) -- Line: 23
            -- upvalues: u1 (ref), CFrame_Angles (ref), math_rad (ref), u2 (ref), RunService (ref)
            for i, v in pairs(u1) do
                if i.Parent then
                    if v[2] then
                        local Weld = i.Weld;
                        Weld.C0 = v[3].Value * Weld.C0.Rotation * CFrame_Angles(0, 0, (math_rad(v[1] * 60 * p23)));
                    else
                        i.CFrame = i.CFrame * CFrame_Angles(0, 0, (math_rad(v[1] * 60 * p23)));
                    end;
                else
                    u1[i] = nil;
                end;
            end;

            if next(u1) == nil and u2 then
                RunService:UnbindFromRenderStep("BeamEmit");
                u2 = nil;
            end;
        end);
    end;

    Debris.AddItem(u8, u6.Duration);

    return u8;
end;