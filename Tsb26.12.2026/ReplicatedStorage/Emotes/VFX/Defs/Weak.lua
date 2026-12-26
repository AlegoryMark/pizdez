-- ModuleScript: Weak
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Weak

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local emitAll = p1.emitAll;

    return {
        ManualVfxMarkers = {
            start = function(p2) -- Line: 6
                -- upvalues: script (copy)
                local Humiliation = script.RealAssets.Humiliation;
                local Char = p2.Char;
                local cleanup = p2.cleanup;

                for _, child in pairs(Humiliation:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        local v3 = child:Clone();
                        v3:SetAttribute("HumiliationSpeed", true);
                        v3.Parent = Char["Right Arm"];
                        game.Debris:AddItem(v3, 5);
                        table.insert(cleanup, v3);
                    end;
                end;

                local u4 = Humiliation.Part.Punchbarrage:Clone();
                u4:SetAttribute("CleanupVfx", true);
                u4.Parent = p2.targChar.Head;
                game.Debris:AddItem(u4, 5);
                table.insert(cleanup, u4);

                if Char ~= game.Players.LocalPlayer.Character and p2.targChar ~= game.Players.LocalPlayer.Character then
                    return;
                end;

                local u5 = tick();
                spawn(function() -- Line: 31
                    -- upvalues: u5 (copy), u4 (copy)
                    while task.wait(0.01) and (tick() - u5 < 1.075 and u4) do
                        if not u4.Parent then
                            return;
                        end;

                        shared.addshake(0.65);
                    end;
                end);
            end,

            stop = function(p6) -- Line: 42
                local Char = p6.Char;
                local cleanup = p6.cleanup;
                local v8 = (function(p7) -- Line: 44
                    -- upvalues: cleanup (copy)
                    for _, v in pairs(cleanup) do
                        if tostring(v) ~= "Connection" and (typeof(v) ~= "thread" and (v:IsA("Attachment") and (tostring(v) == p7 and v:GetAttribute("CleanupVfx")))) then
                            return v;
                        end;
                    end;
                end)("Punchbarrage");

                if v8 then
                    for _, descendant in pairs(v8:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    game.Debris:AddItem(v8, 2);
                end;

                for _, child in pairs(Char["Right Arm"]:GetChildren()) do
                    if child.Name:find("Speedlines") and child:GetAttribute("HumiliationSpeed") then
                        child.Enabled = false;
                        task.delay(1, function() -- Line: 70
                            -- upvalues: child (copy)
                            if child and child.Parent then
                                return child:Destroy();
                            end;
                        end);
                    end;
                end;
            end,

            crack = function(p9) -- Line: 79
                -- upvalues: script (copy), emitAll (copy)
                local _ = p9.Char;
                local _ = p9.cleanup;
                local v10 = script.RealAssets.Humiliation.Part.Necksnap:Clone();
                v10.Parent = p9.targChar.Head;
                game.Debris:AddItem(v10, 10);
                emitAll(v10);
            end
        }
    };
end;