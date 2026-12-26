-- ModuleScript: ToggleFX
-- Path: ReplicatedStorage/Emotes/VFX/Lib2/ToggleFX

-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 1
    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p2;
        end;
    end;
end;