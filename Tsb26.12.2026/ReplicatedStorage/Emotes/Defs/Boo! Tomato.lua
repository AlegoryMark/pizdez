-- ModuleScript: Boo! Tomato
-- Path: ReplicatedStorage/Emotes/Defs/Boo! Tomato

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17863116997,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17837284253",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.TSB_tomato:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.TSB_tomato = v11;
            v11.Transparency = 1;
            local TSB_tomato = v11.TSB_tomato;
            TSB_tomato:SetAttribute("EmoteProperty", true);
            table.insert(p8, TSB_tomato);
            p10.md = TSB_tomato;
            TSB_tomato.Part0 = u2.HumanoidRootPart;
            TSB_tomato.Part1 = v11;
            TSB_tomato.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end,

        Keyframes = {
            TomatoAppear = function(p12) -- Line: 26
                p12.TSB_tomato.Transparency = 0;
            end,

            Tomato = function(p13) -- Line: 30
                -- upvalues: props (copy), cs (copy), u2 (copy), u3 (copy), ogsfx (copy)
                p13.TSB_tomato.Transparency = 1;
                local u14 = props.TSB_tomato:Clone();
                cs:AddTag(u14, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(u14, 5);
                u14.CanCollide = true;
                u14.CanTouch = true;
                u14.CanQuery = false;
                u14.Massless = false;
                u14.CollisionGroup = "nocol";
                u14.CFrame = p13.TSB_tomato.CFrame;
                u14.CustomPhysicalProperties = PhysicalProperties.new(nil, nil, 1, nil, 1);
                u14.Parent = workspace.Thrown;
                u14:SetNetworkOwner(u3);
                local v15 = u2.PrimaryPart.CFrame + u2.PrimaryPart.CFrame.lookVector * 40;
                local Vector3_new_ret = Vector3.new(0, -workspace.Gravity + 70, 0);
                local v16 = u2.PrimaryPart.CFrame * CFrame.new(0, 0, -2);
                local u17 = 0;
                u14.Velocity = (v15.Position - v16.Position - Vector3_new_ret * 0.5 * 1 * 1) / 1;
                local u19 = u14.Touched:Connect(function(p18) -- Line: 52
                    -- upvalues: u17 (ref), u14 (copy), ogsfx (ref)
                    if p18:IsDescendantOf(workspace.Live) or tick() - u17 < 0.075 then
                        return;
                    end;

                    if math.abs(u14.Velocity.Y) < 4 then
                        return;
                    end;

                    u17 = tick();
                    ogsfx({
                        SoundId = "rbxassetid://9120112840",
                        Volume = 3,
                        Parent = u14,
                        PlaybackSpeed = Random.new():NextNumber(1.5, 2)
                    }):Play();
                end);
                task.delay(5, function() -- Line: 69
                    -- upvalues: u19 (ref)
                    if u19 then
                        u19:Disconnect();
                    end;
                end);
            end
        }
    };
end;