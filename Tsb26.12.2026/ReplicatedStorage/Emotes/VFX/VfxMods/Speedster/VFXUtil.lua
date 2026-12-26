-- ModuleScript: VFXUtil
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Speedster/VFXUtil

-- Decompiled with Potassium's decompiler.

local v1 = {};
game:GetService("TweenService");
game:GetService("RunService");
game:GetService("Debris");
local BoatTween = require(game.ReplicatedStorage.BoatTween);
local u2 = { "ParticleEmitter", "Beam", "Trail" };

local function remove_task(p3, p4) -- Line: 15
    if not (p3 and p4) then
        return;
    end;

    local table_find_ret = table.find(p3, p4);

    if table_find_ret then
        table.remove(p3, table_find_ret);
    end;
end;

local function delay_task(u5, p6, u7) -- Line: 23
    local u8 = nil;
    u8 = task.delay(p6, function() -- Line: 25
        -- upvalues: u5 (copy), u8 (ref), u7 (copy)
        local v9 = u5;
        local v10 = u8;
        local v11 = v9 and (v10 and table.find(v9, v10));

        if v11 then
            table.remove(v9, v11);
        end;

        u7();
    end);

    if u5 then
        table.insert(u5, u8);
    end;

    return u8;
end;

local function spawn_task(u12, u13) -- Line: 35
    local u14 = nil;
    u14 = task.spawn(function() -- Line: 37
        -- upvalues: u12 (copy), u14 (ref), u13 (copy)
        local v15 = u12;
        local v16 = u14;
        local v17 = v15 and (v16 and table.find(v15, v16));

        if v17 then
            table.remove(v15, v17);
        end;

        u13();
    end);

    if u12 then
        table.insert(u12, u14);
    end;

    return u14;
end;

function v1.Emit(p18: table, u19: string) -- Line: 47
    -- upvalues: u2 (copy)
    if p18 == nil then
        warn("Enter the path to the object.");

        return;
    end;

    for _, descendant in pairs(p18:GetDescendants()) do
        if table.find(u2, descendant.ClassName) then
            local u20 = tonumber(descendant:GetAttribute("EmitCount")) or (tonumber(descendant.Name) or 0);
            local v21 = tonumber(descendant:GetAttribute("EmitDelay")) or 0;
            local u22 = tonumber(descendant:GetAttribute("EmitDuration")) or 0;
            task.delay(v21, function() -- Line: 60
                -- upvalues: u19 (copy), descendant (copy), u20 (copy), u22 (copy)
                if u19 and descendant.Name ~= u19 then
                    return;
                end;

                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(u20);
                end;

                if u22 > 0 then
                    task.defer(function() -- Line: 71
                        -- upvalues: descendant (ref), u22 (ref)
                        descendant.Enabled = true;
                        task.wait(u22);
                        descendant.Enabled = false;
                    end);
                end;
            end);
        end;
    end;
end;

function v1.ColorCorrection(p23: table) -- Line: 83
    -- upvalues: BoatTween (copy)
    if p23 ~= nil then
        local v24 = p23.fadeOut or 0.1;
        local v25 = p23.easingStyle or "Cubic";
        local v26 = p23.easingDirection or "Out";
        local v27 = p23.brightness or 0;
        local v28 = p23.saturation or 0;
        local v29 = p23.contrast or 0;
        local v30 = p23.tint or Color3.fromRGB(255, 255, 255);
        local u31 = p23.cleanup_tasks or p23.cleanupTasks;
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");

        local function u32() -- Line: 99
            -- upvalues: ColorCorrectionEffect (copy)
            if ColorCorrectionEffect and ColorCorrectionEffect.Parent then
                ColorCorrectionEffect:Destroy();
            end;
        end;

        local u33 = nil;
        u33 = task.delay(15, function() -- Line: 25
            -- upvalues: u31 (copy), u33 (ref), u32 (copy)
            local v34 = u31;
            local v35 = u33;
            local v36 = v34 and (v35 and table.find(v34, v35));

            if v36 then
                table.remove(v34, v36);
            end;

            u32();
        end);

        if u31 then
            table.insert(u31, u33);
        end;

        ColorCorrectionEffect.Parent = game.Lighting;
        ColorCorrectionEffect.Brightness = v27;
        ColorCorrectionEffect.Saturation = v28;
        ColorCorrectionEffect.Contrast = v29;
        ColorCorrectionEffect.TintColor = v30;
        ColorCorrectionEffect.Enabled = true;
        BoatTween:Create(ColorCorrectionEffect, {
            StepType = "Heartbeat",
            Time = v24,
            EasingStyle = v25,
            EasingDirection = v26,
            Goal = {
                Brightness = 0,
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.fromRGB(255, 255, 255)
            }
        }):Play();

        local function u37() -- Line: 123
            -- upvalues: ColorCorrectionEffect (copy)
            if ColorCorrectionEffect and ColorCorrectionEffect.Parent then
                ColorCorrectionEffect:Destroy();
            end;
        end;

        local u38 = nil;
        u38 = task.delay(v24, function() -- Line: 25
            -- upvalues: u31 (copy), u38 (ref), u37 (copy)
            local v39 = u31;
            local v40 = u38;
            local v41 = v39 and (v40 and table.find(v39, v40));

            if v41 then
                table.remove(v39, v41);
            end;

            u37();
        end);

        if u31 then
            table.insert(u31, u38);
        end;

        return ColorCorrectionEffect;
    end;

    warn("Enter the arguments.");
