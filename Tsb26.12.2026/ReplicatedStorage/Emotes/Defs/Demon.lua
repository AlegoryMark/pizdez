-- ModuleScript: Demon
-- Path: ReplicatedStorage/Emotes/Defs/Demon

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        Animation = 17861844708,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://17848180129",
                Volume = 1,
                Looped = false,
                TimePosition = 0.3
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v11 = script.DemonParticles.RootAttachment:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            table.insert(p10, v11);
            v11.Parent = u2.HumanoidRootPart;
            game:GetService("Debris"):AddItem(v11, 2);

            for _, child in pairs(v11:GetChildren()) do
                child:Emit(1);
            end;
        end
    };
end;