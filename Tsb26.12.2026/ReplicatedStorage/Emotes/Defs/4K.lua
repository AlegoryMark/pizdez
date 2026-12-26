-- ModuleScript: 4K
-- Path: ReplicatedStorage/Emotes/Defs/4K

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 13735352472,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            start = function(p8, p9, p10) -- Line: 7
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                p10:AdjustSpeed(2.25);
                ogsfx({
                    SoundId = "rbxassetid://12332220659",
                    Volume = 0.25,
                    PlaybackSpeed = 1.85,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            pull = function(p11, p12, p13) -- Line: 18
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy), script (copy)
                p13:AdjustSpeed(1);
                ogsfx({
                    SoundId = "rbxassetid://12981991293",
                    PlaybackSpeed = 1.25,
                    Volume = 0.3,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://13726870246",
                    Volume = 0.3,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://873073853",
                    PlaybackSpeed = 1.25,
                    Volume = 0.35,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
                local v14 = script.Phone:Clone();
                table.insert(p12, v14);
                v14.Name = "PhoneEmote";
                v14:SetAttribute("EmoteProperty", true);
                v14.Parent = u2;
                local Weld = Instance.new("Weld");
                Weld.Part0 = u2["Left Arm"];
                Weld.Part1 = v14;
                Weld.C0 = CFrame.new(
                    0.135000005,
                    -1,
                    -0.460000008,
                    4.37113883e-8,
                    3.82137093e-15,
                    -1,
                    8.74227766e-8,
                    -1,
                    0,
                    -1,
                    -8.74227766e-8,
                    -4.37113883e-8
                );
                Weld.Parent = v14;
                p11.phone = v14;
            end,

            away = function(p15, p16, p17) -- Line: 55
                if p15.phone then
                    p15.phone:Destroy();
                end;
            end,

            done = function() -- Line: 61
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://12332220659",
                    Volume = 0.3333333333333333,
                    PlaybackSpeed = 2,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            snap = function(p18) -- Line: 70
                -- upvalues: ogsfx (copy), maxdist (copy)
                if p18.phone then
                    ogsfx({
                        SoundId = "rbxassetid://8550763922",
                        Volume = 0.5,
                        PlaybackSpeed = 1.5,
                        Parent = p18.phone.Attachment2,
                        RollOffMaxDistance = maxdist
                    }):Play();

                    for _, child in pairs(p18.phone.Attachment2:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child:Emit(1);
                        end;
                    end;
                end;
            end
        }
    };
end;