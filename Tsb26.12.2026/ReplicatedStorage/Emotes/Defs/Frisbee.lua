-- ModuleScript: Frisbee
-- Path: ReplicatedStorage/Emotes/Defs/Frisbee

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17862066234,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://17837903508",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Frisbee:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Frisbee = v11;
            local Frisbee = v11.Frisbee;
            Frisbee:SetAttribute("EmoteProperty", true);
            table.insert(p8, Frisbee);
            p10.md = Frisbee;
            Frisbee.Part0 = u2["Right Arm"];
            Frisbee.Part1 = v11;
            Frisbee.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            Toss = function(p12) -- Line: 26
                -- upvalues: props (copy), cs (copy), u2 (copy), u3 (copy), ogsfx (copy)
                p12.Frisbee.Transparency = 1;
                local u13 = props.Frisbee:Clone();
                cs:AddTag(u13, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(u13, 5);
                u13.CanCollide = true;
                u13.CanTouch = true;
                u13.CanQuery = false;
                u13.Massless = false;
                u13.CollisionGroup = "nocol";
                u13.CFrame = u2:GetPivot() * CFrame.new(0, 0, -2.5);
                u13.CustomPhysicalProperties = PhysicalProperties.new(nil, nil, 1, nil, 1);
                u13.Parent = workspace.Thrown;
                u13:SetNetworkOwner(u3);
                local u14 = 0;
                u13.AssemblyAngularVelocity = Vector3.new(0, 480, 0);
                u13.AssemblyLinearVelocity = u2:GetPivot().LookVector * 120 + u2:GetPivot().UpVector * 40;
                local u16 = u13.Touched:Connect(function(p15) -- Line: 53
                    -- upvalues: u14 (ref), u13 (copy), ogsfx (ref)
                    if p15:IsDescendantOf(workspace.Live) or tick() - u14 < 0.075 then
                        return;
                    end;

                    if math.abs(u13.Velocity.Y) < 4 then
                        return;
                    end;

                    u14 = tick();
                    ogsfx({
                        SoundId = "rbxassetid://9114538213",
                        Volume = 1,
                        Parent = u13,
                        PlaybackSpeed = Random.new():NextNumber(0.99, 2)
                    }):Play();
                end);
                task.delay(5, function() -- Line: 69
                    -- upvalues: u16 (ref)
                    u16:Disconnect();
                end);
            end
        }
    };
end;