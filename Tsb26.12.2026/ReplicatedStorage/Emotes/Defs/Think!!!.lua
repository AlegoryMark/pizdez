-- ModuleScript: Think!!!
-- Path: ReplicatedStorage/Emotes/Defs/Think!!!

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, u4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Tag = "thnk",
        Animation = 18897718868,
        Fix = true,
        Looped = false,
        Stun = "Freeze",

        Startup = function(p8, p9, p10) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy)
            if u4 then
            end;
        end,

        Sounds = {},
        Keyframes = {},
        Dual = {
            DoBoth = false,
            Dist = -0.01,
            Attach = true,
            NoRotate = 3.417,

            Callback = function(u11, u12, p13, p14, p15) -- Line: 24, Name: Callback
                -- upvalues: ogsfx (copy)
                local AnimationPlayer = require(u11.CharacterHandler:WaitForChild("AnimationPlayer"));
                local AnimationPlayer2 = require(u12.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function _(p16) -- Line: 36
                    -- upvalues: AnimationPlayer2 (copy), u12 (copy)
                    return AnimationPlayer2.playAnimation(u12:FindFirstChild("Humanoid"), p16);
                end;

                ogsfx({
                    SoundId = "rbxassetid://18836260464",
                    Volume = 1,
                    Parent = u12.Torso
                }):Play();
                local v18 = (function(p17) -- Line: 28
                    -- upvalues: AnimationPlayer (copy), u11 (copy)
                    return AnimationPlayer.playAnimation(u11:FindFirstChild("Humanoid"), p17);
                end)(18897721681);
                v18.Priority = Enum.AnimationPriority.Action4;
                v18:AdjustWeight(1);
                v18:Play();
                table.insert(p13, v18);
            end
        },
        AnimationFixes = { 18897718868, 18897721681 }
    };
end;