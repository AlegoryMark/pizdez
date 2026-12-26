-- ModuleScript: Wipe
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Wipe

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    return {
        ManualVfxMarkers = {
            laser = function(p2) -- Line: 4
                local v3 = p2.Char:FindFirstChild("forget device");

                for _, descendant in pairs(v3:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end
        },
        CutsceneData = {
            Anim = 101909265258573,
            NoLerpAfter = true,
            From = "HumanoidRootPart",
            Offset = CFrame.new(3, -0.75, -2.85) * CFrame.Angles(0, -1.5707963267948966, 0)
        }
    };
end;