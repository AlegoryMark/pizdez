-- ModuleScript: RK Coin Trick
-- Path: ReplicatedStorage/Emotes/Defs/RK Coin Trick

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 14055990256,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://14056453575",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v9 = props.Coin.Handle:Clone();
            v9:SetAttribute("EmoteProperty", true);
            table.insert(p8, v9);
            local v10 = props.Coin.M6D:Clone();
            v10:SetAttribute("EmoteProperty", true);
            table.insert(p8, v10);
            v10.Name = "Handle";
            v10.Part0 = u2["Left Arm"];
            v10.Part1 = v9;
            v10.Parent = u2["Left Arm"];
            v9.Parent = u2;
        end
    };
end;