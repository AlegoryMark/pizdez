-- ModuleScript: Lightning Blitz
-- Path: ReplicatedStorage/Emotes/Defs/Lightning Blitz

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 101532381158436,
        HideWeapon = true,
        Preview = 97599293604082,
        Stun = "Freeze",
        KillEmote = true,
        Limited = true,
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 17, Name: Startup
            -- upvalues: u2 (copy)
            table.insert(p8, shared.cfolder({
                Name = "RootAnchor",
                Parent = u2
            }));
        end
    };
end;