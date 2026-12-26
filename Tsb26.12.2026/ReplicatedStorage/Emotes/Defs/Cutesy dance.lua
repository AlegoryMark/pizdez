-- ModuleScript: Cutesy dance
-- Path: ReplicatedStorage/Emotes/Defs/Cutesy dance

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 73174657281936,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://127463927508722",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9) -- Line: 11, Name: Startup
            p9:AdjustSpeed(1.0335431739171286);
        end
    };
end;