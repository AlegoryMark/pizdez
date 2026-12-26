-- ModuleScript: Final Bomb
-- Path: ReplicatedStorage/Emotes/Defs/Final Bomb

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 86437995118613,
        Stun = "Freeze",
        KillEmote = true,
        Limited = true,
        Cooldown = 11,
        Preview = 132667596929569,

        Startup = function(p8, p9, p10) -- Line: 11, Name: Startup
            -- upvalues: u2 (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "RootAnchor",
                Parent = u2
            }, 15);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
            task.delay(10.725, function() -- Line: 17
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                if shared_cfolder_ret and shared_cfolder_ret.Parent then
                    for _, v in pairs(u2.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://86437995118613" then
                            v:Stop(0.5);
                        end;
                    end;
                end;
            end);
        end
    };
end;