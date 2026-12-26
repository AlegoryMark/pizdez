-- ModuleScript: Cauldron
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Cauldron

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local Debris = game:GetService("Debris");
    local Cauldron = script.RealAssets.Cauldron;
    local u2 = setmetatable({}, {
        __mode = "k"
    });

    local function toggle(p3, p4, p5) -- Line: 9
        for _, descendant in ipairs(p3:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p4;

                if p5 then
                    descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                end;
            elseif descendant:IsA("Beam") or descendant:IsA("Trail") then
                descendant.Enabled = p4;
            end;
        end;
    end;

    local function light(p6, p7, p8, p9) -- Line: 22
        -- upvalues: TweenService (copy)
        local v10 = p6:FindFirstChildWhichIsA("PointLight", true);

        if not v10 then
            return;
        end;

        v10.Brightness = p7;

        if p8 then
            TweenService:Create(v10, TweenInfo.new(p8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Brightness = p9 or 0
            }):Play();
        end;
    end;

    local function prepare(p11) -- Line: 33
        -- upvalues: toggle (copy)
        for _, descendant in ipairs(p11:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false;
                descendant.Massless = true;
                descendant.CanCollide = false;
                descendant.CanTouch = false;
                descendant.CanQuery = false;
            elseif descendant:IsA("PointLight") then
                descendant.Brightness = 0;
            end;
        end;

        toggle(p11, false);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p12) -- Line: 47, Name: StartupFunction
            -- upvalues: u2 (copy), Cauldron (copy), prepare (copy), RunService (copy), toggle (copy), light (copy), Debris (copy)
            local Char = p12.Char;
            local Bind = p12.Bind;

            if not (Char and (Bind and (Bind:IsDescendantOf(game) and not u2[Bind]))) then
                return;
            end;

            u2[Bind] = true;
            local Cauldron2 = Bind:WaitForChild("Cauldron", 3);

            if not Cauldron2 then
                return;
            end;

            local u13 = Cauldron.Effects.Vfx:Clone();
            u13.Name = "CauldronVFX";
            prepare(u13);

            for _, v in ipairs({
                { "Fire", "Meshes/Cauldron_Pad", CFrame.identity },
                { "Land", "Meshes/Cauldron_Cauldron", CFrame.new(0, 1.3, 0) }
            }) do
                local v14 = u13[v[1]];
                local v15 = Cauldron2:WaitForChild(v[2], 3);

                if not v15 then
                    u13:Destroy();

                    return;
                end;

                v14.CFrame = v15.CFrame * v[3];
                local Weld = Instance.new("Weld");
                local v16 = v[3];
                Weld.Part0 = v15;
                Weld.Part1 = v14;
                Weld.C0 = v16;
                Weld.Parent = v14;
            end;

            u13.Parent = workspace:FindFirstChild("Thrown") or workspace;
            local u17 = nil;
            local u18 = nil;
            local u19 = nil;
            local u20 = nil;
            local u24 = RunService.RenderStepped:Connect(function() -- Line: 73
                -- upvalues: Bind (copy), Char (copy), u20 (ref), u17 (ref), toggle (ref), u13 (copy), u18 (ref), light (ref), u19 (ref)
                if not (Bind.Parent and Char.Parent) then
                    return u20();
                end;

                local ServerTimeNow = workspace:GetServerTimeNow();
                local Attribute = Bind:GetAttribute("Phase");
                local v21 = ServerTimeNow - (Bind:GetAttribute("PhaseStarted") or ServerTimeNow);

                if Attribute ~= u17 then
                    u17 = Attribute;

                    if Attribute == "Idle" then
                        toggle(u13, true);
                        local v22 = u13.Fire:FindFirstChildWhichIsA("PointLight", true);

                        if v22 then
                            v22.Brightness = 10;
                        end;

                        local v23 = u13.Land:FindFirstChildWhichIsA("PointLight", true);

                        if v23 then
                            v23.Brightness = 6;
                        end;
                    end;
                end;

                if Attribute == "Start" then
                    if v21 >= 0.16666666666666666 and not u18 then
                        u18 = true;
                        toggle(u13.Fire, true, true);
                        light(u13.Fire, 25, 1.15, 10);
                    end;

                    if v21 >= 0.5 and not u19 then
                        u19 = true;
                        toggle(u13.Land, true, true);
                        light(u13.Fire, 20, 1.15, 6);
                    end;
                end;
            end);
            local u25 = nil;

            u20 = function() -- Line: 102
                -- upvalues: u25 (ref), u24 (copy), u13 (copy), toggle (ref), light (ref), Debris (ref)
                u25:Disconnect();
                u24:Disconnect();

                for _, descendant in ipairs(u13:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = true;
                    end;
                end;

                toggle(u13, true);
                light(u13.Fire, 10, 1.15);
                light(u13.Land, 6, 1.15);
                task.delay(0.21666666666666667, function() -- Line: 113
                    -- upvalues: u13 (ref), toggle (ref)
                    if u13.Parent then
                        toggle(u13, false);
                    end;
                end);
                Debris:AddItem(u13, 3);
            end;

            u25 = Bind.AncestryChanged:Connect(function() -- Line: 120
                -- upvalues: Bind (copy), u20 (ref)
                if Bind:IsDescendantOf(game) then
                    return;
                end;

                u20();
            end);
        end
    };
end;