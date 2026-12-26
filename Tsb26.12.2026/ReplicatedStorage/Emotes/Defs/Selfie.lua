-- ModuleScript: Selfie
-- Path: ReplicatedStorage/Emotes/Defs/Selfie

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 13727204855,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            start = function(p8, p9, p10) -- Line: 7
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                p10:AdjustSpeed(2.25);
                ogsfx({
                    SoundId = "rbxassetid://12332220659",
                    Volume = 0.5,
                    PlaybackSpeed = 1.85,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            phone = function() -- Line: 18
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://13726870246",
                    Volume = 0.6,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            pull = function(p11, p12, p13) -- Line: 27
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy), script (copy)
                p13:AdjustSpeed(1);
                ogsfx({
                    SoundId = "rbxassetid://12981991293",
                    PlaybackSpeed = 1.25,
                    Volume = 0.6,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://873073853",
                    PlaybackSpeed = 1.25,
                    Volume = 0.7,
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

            away = function(p15, p16, p17) -- Line: 57
                p17:AdjustSpeed(1.5);
            end,

            ["2away"] = function(p18) -- Line: 61
                if p18.phone then
                    p18.phone:Destroy();
                end;
            end,

            step = function() -- Line: 67
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.2,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            picture = function(p19) -- Line: 77
                -- upvalues: ogsfx (copy), maxdist (copy)
                if p19.phone then
                    ogsfx({
                        SoundId = "rbxassetid://8550763922",
                        Volume = 0.5,
                        PlaybackSpeed = 1.2,
                        Parent = p19.phone.Attachment,
                        RollOffMaxDistance = maxdist
                    }):Play();

                    for _, child in pairs(p19.phone.Attachment:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child:Emit(1);
                        end;
                    end;
                end;
            end
        }
    };
end;