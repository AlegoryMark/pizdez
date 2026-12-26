-- ModuleScript: Sword Clash
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Sword Clash

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    local function toggle(p2, p3, p4) -- Line: 3
        for _, descendant in ipairs(p2:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p3;

                if p4 then
                    descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                end;
            elseif descendant:IsA("Beam") or descendant:IsA("Trail") then
                descendant.Enabled = p3;
            end;
        end;
    end;

    local function light(p5, p6, p7, p8) -- Line: 15
        local v9 = p5:FindFirstChildWhichIsA("PointLight", true);

        if not v9 then
            return;
        end;

        v9.Brightness = p6;

        if p7 then
            game:GetService("TweenService"):Create(v9, TweenInfo.new(p7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Brightness = p8 or 0
            }):Play();
        end;
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p10) -- Line: 27, Name: StartupFunction
            -- upvalues: script (copy), toggle (copy), light (copy)
            local Char = p10.Char;
            local Bind = p10.Bind;

            if not (Char and Bind) then
                return;
            end;

            local u11 = script.RealAssets.OctoberEmotes["Sword Clash"].vfx:Clone();
            u11.Name = "SwordClashVFX";

            for _, descendant in ipairs(u11:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = false;
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                end;
            end;

            toggle(u11, false);

            for _, descendant in ipairs(u11:GetDescendants()) do
                if descendant:IsA("PointLight") then
                    descendant.Brightness = 0;
                end;
            end;

            local Parry = u11.Parry;
            Parry.Anchored = true;
            u11.Parent = workspace.Thrown;
            local u12 = -1;
            local u13 = -1;
            local u16 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 53
                -- upvalues: Bind (copy), Char (copy), Parry (copy), u12 (ref), u13 (ref), toggle (ref), light (ref)
                if not (Bind.Parent and Char.Parent) then
                    return;
                end;

                Parry.CFrame = Char.HumanoidRootPart.CFrame * Parry:GetAttribute("SceneOffset");

                if Bind:GetAttribute("Phase") ~= "Accepted" then
                    return;
                end;

                local v14 = workspace:GetServerTimeNow() - (Bind:GetAttribute("PhaseStarted") or workspace:GetServerTimeNow());
                local math_floor_ret = math.floor(v14 / 1.2166666666666666);
                local v15 = v14 % 1.2166666666666666 * 60;

                if math_floor_ret ~= u12 then
                    u12 = math_floor_ret;
                    u13 = -1;
                end;

                for _, v in ipairs({ 0, 18, 36, 53 }) do
                    if u13 < v and v <= v15 then
                        toggle(Parry, false, true);
                        light(Parry, 6, 0.22);
                    end;
                end;

                u13 = v15;
            end);
            Bind.Destroying:Once(function() -- Line: 76
                -- upvalues: u16 (copy), toggle (ref), u11 (copy)
                u16:Disconnect();
                toggle(u11, false);
                game:GetService("Debris"):AddItem(u11, 2);
            end);
        end
    };
end;