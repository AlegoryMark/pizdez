-- ModuleScript: Energy Barrage
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Energy Barrage

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local emitAll = p1.emitAll;
    local meshesMod = p1.meshesMod;

    return {
        StartupFunction = function(p2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy), emitAll (copy), meshesMod (copy)
            local cleanup = p2.cleanup;
            local Char = p2.Char;
            local v3 = script.RealAssets["Energy Barrage"];
            local v4 = v3.Charge:Clone();
            v4.Parent = Char["Right Arm"];
            local Part = v4.Part;
            Part.Part0 = Char["Right Arm"];
            Part.Part1 = v4;
            Part.Parent = Char["Right Arm"];

            for _, v in pairs({ Part, v4 }) do
                table.insert(cleanup, v);
                game.Debris:AddItem(v, 5);
            end;

            emitAll(v4);
            local PointLight = v4.PointLight;
            game:GetService("TweenService"):Create(PointLight, TweenInfo.new(1.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
            local v5 = v3.Mesh1:Clone();
            v5.Parent = workspace.Thrown;
            game.Debris:AddItem(v5, 5);
            table.insert(cleanup, v5);
            v5:SetPrimaryPartCFrame(Char.PrimaryPart.CFrame * CFrame.new(
                0.550508738,
                -0.544127226,
                -1.98861122,
                0.364312619,
                0.0203950703,
                0.9310534,
                0.770004511,
                0.555725038,
                -0.313469112,
                -0.523802876,
                0.83111608,
                0.186753333
            ));
            meshesMod(v5.Start);
        end,

        ManualVfxMarkers = {
            start = function(p6) -- Line: 40
                -- upvalues: script (copy), emitAll (copy), meshesMod (copy)
                local u7 = true;
                task.delay(1.25, function() -- Line: 41
                    -- upvalues: u7 (ref)
                    u7 = false;
                end);
                local cleanup = p6.cleanup;
                local Char = p6.Char;
                local u8 = script.RealAssets["Energy Barrage"];

                local function _(p9) -- Line: 48
                    -- upvalues: u8 (copy), cleanup (copy)
                    local v10 = u8[p9]:Clone();
                    v10.Parent = workspace.Thrown;
                    v10.Anchored = true;
                    v10.CanCollide = false;
                    table.insert(cleanup, v10);
                    game.Debris:AddItem(v10, 5);

                    return v10;
                end;

                local u11 = u8.Flare:Clone();
                u11.Parent = workspace.Thrown;
                u11.Anchored = true;
                u11.CanCollide = false;
                table.insert(cleanup, u11);
                game.Debris:AddItem(u11, 5);
                local Part = u11.Part;
                u11.Anchored = false;
                Part.Part0 = Char["Right Arm"];
                Part.Part1 = u11;
                Part.Parent = Char["Right Arm"];
                local u12 = u8.Shadows:Clone();
                u12.Parent = workspace.Thrown;
                u12.Anchored = true;
                u12.CanCollide = false;
                table.insert(cleanup, u12);
                game.Debris:AddItem(u12, 5);
                local u13 = u8.Blast:Clone();
                u13.Parent = workspace.Thrown;
                u13.Anchored = true;
                u13.CanCollide = false;
                table.insert(cleanup, u13);
                game.Debris:AddItem(u13, 5);
                local PrimaryPart = Char.PrimaryPart;
                u12.CFrame = PrimaryPart.CFrame * CFrame.new(
                    0.366658211,
                    -0.647371531,
                    -0.0279288292,
                    1,
                    0,
                    0,
                    0,
                    0.954035819,
                    0.299692631,
                    0,
                    -0.299692631,
                    0.954035819
                );
                u13.CFrame = PrimaryPart.CFrame * CFrame.new(-0.0279541016, -2.68310118, -4.47197533, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                local u14 = {};

                for _, child in pairs(u8.meshco2:GetChildren()) do
                    local v15 = child:Clone();
                    v15.Parent = workspace.Thrown;
                    game.Debris:AddItem(v15, 5);
                    table.insert(cleanup, v15);
                    local v16 = {
                        Mesh1 = CFrame.new(
                            0.0567238331,
                            -3.10474038,
                            -5.71570921,
                            -0.0972452834,
                            -0.0344095677,
                            0.994665444,
                            -0.59640193,
                            0.802103937,
                            -0.0305602588,
                            -0.796773493,
                            -0.596192122,
                            -0.0985228345
                        ),
                        Mesh2 = CFrame.new(0.0790758133, -3.74736953, -4.53130436, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                        Mesh3 = CFrame.new(
                            0.319773912,
                            0.860762358,
                            0.635813951,
                            0,
                            0,
                            -1,
                            -0.880613863,
                            0.473834604,
                            0,
                            0.473834604,
                            0.880613863,
                            0
                        )
                    };
                    v15:SetPrimaryPartCFrame(PrimaryPart.CFrame * v16[tostring(v15)]);
                    table.insert(u14, v15);
                end;

                local function v17() -- Line: 91
                    -- upvalues: u12 (copy), u13 (copy), u11 (copy), emitAll (ref), u14 (copy), meshesMod (ref)
                    for _, v in pairs({ u12, u13, u11 }) do
                        emitAll(v);
                    end;

                    local SpotLight = u13.Light.SpotLight;
                    SpotLight.Brightness = 23;
                    game:GetService("TweenService"):Create(SpotLight, TweenInfo.new(0.6, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();

                    for _, v in pairs(u14) do
                        meshesMod(v.Start);
                    end;
                end;

                local v18 = tick();

                while task.wait(0.1) and (tick() - v18 < 1.5 and (u7 and (u11 and u11.Parent))) do
                    v17();

                    if Char == game.Players.LocalPlayer.Character or p6.targChar == game.Players.LocalPlayer.Character then
                        shared.addshake(2);
                    end;
                end;
            end
        }
    };
end;