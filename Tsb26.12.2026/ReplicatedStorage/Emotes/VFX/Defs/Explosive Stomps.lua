-- ModuleScript: Explosive Stomps
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Explosive Stomps

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local emitAll = p1.emitAll;
    local parent = p1.parent;
    local shake = p1.shake;

    return {
        CanRotate = true,
        DontDisconnectMarkers = true,
        ManualVfxMarkers = {
            stomp = function(u2) -- Line: 8
                -- upvalues: script (copy), shake (copy), parent (copy), emitAll (copy)
                local Char = u2.Char;
                local _ = u2.cleanup;
                local u3 = script.RealAssets["Explosive Stomps"];

                if u2.stompcount then
                    u2.stompcount = u2.stompcount + 1;
                else
                    u2.stompcount = 1;
                end;

                local function _(p4, p5) -- Line: 19
                    local WeldConstraint = Instance.new("WeldConstraint");
                    WeldConstraint.Parent = p4;
                    WeldConstraint.Part0 = p4;
                    WeldConstraint.Part1 = p5.PrimaryPart;
                end;

                if u2.stompcount ~= 2 then
                    shake({ Char, u2.targChar }, 2 + u2.stompcount / 10);
                end;

                ({
                    function() -- Line: 40
                        -- upvalues: parent (ref), Char (copy), u3 (copy), u2 (copy), emitAll (ref)
                        local v6 = parent(Char, u3.NormalImpact);
                        table.insert(u2.cleanup, v6);
                        emitAll(v6);
                        local WeldConstraint = Instance.new("WeldConstraint");
                        WeldConstraint.Parent = v6;
                        WeldConstraint.Part0 = v6;
                        WeldConstraint.Part1 = Char.PrimaryPart;
                        u2.first = v6;
                    end,

                    function() -- Line: 48
                        -- upvalues: parent (ref), Char (copy), u3 (copy), u2 (copy), emitAll (ref), shake (ref)
                        local u7 = parent(Char, u3.ImpactEnabled);
                        table.insert(u2.cleanup, u7);
                        emitAll(u7);
                        local WeldConstraint = Instance.new("WeldConstraint");
                        WeldConstraint.Parent = u7;
                        WeldConstraint.Part0 = u7;
                        WeldConstraint.Part1 = Char.PrimaryPart;

                        for _, descendant in pairs(u7:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 56
                                    -- upvalues: descendant (copy)
                                    descendant.Enabled = true;
                                end);
                            end;
                        end;

                        u2.impactenabled = u7;
                        spawn(function() -- Line: 64
                            -- upvalues: u7 (copy), u2 (ref), shake (ref), Char (ref)
                            local v8 = tick();

                            while task.wait(0.015) and (tick() - v8 < 3 and (u7 and u7.Parent)) do
                                if u2.stophere then
                                    return;
                                end;

                                shake({ Char, u2.targChar }, 1);
                            end;
                        end);
                    end,

                    function() -- Line: 79
                        -- upvalues: u2 (copy)
                        u2.stophere = true;

                        for _, descendant in pairs(u2.impactenabled:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 84
                                    -- upvalues: descendant (copy)
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                    descendant.Enabled = false;
                                end);
                            end;
                        end;
                    end,

                    function() -- Line: 92
                        -- upvalues: u2 (copy)
                        for _, descendant in pairs(u2.first:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 95
                                    -- upvalues: descendant (copy)
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end);
                            end;
                        end;
                    end,

                    function() -- Line: 102
                        -- upvalues: emitAll (ref), u2 (copy)
                        emitAll(u2.first);
                    end,

                    function() -- Line: 105
                        -- upvalues: emitAll (ref), u2 (copy)
                        emitAll(u2.first);
                    end,

                    function() -- Line: 109
                        -- upvalues: parent (ref), Char (copy), u3 (copy), u2 (copy), emitAll (ref)
                        local v9 = parent(Char, u3.Impact2);
                        table.insert(u2.cleanup, v9);
                        emitAll(v9);
                        local WeldConstraint = Instance.new("WeldConstraint");
                        WeldConstraint.Parent = v9;
                        WeldConstraint.Part0 = v9;
                        WeldConstraint.Part1 = Char.PrimaryPart;

                        for _, descendant in pairs(v9:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 117
                                    -- upvalues: descendant (copy)
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end);
                            end;
                        end;
                    end
                })[u2.stompcount]();
            end,

            laststomp = function(p10) -- Line: 129
                -- upvalues: script (copy), parent (copy), emitAll (copy)
                local v11 = parent(p10.Char, script.RealAssets["Explosive Stomps"].LastImpact);
                emitAll(v11);

                for _, descendant in pairs(v11:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        task.spawn(function() -- Line: 139
                            -- upvalues: descendant (copy)
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end);
                    end;
                end;
            end
        }
    };
end;