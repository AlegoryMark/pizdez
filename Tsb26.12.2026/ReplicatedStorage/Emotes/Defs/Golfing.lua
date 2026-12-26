-- ModuleScript: Golfing
-- Path: ReplicatedStorage/Emotes/Defs/Golfing

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17863077772,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17835937472",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.golfball:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.GolfBall = v11;
            local golfball = v11.golfball;
            golfball:SetAttribute("EmoteProperty", true);
            table.insert(p8, golfball);
            p10.md = golfball;
            golfball.Part0 = u2.HumanoidRootPart;
            golfball.Part1 = v11;
            golfball.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
            local v12 = props.golfclub:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local golfclub = v12.golfclub;
            golfclub:SetAttribute("EmoteProperty", true);
            table.insert(p8, golfclub);
            p10.md = golfclub;
            golfclub.Part0 = u2["Right Arm"];
            golfclub.Part1 = v12;
            golfclub.Parent = u2["Right Arm"];
            v12.Parent = u2;
        end,

        Keyframes = {
            GolfBall = function(p13) -- Line: 32
                -- upvalues: props (copy), cs (copy), u2 (copy), u3 (copy), ogsfx (copy)
                p13.GolfBall.Transparency = 1;
                local u14 = props.golfball:Clone();
                cs:AddTag(u14, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(u14, 5);
                u14.CanCollide = true;
                u14.CanTouch = true;
                u14.CanQuery = false;
                u14.Massless = false;
                u14.CollisionGroup = "nocol";
                u14.CFrame = p13.GolfBall.CFrame;
                u14.CustomPhysicalProperties = PhysicalProperties.new(nil, nil, 1, nil, 1);
                u14.Parent = workspace.Thrown;
                u14:SetNetworkOwner(u3);
                local v15 = u2.PrimaryPart.CFrame + u2.PrimaryPart.CFrame.lookVector * 50;
                local Vector3_new_ret = Vector3.new(0, -workspace.Gravity, 0);
                local u16 = 0;
                u14.Velocity = (v15.Position - u2.PrimaryPart.CFrame * Vector3.new(0, 0, -2) - Vector3_new_ret * 0.5 * 1 * 1) / 1;
                local u18 = u14.Touched:Connect(function(p17) -- Line: 54
                    -- upvalues: u16 (ref), u14 (copy), ogsfx (ref)
                    if p17:IsDescendantOf(workspace.Live) or tick() - u16 < 0.075 then
                        return;
                    end;

                    if math.abs(u14.Velocity.Y) < 4 then
                        return;
                    end;

                    u16 = tick();
                    ogsfx({
                        SoundId = "rbxassetid://9114625926",
                        Volume = 3,
                        Parent = u14,
                        PlaybackSpeed = Random.new():NextNumber(0.9, 1.1)
                    }):Play();
                end);
                task.delay(5, function() -- Line: 70
                    -- upvalues: u18 (ref)
                    u18:Disconnect();
                end);
            end
        }
    };
end;