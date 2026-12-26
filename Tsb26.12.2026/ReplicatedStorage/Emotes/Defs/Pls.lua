-- ModuleScript: Pls
-- Path: ReplicatedStorage/Emotes/Defs/Pls

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Infinite = true,
        Animation = 15092699174,
        Looped = true,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 8, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Sign:Clone();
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
            ogsfx({
                SoundId = "rbxassetid://9126280354",
                Volume = 0.5,
                Parent = u2.PrimaryPart
            }):Play();
        end,

        Keyframes = {
            clap = function() -- Line: 25
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://15092688139",
                    Volume = 0.1,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            claploop = function() -- Line: 33
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://15092688069",
                    Volume = 0.1,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            snap = function() -- Line: 41
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://15092714389",
                    Volume = 0.1,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        }
    };
end;