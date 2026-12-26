-- ModuleScript: Face Grab
-- Path: ReplicatedStorage/Emotes/Defs/Face Grab

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Tag = "grabface",
        HideWeapon = true,
        Animation = 18897624255,
        Looped = true,
        Stun = "Freeze",

        Startup = function() -- Line: 5, Name: Startup
        end,

        Dual = {
            DoBoth = false,
            Dist = 1.85,
            Attach = true,
            NoRotate = (1 / 0),
            RotateCheck = true,

            Callback = function(u8, u9, p10, p11) -- Line: 15, Name: Callback
                -- upvalues: ogsfx (copy)
                local v12, _ = ogsfx({
                    SoundId = "rbxassetid://18829223347",
                    Looped = false,
                    Volume = 1.5,
                    Parent = u8.Head
                });
                v12:Play();
                local AnimationPlayer = require(u8.CharacterHandler:WaitForChild("AnimationPlayer"));
                local AnimationPlayer2 = require(u9.CharacterHandler:WaitForChild("AnimationPlayer"));
                local u14 = (function(p13) -- Line: 35
                    -- upvalues: AnimationPlayer2 (copy), u9 (copy)
                    return AnimationPlayer2.playAnimation(u9:FindFirstChild("Humanoid"), p13);
                end)(18897624255);
                local u16 = (function(p15) -- Line: 27
                    -- upvalues: AnimationPlayer (copy), u8 (copy)
                    return AnimationPlayer.playAnimation(u8:FindFirstChild("Humanoid"), p15);
                end)(18897625847);
                u16.Priority = Enum.AnimationPriority.Action4;
                u16.Looped = true;
                u16:AdjustWeight(1);
                u16:Play();
                table.insert(p10, u16);
                task.spawn(function() -- Line: 47
                    -- upvalues: u16 (copy), u14 (copy)
                    local v17 = tick();

                    repeat
                        task.wait();
                    until tick() - v17 > 4.117 or not u16.IsPlaying;

                    if not u16.IsPlaying then
                        return;
                    end;

                    for _, v in pairs({ u14, u16 }) do
                        if v.IsPlaying then
                            v:AdjustSpeed(0);
                        end;
                    end;
                end);
            end
        },
        AnimationFixes = { 18897624255, 18897625847 }
    };
end;