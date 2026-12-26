-- ModuleScript: Compass
-- Path: ReplicatedStorage/Emotes/Defs/Compass

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 80768814436661,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://136499300928500",
                Volume = 1.5,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.compass:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local compass = v11.compass;
            compass:SetAttribute("EmoteProperty", true);
            table.insert(p8, compass);
            p10.md = compass;
            compass.Name = "compass";
            compass.Part0 = u2["Left Arm"];
            compass.Part1 = v11;
            compass.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end
    };
end;