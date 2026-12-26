-- ModuleScript: Heart Strike
-- Path: ReplicatedStorage/Emotes/Defs/Heart Strike

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;
    local props = p1.props;

    return {
        Animation = 77053316619185,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://131308069692843",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 18, Name: Startup
            -- upvalues: createHand (copy), u2 (copy), props (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
            local v11 = props.bookHeart:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            local v12 = v11["Book BinderM"];
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.md = v12;
            v12.Part0 = u2["Left Arm"];
            v12.Part1 = v11["Book Binder"];
            v12.Parent = u2["Left Arm"];
            v11.Parent = u2;
            v12.Name = "Book Binder";
        end
    };
end;