-- ModuleScript: Hold On
-- Path: ReplicatedStorage/Emotes/Defs/Hold On

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        Animation = 16522919821,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://16522927439",
                Volume = 1,
                PlaybackSpeed = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v11 = script.Phone:Clone();
            table.insert(p8, v11);
            v11.Name = "Handle";
            v11.Transparency = 1;
            v11:SetAttribute("EmoteProperty", true);
            v11.Parent = u2;
            local Motor6D = Instance.new("Motor6D");
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            Motor6D.Name = "Meshes/IPHONE12 MESH ";
            Motor6D.Part0 = u2["Right Arm"];
            Motor6D.Part1 = v11;
            Motor6D.C0 = CFrame.new(
                -0.134792328,
                -0.986119986,
                -0.459802628,
                2.98023224e-8,
                -1.49011585e-8,
                1,
                2.98023224e-8,
                -1,
                -1.49011594e-8,
                1,
                2.98023224e-8,
                -2.98023224e-8
            );
            Motor6D.Parent = u2["Right Arm"];
            p10.phone = v11;
        end,

        Keyframes = {
            appear = function(p12) -- Line: 29
                p12.phone.Transparency = 0;
            end,

            disappear = function(p13) -- Line: 33
                p13.phone:Destroy();
            end
        }
    };
end;