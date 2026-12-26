-- ModuleScript: Gun Shot
-- Path: ReplicatedStorage/Emotes/Defs/Gun Shot

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Infinite = true,
        Animation = 15956876217,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1836402463",
                Volume = 1,
                TimePosition = 19,
                Looped = true
            } },

        Startup = function(p8) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v9 = props.Microphone:Clone();
            local Microphone = v9.Microphone;
            Microphone:SetAttribute("EmoteProperty", true);
            v9:SetAttribute("EmoteProperty", true);
            table.insert(p8, v9);
            table.insert(p8, Microphone);
            Microphone.Part0 = u2["Left Arm"];
            Microphone.Part1 = v9;
            Microphone.Parent = u2["Left Arm"];
            v9.Parent = u2;
        end,

        Keyframes = {
            clap = function(p10) -- Line: 29
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                if not p10.turn then
                    p10.turn = 0;
                end;

                p10.turn = p10.turn + 1;
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.5,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = p10.turn % 2 == 0 and u2["Left Leg"] or u2["Right Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;