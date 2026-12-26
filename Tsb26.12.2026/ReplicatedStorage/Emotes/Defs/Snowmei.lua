-- ModuleScript: Snowmei
-- Path: ReplicatedStorage/Emotes/Defs/Snowmei

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 3
    -- upvalues: CollectionService (copy)
    return {
        Animation = 0,
        Looped = false,
        HideWeapon = true,
        Stun = "Slowed",

        Startup = function(p8, p9, p10, p11, u12) -- Line: 10, Name: Startup
            -- upvalues: u2 (copy), CollectionService (ref)
            local v13 = u2:FindFirstChildOfClass("Humanoid");

            if not (v13 and u2:FindFirstChild("HumanoidRootPart")) then
                return;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("SpawnedAt", workspace:GetServerTimeNow());
            CollectionService:AddTag(Accessory, "SnowmeiEmote");
            table.insert(p8, Accessory);
            Accessory.Parent = u2;
            table.insert(p8, v13.Died:Once(function() -- Line: 23
                -- upvalues: u12 (copy)
                u12();
            end));
        end
    };
end;