-- ModuleScript: Traditional Duel
-- Path: ReplicatedStorage/Emotes/Defs/Traditional Duel

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local rnum = p1.rnum;
    local ts = p1.ts;

    return {
        HideWeapon = true,
        FixRotation = true,
        Fix = true,
        Tag = "duelgun",
        Animation = 15502751480,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            ready = function(p8, p9) -- Line: 6
                -- upvalues: ogsfx (copy), rnum (copy), u2 (copy), ts (copy)
                ogsfx({
                    SoundId = "rbxassetid://15502708435",
                    Volume = rnum(1.9, 2.1),
                    Parent = u2.Torso
                }):Play();

                for _, v in pairs(p9) do
                    if typeof(v) == "Instance" and (v:IsA("Sound") and v.SoundId == "rbxassetid://1843699308") then
                        ts:Create(v, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            Volume = 0
                        }):Play();
                    end;
                end;
            end,

            shoot = function(u10) -- Line: 21
                for _, child in pairs(u10.Revolver.Shoot:GetChildren()) do
                    child.Enabled = true;
                end;

                task.delay(0.05, function() -- Line: 25
                    -- upvalues: u10 (copy)
                    u10.Revolver.Shoot:Destroy();
                end);
            end,

            away = function(p11) -- Line: 30
                -- upvalues: ts (copy)
                ts:Create(p11.Revolver.Gun.Mesh, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = Vector3.new()
                }):Play();
            end
        },

        Startup = function(p12, p13, p14) -- Line: 37, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v15 = props.Revolver:Clone();
            v15:SetAttribute("EmoteProperty", true);
            table.insert(p12, v15);
            p14[v15.Name] = v15;
            local Handle = v15.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p12, Handle);
            p14.md = Handle;
            v15.Name = "Handle";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v15;
            Handle.C0 = CFrame.new(0, -1, -0.01);
            Handle.C1 = CFrame.new(0, 0, 0);
            v15:FindFirstChildOfClass("Weld").C0 = CFrame.new(-0.245002747, -0.67500329, 0.100135803, 1, 0, -0, 0, 0, 1, 0, -1, 0);
            Handle.Parent = u2["Right Arm"];
            v15.Parent = u2;
        end,

        Dual = {
            DoBoth = false,
            Dist = 16,
            NoRotate = 10.3,

            Callback = function(p16, p17, p18, p19) -- Line: 55, Name: Callback
                -- upvalues: ogsfx (copy)
                local _, _ = ogsfx({
                    SoundId = "rbxassetid://15502708235",
                    Volume = 1,
                    Parent = p16.Torso
                }):Play();
                local _, _ = ogsfx({
                    SoundId = "rbxassetid://15502708235",
                    Volume = 1,
                    Parent = p17.Torso
                }):Play();
                local v20, u21 = ogsfx({
                    SoundId = "rbxassetid://1843699308",
                    Volume = 1,
                    CFrame = CFrame.new()
                });
                table.insert(p18, v20);
                v20:Play();
                u21.Parent = p16.PrimaryPart;
                u21.ChildRemoved:Connect(function() -- Line: 77
                    -- upvalues: u21 (copy)
                    if #u21:GetChildren() == 0 then
                        u21:Destroy();
                    end;
                end);
                u21.WorldPosition = (p16.PrimaryPart.CFrame * CFrame.new(0, 0, -p19 / 2)).Position;
                ogsfx({
                    SoundId = "rbxassetid://1842188393",
                    Volume = 1,
                    Parent = u21
                }):Play();
            end
        }
    };
end;