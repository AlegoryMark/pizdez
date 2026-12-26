-- ModuleScript: Blammed GF
-- Path: ReplicatedStorage/Emotes/Defs/Blammed GF

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        HideWeapon = true,
        Animation = 88367884740694,
        Looped = true,
        Stun = "Freeze",

        Startup = function(p8, p9) -- Line: 4, Name: Startup
            -- upvalues: u2 (copy)
            require(game.ServerScriptService.FNFSession).crowd(u2, p8, p9);
        end
    };
end;