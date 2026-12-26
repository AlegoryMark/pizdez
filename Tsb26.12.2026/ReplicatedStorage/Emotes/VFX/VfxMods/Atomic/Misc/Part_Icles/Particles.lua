-- ModuleScript: Particles
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Atomic/Misc/Part_Icles/Particles

-- Decompiled with Potassium's decompiler.

local u5 = {
    Emit = function(p1: userdata) -- Line: 2
        for _, descendant in p1:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                task.delay(descendant:GetAttribute("EmitDelay") or 0.001, function() -- Line: 5
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            end;
        end;
    end,

    EnableEmit = function(u2) -- Line: 11
        task.spawn(function() -- Line: 12
            -- upvalues: u2 (copy)
            for _, descendant in u2:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    if descendant:GetAttribute("EmitCount") then
                        task.delay(descendant:GetAttribute("EmitDelay") or 0.001, function() -- Line: 16
                            -- upvalues: descendant (copy)
                            descendant:Emit(descendant:GetAttribute("EmitCount"));
                        end);
                    end;

                    if descendant:GetAttribute("EmitDuration") then
                        task.delay(descendant:GetAttribute("EmitDelay") or 0.001, function() -- Line: 21
                            -- upvalues: descendant (copy)
                            descendant.Enabled = true;
                            task.wait(descendant:GetAttribute("EmitDuration"));
                            descendant.Enabled = false;
                        end);
                    end;
                end;

                if descendant:IsA("Trail") and descendant:GetAttribute("EmitDuration") then
                    task.delay(descendant:GetAttribute("EmitDelay") or 0.001, function() -- Line: 30
                        -- upvalues: descendant (copy)
                        descendant.Enabled = true;
                        task.wait(descendant:GetAttribute("EmitDuration"));
                        descendant.Enabled = false;
                    end);
                end;
            end;
        end);
    end,

    EmitTrail = function(u3: userdata) -- Line: 41
        if u3:GetAttribute("EmitDuration") then
            task.delay(u3:GetAttribute("EmitDelay") or 0.001, function() -- Line: 43
                -- upvalues: u3 (copy)
                u3.Enabled = true;
                task.wait(u3:GetAttribute("EmitDuration"));
                u3.Enabled = false;
            end);
        end;
    end,

    EnableEmitSingle = function(u4: userdata) -- Line: 51
        task.spawn(function() -- Line: 52
            -- upvalues: u4 (copy)
            if u4:IsA("Trail") and u4:GetAttribute("EmitDuration") then
                task.delay(u4:GetAttribute("EmitDelay") or 0.001, function() -- Line: 55
                    -- upvalues: u4 (ref)
                    u4.Enabled = true;
                    task.wait(u4:GetAttribute("EmitDuration"));
                    u4.Enabled = false;
                end);
            end;

            if u4:IsA("ParticleEmitter") then
                if u4:GetAttribute("EmitCount") then
                    task.delay(u4:GetAttribute("EmitDelay") or 0.001, function() -- Line: 64
                        -- upvalues: u4 (ref)
                        u4:Emit(u4:GetAttribute("EmitCount"));
                    end);
                end;

                if u4:GetAttribute("EmitDuration") then
                    task.delay(u4:GetAttribute("EmitDelay") or 0.001, function() -- Line: 69
                        -- upvalues: u4 (ref)
                        u4.Enabled = true;
                        task.wait(u4:GetAttribute("EmitDuration"));
                        u4.Enabled = false;
                    end);
                end;
            end;
        end);
    end
};

function u5.EnableEmitChildrenAndRepeatForAttachments(u6) -- Line: 79
    -- upvalues: u5 (copy)
    task.spawn(function() -- Line: 80
        -- upvalues: u6 (copy), u5 (ref)
        for _, child in u6:GetChildren() do
            u5.EnableEmitSingle(child);

            if child:IsA("Attachment") then
                u5.EnableEmitChildrenAndRepeatForAttachments(child);
            end;
        end;
    end);
end;

return u5;