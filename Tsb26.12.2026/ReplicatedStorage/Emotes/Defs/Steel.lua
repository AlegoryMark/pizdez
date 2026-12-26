-- ModuleScript: Steel
-- Path: ReplicatedStorage/Emotes/Defs/Steel

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Fix = true,
        HideWeapon = true,
        Tag = "steel",
        Animation = 15963602367,
        AnimationTwo = 15963617746,
        Stun = "Freeze",
        Dual = {
            DoBoth = false,
            Dist = 8,
            NoRotate = 18.3,

            Callback = function(u8, p9, p10, p11) -- Line: 9, Name: Callback
                -- upvalues: ogsfx (copy)
                if p10.done then
                    return;
                end;

                p10.done = true;
                local AnimationPlayer = require(u8.CharacterHandler:WaitForChild("AnimationPlayer"));
                local v13 = (function(p12) -- Line: 19
                    -- upvalues: AnimationPlayer (copy), u8 (copy)
                    return AnimationPlayer.playAnimation(u8:FindFirstChild("Humanoid"), p12);
                end)(15963617746);
                v13.Priority = Enum.AnimationPriority.Action4;
                v13:AdjustWeight(1);
                v13:Play();
                table.insert(p10, v13);
                local v14, v15 = ogsfx({
                    SoundId = "rbxassetid://15963599920",
                    Volume = 1,
                    CFrame = CFrame.new()
                });
                table.insert(p10, v14);
                v14:Play();
                v15.Parent = u8["Left Arm"];
            end
        },

        Startup = function() -- Line: 42, Name: Startup
        end
    };
end;