-- ModuleScript: Flower Bomb
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Flower Bomb

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local markerBind = p1.markerBind;
    local parent = p1.parent;
    local shake = p1.shake;

    return {
        StartupFunction = function(u2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy), parent (copy), shake (copy), markerBind (copy)
            local Char = u2.Char;
            local _ = u2.Char.PrimaryPart;
            local targChar = u2.targChar;
            local cleanup = u2.cleanup;
            local RealAnim = u2.RealAnim;
            local FlowerBomb = script.RealAssets.FlowerBomb;
            local u3;

            if targChar:FindFirstChild("Rose") then
                u3 = nil;
            else
                local v4 = FlowerBomb.Rose:Clone();
                u3 = v4;
                game.Debris:AddItem(v4, 6);
                v4.Parent = targChar;
                v4.Sappling.Anchored = false;
                local SapplingE = v4.SapplingE;
                SapplingE.Parent = targChar.PrimaryPart;
                SapplingE.Part0 = targChar.PrimaryPart;
                SapplingE.Part1 = v4.Sappling;
                SapplingE.Name = "Sappling";
            end;

            markerBind({
                DontDisconnectMarkers = false,
                anim = RealAnim,
                markers = {
                    a = function() -- Line: 35
                        -- upvalues: parent (ref), Char (copy), FlowerBomb (copy), cleanup (copy)
                        local v5 = parent(Char, FlowerBomb.GroundSmoke1);
                        table.insert(cleanup, v5);
                        game.Debris:AddItem(v5, 5);

                        for _, descendant in pairs(v5:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 42
                                    -- upvalues: descendant (copy)
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end);
                            end;
                        end;
                    end,

                    b = function() -- Line: 48
                        -- upvalues: parent (ref), Char (copy), FlowerBomb (copy), cleanup (copy)
                        local v6 = parent(Char, FlowerBomb.Brush);
                        table.insert(cleanup, v6);
                        game.Debris:AddItem(v6, 5);

                        for _, descendant in pairs(v6:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 55
                                    -- upvalues: descendant (copy)
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end);
                            end;
                        end;
                    end,

                    c = function() -- Line: 62
                        -- upvalues: parent (ref), Char (copy), FlowerBomb (copy), cleanup (copy)
                        local v7 = parent(Char, FlowerBomb.Smell);
                        table.insert(cleanup, v7);
                        game.Debris:AddItem(v7, 5);

                        for _, descendant in pairs(v7:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 69
                                    -- upvalues: descendant (copy)
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end);
                            end;
                        end;
                    end,

                    d = function() -- Line: 75
                        -- upvalues: shake (ref), Char (copy), u2 (copy), parent (ref), FlowerBomb (copy), cleanup (copy)
                        shake({ Char, u2.CutsceneBind }, 3);
                        local v8 = parent(Char, FlowerBomb.Slam);
                        table.insert(cleanup, v8);
                        game.Debris:AddItem(v8, 5);

                        for _, descendant in pairs(v8:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 83
                                    -- upvalues: descendant (copy)
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end);
                            end;
                        end;
                    end,

                    e = function() -- Line: 89
                        -- upvalues: shake (ref), Char (copy), u2 (copy), FlowerBomb (copy), u3 (ref), parent (ref), cleanup (copy)
                        shake({ Char, u2.CutsceneBind }, 2);

                        for _, v in pairs({ FlowerBomb.Slam, u3 }) do
                            local v9;

                            if v == u3 then
                                v9 = u3;
                            else
                                v9 = parent(Char, v);
                                table.insert(cleanup, v9);
                                game.Debris:AddItem(v9, 5);
                            end;

                            for _, descendant in pairs(v9:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    task.spawn(function() -- Line: 105
                                        -- upvalues: descendant (copy)
                                        shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                    end);
                                end;
                            end;
                        end;
                    end,

                    f = function() -- Line: 115
                        -- upvalues: shake (ref), Char (copy), u2 (copy), FlowerBomb (copy), parent (ref), cleanup (copy), u3 (ref)
                        shake({ Char, u2.CutsceneBind }, 5);

                        for _, v in pairs({ FlowerBomb.Snap, FlowerBomb.HeadExplode }) do
                            local v10 = parent(Char, v);
                            table.insert(cleanup, v10);
                            game.Debris:AddItem(v10, 5);

                            for _, descendant in pairs(v10:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    task.spawn(function() -- Line: 125
                                        -- upvalues: descendant (copy)
                                        shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                    end);
                                end;
                            end;
                        end;

                        if u3 then
                            u3:Destroy("");
                        end;
                    end
                },
                sendingdata = u2,
                cleanup = cleanup
            });
        end
    };
end;