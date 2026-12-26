-- ModuleScript: slice combo
-- Path: ReplicatedStorage/Emotes/VFX/Defs/slice combo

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
            slice = function(u2) -- Line: 9
                -- upvalues: script (copy), parent (copy), emitAll (copy), shake (copy)
                local function v4() -- Line: 10
                    -- upvalues: u2 (copy), script (ref), parent (ref), emitAll (ref)
                    local Char = u2.Char;
                    local SliceCombo = script.RealAssets.SliceCombo;

                    for _, v in pairs({ SliceCombo.cleave1, SliceCombo.smokesuku }) do
                        local v3 = parent(Char, v);
                        table.insert(u2.cleanup, v3);
                        emitAll(v3);
                    end;
                end;

                v4();
                u2.realfunction = v4;
                shake({ u2.targChar, u2.Char }, 1.35);
            end,

            tar = function(p5) -- Line: 32
                -- upvalues: script (copy), parent (copy)
                if p5.tar then
                    for _, child in pairs(p5.tar:GetChildren()) do
                        child.Enabled = false;
                    end;

                    return;
                end;

                local Char = p5.Char;
                local v6 = parent(Char, script.RealAssets.SliceCombo.tar2);
                table.insert(p5.cleanup, v6);
                local WeldConstraint = Instance.new("WeldConstraint");
                WeldConstraint.Part0 = Char.PrimaryPart;
                WeldConstraint.Part1 = v6;
                WeldConstraint.Parent = v6;
                p5.tar = v6;
            end,

            chop = function(u7) -- Line: 54
                -- upvalues: script (copy), parent (copy), emitAll (copy)
                (function() -- Line: 57
                    -- upvalues: u7 (copy), script (ref), parent (ref), emitAll (ref)
                    local Char = u7.Char;
                    local SliceCombo = script.RealAssets.SliceCombo;

                    for _, v in pairs({ SliceCombo.final2, SliceCombo.finalcleave, SliceCombo.smokesuku2 }) do
                        local u8 = parent(Char, v);
                        table.insert(u7.cleanup, u8);

                        if tostring(v) == "final2" then
                            task.delay(0.053, function() -- Line: 69
                                -- upvalues: u8 (copy)
                                for _, descendant in pairs(u8:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end);
                        else
                            emitAll(u8);
                        end;
                    end;
                end)();
            end
        }
    };
end;