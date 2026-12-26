-- ModuleScript: Stone Slayer
-- Path: ReplicatedStorage/Emotes/Defs/Stone Slayer

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 75268200346625,
        Stun = "Freeze",
        KillEmote = true,
        Limited = true,
        HideWeapon = true,
        Cooldown = 11,

        Startup = function(p8, p9, p10) -- Line: 11, Name: Startup
            -- upvalues: u2 (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "RootAnchor",
                Parent = u2
            }, 15);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
        end
    };
end;