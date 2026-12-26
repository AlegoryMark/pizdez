-- ModuleScript: Carry 2
-- Path: ReplicatedStorage/Emotes/Defs/Carry 2

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;

    return {
        Tag = "backcarry",
        Animation = 18897896476,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 1,

        Startup = function(p8, p9, p10) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy), cs (copy), u3 (copy), u2 (copy)
            if u4 then
                return;
            end;

            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            }, 3.922);
            table.insert(p8, shared_cfolder_ret);
            cs:AddTag(shared_cfolder_ret, "blah" .. (u4 or (u3 or u2)).Name);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            task.delay(0, function() -- Line: 18
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
            p10.frz = shared_cfolder_ret;
        end,

        Sounds = {},
        Keyframes = {},
        Dual = {
            DoBoth = false,
            Dist = 3.179,
            Attach = true,
            CanRotate = true,
            RotateCheck = true,

            Callback = function(u11, u12, u13, p14, p15) -- Line: 40, Name: Callback
                -- upvalues: ogsfx (copy), cs (copy), u4 (copy), u3 (copy)
                local AnimationPlayer = require(u11.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u17(p16) -- Line: 44
                    -- upvalues: AnimationPlayer (copy), u11 (copy)
                    return AnimationPlayer.playAnimation(u11:FindFirstChild("Humanoid"), p16);
                end;

                local AnimationPlayer2 = require(u12.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u19(p18) -- Line: 52
                    -- upvalues: AnimationPlayer2 (copy), u12 (copy)
                    return AnimationPlayer2.playAnimation(u12:FindFirstChild("Humanoid"), p18);
                end;

                local v20 = u17(18897899497);
                v20.Priority = Enum.AnimationPriority.Action4;
                v20:AdjustWeight(1);
                v20:Play();
                local v21 = ogsfx({
                    SoundId = "rbxassetid://18846119968",
                    Volume = 1,
                    Parent = u11.Torso
                });
                v21:SetAttribute("EmoteProperty", true);
                v21:Play();
                table.insert(u13, v21);
                table.insert(u13, v20);
                table.insert(u13, v20.Stopped:Once(function() -- Line: 69
                    -- upvalues: u19 (copy), u13 (copy), u17 (copy), cs (ref), u4 (ref), u3 (ref), u11 (copy), ogsfx (ref), u12 (copy)
                    local v22 = u19(18897885015);
                    v22.Priority = Enum.AnimationPriority.Action4;
                    v22.Looped = true;
                    v22:AdjustWeight(1);
                    v22:Play();
                    table.insert(u13, v22);
                    local v23 = u17(18897893429);
                    v23.Priority = Enum.AnimationPriority.Action4;
                    v23.Looped = true;
                    v23:AdjustWeight(1);
                    v23:Play();
                    table.insert(u13, v23);

                    for _, v in pairs(cs:GetTagged("blah" .. (u4 or (u3 or u11)).Name)) do
                        v:Destroy();
                    end;

                    local v24 = ogsfx({
                        SoundId = "rbxassetid://18846302530",
                        Looped = true,
                        Volume = 0.25,
                        Parent = u12.Torso
                    });
                    v24:SetAttribute("EmoteProperty", true);
                    v24:Play();
                    table.insert(u13, v24);
                end));
                local v25 = u19(18897896476);
                v25.Priority = Enum.AnimationPriority.Action4;
                v25:AdjustWeight(1);
                v25:Play();
                table.insert(u13, v25);
            end
        },
        AnimationFixes = { 18897896476, 18897899497, 18897893429, 18897885015 }
    };
end;