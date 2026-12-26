-- ModuleScript: Take My Money
-- Path: ReplicatedStorage/Emotes/Defs/Take My Money

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        Animation = 16593648830,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            coins = function(p8, p9, p10) -- Line: 6
                -- upvalues: u2 (copy)
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Coins",
                    root = u2.PrimaryPart
                });
            end
        },

        Startup = function(p11, p12, p13) -- Line: 14, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v14 = script.TakeMoney["Meshes/Card_model"]:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p11, v14);
            p13.Handle = v14;
            local v15 = v14:FindFirstChildOfClass("Motor6D");
            v15:SetAttribute("EmoteProperty", true);
            table.insert(p11, v15);
            p13.md = v15;
            v15.Name = "Meshes/Card_model";
            v15.Part0 = u2["Left Arm"];
            v15.Part1 = v14;
            v15.Parent = u2["Left Arm"];
            v14.Parent = u2;
            local u16 = script.TakeMoney.Counter:Clone();
            u16:SetAttribute("EmoteProperty", true);
            table.insert(p11, u16);
            u16.Name = "asjdaiosdjasjd";
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = u16.Bottom;
            Weld.C0 = CFrame.new(
                0.320178986,
                -1.92516398,
                -2.43821144,
                -2.60999286e-7,
                3.78694926e-6,
                -1.00000024,
                4.02372007e-6,
                1.00000262,
                1.25370036e-6,
                1.00000143,
                -1.38620999e-6,
                -9.6974091e-8
            );
            Weld.Parent = u16.Bottom;
            u16.Parent = u2;
            task.delay(0, function() -- Line: 31
                -- upvalues: u16 (copy)
                for _, child in pairs(u16:GetChildren()) do
                    child.CollisionGroup = "nocol";
                end;
            end);
        end,

        Sounds = { {
                SoundId = "rbxassetid://16593642774",
                Volume = 2,
                Looped = false
            } }
    };
end;