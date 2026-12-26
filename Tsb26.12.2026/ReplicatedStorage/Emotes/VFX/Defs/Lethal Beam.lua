-- ModuleScript: Lethal Beam
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Lethal Beam

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local shake = p1.shake;
    local ts = p1.ts;

    return {
        Tasks = { function(p2) -- Line: 6
                -- upvalues: script (copy), ts (copy), shake (copy)
                local Char = p2.Char;
                local cleanup = p2.cleanup;
                local v3 = script.RealAssets["Lethal Beam"];
                local u4 = v3.Part.Charge:Clone();
                u4:SetAttribute("Beam", true);
                table.insert(cleanup, u4);
                game.Debris:AddItem(u4, 10);
                u4.Parent = Char.Head;
                local v5 = v3.Light:Clone();
                table.insert(cleanup, v5);
                game.Debris:AddItem(v5, 10);
                v5.Parent = Char.Head;
                ts:Create(v5, TweenInfo.new(1), {
                    Brightness = 5
                }):Play();
                v5.Name = "lethalbeamlight";
                local targChar = p2.targChar;
                spawn(function() -- Line: 33
                    -- upvalues: u4 (copy), Char (copy), shake (ref), targChar (copy)
                    local v6 = tick();

                    while task.wait(0.01) and (u4 and (u4.Parent and (workspace.Live:FindFirstChild((tostring(Char))) and tick() - v6 <= 0.9))) do
                        shake({ Char, targChar }, 0.25);
                    end;
                end);
            end, function(p7) -- Line: 50
                -- upvalues: script (copy), shake (copy), ts (copy)
                local Char = p7.Char;
                local targChar = p7.targChar;
                local cleanup = p7.cleanup;
                local u8 = script.RealAssets["Lethal Beam"];
                local u9 = u8.Part.Ground:Clone();
                table.insert(cleanup, u9);
                game.Debris:AddItem(u9, 10);
                u9.Parent = Char.PrimaryPart;
                local u10 = nil;
                spawn(function() -- Line: 68
                    -- upvalues: u9 (copy), Char (copy), shake (ref), targChar (copy)
                    local v11 = tick();

                    while task.wait(0.01) and (u9 and (u9.Parent and (workspace.Live:FindFirstChild((tostring(Char))) and tick() - v11 <= 0.85))) do
                        shake({ Char, targChar }, 1);
                    end;
                end);
                local task_delay_ret = task.delay(0.01, function() -- Line: 83
                    -- upvalues: u9 (copy), u8 (copy), u10 (ref), cleanup (copy), Char (copy)
                    if not (u9 and u9.Parent) then
                        return;
                    end;

                    local v12 = u8.Part.Beam:Clone();
                    u10 = v12;
                    table.insert(cleanup, v12);
                    game.Debris:AddItem(v12, 10);
                    v12.Parent = Char.PrimaryPart;
                end);
                table.insert(cleanup, task_delay_ret);
                local task_delay_ret2 = task.delay(0.35, function() -- Line: 97
                    -- upvalues: u9 (copy), u9 (copy)
                    if not (u9 and u9.Parent) then
                        return;
                    end;

                    for _, child in pairs(u9:GetChildren()) do
                        child.Enabled = false;
                    end;
                end);
                table.insert(cleanup, task_delay_ret2);
                local task_delay_ret3 = task.delay(0.8199999999999998, function() -- Line: 107
                    -- upvalues: u9 (copy), u10 (ref), Char (copy), ts (ref)
                    if not (u9 and u9.Parent) then
                        return;
                    end;

                    if u10 then
                        for _, child in pairs(u10:GetChildren()) do
                            if child:IsA("Beam") or child:IsA("ParticleEmitter") then
                                child.Enabled = false;
                            end;
                        end;

                        local lethalbeamlight = Char.Head:FindFirstChild("lethalbeamlight");

                        if lethalbeamlight then
                            ts:Create(lethalbeamlight, TweenInfo.new(0.65), {
                                Brightness = 0
                            }):Play();
                        end;

                        local Charge = Char.Head:FindFirstChild("Charge");

                        if Charge and (Charge:IsA("Attachment") and Charge:GetAttribute("Beam")) then
                            for _, child in pairs(Charge:GetChildren()) do
                                child.Enabled = false;
                            end;

                            game.Debris:AddItem(Charge, 1);
                        end;
                    end;
                end);
                table.insert(cleanup, task_delay_ret3);
            end }
    };
end;