end;

function v1.ScreenPulse(p42: table) -- Line: 131
    -- upvalues: BoatTween (copy)
    if p42 ~= nil then
        local u43 = p42.fadeIn or 0.1;
        local u44 = p42.fadeOut or 0.1;
        local u45 = p42.pulseTransparency or 0.5;
        local v46 = p42.pulseColor or Color3.fromRGB(255, 255, 255);
        local u47 = p42.easingStyle or "Cubic";
        local u48 = p42.easingDirection or "Out";
        local u49 = p42.delayTime or 0;
        local u50 = p42.cleanup_tasks or p42.cleanupTasks;
        local ScreenGui = Instance.new("ScreenGui");

        local function u51() -- Line: 147
            -- upvalues: ScreenGui (copy)
            if ScreenGui and ScreenGui.Parent then
                ScreenGui:Destroy();
            end;
        end;

        local u52 = nil;
        u52 = task.delay(12, function() -- Line: 25
            -- upvalues: u50 (copy), u52 (ref), u51 (copy)
            local v53 = u50;
            local v54 = u52;
            local v55 = v53 and (v54 and table.find(v53, v54));

            if v55 then
                table.remove(v53, v55);
            end;

            u51();
        end);

        if u50 then
            table.insert(u50, u52);
        end;

        ScreenGui.Name = "ScreenFX";
        ScreenGui.Parent = game.Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
        ScreenGui.Enabled = true;
        ScreenGui.DisplayOrder = 5;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Pulse";
        ImageLabel.Visible = true;
        ImageLabel.Parent = ScreenGui;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.ImageTransparency = 1;
        ImageLabel.ImageColor3 = v46;
        ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
        ImageLabel.Size = UDim2.new(1, 0, 1, 0);
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Image = "rbxassetid://132274243010523";

        local function u68() -- Line: 169
            -- upvalues: ScreenGui (copy), BoatTween (ref), ImageLabel (copy), u43 (copy), u47 (copy), u48 (copy), u45 (copy), u50 (copy), u49 (copy), u44 (copy)
            if not ScreenGui.Parent then
                return;
            end;

            BoatTween:Create(ImageLabel, {
                StepType = "Heartbeat",
                Time = u43,
                EasingStyle = u47,
                EasingDirection = u48,
                Goal = {
                    ImageTransparency = u45
                }
            }):Play();
            local u56 = u50;

            local function u63() -- Line: 180
                -- upvalues: ScreenGui (ref), BoatTween (ref), ImageLabel (ref), u44 (ref), u47 (ref), u48 (ref), u50 (ref)
                if not ScreenGui.Parent then
                    return;
                end;

                BoatTween:Create(ImageLabel, {
                    StepType = "Heartbeat",
                    Time = u44,
                    EasingStyle = u47,
                    EasingDirection = u48,
                    Goal = {
                        ImageTransparency = 1
                    }
                }):Play();
                local u57 = u50;

                local function u58() -- Line: 191
                    -- upvalues: ScreenGui (ref)
                    if ScreenGui and ScreenGui.Parent then
                        ScreenGui:Destroy();
                    end;
                end;

                local u59 = nil;
                u59 = task.delay(u44 + 0.5, function() -- Line: 25
                    -- upvalues: u57 (copy), u59 (ref), u58 (copy)
                    local v60 = u57;
                    local v61 = u59;
                    local v62 = v60 and (v61 and table.find(v60, v61));

                    if v62 then
                        table.remove(v60, v62);
                    end;

                    u58();
                end);

                if u57 then
                    table.insert(u57, u59);
                end;
            end;

            local u64 = nil;
            u64 = task.delay(u43 + u49, function() -- Line: 25
                -- upvalues: u56 (copy), u64 (ref), u63 (copy)
                local v65 = u56;
                local v66 = u64;
                local v67 = v65 and (v66 and table.find(v65, v66));

                if v67 then
                    table.remove(v65, v67);
                end;

                u63();
            end);

            if u56 then
                table.insert(u56, u64);
            end;
        end;

        local u69 = nil;
        u69 = task.spawn(function() -- Line: 37
            -- upvalues: u50 (copy), u69 (ref), u68 (copy)
            local v70 = u50;
            local v71 = u69;
            local v72 = v70 and (v71 and table.find(v70, v71));

            if v72 then
                table.remove(v70, v72);
            end;

            u68();
        end);

        if u50 then
            table.insert(u50, u69);
        end;

        return ScreenGui;
    end;

    warn("Enter the arguments.");
end;

return v1;