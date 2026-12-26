-- ModuleScript: Bindle
-- Path: ReplicatedStorage/Emotes/Defs/Bindle

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17861837529,
        Looped = true,
        Infinite = true,
        Stun = "Slowed",
        Keyframes = {
            clap = function() -- Line: 6
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://17849634815",
                    Volume = 1,
                    PlaybackSpeed = 1,
                    Parent = u2.HumanoidRootPart
                }):Play();
            end,

            claploop = function() -- Line: 18
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://17849634537",
                    Volume = 1,
                    PlaybackSpeed = 1,
                    Parent = u2.HumanoidRootPart
                }):Play();
            end
        },
        Sounds = { {
                SoundId = "rbxassetid://1838846993",
                Volume = 0.7,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 38, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Stick:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Stick = v11.Stick;
            Stick:SetAttribute("EmoteProperty", true);
            table.insert(p8, Stick);
            p10.md = Stick;
            Stick.Part0 = u2["Right Arm"];
            Stick.Part1 = v11;
            Stick.Parent = u2["Right Arm"];
            v11.Parent = u2;
            local v12 = props.Bag:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local Bag = v11.Bag;
            Bag:SetAttribute("EmoteProperty", true);
            table.insert(p8, Bag);
            p10.md = Bag;
            Bag.Part0 = v11;
            Bag.Part1 = v12;
            Bag.Parent = v11;
            v12.Parent = u2["Right Arm"];
        end
    };
end;