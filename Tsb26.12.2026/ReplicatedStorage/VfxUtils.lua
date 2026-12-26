-- ModuleScript: VfxUtils
-- Path: ReplicatedStorage/VfxUtils

-- Decompiled with Potassium's decompiler.

local u5 = {
    Tween = function(p1: any, p2: userdata, p3: any) -- Line: 3, Name: Tween
        local v4 = game:GetService("TweenService"):Create(p1, p2, p3);
        v4:Play();
        v4:Destroy();

        return v4;
    end
};

function u5.BeamPlay(u6: userdata, u7: any, u8: any, u9: any) -- Line: 10
    -- upvalues: u5 (copy)
    task.spawn(function() -- Line: 11
        -- upvalues: u6 (copy), u5 (ref), u7 (copy), u8 (copy), u9 (copy)
        for _, descendant in pairs(u6:GetDescendants()) do
            if descendant:IsA("Beam") then
                local Width0 = descendant.Width0;
                local Width1 = descendant.Width1;
                descendant.Width0 = 0;
                descendant.Width1 = 0;
                descendant.Enabled = true;
                u5.Tween(descendant, TweenInfo.new(u7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Width0 = Width0,
                    Width1 = Width1
                });
                task.delay(u7 + u8, function() -- Line: 20
                    -- upvalues: u5 (ref), descendant (copy), u9 (ref)
                    u5.Tween(descendant, TweenInfo.new(u9, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Width0 = 0,
                        Width1 = 0
                    });
                    task.delay(u9, function() -- Line: 22
                        -- upvalues: descendant (ref)
                        descendant.Enabled = false;
                    end);
                end);
            end;
        end;
    end);
end;

function u5.BeamPlayNormal(u10: userdata, u11: any) -- Line: 31
    task.spawn(function() -- Line: 32
        -- upvalues: u10 (copy), u11 (copy)
        for _, descendant in pairs(u10:GetDescendants()) do
            if descendant:IsA("Beam") then
                descendant.Enabled = true;
                task.delay(u11, function() -- Line: 37
                    -- upvalues: descendant (copy)
                    descendant.Enabled = false;
                end);
            end;
        end;
    end);
end;

function u5.TrailEnabled(u12: userdata, u13: any) -- Line: 45
    task.spawn(function() -- Line: 46
        -- upvalues: u12 (copy), u13 (copy)
        for _, descendant in pairs(u12:GetDescendants()) do
            if descendant:IsA("Trail") then
                descendant.Enabled = true;
                task.delay(u13, function() -- Line: 52
                    -- upvalues: descendant (copy)
                    descendant.Enabled = false;
                end);
            end;
        end;
    end);
end;

