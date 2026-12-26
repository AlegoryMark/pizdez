-- ModuleScript: Treadmill
-- Path: ReplicatedStorage/Emotes/Defs/Treadmill

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, u7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        IdleKeyframes = true,
        Infinite = true,
        HideWeapon = true,
        Animation = 18897726542,
        Idle = 18897724289,
        Stun = "Freeze",
        Keyframes = {
            clap = function(p8) -- Line: 6
                -- upvalues: u2 (copy), maxdist (copy)
                if not p8.x then
                    p8.x = 1;
                end;

                shared.sfx({
                    Volume = 0.85,
                    PlaybackSpeed = 1,
                    SoundId = ({ "rbxassetid://18844324520", "rbxassetid://18844324837", "rbxassetid://18844325082" })[math.random(1, 3)],
                    Parent = p8.x % 2 == 0 and u2["Left Leg"] or u2["Right Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
                p8.x = p8.x + 1;
            end
        },
        Sounds = {},

        Startup = function(p9, p10, p11) -- Line: 25, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy), u7 (copy)
            local u12 = props.Treadmill:Clone();
            u12:SetAttribute("EmoteProperty", true);
            table.insert(p9, u12);
            p11.Handle = u12;
            local Treadmill = u12.Treadmill;
            Treadmill:SetAttribute("EmoteProperty", true);
            table.insert(p9, Treadmill);
            p11.md = Treadmill;
            Treadmill.Part0 = u2.PrimaryPart;
            Treadmill.Part1 = u12;
            Treadmill.Parent = u2.PrimaryPart;
            u12.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://18844323927",
                Volume = 1,
                Parent = u12
            }):Play();
            ogsfx({
                SoundId = "rbxassetid://18844324232",
                Volume = 1,
                Looped = true,
                Parent = u12
            }):Play();
            task.spawn(function() -- Line: 46
                -- upvalues: u7 (ref), u12 (copy)
                local v13 = u7(18897724289);
                local v14 = 1;

                while true do
                    task.wait(1);

                    if v13.IsPlaying then
                        v14 = v14 + 0.00006;
                        v13:AdjustSpeed((math.clamp(v14, 0, 10)));
                    end;

                    if not u12.Parent then
                        return;
                    end;
                end;
            end);
        end
    };
end;