-- ModuleScript: Bottle Flip
-- Path: ReplicatedStorage/Emotes/Defs/Bottle Flip

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17863045150,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17837070780",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.TSB_waterbottle:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.WaterBottle = v11;
            local TSB_waterbottle = v11.TSB_waterbottle;
            TSB_waterbottle:SetAttribute("EmoteProperty", true);
            table.insert(p8, TSB_waterbottle);
            p10.md = TSB_waterbottle;
            TSB_waterbottle.Part0 = u2.HumanoidRootPart;
            TSB_waterbottle.Part1 = v11;
            TSB_waterbottle.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end,

        Keyframes = {
            Flip = function(p12) -- Line: 25
                -- upvalues: props (copy), cs (copy), u2 (copy), u3 (copy), ogsfx (copy)
                p12.WaterBottle.Transparency = 1;
                local u13 = props.TSB_waterbottle:Clone();
                cs:AddTag(u13, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(u13, 5);
                u13.CanCollide = true;
                u13.CanTouch = true;
                u13.CanQuery = false;
                u13.Massless = false;
                u13.CollisionGroup = "nocol";
                u13.CFrame = p12.WaterBottle.CFrame;
                u13.CustomPhysicalProperties = PhysicalProperties.new(nil, nil, 1, nil, 1);
                u13.Parent = workspace.Thrown;
                u13:SetNetworkOwner(u3);
                local v14 = u2.PrimaryPart.CFrame + u2.PrimaryPart.CFrame.lookVector * 20;
                local Vector3_new_ret = Vector3.new(0, -workspace.Gravity, 0);
                local u15 = 0;
                u13.Velocity = (v14.Position - u2.PrimaryPart.CFrame * Vector3.new(0, 0, -2) - Vector3_new_ret * 0.5 * 1 * 1) / 1;
                u13.AssemblyAngularVelocity = Vector3.new(15, 0, 0);
                local u17 = u13.Touched:Connect(function(p16) -- Line: 48
                    -- upvalues: u15 (ref), u13 (copy), ogsfx (ref)
                    if p16:IsDescendantOf(workspace.Live) or tick() - u15 < 0.075 then
                        return;
                    end;

                    if math.abs(u13.Velocity.Y) < 4 then
                        return;
                    end;

                    u15 = tick();
                    ogsfx({
                        SoundId = "rbxassetid://9125743366",
                        Volume = 3,
                        Parent = u13,
                        PlaybackSpeed = Random.new():NextNumber(1.5, 2)
                    }):Play();
                end);
                task.delay(5, function() -- Line: 64
                    -- upvalues: u17 (ref)
                    u17:Disconnect();
                end);
            end
        }
    };
end;