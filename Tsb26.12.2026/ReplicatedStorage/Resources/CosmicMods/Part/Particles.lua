-- ModuleScript: Particles
-- Path: ReplicatedStorage/Resources/CosmicMods/Part/Particles

-- Decompiled with Potassium's decompiler.

local u3 = {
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
                if descendant:IsA("Beam") then
                    task.delay(descendant:GetAttribute("EmitDelay") or 0.001, function() -- Line: 15
                        -- upvalues: descendant (copy)
                        descendant.Enabled = true;
                        task.wait(descendant:GetAttribute("EmitDuration"));
                        descendant.Enabled = false;
                    end);
                end;

                if descendant:IsA("ParticleEmitter") then
                    if descendant:GetAttribute("EmitCount") then
                        task.delay(descendant:GetAttribute("EmitDelay") or 0.001, function() -- Line: 23
                            -- upvalues: descendant (copy)
                            descendant:Emit(descendant:GetAttribute("EmitCount"));
                        end);
                    end;

                    if descendant:GetAttribute("EmitDuration") then
                        task.delay(descendant:GetAttribute("EmitDelay") or 0.001, function() -- Line: 28
                            -- upvalues: descendant (copy)
                            descendant.Enabled = true;
                            task.wait(descendant:GetAttribute("EmitDuration"));
                            descendant.Enabled = false;
                        end);
                    end;
                end;
            end;
        end);
    end
};

function u3.EnableEmitChildrenAndRepeatForAttachments(u4) -- Line: 39
    -- upvalues: u3 (copy)
    task.spawn(function() -- Line: 40
        -- upvalues: u4 (copy), u3 (ref)
        for _, child in u4:GetChildren() do
            if child:IsA("Beam") then
                task.delay(child:GetAttribute("EmitDelay") or 0.001, function() -- Line: 43
                    -- upvalues: child (copy)
                    child.Enabled = true;
                    task.wait(child:GetAttribute("EmitDuration"));
                    child.Enabled = false;
                end);
            end;

            if child:IsA("ParticleEmitter") then
                if child:GetAttribute("EmitCount") then
                    task.delay(child:GetAttribute("EmitDelay") or 0.001, function() -- Line: 51
                        -- upvalues: child (copy)
                        child:Emit(child:GetAttribute("EmitCount"));
                    end);
                end;

                if child:GetAttribute("EmitDuration") then
                    task.delay(child:GetAttribute("EmitDelay") or 0.001, function() -- Line: 56
                        -- upvalues: child (copy)
                        child.Enabled = true;
                        task.wait(child:GetAttribute("EmitDuration"));
                        child.Enabled = false;
                    end);
                end;
            end;

            if child:IsA("Attachment") then
                u3.EnableEmitChildrenAndRepeatForAttachments(child);
            end;
        end;
    end);
end;

function u3.EnableEmitSingle(u5) -- Line: 72
    task.spawn(function() -- Line: 73
        -- upvalues: u5 (copy)
        if u5:IsA("ParticleEmitter") then
            if u5:IsA("Beam") then
                task.delay(u5:GetAttribute("EmitDelay") or 0.001, function() -- Line: 76
                    -- upvalues: u5 (ref)
                    u5.Enabled = true;
                    task.wait(u5:GetAttribute("EmitDuration"));
                    u5.Enabled = false;
                end);
            end;

            if u5:IsA("ParticleEmitter") then
                if u5:GetAttribute("EmitCount") then
                    task.delay(u5:GetAttribute("EmitDelay") or 0.001, function() -- Line: 84
                        -- upvalues: u5 (ref)
                        u5:Emit(u5:GetAttribute("EmitCount"));
                    end);
                end;

                if u5:GetAttribute("EmitDuration") then
                    task.delay(u5:GetAttribute("EmitDelay") or 0.001, function() -- Line: 89
                        -- upvalues: u5 (ref)
                        u5.Enabled = true;
                        task.wait(u5:GetAttribute("EmitDuration"));
                        u5.Enabled = false;
                    end);
                end;
            end;
        end;
    end);
end;

return u3;