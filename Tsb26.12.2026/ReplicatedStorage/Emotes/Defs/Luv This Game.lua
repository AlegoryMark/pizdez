-- ModuleScript: Luv This Game
-- Path: ReplicatedStorage/Emotes/Defs/Luv This Game

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17269134625,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.HeartTSB:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Main2 = v11.Main2;
            Main2:SetAttribute("EmoteProperty", true);
            table.insert(p8, Main2);
            p10.md = Main2;
            Main2.Part0 = u2.PrimaryPart;
            Main2.Part1 = v11.Main;
            Main2.Name = "Main";
            Main2.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17269138016",
                Volume = 1,
                Parent = u2.PrimaryPart
            }):Play();
        end
    };
end;