-- ModuleScript: Chair
-- Path: ReplicatedStorage/Emotes/Defs/Chair

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 14056032417,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://14056074389",
                Volume = 2.25,
                Looped = false
            } },

        Startup = function(p8) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v9 = props.Chair.Handle:Clone();
            v9:SetAttribute("EmoteProperty", true);
            table.insert(p8, v9);
            local v10 = props.Chair.M6D:Clone();
            v10:SetAttribute("EmoteProperty", true);
            table.insert(p8, v10);
            v10.Name = "Handle";
            v10.Part0 = u2.HumanoidRootPart;
            v10.Part1 = v9;
            v10.Parent = u2.HumanoidRootPart;
            v9.Parent = u2;
        end,

        Keyframes = {
            freeze = function(p11, p12, p13) -- Line: 24
                p13:AdjustSpeed(0);
            end
        }
    };
end;