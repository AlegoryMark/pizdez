-- ModuleScript: Hei Party
-- Path: ReplicatedStorage/Emotes/Defs/Hei Party

-- Decompiled with Potassium's decompiler.

local u1 = setmetatable({}, {
    __mode = "k"
});

return function(p2, u3, p4, p5, p6, p7, p8) -- Line: 4
    -- upvalues: u1 (copy)
    local u9 = p4 or u3;
    local u10;

    if u9 == nil then
        u10 = false;
    else
        u10 = os.clock() - (u1[u9] or -10) >= 10;
    end;

    return {
        Animation = 82776956030104,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://105425873561357",
                ParentTorso = true,
                Volume = 1.18,
                Looped = true
            },
            [0.01] = u10 and {
                SoundId = "rbxassetid://70822676903362",
                ParentTorso = true,
                Volume = 0.7,
                PlaybackSpeed = 1.1,
                Looped = false
            } or nil
        },

        Startup = function(p11) -- Line: 17, Name: Startup
            -- upvalues: u10 (copy), u1 (ref), u9 (copy), u3 (copy)
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("SpawnedAt", workspace:GetServerTimeNow());
            Accessory:SetAttribute("Glass", u10);

            if u10 then
                u1[u9] = os.clock();
            end;

            game:GetService("CollectionService"):AddTag(Accessory, "HeiPartyEmote");
            table.insert(p11, Accessory);
            Accessory.Parent = u3;
        end
    };
end;