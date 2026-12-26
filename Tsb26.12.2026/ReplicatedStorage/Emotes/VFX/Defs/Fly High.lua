-- ModuleScript: Fly High
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Fly High

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        Tasks = {
            [2.35] = function(p2) -- Line: 5
                -- upvalues: script (copy)
                local Char = p2.Char;
                local cleanup = p2.cleanup;
                local u3 = script.RealAssets["To Brazil"].Portall:Clone();
                table.insert(cleanup, u3);
                game.Debris:AddItem(u3, 7);
                u3.Parent = Char;
                local v4 = u3:FindFirstChildOfClass("Weld");
                table.insert(cleanup, v4);
                game.Debris:AddItem(v4, 7);
                v4.Part0 = Char.PrimaryPart;
                v4.Part1 = u3;
                v4.Parent = Char.PrimaryPart;

                for _, child in pairs(u3.Enable:GetChildren()) do
                    if child.Name ~= "BR" then
                        shared.smartEmit(child, child:GetAttribute("EmitCount"));
                    end;
                end;

                local task_delay_ret = task.delay(2, function() -- Line: 27
                    -- upvalues: u3 (copy), cleanup (copy)
                    if not (u3 and u3.Parent) then
                        return;
                    end;

                    local function d(p5) -- Line: 33
                        -- upvalues: u3 (ref)
                        for _, descendant in pairs(u3:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") and descendant.Parent.Name:find("Attachment") and (not p5 or descendant.Parent.Name == "Attachment") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount") / 1.25);
                            end;
                        end;
                    end;

                    d();
                    local task_delay_ret = task.delay(1.15, function() -- Line: 46
                        -- upvalues: u3 (ref), d (copy)
                        local function cal(p6) -- Line: 47
                            -- upvalues: u3 (ref)
                            for _, child in pairs(u3:GetChildren()) do
                                if tostring(child) == p6 then
                                    for _, child2 in pairs(child:GetChildren()) do
                                        child2.Enabled = false;
                                    end;
                                end;
                            end;
                        end;

                        for _, v in pairs({ "Beam", "MainPortal" }) do
                            cal(v);
                        end;

                        task.delay(0.1, function() -- Line: 58
                            -- upvalues: u3 (ref), d (ref)
                            if u3 and u3.Parent then
                                shared.smartEmit(u3.Enable.BR, 1);
                                d(true);
                            end;
                        end);
                    end);
                    table.insert(cleanup, task_delay_ret);
                end);
                table.insert(cleanup, task_delay_ret);
            end
        },
        CutsceneData = {
            Anim = 85939913851851,
            From = "HumanoidRootPart",
            ActualPart = "camera",
            Offset = CFrame.new(0, -2.5, 0) * CFrame.Angles(0, 3.141592653589793, 0),
            SpecificRig = script.Assets.CamRigWithLetterBox2
        }
    };
end;