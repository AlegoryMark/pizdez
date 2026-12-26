-- ModuleScript: Piggyback
-- Path: ReplicatedStorage/Emotes/Defs/Piggyback

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, u4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Tag = "piggyback",
        Animation = 18897692607,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 1,

        Startup = function() -- Line: 5, Name: Startup
            -- upvalues: u4 (copy), ogsfx (copy), u2 (copy)
            if u4 then
                return;
            end;

            ogsfx({
                SoundId = "rbxassetid://18835998166",
                Volume = 1,
                Looped = true,
                Parent = u2["Left Leg"]
            }):Play();
        end,

        Sounds = {},
        Keyframes = {},
        Dual = {
            DoBoth = false,
            Dist = -0.01,
            Freeze = false,
            Attach = true,
            CanRotate = true,
            RotateCheck = true,

            Callback = function(u8, u9, p10, p11) -- Line: 33, Name: Callback
                local AnimationPlayer = require(u8.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function v13(p12) -- Line: 37
                    -- upvalues: AnimationPlayer (copy), u8 (copy)
                    return AnimationPlayer.playAnimation(u8:FindFirstChild("Humanoid"), p12);
                end;

                local AnimationPlayer2 = require(u9.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function _(p14) -- Line: 45
                    -- upvalues: AnimationPlayer2 (copy), u9 (copy)
                    return AnimationPlayer2.playAnimation(u9:FindFirstChild("Humanoid"), p14);
                end;

                local v15 = v13(18897690248);
                v15.Priority = Enum.AnimationPriority.Action4;
                v15.Looped = true;
                v15:AdjustWeight(1);
                v15:Play();
                table.insert(p10, v15);
            end
        },
        AnimationFixes = { 18897692607, 18897690248 }
    };
end;