-- ModuleScript: Hypnotize
-- Path: ReplicatedStorage/Emotes/Defs/Hypnotize

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 83122498060756,
        Looped = true,
        HideWeapon = true,
        Fix = true,
        Stun = "Slowed",
        StunAttribute = 1.25,
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 8, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props["hypnotize coin"]:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local rotate = v11.rotate;
            rotate:SetAttribute("EmoteProperty", true);
            table.insert(p8, rotate);
            local rotate2 = rotate.rotate;
            rotate2:SetAttribute("EmoteProperty", true);
            table.insert(p8, rotate2);
            p10.md = rotate2;
            rotate2.Part0 = u2["Right Arm"];
            rotate2.Part1 = rotate;
            rotate2.Parent = u2["Right Arm"];
            rotate.Parent = u2["Right Arm"];
            rotate["hypnotize coin"].Part0 = rotate;
            rotate["hypnotize coin"].Part1 = v11;
            v11.Beam.Attachment0 = rotate.a;
            v11.Beam.Attachment1 = v11.b;
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://128826289918429",
                Volume = 1,
                Parent = v11
            }):Play();
            ogsfx({
                SoundId = "rbxassetid://96767567204088",
                Looped = true,
                Volume = 0.5,
                Parent = v11
            }):Play();
            ogsfx({
                SoundId = "rbxassetid://84603081336467",
                Looped = true,
                Volume = 1,
                Parent = v11
            }):Play();
        end
    };
end;