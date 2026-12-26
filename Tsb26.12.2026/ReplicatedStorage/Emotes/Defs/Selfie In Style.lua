-- ModuleScript: Selfie In Style
-- Path: ReplicatedStorage/Emotes/Defs/Selfie In Style

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Fix = true,
        Animation = 15091452031,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15091441859",
                Volume = 1,
                PlaybackSpeed = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v11 = script.Phone:Clone();
            table.insert(p8, v11);
            v11.Name = "PhoneEmote";
            v11:SetAttribute("EmoteProperty", true);
            v11.Parent = u2;
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2["Left Arm"];
            Weld.Part1 = v11;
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
            Weld.Parent = v11;
            p10.phone = v11;
        end,

        Keyframes = {
            selfie = function(p12) -- Line: 28
                -- upvalues: ogsfx (copy), maxdist (copy)
                if p12.phone then
                    ogsfx({
                        SoundId = "rbxassetid://8550763922",
                        PlaybackSpeed = 1.2,
                        Volume = 0.5,
                        Parent = p12.phone.Attachment,
                        RollOffMaxDistance = maxdist
                    }):Play();

                    for _, child in pairs(p12.phone.Attachment:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child:Emit(1);
                        end;
                    end;
                end;
            end,

            ["end"] = function(p13) -- Line: 45
                p13.phone:Destroy();
            end
        }
    };
end;