-- ModuleScript: Picnic
-- Path: ReplicatedStorage/Emotes/Defs/Picnic

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, u4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Tag = "paint",
        HideWeapon = true,
        Fix = true,
        Animation = 140367976090553,
        Looped = true,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy), props (copy), u2 (copy), ogsfx (copy)
            if u4 then
                local v12 = props.Sandwich:Clone();
                v12:SetAttribute("EmoteProperty", true);
                table.insert(p8, v12);
                p10.Handle = v12;
                local Sandwich = v12.Sandwich;
                Sandwich:SetAttribute("EmoteProperty", true);
                table.insert(p8, Sandwich);
                p10.md = Sandwich;
                Sandwich.Part0 = u2["Right Arm"];
                Sandwich.Part1 = v12;
                Sandwich.Parent = u2["Right Arm"];
                v12.Parent = u2;

                return;
            end;

            local v13 = props.Blanket:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            p10.Handle = v13;
            local Blanket = v13.Blanket;
            Blanket:SetAttribute("EmoteProperty", true);
            table.insert(p8, Blanket);
            p10.md = Blanket;
            Blanket.Part0 = u2.PrimaryPart;
            Blanket.Part1 = v13;
            Blanket.Parent = u2.PrimaryPart;
            v13.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://1841681029",
                Looped = true,
                Volume = 0.5,
                Parent = v13
            }):Play();
            ogsfx({
                SoundId = "rbxassetid://83896975323570",
                Looped = false,
                Volume = 0.75,
                Parent = u2.Torso
            }):Play();
            local v14 = props.Picnick:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p8, v14);
            p10.Handle = v14;
            v14.Name = "Model";
            local Base = v14.Base;
            Base:SetAttribute("EmoteProperty", true);
            table.insert(p8, Base);
            p10.md = Base;
            Base.Part0 = u2["Right Arm"];
            Base.Part1 = v14.PicnicBasket.Base;
            Base.Parent = u2["Right Arm"];
            v14.Parent = u2;
        end,

        Dual = {
            DoBoth = false,
            Attach = true,
            Freeze = false,
            NoRotate = (1 / 0),
            RotateCheck = true,
            Dist = CFrame.new(0, 0, -5),

            Callback = function(u15, u16, u17, p18) -- Line: 53, Name: Callback
                -- upvalues: ogsfx (copy)
                local AnimationPlayer = require(u15.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u20(p19) -- Line: 65
                    -- upvalues: AnimationPlayer (copy), u15 (copy)
                    return AnimationPlayer.playAnimation(u15:FindFirstChild("Humanoid"), p19);
                end;

                local AnimationPlayer2 = require(u16.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u22(p21) -- Line: 73
                    -- upvalues: AnimationPlayer2 (copy), u16 (copy)
                    return AnimationPlayer2.playAnimation(u16:FindFirstChild("Humanoid"), p21);
                end;

                u22(139619595225529):AdjustWeight(0.001);
                ogsfx({
                    SoundId = "rbxassetid://120033833303346",
                    Volume = 1,
                    Parent = u16["Right Arm"]
                }):Play();
                local v23 = u22(114257381413858);
                v23.Priority = Enum.AnimationPriority.Action4;
                v23:AdjustWeight(1);
                v23:Play();
                table.insert(u17, v23.Stopped:Once(function() -- Line: 91
                    -- upvalues: u22 (copy), u17 (copy), ogsfx (ref), u16 (copy)
                    local v24 = u22(114413870666811);
                    table.insert(u17, v24);
                    v24.Priority = Enum.AnimationPriority.Action4;
                    v24.Looped = true;
                    v24:AdjustWeight(1);
                    local MarkerReachedSignal = v24:GetMarkerReachedSignal("clap");
                    table.insert(u17, MarkerReachedSignal:Connect(function() -- Line: 96
                        -- upvalues: ogsfx (ref), u16 (ref)
                        ogsfx({
                            SoundId = "rbxassetid://109123564480693",
                            Volume = 1,
                            Parent = u16["Right Arm"]
                        }):Play();
                    end));
                    v24:Play();
                end));
                table.insert(u17, v23);
                ogsfx({
                    SoundId = "rbxassetid://111931707991797",
                    Volume = 1,
                    Parent = u15["Right Arm"]
                }):Play();
                local v25 = u20(111355299827059);
                v25.Priority = Enum.AnimationPriority.Action4;
                v25:AdjustWeight(1);
                v25:Play();
                table.insert(u17, v25.Stopped:Once(function() -- Line: 118
                    -- upvalues: u20 (copy), u17 (copy), ogsfx (ref), u15 (copy)
                    local v26 = u20(72956068899498);
                    table.insert(u17, v26);
                    v26.Priority = Enum.AnimationPriority.Action4;
                    v26.Looped = true;
                    local MarkerReachedSignal = v26:GetMarkerReachedSignal("clap");
                    table.insert(u17, MarkerReachedSignal:Connect(function() -- Line: 122
                        -- upvalues: ogsfx (ref), u15 (ref)
                        ogsfx({
                            SoundId = "rbxassetid://101684470526234",
                            Volume = 1,
                            Parent = u15["Right Arm"]
                        }):Play();
                    end));
                    v26:AdjustWeight(1);
                    v26:Play();
                end));
                table.insert(u17, v25);
            end
        },
        Keyframes = {
            freeze = function(p27, p28, p29) -- Line: 138
                p29:AdjustSpeed(0);
            end
        },
        AnimationFixes = { 18897684855, 18897682478, 18897686619 }
    };
end;