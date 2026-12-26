-- ModuleScript: Lib
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Lib

-- Decompiled with Potassium's decompiler.

local smartEmit = require(script.Parent.Shared).smartEmit;
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");

return {
    Emit = function(p1) -- Line: 18, Name: Emit
        -- upvalues: smartEmit (copy)
        for _, descendant in p1:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                local Attribute = descendant:GetAttribute("EmitDelay");

                if Attribute then
                    task.delay(Attribute, function() -- Line: 25
                        -- upvalues: smartEmit (ref), descendant (copy)
                        smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                    end);
                else
                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                end;
            end;
        end;
    end,

    Enable = function(p2) -- Line: 36, Name: Enable
        if p2:IsA("ParticleEmitter") or (p2:IsA("Trail") or p2:IsA("Beam")) then
            p2.Enabled = true;
        end;

        for _, descendant in p2:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
                descendant.Enabled = true;
            end;
        end;
    end,

    Disable = function(p3) -- Line: 48, Name: Disable
        if p3:IsA("ParticleEmitter") or (p3:IsA("Trail") or p3:IsA("Beam")) then
            p3.Enabled = false;
        end;

        for _, descendant in p3:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
                descendant.Enabled = false;
            end;
        end;
    end,

    PLightEmit = function(p4: userdata, p5, p6: number?, p7: number?, p8: number?, p9: number?) -- Line: 60, Name: PLightEmit
        -- upvalues: TweenService (copy), Debris (copy)
        local v10 = p6 or 1;
        local PointLight = Instance.new("PointLight");
        PointLight.Enabled = true;
        PointLight.Color = p5 or Color3.fromRGB(105, 195, 255);
        PointLight.Range = p7 or 10;
        PointLight.Brightness = p9 or 2;
        PointLight.Parent = p4;
        TweenService:Create(PointLight, TweenInfo.new(v10, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 0,
            Range = p8 or (p7 or 10) * 1.5
        }):Play();
        Debris:AddItem(PointLight, v10);

        return PointLight;
    end,

    HighlightEmit = function(p11: userdata, p12, p13, p14: number?, p15: any, p16: number?) -- Line: 86, Name: HighlightEmit
        -- upvalues: TweenService (copy), Debris (copy)
        local v17 = p14 or 1;
        local Highlight = Instance.new("Highlight");
        Highlight.Adornee = p11;
        Highlight.DepthMode = p15 or Enum.HighlightDepthMode.Occluded;
        Highlight.FillColor = p12 or Color3.new(1, 1, 1);
        Highlight.OutlineColor = p13 or Color3.new(1, 1, 1);
        Highlight.FillTransparency = p16 or 0;
        Highlight.OutlineTransparency = 0;
        Highlight.Parent = p11;
        TweenService:Create(Highlight, TweenInfo.new(v17, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            FillTransparency = 1,
            OutlineTransparency = 1
        }):Play();
        Debris:AddItem(Highlight, v17);

        return Highlight;
    end,

    HighlightEmitDebrisFirst = function(p18: userdata, p19, p20, p21: number?, p22: any, p23: number?) -- Line: 115, Name: HighlightEmitDebrisFirst
        -- upvalues: Debris (copy), TweenService (copy)
        local v24 = p21 or 1;
        local Highlight = Instance.new("Highlight");
        Debris:AddItem(Highlight, v24);
        Highlight.Adornee = p18;
        Highlight.DepthMode = p22 or Enum.HighlightDepthMode.Occluded;
        Highlight.FillColor = p19 or Color3.new(1, 1, 1);
        Highlight.OutlineColor = p20 or Color3.new(1, 1, 1);
        Highlight.FillTransparency = p23 or 0;
        Highlight.OutlineTransparency = 0;
        Highlight.Parent = p18;
        TweenService:Create(Highlight, TweenInfo.new(v24, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            FillTransparency = 1,
            OutlineTransparency = 1
        }):Play();

        return Highlight;
    end,

    Freeze = function(p25, p26, p27) -- Line: 142, Name: Freeze
        -- upvalues: TweenService (copy)
        for _, descendant in p25:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:SetAttribute("TimeScale", descendant.TimeScale);
                TweenService:Create(descendant, p26, {
                    TimeScale = p27
                }):Play();
            end;
        end;
    end,

    Unfreeze = function(p28) -- Line: 154, Name: Unfreeze
        for _, descendant in p28:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.TimeScale = descendant:GetAttribute("TimeScale") or 1;
            end;
        end;
    end,

    SpinBeams = function(p29, u30, p31) -- Line: 162, Name: SpinBeams
        -- upvalues: TweenService (copy), Debris (copy)
        local u32 = p29:Clone();
        u32.Parent = workspace.Thrown;
        local v33 = p31 or u32.CFrame;

        for _, descendant in u32:GetDescendants() do
            if descendant:IsA("Beam") then
                descendant.Enabled = true;
                local u34 = {
                    Width0 = descendant.Width0,
                    Width1 = descendant.Width1,
                    TextureSpeed = descendant.TextureSpeed,
                    Brightness = descendant.Brightness
                };
                local v35 = TweenService:Create(descendant, TweenInfo.new(u30.Duration, Enum.EasingStyle[u30.Easing], Enum.EasingDirection[u30.EasingDirection]), u30.Properties);
                v35:Play();
                v35.Completed:Once(function() -- Line: 185
                    -- upvalues: descendant (copy), u34 (copy)
                    descendant.Enabled = false;

                    for i, v in u34 do
                        descendant[i] = v;
                    end;
                end);
            end;
        end;

        local Destruction = require(game.ReplicatedStorage.Destruction);
        local u36, u37 = Destruction.RidePart(u32.Position);
        local u38 = nil;
        local u39 = nil;
        local u40 = nil;

        if u36 and u37 then
            u32:SetAttribute("RideOwn", true);
            u38 = Instance.new("Vector3Value");
            u38.Value = u32.Position;
            u39 = u32.CFrame - u32.Position;
            u40 = u37:Inverse();
            TweenService:Create(u38, TweenInfo.new(u30.Duration, Enum.EasingStyle[u30.Easing], Enum.EasingDirection[u30.EasingDirection]), {
                Value = (v33 * u30.Offset).Position
            }):Play();
        else
            TweenService:Create(u32, TweenInfo.new(u30.Duration, Enum.EasingStyle[u30.Easing], Enum.EasingDirection[u30.EasingDirection]), {
                Position = (v33 * u30.Offset).Position
            }):Play();
        end;

        local u41 = 0;
        local u42 = nil;
        u42 = game:GetService("RunService").Heartbeat:Connect(function(p43) -- Line: 213
            -- upvalues: u38 (ref), u39 (ref), u30 (copy), u32 (copy), Destruction (copy), u36 (copy), u37 (copy), u40 (ref), u41 (ref), u42 (ref)
            if u38 then
                u39 = u39 * CFrame.Angles(0, 0, (math.rad(u30.RotationSpeed)));
                u32.CFrame = (Destruction.RideFrame(u36) or u37) * u40 * (CFrame.new(u38.Value) * u39);
            else
                local v44 = u32;
                v44.CFrame = v44.CFrame * CFrame.Angles(0, 0, (math.rad(u30.RotationSpeed)));
            end;

            u41 = u41 + p43;

            if u41 > 5 and u42 then
                u42:Disconnect();
            end;
        end);
        Debris:AddItem(u32, 5);
    end,

    thingable = function(p45, p46, p47) -- Line: 235, Name: thingable
        for _, descendant in pairs(p45:GetDescendants()) do
            if descendant:IsA(p47) then
                descendant.Enabled = p46;
            end;
        end;
    end,

    getTorsoCF = function(p48) -- Line: 245, Name: getTorsoCF
        local _, v49, _ = p48.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(p48.Torso.Position) * CFrame.Angles(0, v49, 0);
    end
};