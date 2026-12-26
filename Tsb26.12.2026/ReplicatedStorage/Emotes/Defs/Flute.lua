-- ModuleScript: Flute
-- Path: ReplicatedStorage/Emotes/Defs/Flute

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Looped = true,
        Animation = 17268859608,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1838868548",
                Volume = 1,
                ParentTorso = true,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.flute:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11;
            v11.Name = "Handle";
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
            p10.handle = v11;
        end,

        Keyframes = {
            clap = function() -- Line: 26
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.15,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;