-- ModuleScript: Soda
-- Path: ReplicatedStorage/Emotes/Defs/Soda

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Infinite = true,
        Looped = true,
        Animation = 14352383313,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1844765268",
                PlaybackSpeed = 1,
                Volume = 0.25,
                Looped = true
            } },
        Keyframes = {
            claploop = function(p8, p9, p10) -- Line: 15
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.8,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        },

        Startup = function(p11) -- Line: 26, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy), maxdist (copy)
            local v12 = props.Cola.Handle:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p11, v12);
            local v13 = props.Cola.M6D:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p11, v13);
            v13.Name = "Handle";
            v13.Part0 = u2["Left Arm"];
            v13.Part1 = v12;
            v13.Parent = u2["Left Arm"];
            v12.Parent = u2;
            ogsfx({
                PlaybackSpeed = 1,
                Volume = 0.8,
                SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                Parent = u2["Left Leg"],
                RollOffMaxDistance = maxdist
            }):Play();
            ogsfx({
                Volume = 0.35,
                SoundId = ({ "rbxassetid://10721950", "rbxassetid://10722059" })[math.random(1, 2)],
                Parent = u2.PrimaryPart
            }):Play();
        end
    };
end;