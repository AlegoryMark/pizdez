-- ModuleScript: Philly Nice
-- Path: ReplicatedStorage/Emotes/Defs/Philly Nice

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, u4, p5, p6, p7) -- Line: 1
    return {
        HideWeapon = true,
        Tag = "fnfblammed",
        Animation = 89086711725068,
        Looped = true,
        Stun = "Freeze",

        Startup = function(p8) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy), u2 (copy)
            if u4 then
                return;
            end;

            require(game.ServerScriptService.FNFSession).host(u2, p8, "Philly Nice");
        end,

        Dual = {
            DoBoth = false,
            Freeze = false,

            Callback = function(p9, p10, p11) -- Line: 15, Name: Callback
                if p11.done then
                    return;
                end;

                p11.done = true;
                require(game.ServerScriptService.FNFSession).begin(p10, p9, p11, "Philly Nice");
            end
        }
    };
end;