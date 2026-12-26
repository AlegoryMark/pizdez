-- ModuleScript: Yummy Watermelon
-- Path: ReplicatedStorage/Emotes/Defs/Yummy Watermelon

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Looped = true,
        Infinite = true,
        Animation = 17268468485,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy), props (copy)
            ogsfx({
                SoundId = "rbxassetid://17268447339",
                Volume = 1,
                Looped = true,
                Parent = u2.Head
            }):Play();
            local v11 = props.watermelon:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Watermelon = v11.Watermelon;
            Watermelon:SetAttribute("EmoteProperty", true);
            table.insert(p8, Watermelon);
            p10.md = Watermelon;
            Watermelon.Part0 = u2["Right Arm"];
            v11.Name = "Watermelon";
            Watermelon.Part1 = v11;
            Watermelon.Parent = u2["Right Arm"];
            v11.Parent = u2;
            p10.handle = v11;
        end
    };
end;