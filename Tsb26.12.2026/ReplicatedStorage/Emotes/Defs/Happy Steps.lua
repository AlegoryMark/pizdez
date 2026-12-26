-- ModuleScript: Happy Steps
-- Path: ReplicatedStorage/Emotes/Defs/Happy Steps

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Looped = true,
        Animation = 16021093085,
        Stun = "Slowed",
        StunAttribute = 1.75,
        Sounds = { {
                SoundId = "rbxassetid://1846012134",
                Volume = 0.35,
                Looped = true
            } },
        Keyframes = {
            clap = function(p8, p9, p10) -- Line: 15
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    Volume = 0.25,
                    SoundId = ({ "rbxassetid://16002610872", "rbxassetid://16002610798", "rbxassetid://16002610939" })[math.random(1, 3)],
                    Parent = u2["Left Leg"]
                }):Play();
            end
        },

        Startup = function(p11, p12, p13) -- Line: 24, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v14 = script.Stars:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p11, v14);
            v14.Parent = u2.Torso;
        end
    };
end;