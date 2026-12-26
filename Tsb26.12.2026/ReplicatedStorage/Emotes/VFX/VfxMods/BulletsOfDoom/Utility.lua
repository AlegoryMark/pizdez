-- ModuleScript: Utility
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/BulletsOfDoom/Utility

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local u21 = {
    Tween = function(p1: any, p2: userdata, p3: table) -- Line: 5, Name: Tween
        -- upvalues: TweenService (copy)
        local u4 = TweenService:Create(p1, p2, p3);
        u4:Play();
        task.delay(p2.Time, function() -- Line: 8
            -- upvalues: u4 (copy)
            u4:Destroy();
        end);

        return u4;
    end,

    Debris = function(u5: any, p6: number) -- Line: 14, Name: Debris
        task.delay(p6, function() -- Line: 15
            -- upvalues: u5 (copy)
            u5:Destroy();
        end);
    end,

    FrameToTime = function(p7: number, p8: number) -- Line: 20, Name: FrameToTime
        return p7 / (p8 or 60);
    end,

    Emit = function(u9: userdata, p10: number, p11: string) -- Line: 25, Name: Emit
        task.spawn(function() -- Line: 26
            -- upvalues: u9 (copy)
            for _, descendant in pairs(u9:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    local u12 = descendant:GetAttribute("EmitCount") or 0;
                    local v13 = descendant:GetAttribute("EmitDelay") or 0;
                    local u14 = descendant:GetAttribute("EmitDuration") or 0;
                    task.delay(v13, function() -- Line: 33
                        -- upvalues: descendant (copy), u12 (copy), u14 (copy)
                        descendant:Emit(u12);
                        descendant.Enabled = u14 > 0;
                    end);

                    if u14 > 0 then
                        task.delay(u14 + v13, function() -- Line: 38
                            -- upvalues: descendant (copy)
                            descendant.Enabled = false;
                        end);
                    end;
                elseif descendant:IsA("Trail") or descendant:IsA("Beam") then
                    local v15 = descendant:GetAttribute("EmitDelay") == nil and 0 or (descendant:GetAttribute("EmitDelay") or 0);
                    local u16 = descendant:GetAttribute("EmitDuration") == nil and 0 or (descendant:GetAttribute("EmitDuration") or 0);
                    task.delay(v15, function() -- Line: 46
                        -- upvalues: descendant (copy), u16 (copy)
                        descendant.Enabled = u16 > 0;
                    end);

                    if u16 > 0 then
                        task.delay(u16 + v15, function() -- Line: 50
                            -- upvalues: descendant (copy)
                            descendant.Enabled = false;
                        end);
                    end;
                end;
            end;
        end);
    end,

    ToggleVFX = function(p17: userdata, p18: boolean) -- Line: 59, Name: ToggleVFX
        for _, descendant in p17:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                descendant.Enabled = p18;
            end;
        end;
    end,

    Highlight = function(p19: userdata, p20: userdata) -- Line: 69, Name: Highlight
        if p19:FindFirstChildWhichIsA("Highlight") then
            p19:FindFirstChildWhichIsA("Highlight"):Destroy();
        end;

        local Highlight = Instance.new("Highlight");
        Highlight.Parent = p19;
        Highlight.FillColor = p20.FillColor or Color3.fromRGB(255, 255, 255);
        Highlight.OutlineColor = p20.OutlineColor or Color3.fromRGB(255, 255, 255);
        Highlight.FillTransparency = p20.FillTransparency or 0;
        Highlight.OutlineTransparency = p20.OutlineTransparency or 0;
        Highlight.DepthMode = p20.HighlightDepthMode or Enum.HighlightDepthMode.Occluded;

        return Highlight;
    end
};

function u21.vfxTween(p22: userdata, p23: userdata) -- Line: 85
    -- upvalues: u21 (copy)
    local Start = p22:FindFirstChild("Start");
    local End = p22:FindFirstChild("End");
    u21.Tween(Start, p23, {
        Size = End.Size,
        CFrame = End.CFrame,
        Color = End.Color,
        Transparency = End.Transparency
    });
    End.Transparency = 1;

    for _, child in pairs(Start:GetChildren()) do
        if child:IsA("SpecialMesh") then
            u21.Tween(child, p23, {
                Scale = End.Mesh.Scale
            });
        elseif child:IsA("Decal") and End:FindFirstChildWhichIsA("Decal") then
            local Decal = End.Decal;
            u21.Tween(child, p23, {
                Transparency = Decal.Transparency,
                Color3 = Decal.Color3
            });
        end;
    end;

    if End:FindFirstChild("Decal") then
        End:FindFirstChild("Decal").Transparency = 1;
    end;

    task.delay(p23.Time, function() -- Line: 105
        -- upvalues: End (copy), Start (copy)
        End.Transparency = 1;
        Start.Transparency = 1;

        if Start:FindFirstChild("Decal") then
            Start:FindFirstChild("Decal").Transparency = 1;
        end;

        if Start:FindFirstChildWhichIsA("Highlight") then
            Start:FindFirstChildWhichIsA("Highlight"):Destroy();
        end;
    end);
end;

function u21.Flash(p24: userdata, p25: number, p26: number, p27: number) -- Line: 117
    -- upvalues: u21 (copy)
    local v28 = p26 or 0;
    local v29 = p25 or 0.1;
    local u30 = p27 or 0;

    for _, descendant in p24:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            local Transparency = descendant.Transparency;
            u21.Tween(descendant, TweenInfo.new(v28, Enum.EasingStyle.Linear), {
                Transparency = 1
            });
            task.delay(v29 - u30, function() -- Line: 126
                -- upvalues: u21 (ref), descendant (copy), u30 (ref), Transparency (copy)
                u21.Tween(descendant, TweenInfo.new(u30, Enum.EasingStyle.Linear), {
                    Transparency = Transparency
                });
            end);
        end;
    end;
end;

return u21;