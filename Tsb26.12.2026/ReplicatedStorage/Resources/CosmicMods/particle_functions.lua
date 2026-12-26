-- ModuleScript: particle_functions
-- Path: ReplicatedStorage/Resources/CosmicMods/particle_functions

-- Decompiled with Potassium's decompiler.

return {
    SetTimeScale = function(p1: any, p2: number) -- Line: 6, Name: SetTimeScale
        if typeof(p1) == "Instance" then
            p1 = p1:GetDescendants();
        end;

        for _, v in p1 do
            if v:IsA("ParticleEmitter") then
                v.TimeScale = p2;
            end;
        end;
    end,

    Enable = function(p3: userdata, p4: boolean, p5: boolean, p6: boolean) -- Line: 14, Name: Enable
        if not p3 then
            warn("⚠️ VFXModule.EffectToggle: EffectPart is nil!");

            return;
        end;

        if p6 then
            for _, descendant in pairs(p3:GetDescendants()) do
                if descendant:IsA("Beam") and not p5 then
                    descendant.Enabled = p4 or false;
                end;
            end;

            return;
        end;

        for _, descendant in pairs(p3:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = p4 or false;
            end;
        end;
    end,

    Emit = function(p7: userdata, p8: number, p9: number) -- Line: 35, Name: Emit
        if p8 and p8 > 0 then
            for i = 1, p8 do
                local _ = i;

                for _, descendant in pairs(p7:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        local Attribute = descendant:GetAttribute("EmitDelay");
                        local Attribute2 = descendant:GetAttribute("EmitCount");
                        local Attribute3 = descendant:GetAttribute("EmitDuration");

                        if Attribute3 then
                            descendant.Enabled = true;
                            task.delay(Attribute3, function() -- Line: 47
                                -- upvalues: descendant (copy)
                                descendant.Enabled = false;
                            end);
                        end;

                        if Attribute then
                            task.delay(Attribute, function() -- Line: 53
                                -- upvalues: Attribute2 (copy), descendant (copy)
                                if Attribute2 and Attribute2 > 0 then
                                    descendant:Emit(Attribute2);
                                end;
                            end);
                        elseif Attribute2 and Attribute2 > 0 then
                            descendant:Emit(Attribute2);
                        end;
                    end;
                end;

                task.wait(p9);
            end;

            return;
        end;

        for _, descendant in pairs(p7:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local Attribute = descendant:GetAttribute("EmitDelay");
                local Attribute2 = descendant:GetAttribute("EmitCount");
                local Attribute3 = descendant:GetAttribute("EmitDuration");

                if Attribute3 then
                    descendant.Enabled = true;
                    task.delay(Attribute3, function() -- Line: 75
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end);
                end;

                if Attribute then
                    task.delay(Attribute, function() -- Line: 81
                        -- upvalues: Attribute2 (copy), descendant (copy)
                        if Attribute2 and Attribute2 > 0 then
                            descendant:Emit(Attribute2);
                        end;
                    end);
                elseif Attribute2 and Attribute2 > 0 then
                    descendant:Emit(Attribute2);
                end;
            end;
        end;
    end
};