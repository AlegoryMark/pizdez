-- ModuleScript: Groceries
-- Path: ReplicatedStorage/Emotes/Defs/Groceries

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Infinite = true,
        Looped = true,
        Animation = 15237948811,
        Stun = "Slowed",
        Sounds = {},
        Keyframes = {
            claploop = function(p8, p9, u10) -- Line: 9
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1.25,
                    Volume = 0.4,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
                task.delay(0.5, function() -- Line: 18
                    -- upvalues: u10 (copy), ogsfx (ref), u2 (ref)
                    if u10.IsPlaying then
                        ogsfx({
                            Volume = 0.2,
                            SoundId = ({ "rbxassetid://9125595581", "rbxassetid://9114663061", "rbxassetid://9114663248", "rbxassetid://9114662567" })[math.random(1, 4)],
                            Parent = u2["Left Arm"]
                        }):Play();
                    end;
                end);
            end
        },

        Startup = function(p11, p12, p13) -- Line: 35, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v14 = props.Grocery:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p11, v14);
            v14.Name = "Handle";
            local Handle = v14.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p11, Handle);
            Handle.Name = "Handle";
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v14;
            Handle.Parent = u2["Left Arm"];
            v14.Parent = u2["Left Arm"];
        end
    };
end;