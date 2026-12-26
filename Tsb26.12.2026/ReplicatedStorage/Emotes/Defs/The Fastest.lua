-- ModuleScript: The Fastest
-- Path: ReplicatedStorage/Emotes/Defs/The Fastest

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 127846052734832,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",
        StunAttribute = 3,

        Startup = function(p8, p9) -- Line: 4, Name: Startup
            -- upvalues: u2 (copy)
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p8, Accessory);
            Accessory.Parent = u2;
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "The Fastest",
                AnimSent = 127846052734832,
                Character = u2,
                RealBind = Accessory
            });
        end,

        Sounds = { {
                SoundId = "rbxassetid://75680316712578",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } }
    };
end;