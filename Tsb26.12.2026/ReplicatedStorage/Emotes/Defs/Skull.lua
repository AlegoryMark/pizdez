-- ModuleScript: Skull
-- Path: ReplicatedStorage/Emotes/Defs/Skull

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 15271569844,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15271585302",
                Volume = 0.4,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Skull:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            ["end"] = function(p12) -- Line: 24
                p12.Handle:Destroy();
            end
        }
    };
end;