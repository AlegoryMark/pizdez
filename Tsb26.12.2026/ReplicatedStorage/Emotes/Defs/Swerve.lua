-- ModuleScript: Swerve
-- Path: ReplicatedStorage/Emotes/Defs/Swerve

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, u4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Fix = true,
        Looped = true,
        Tag = "swerveee",
        Animation = 83001379083977,
        AnimationTwo = 17096829509,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy)
            if u4 then
            end;
        end,

        Dual = {
            DoBoth = false,
            NoRotate = 0,
            Freeze = false,
            Attach = true,
            Distance = 3,
            RotateCheck = true,

            Callback = function(u12, u13, p14, p15) -- Line: 18, Name: Callback
                -- upvalues: ogsfx (copy)
                if p14.done then
                    return;
                end;

                p14.done = true;
                local AnimationPlayer = require(u12.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function v17(p16) -- Line: 35
                    -- upvalues: AnimationPlayer (copy), u12 (copy)
                    return AnimationPlayer.playAnimation(u12:FindFirstChild("Humanoid"), p16);
                end;

                local AnimationPlayer2 = require(u13.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u19(p18) -- Line: 43
                    -- upvalues: AnimationPlayer2 (copy), u13 (copy)
                    return AnimationPlayer2.playAnimation(u13:FindFirstChild("Humanoid"), p18);
                end;

                local v20 = u19(72439513503134);
                v20.Priority = Enum.AnimationPriority.Action4;
                v20:AdjustWeight(1);
                v20:Play();
                table.insert(p14, v20);
                v17(83001379083977):AdjustWeight(0.01);
                u19(83001379083977):AdjustWeight(0.01);
                table.insert(p14, v20.Stopped:Once(function() -- Line: 56
                    -- upvalues: u19 (copy)
                    u19(83001379083977):Stop(0);
                end));
                local v21 = v17(90129590700134);
                v21.Priority = Enum.AnimationPriority.Action4;
                v21:AdjustWeight(1);
                v21:Play();
                table.insert(p14, v21);
                ogsfx({
                    SoundId = "rbxassetid://94760577993598",
                    Volume = 1,
                    Parent = u13.Torso
                }):Play();
            end
        }
    };
end;