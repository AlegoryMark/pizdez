-- ModuleScript: EZ
-- Path: ReplicatedStorage/Emotes/Defs/EZ

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 92883107669654,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://75267063621706",
                Volume = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.PlacaSoPraAnimar:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local PlacaSoPraAnimar = v11.PlacaSoPraAnimar;
            PlacaSoPraAnimar:SetAttribute("EmoteProperty", true);
            table.insert(p8, PlacaSoPraAnimar);
            cs:AddTag(PlacaSoPraAnimar, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            PlacaSoPraAnimar.Part0 = u2["Right Arm"];
            PlacaSoPraAnimar.Part1 = v11;
            PlacaSoPraAnimar.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            freeze = function(p12, p13, p14) -- Line: 27
                p14:AdjustSpeed(0);
            end
        }
    };
end;