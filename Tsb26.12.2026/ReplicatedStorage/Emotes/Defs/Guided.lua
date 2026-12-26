-- ModuleScript: Guided
-- Path: ReplicatedStorage/Emotes/Defs/Guided

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Looped = true,
        Animation = 18459646696,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 8, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.BlindGlasses:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local BlindGlasses = v11.BlindGlasses;
            BlindGlasses.Part0 = u2.Head;
            BlindGlasses.Part1 = v11;
            v11.Parent = u2;
            local v12 = props.BlindWalkerThing:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local BlindWalkerThing = v12.BlindWalkerThing;
            BlindWalkerThing:SetAttribute("EmoteProperty", true);
            table.insert(p8, BlindWalkerThing);
            p10.md = BlindWalkerThing;
            BlindWalkerThing.Part0 = u2["Right Arm"];
            BlindWalkerThing.Part1 = v12;
            BlindWalkerThing.Parent = u2["Right Arm"];
            v12.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://18459664775",
                Volume = 1,
                Looped = true,
                Parent = v12
            }):Play();
        end,

        Keyframes = {
            clap = function(p13, p14, p15) -- Line: 31
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.8,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;