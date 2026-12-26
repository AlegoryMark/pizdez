-- ModuleScript: Ls
-- Path: ReplicatedStorage/Emotes/Defs/Ls

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local rnum = p1.rnum;
    local ts = p1.ts;

    return {
        Infinite = true,
        Animation = 15453677841,
        Looped = true,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 8, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Letter:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            clap = function(p12) -- Line: 19
                -- upvalues: ts (copy), ogsfx (copy)
                ts:Create(p12.Handle.Part.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = Vector3.new(0.24, 0.24, 0.24)
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://9117842014",
                    Volume = 0.25,
                    Parent = p12.Handle.Part
                }):Play();
            end,

            claploop = function(p13, p14, p15, p16) -- Line: 31
                -- upvalues: props (copy), cs (copy), u2 (copy), ogsfx (copy), rnum (copy), u3 (copy), ts (copy)
                local u17 = tick();
                local u18 = props.Letter.Part:Clone();
                cs:AddTag(u18, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(u18, 5);
                u18.CanCollide = true;
                u18.CanTouch = true;
                u18.CanQuery = false;
                u18.Massless = false;
                u18.CollisionGroup = "nocol";
                u18.CFrame = p13.Handle.Part.CFrame;
                p13.Handle.Part.Mesh.Scale = Vector3.new();
                u18.Parent = workspace.Thrown;
                ogsfx({
                    SoundId = "rbxassetid://15453510339",
                    Volume = 0.75,
                    TimePosition = 0.1,
                    Parent = u18,
                    PlaybackSpeed = rnum(0.95, 1.25)
                }):Resume();
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                local CFrame2 = u2.PrimaryPart.CFrame;
                local CFrame_Angles = CFrame.Angles;
                local v19 = rnum(-15, 15);
                local v20 = (CFrame2 * CFrame_Angles(0, math.rad(v19), 0)).lookVector * rnum(30, 40);
                local v21 = rnum(5, 7.5);
                BodyVelocity.Velocity = v20 + Vector3.new(0, v21, 0);
                BodyVelocity.Parent = u18;
                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                u18:SetNetworkOwner(u3);
                local Mesh = u18.Mesh;
                local u23 = u18.Touched:Connect(function(p22) -- Line: 62
                    -- upvalues: u17 (ref), u18 (copy), ogsfx (ref), rnum (ref), ts (ref), Mesh (copy)
                    if p22:IsDescendantOf(workspace.Live) or tick() - u17 < 0.075 then
                        return;
                    end;

                    if math.abs(u18.Velocity.Y) < 2 then
                        return;
                    end;

                    u17 = (1 / 0);
                    ogsfx({
                        SoundId = "rbxassetid://9118172318",
                        Volume = 0.5,
                        Parent = u18,
                        PlaybackSpeed = rnum(1, 1.5)
                    }):Play();
                    task.delay(0.75, function() -- Line: 78
                        -- upvalues: ts (ref), Mesh (ref), u18 (ref)
                        ts:Create(Mesh, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            Scale = Vector3.new(0, 0, 0)
                        }):Play();
                        task.delay(0.5, function() -- Line: 82
                            -- upvalues: u18 (ref)
                            u18:Destroy();
                        end);
                    end);
                end);
                task.delay(1, function() -- Line: 88
                    -- upvalues: u23 (ref)
                    u23:Disconnect();
                end);
            end
        }
    };
end;