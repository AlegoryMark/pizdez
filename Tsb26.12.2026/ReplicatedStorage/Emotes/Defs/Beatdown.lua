-- ModuleScript: Beatdown
-- Path: ReplicatedStorage/Emotes/Defs/Beatdown

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Infinite = true,
        HideWeapon = true,
        Animation = 18897695481,
        Looped = true,
        Stun = "Slowed",
        Keyframes = {
            clap = function() -- Line: 6
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://18835607404",
                    Volume = 1,
                    PlaybackSpeed = 1,
                    Parent = u2.Torso
                }):Play();
            end
        },
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 21, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Sunflower:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Sunflower = v11.Sunflower;
            Sunflower:SetAttribute("EmoteProperty", true);
            table.insert(p8, Sunflower);
            p10.md = Sunflower;
            Sunflower.Part0 = u2.PrimaryPart;
            Sunflower.Part1 = v11;
            Sunflower.Parent = u2.PrimaryPart;

            if math.random(1, 2) == 1 then
                v11.Handle:Destroy();
            else
                v11.Handle2:Destroy();
            end;

            v11.Parent = u2;
        end
    };
end;