function u5.ParticleEnabled(u14: userdata, u15: any) -- Line: 60
    task.spawn(function() -- Line: 61
        -- upvalues: u14 (copy), u15 (copy)
        for _, descendant in pairs(u14:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = true;
                task.delay(u15, function() -- Line: 67
                    -- upvalues: descendant (copy)
                    descendant.Enabled = false;
                end);
            end;
        end;
    end);
end;

function u5.ParticleEmit(u16: userdata, u17: any) -- Line: 75
    task.spawn(function() -- Line: 76
        -- upvalues: u16 (copy), u17 (copy)
        for _, descendant in pairs(u16:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                task.delay(u17, function() -- Line: 79
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            end;
        end;
    end);
end;

function u5.PointLightEnabled(u18: userdata, u19: any) -- Line: 87
    -- upvalues: u5 (copy)
    task.spawn(function() -- Line: 88
        -- upvalues: u18 (copy), u19 (copy), u5 (ref)
        for _, descendant in pairs(u18:GetDescendants()) do
            if descendant:IsA("PointLight") then
                descendant.Enabled = true;
                task.delay(u19, function() -- Line: 94
                    -- upvalues: u5 (ref), descendant (copy)
                    u5.Tween(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Brightness = 0
                    });
                end);
            end;
        end;
    end);
end;

local u20 = { "ParticleEmitter", "Beam", "Trail" };

function u5.Emit(p21: table, u22: string) -- Line: 106
    -- upvalues: u20 (copy)
    if p21 == nil then
        warn("Enter the path to the object.");

        return;
    end;

    for _, descendant in pairs(p21:GetDescendants()) do
        if table.find(u20, descendant.ClassName) then
            local u23 = tonumber(descendant:GetAttribute("EmitCount")) or (tonumber(descendant.Name) or 0);
            local v24 = tonumber(descendant:GetAttribute("EmitDelay")) or 0;
            local u25 = tonumber(descendant:GetAttribute("EmitDuration")) or 0;
            task.delay(v24, function() -- Line: 119
                -- upvalues: u22 (copy), descendant (copy), u23 (copy), u25 (copy)
                if u22 and descendant.Name ~= u22 then
                    return;
                end;

                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(u23);
                end;

                if u25 > 0 then
                    task.defer(function() -- Line: 130
                        -- upvalues: descendant (ref), u25 (ref)
                        descendant.Enabled = true;
                        task.wait(u25);
                        descendant.Enabled = false;
                    end);
                end;
            end);
        end;
    end;
end;

local RunService = game:GetService("RunService");
local BoatTween = require(game.ReplicatedStorage.BoatTween);

function u5.ColorCorrection(p26: table) -- Line: 144
    -- upvalues: BoatTween (copy)
    if p26 == nil then
        warn("Enter the arguments.");

        return;
    end;

    local v27 = p26.fadeOut or 0.1;
    local v28 = p26.easingStyle or "Cubic";
    local v29 = p26.easingDirection or "Out";
    local v30 = p26.brightness or 0;
    local v31 = p26.saturation or 0;
    local v32 = p26.contrast or 0;
    local v33 = p26.tint or Color3.fromRGB(255, 255, 255);
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Parent = game.Lighting;
    ColorCorrectionEffect.Brightness = v30;
    ColorCorrectionEffect.Saturation = v31;
    ColorCorrectionEffect.Contrast = v32;
    ColorCorrectionEffect.TintColor = v33;
    ColorCorrectionEffect.Enabled = true;
    BoatTween:Create(ColorCorrectionEffect, {
        StepType = "Heartbeat",
        Time = v27,
        EasingStyle = v28,
        EasingDirection = v29,
        Goal = {
            Brightness = 0,
            Saturation = 0,
            Contrast = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        }
    }):Play();
    task.delay(v27, function() -- Line: 178
        -- upvalues: ColorCorrectionEffect (copy)
        ColorCorrectionEffect:Destroy();
    end);
end;

function u5.Highlight(p34: table, p35: table) -- Line: 185
    -- upvalues: BoatTween (copy)
    if p34 == nil or p35 == nil then
        warn("Enter the arguments.");

        return;
    end;

    local u36 = p35.fadeOut or 0.1;
    local v37 = p35.delay or 0;
    local u38 = p35.easingStyle or "Cubic";
    local u39 = p35.easingDirection or "Out";
    local v40 = p35.fillColor or Color3.fromRGB(255, 255, 255);
    local v41 = p35.outlineColor or Color3.fromRGB(255, 255, 255);
    local v42 = p35.fillTransparency or 0;
    local v43 = p35.outlineTransparency or 0;
    local Highlight = Instance.new("Highlight");
    Highlight.Parent = p34;
    Highlight.FillColor = v40;
    Highlight.OutlineColor = v41;
    game.Debris:AddItem(Highlight, 15);
    Highlight.FillTransparency = v42;
    Highlight.OutlineTransparency = v43;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Enabled = true;
    task.delay(v37, function() -- Line: 210
        -- upvalues: BoatTween (ref), Highlight (copy), u36 (copy), u38 (copy), u39 (copy)
        BoatTween:Create(Highlight, {
            StepType = "Heartbeat",
            Time = u36,
            EasingStyle = u38,
            EasingDirection = u39,
            Goal = {
                OutlineTransparency = 1,
                FillTransparency = 1
            }
        }):Play();
        task.delay(u36, function() -- Line: 222
            -- upvalues: Highlight (ref)
            Highlight:Destroy();
        end);
    end);
end;

function u5.RGBGradient(p44: table, p45: table) -- Line: 228
    -- upvalues: RunService (copy)
    if p44 == nil or p45 == nil then
        warn("Enter the arguments.");

        return;
    end;

    local u46 = p45.duration or 1;
    local u47 = p45.speed or 0.5;
    local u48 = p45.saturation or 1;
    local u49 = p45.brightness or 1;
    local u50 = p45.multiplier or 1;
    local v51 = {
        ParticleEmitter = true,
        Beam = true,
        Decal = true,
        BasePart = true,
        MeshPart = true,
        PointLight = true,
        SpotLight = true,
        SurfaceLight = true
    };

    for _, descendant in pairs(p44:GetDescendants()) do
        if v51[descendant.ClassName] then
            local u52 = tick();
            local u53 = nil;
            u53 = RunService.Heartbeat:Connect(function() -- Line: 257
                -- upvalues: u52 (copy), u46 (copy), u53 (ref), u47 (copy), u50 (copy), u48 (copy), u49 (copy), descendant (copy)
                local v54 = tick() - u52;

                if u46 < v54 then
                    u53:Disconnect();

                    return;
                end;

                local Color3_fromHSV_ret = Color3.fromHSV(v54 / u47 % 1 * u50, u48 * u50, u49 * u50);

                if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                    if descendant:GetAttribute("rgbGradientFalse") then
                        return;
                    end;

                    descendant.Color = ColorSequence.new(Color3_fromHSV_ret);

                    return;
                end;

                if descendant:IsA("Decal") then
                    descendant.Color3 = Color3_fromHSV_ret;

                    return;
                end;

                descendant.Color = Color3_fromHSV_ret;
            end);
        end;
    end;
end;

local script_MeshEmitV2 = require(script.MeshEmitV2);

function u5.MeshEmit(p55: table, p56: number, p57: number) -- Line: 282
    -- upvalues: script_MeshEmitV2 (copy)
    if p55 == nil then
        warn("Enter the path to the object.");

        return;
    end;

    if p55:IsA("Folder") then
        for _, child in p55:GetChildren() do
            script_MeshEmitV2(child.Start);
        end;

        return;
    end;

    script_MeshEmitV2(p55.Start);
end;

function u5.BeamFade(p58: table, p59: table) -- Line: 298
    -- upvalues: BoatTween (copy)
    if p58 == nil or p59 == nil then
        warn("Enter the arguments.");

        return;
    end;

    local u60 = p59.fadeOut or 0.1;
    local u61 = p59.easingStyle or "Cubic";
    local u62 = p59.easingDirection or "Out";
    local v63 = p59.delayTime or 0;

    for _, descendant in pairs(p58:GetDescendants()) do
        if descendant:IsA("Beam") then
            local Brightness = descendant.Brightness;
            descendant.Enabled = true;
            task.delay(v63, function() -- Line: 313
                -- upvalues: BoatTween (ref), descendant (copy), u60 (copy), u61 (copy), u62 (copy), Brightness (copy)
                BoatTween:Create(descendant, {
                    StepType = "Heartbeat",
                    Time = u60,
                    EasingStyle = u61,
                    EasingDirection = u62,
                    Goal = {
                        Brightness = 0
                    }
                }):Play();
                task.delay(u60 + 0.1, function() -- Line: 323
                    -- upvalues: descendant (ref), Brightness (ref)
                    descendant.Enabled = false;
                    descendant.Brightness = Brightness;
                end);
            end);
        end;
    end;
end;

return u5;