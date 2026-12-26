-- ModuleScript: Heart Strike
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Heart Strike

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local emitAll = p1.emitAll;
    local shake = p1.shake;

    return {
        TransparencyData = {
            DoTransparency = true,
            TransparencyTime = 1.95,
            FirstDelay = 1.8
        },
        ManualVfxMarkers = {
            TP = function(p2) -- Line: 12
                -- upvalues: shake (copy), script (copy), emitAll (copy)
                shake({ p2.targChar, p2.Char }, 2);
                local Char = p2.Char;
                local cleanup = p2.cleanup;
                local v3 = script.RealAssets["Heart Strike"].TP:Clone();
                game.Debris:AddItem(v3, 4);
                v3.Parent = workspace.Thrown;
                v3.CFrame = Char.PrimaryPart.CFrame;
                table.insert(cleanup, v3);
                emitAll(v3);
            end,

            TP1 = function(p4) -- Line: 30
                -- upvalues: shake (copy), script (copy), emitAll (copy)
                shake({ p4.targChar, p4.Char }, 2);
                local Char = p4.Char;
                local cleanup = p4.cleanup;
                local v5 = script.RealAssets["Heart Strike"].TP2:Clone();
                game.Debris:AddItem(v5, 4);
                v5.Parent = Char;
                v5.CFrame = Char.Torso.CFrame;
                table.insert(cleanup, v5);
                emitAll(v5);
                local v6 = script.RealAssets["Heart Strike"].RealLightning:Clone();
                table.insert(cleanup, v6);
                game.Debris:AddItem(v6, 5);
                v6.Parent = Char;
                local v7 = v6:FindFirstChildOfClass("Weld");
                v7.Part1 = v6;
                v7.Part0 = Char["Right Arm"];
            end,

            lightning = function(u8) -- Line: 56
                -- upvalues: shake (copy), script (copy)
                spawn(function() -- Line: 59
                    -- upvalues: shake (ref), u8 (copy)
                    local v9 = tick();

                    while task.wait(0.05) and tick() - v9 < 0.6 do
                        shake({ u8.targChar, u8.Char }, Random.new():NextNumber(1.25, 2.25));
                    end;
                end);
                local cleanup = u8.cleanup;
                local Char = u8.Char;
                local u10 = script.RealAssets["Heart Strike"].Shock:Clone();
                table.insert(cleanup, u10);
                game.Debris:AddItem(u10, 5);
                u10.Parent = workspace.Thrown;
                u10.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, 0, 3);
                task.delay(1.65, function() -- Line: 82
                    -- upvalues: u10 (copy), Char (copy)
                    if not (u10 and (not u10 or u10.Parent)) then
                        return;
                    end;

                    if Char:FindFirstChild("RealLightning") then
                        for _, descendant in pairs(Char.RealLightning:GetDescendants()) do
                            if descendant:IsA("Trail") or (descendant:IsA("ParticleEmitter") or descendant:IsA("Beam")) then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;

                    for _, descendant in pairs(u10:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
            end
        }
    };
end;