-- ModuleScript: ParticleEmitter
-- Path: ReplicatedStorage/Resources/LegacyReplication/MoonBezier/Utility/ParticleEmitter

-- Decompiled with Potassium's decompiler.

local u1 = {};

function u1.Emit(u2: userdata) -- Line: 5
    -- upvalues: u1 (copy)
    task.spawn(function() -- Line: 6
        -- upvalues: u2 (copy), u1 (ref)
        for _, child in ipairs(u2:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                local Attribute = child:GetAttribute("EmitDuration");

                if Attribute and Attribute > 0 then
                    child.Enabled = true;
                    task.delay(Attribute, function() -- Line: 12
                        -- upvalues: child (copy)
                        child.Enabled = false;
                    end);
                else
                    local Attribute2 = child:GetAttribute("EmitCount");

                    if Attribute2 then
                        local v3 = child:GetAttribute("EmitDelay") or 0;
                        task.delay(v3, function() -- Line: 21
                            -- upvalues: child (copy), Attribute2 (copy)
                            child:Emit(Attribute2);
                        end);
                    end;
                end;
            elseif child:IsA("Attachment") or (child:IsA("Folder") or (child:IsA("Model") or child:IsA("BasePart"))) then
                u1.Emit(child);
            end;
        end;
    end);
end;

return u1;