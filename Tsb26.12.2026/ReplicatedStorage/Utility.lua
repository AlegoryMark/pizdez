-- ModuleScript: Utility
-- Path: ReplicatedStorage/Utility

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local u9 = {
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

    Debris = function(u5: any, p6: number) -- Line: 15, Name: Debris
        task.delay(p6, function() -- Line: 16
            -- upvalues: u5 (copy)
            u5:Destroy();
        end);
    end,

    FrameToTime = function(p7: number, p8: number) -- Line: 21, Name: FrameToTime
        return p7 / (p8 or 60);
    end
};

local function hasProperty(p10, p11) -- Line: 26
    local _ = p10[p11];
end;

function u9.PlaySound(p12, p13) -- Line: 31
    local Sound = Instance.new("Sound");
    Sound.SoundId = p12;

    for i, v in pairs(p13) do
        if not pcall(function() -- Line: 35
            -- upvalues: Sound (copy), i (copy)
            local _ = Sound[i];
        end) then
            Sound:Destroy();

            return error("Sound property not found!", 3);
        end;

        Sound[i] = v;
    end;

    return Sound;
end;

function u9.EmitAllParticles(p14, p15) -- Line: 47
    for _, descendant in pairs(p14:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            if p15 and table.find(p15, descendant.Name) then
                print(descendant.Name .. " Ignored");
            elseif descendant:GetAttribute("EmitDelay") then
                task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 55
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            else
                descendant:Emit(descendant:GetAttribute("EmitCount"));
            end;
        end;
    end;
end;

function u9.PlayFlipbook(u16, u17, u18, u19) -- Line: 66
    local u20 = u17 / #u18;
    local u21 = 0;
    local u22 = u16:IsA("MeshPart") and "TextureID" or (u16:IsA("SpecialMesh") and "TextureId" or nil);
    local u23 = nil;
    u23 = game:GetService("RunService").Heartbeat:Connect(function(p24) -- Line: 76
        -- upvalues: u21 (ref), u17 (copy), u20 (copy), u16 (copy), u22 (ref), u18 (copy), u23 (ref), u19 (copy)
        u21 = math.min(u21 + p24, u17);
        u16[u22] = u18[math.round(u21 / u20)] or u18[1];

        if u21 == u17 then
            u23:Disconnect();

            if u19 then
                u19();
            end;
        end;
    end);
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };

function u9.Emit(u25: userdata, p26: number, p27: string) -- Line: 101
    -- upvalues: RaycastParams_new_ret (copy)
    task.spawn(function() -- Line: 102
        -- upvalues: u25 (copy), RaycastParams_new_ret (ref)
        for _, descendant in pairs(u25:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local u28 = descendant:GetAttribute("EmitCount") or 0;
                local v29 = descendant:GetAttribute("EmitDelay") or 0;
                local u30 = descendant:GetAttribute("EmitDuration") or 0;
                task.delay(v29, function() -- Line: 109
                    -- upvalues: descendant (copy), RaycastParams_new_ret (ref), u28 (copy), u30 (copy)
                    local v31 = descendant.Parent:IsA("Attachment") and tostring(descendant.Parent) == "Dust" and workspace:Raycast(descendant.Parent.Parent.Parent.Position, Vector3.new(0, -100, 0), RaycastParams_new_ret);

                    if v31 then
                        descendant.Color = ColorSequence.new(v31.Instance.Color);
                    end;

                    descendant:Emit(u28);
                    descendant.Enabled = u30 > 0;
                end);

                if u30 > 0 then
                    task.delay(u30 + v29, function() -- Line: 127
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end);
                end;
            elseif descendant:IsA("Trail") or descendant:IsA("Beam") then
                local v32 = descendant:GetAttribute("EmitDelay") == nil and 0 or (descendant:GetAttribute("EmitDelay") or 0);
                local u33 = descendant:GetAttribute("EmitDuration") == nil and 0 or (descendant:GetAttribute("EmitDuration") or 0);
                task.delay(v32, function() -- Line: 135
                    -- upvalues: descendant (copy), u33 (copy)
                    descendant.Enabled = u33 > 0;
                end);

                if u33 > 0 then
                    task.delay(u33 + v32, function() -- Line: 139
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end);
                end;
            end;
        end;
    end);
end;

function u9.ToggleVFX(p34: userdata, p35: boolean) -- Line: 148
    for _, descendant in p34:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
            descendant.Enabled = p35;
        end;
    end;
end;

function u9.Highlight(p36: userdata, p37: userdata) -- Line: 158
    if p36:FindFirstChildWhichIsA("Highlight") then
        p36:FindFirstChildWhichIsA("Highlight"):Destroy();
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.Parent = p36;
    Highlight.FillColor = p37.FillColor or Color3.fromRGB(255, 255, 255);
    Highlight.OutlineColor = p37.OutlineColor or Color3.fromRGB(255, 255, 255);
    Highlight.FillTransparency = p37.FillTransparency or 0;
    Highlight.OutlineTransparency = p37.OutlineTransparency or 0;
    Highlight.DepthMode = p37.HighlightDepthMode or Enum.HighlightDepthMode.Occluded;

    return Highlight;
end;

function u9.vfxTween(p38: userdata, p39: userdata) -- Line: 174
    -- upvalues: u9 (copy)
    local Start = p38:FindFirstChild("Start");
    local End = p38:FindFirstChild("End");
    u9.Tween(Start, p39, {
        Size = End.Size,
        CFrame = End.CFrame,
        Color = End.Color,
        Transparency = End.Transparency
    });
    End.Transparency = 1;

    for _, child in pairs(Start:GetChildren()) do
        if child:IsA("SpecialMesh") then
            u9.Tween(child, p39, {
                Scale = End.Mesh.Scale
            });
        elseif child:IsA("Decal") and End:FindFirstChildWhichIsA("Decal") then
            local Decal = End.Decal;
            u9.Tween(child, p39, {
                Transparency = Decal.Transparency,
                Color3 = Decal.Color3
            });
        end;
    end;

    if End:FindFirstChild("Decal") then
        End:FindFirstChild("Decal").Transparency = 1;
    end;

    task.delay(p39.Time, function() -- Line: 194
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

function u9.Flash(p40: userdata, p41: number, p42: number, p43: number) -- Line: 211
    -- upvalues: u9 (copy)
    local v44 = p42 or 0;
    local v45 = p41 or 0.1;
    local u46 = p43 or 0;

    for _, descendant in p40:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            local Transparency = descendant.Transparency;
            u9.Tween(descendant, TweenInfo.new(v44, Enum.EasingStyle.Linear), {
                Transparency = 1
            });
            task.delay(v45 - u46, function() -- Line: 220
                -- upvalues: u9 (ref), descendant (copy), u46 (ref), Transparency (copy)
                u9.Tween(descendant, TweenInfo.new(u46, Enum.EasingStyle.Linear), {
                    Transparency = Transparency
                });
            end);
        end;
    end;
end;

return u9;