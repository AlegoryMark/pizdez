-- ModuleScript: Sad Times
-- Path: ReplicatedStorage/Emotes/Defs/Sad Times

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17268991944,
        Idle = 17269023470,
        IdleKeyframes = true,
        Stun = "Slowed",
        Sounds = {
            [2.5] = {
                SoundId = "rbxassetid://1836112668",
                ParentTorso = true,
                Volume = 0.175
            }
        },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Phone2:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Phone2 = v11.Phone2;
            Phone2:SetAttribute("EmoteProperty", true);
            table.insert(p8, Phone2);
            p10.md = Phone2;
            v11.Name = "Phone";
            Phone2.Part0 = u2["Right Arm"];
            Phone2.Part1 = v11.Phone;
            Phone2.Name = "Phone";
            Phone2.Parent = u2["Right Arm"];
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17268986804",
                Volume = 1,
                Parent = v11.Phone
            }):Play();
        end,

        Keyframes = {
            clap = function() -- Line: 31
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.2,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;