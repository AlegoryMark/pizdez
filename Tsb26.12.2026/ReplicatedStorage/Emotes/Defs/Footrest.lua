-- ModuleScript: Footrest
-- Path: ReplicatedStorage/Emotes/Defs/Footrest

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Idle = 15968655778,
        Animation = 15968649951,
        FixRotation = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15968669383",
                Volume = 1,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.RockMesh:Clone();
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v11.Rock.Part0 = u2.PrimaryPart;
            v11.Rock.Part1 = v11;
            v11.Parent = u2;
        end,

        End = { 15968735423, 1.767, {
                SoundId = "rbxassetid://15968669594",
                Volume = 1,
                Looped = false
            } }
    };
end;