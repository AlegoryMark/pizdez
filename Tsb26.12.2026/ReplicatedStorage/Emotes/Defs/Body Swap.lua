-- ModuleScript: Body Swap
-- Path: ReplicatedStorage/Emotes/Defs/Body Swap

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Looped = true,
        Tag = "bodyswap",
        Animation = 85371585232532,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11, p12) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy), props (copy), cs (copy), u3 (copy), u2 (copy)
            if u4 == nil then
                local v13 = props["Body Swapping Potion"]:Clone();
                v13:SetAttribute("EmoteProperty", true);
                table.insert(p8, v13);
                cs:AddTag(v13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                local v14 = v13["Body Swapping Potion"];
                v14:SetAttribute("EmoteProperty", true);
                table.insert(p8, v14);
                cs:AddTag(v14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                v14.Part0 = u2["Right Arm"];
                v14.Part1 = v13;
                v14.Parent = u2["Right Arm"];
                v13.Parent = u2;
            end;
        end,

        Dual = {
            DoBoth = false,
            Freeze = false,
            RotateCheck = true,
            Dist = 5,
            NoRotate = 5,

            Callback = function(u15, u16, p17, p18, p19, p20, p21, p22) -- Line: 30, Name: Callback
                -- upvalues: ogsfx (copy)
                if p17.done then
                    return;
                end;

                p17.done = true;
                local v23, v24 = ogsfx({
                    SoundId = "rbxassetid://87033764847973",
                    Volume = 3,
                    CFrame = CFrame.new()
                });
                v24.Parent = u15.PrimaryPart;
                v24.WorldPosition = (u15.PrimaryPart.CFrame * CFrame.new(0, 0, -p18 / 2)).Position;
                v23:Play();
                local Accessory = Instance.new("Accessory");
                Accessory.Parent = u15;
                Accessory.Name = "Bindage";
                game.Debris:AddItem(Accessory, 10);
                table.insert(p17, Accessory);
                local AnimationPlayer = require(u15.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function v26(p25) -- Line: 56
                    -- upvalues: AnimationPlayer (copy), u15 (copy)
                    return AnimationPlayer.playAnimation(u15:FindFirstChild("Humanoid"), p25);
                end;

                local AnimationPlayer2 = require(u16.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function v28(p27) -- Line: 63
                    -- upvalues: AnimationPlayer2 (copy), u16 (copy)
                    return AnimationPlayer2.playAnimation(u16:FindFirstChild("Humanoid"), p27);
                end;

                local v29 = v26(101029815600455);
                v29.Priority = Enum.AnimationPriority.Action4;
                v29:AdjustWeight(1);
                v29:Play();
                table.insert(p17, v29);
                local v30 = v28(108099734894805);
                v30.Priority = Enum.AnimationPriority.Action4;
                v30:AdjustWeight(1);
                v30:Play();
                table.insert(p17, v30);
                local MarkerReachedSignal = v30:GetMarkerReachedSignal("swap");
                table.insert(p17, MarkerReachedSignal:Once(function() -- Line: 81
                    -- upvalues: u16 (copy), u15 (copy), Accessory (copy)
                    for _, v in pairs({ u16, u15 }) do
                        task.delay(4.1, function() -- Line: 84
                            -- upvalues: Accessory (ref), v (copy)
                            if Accessory and Accessory.Parent then
                                for _, v2 in pairs(v.Humanoid:GetPlayingAnimationTracks()) do
                                    if tostring(v2.Animation.AnimationId) == "rbxassetid://85371585232532" then
                                        v2:Stop(0);
                                    end;
                                end;
                            end;
                        end);
                        local ObjectValue = Instance.new("ObjectValue");
                        ObjectValue.Value = v == u16 and u15 or u16;
                        ObjectValue.Name = "swapavatar";
                        ObjectValue.Parent = v;
                        game.Debris:AddItem(ObjectValue, 0.5);
                    end;
                end));
            end
        }
    };
end;