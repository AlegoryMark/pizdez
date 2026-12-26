-- ModuleScript: RAHHH
-- Path: ReplicatedStorage/Emotes/Defs/RAHHH

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Fix = true,
        Animation = 14403375793,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://14399836732",
                Volume = 1,
                Looped = false
            } },
        Keyframes = {
            slam = function(p8) -- Line: 15
                -- upvalues: props (copy), cs (copy), u2 (copy), u3 (copy), ogsfx (copy)
                local u9 = props.basketball["B-Ball"]:Clone();
                cs:AddTag(u9, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(u9, 5);
                u9.CanCollide = true;
                u9.CanTouch = true;
                u9.CanQuery = false;
                u9.Massless = false;
                u9.CollisionGroup = "nocol";
                u9.CFrame = p8.bb["B-Ball"].CFrame;
                u9.Velocity = Vector3.new(0, -75, 0);
                u9.CustomPhysicalProperties = PhysicalProperties.new(nil, nil, 1, nil, 1);
                u9.Parent = workspace.Thrown;
                u9:SetNetworkOwner(u3);
                local u10 = 0;
                local u12 = u9.Touched:Connect(function(p11) -- Line: 31
                    -- upvalues: u10 (ref), u9 (copy), ogsfx (ref)
                    if p11:IsDescendantOf(workspace.Live) or tick() - u10 < 0.075 then
                        return;
                    end;

                    if math.abs(u9.Velocity.Y) < 4 then
                        return;
                    end;

                    u10 = tick();
                    ogsfx({
                        SoundId = "rbxassetid://14404844095",
                        Volume = 2,
                        Parent = u9,
                        PlaybackSpeed = Random.new():NextNumber(0.9, 1.1)
                    }):Play();
                end);
                task.delay(5, function() -- Line: 47
                    -- upvalues: u12 (ref)
                    u12:Disconnect();
                end);
                p8.bb:Destroy();
                ogsfx({
                    SoundId = "rbxassetid://14405165735",
                    Volume = 1,
                    Parent = p8.hoop
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://14404816151",
                    Volume = 2,
                    Parent = u2:FindFirstChild("Torso")
                }):Play();
            end
        },

        Startup = function(p13, p14, p15) -- Line: 66, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v16 = props.basketball:Clone();
            p15.bb = v16;
            table.insert(p13, v16);
            v16:SetAttribute("EmoteProperty", true);
            local v17 = props.hoop:Clone();
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = v17.Main;
            Weld.Parent = v17;
            Weld.C0 = CFrame.new(
                0.0489730835,
                5.62188959,
                -4.88491774,
                -2.98023224e-8,
                1.49011612e-8,
                0.99999994,
                0,
                1,
                1.49011612e-8,
                -1,
                0,
                2.98023224e-8
            );
            v17:SetAttribute("EmoteProperty", true);
            table.insert(p13, v17);
            v17.Parent = u2;
            p15.hoop = v17.Main;
            local v18 = v16:FindFirstChildOfClass("Motor6D");
            table.insert(p13, v18);
            v18:SetAttribute("EmoteProperty", true);
            v18.Part0 = u2["Left Arm"];
            v18.Parent = u2["Left Arm"];
            v18.C0 = CFrame.new(0, -1.375, 0);
            v18.Part1 = v16.Handle;
            v16.Parent = u2;
        end
    };
end;