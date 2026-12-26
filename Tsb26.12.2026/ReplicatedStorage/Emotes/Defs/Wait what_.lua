-- ModuleScript: Wait what?
-- Path: ReplicatedStorage/Emotes/Defs/Wait what_

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 118344836569256,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://78427074444157",
                Volume = 0.8
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.burger:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local burger = v11.burger;
            burger:SetAttribute("EmoteProperty", true);
            table.insert(p8, burger);
            p10.md = burger;
            burger.Part0 = u2["Right Arm"];
            burger.Part1 = v11;
            burger.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end
    };
end;