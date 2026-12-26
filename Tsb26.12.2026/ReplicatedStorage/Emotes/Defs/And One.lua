-- ModuleScript: And One
-- Path: ReplicatedStorage/Emotes/Defs/And One

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local rnum = p1.rnum;

    return {
        HideWeapon = true,
        Animation = 14616272668,
        Fix = true,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://14615768920",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.basketball:Clone();
            p10.bb = v11;
            table.insert(p8, v11);
            v11:SetAttribute("EmoteProperty", true);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            table.insert(p8, v12);
            v12:SetAttribute("EmoteProperty", true);
            v12.Part0 = u2.PrimaryPart;
            v12.Parent = u2.PrimaryPart;
            v12.C0 = CFrame.new(-1.5, -1.375, 0);
            v12.Part1 = v11.Handle;
            v12.Name = "Handle";
            v11.Parent = u2;
        end,

        Keyframes = {
            jump = function(p13, p14, p15, u16) -- Line: 31
                -- upvalues: rnum (copy), cs (copy), u2 (copy), script (copy), ogsfx (copy)
                task.spawn(function() -- Line: 32
                    -- upvalues: rnum (ref), u16 (copy), cs (ref), u2 (ref), script (ref), ogsfx (ref)
                    for i = 1, rnum(3, 4, true) do
                        if u16.interrupted then
                            return;
                        end;

                        local Attachment = Instance.new("Attachment");
                        cs:AddTag(Attachment, "emotestuff" .. u2.Name);
                        Attachment.Parent = u2.PrimaryPart;
                        game:GetService("Debris"):AddItem(Attachment, 5);
                        local PrimaryPart = u2.PrimaryPart;
                        local Position = PrimaryPart.Position;
                        local v17 = rnum(-10, 10);
                        local v18 = Position + Vector3.new(v17, 0, rnum(-10, 10));
                        Attachment.WorldPosition = PrimaryPart.Position + (v18 - PrimaryPart.Position).Unit * 10;
                        local WorldPosition = Attachment.WorldPosition;
                        local v19 = rnum(1, 3);
                        Attachment.WorldPosition = WorldPosition + Vector3.new(0, v19, 0);
                        local v20 = script.ImpactGlow:Clone();
                        v20.Parent = Attachment;
                        shared.resizeparticle(v20, rnum(1, 1.2));
                        v20:Emit(1);
                        shared.createlight({
                            Position = Attachment.WorldPosition,
                            Color = Color3.new(1, 1, 1),
                            Brightness = rnum(7, 10),
                            Fade = rnum(0.3, 0.5),
                            Range = rnum(10, 12)
                        });
                        ogsfx({
                            Volume = 0.5,
                            SoundId = ({ "rbxassetid://14616094683", "rbxassetid://14616213070", "rbxassetid://14616213367", "rbxassetid://14616213705", "rbxassetid://14616214083" })[math.random(1, 5)],
                            Parent = Attachment
                        }):Play();
                        task.wait(rnum(0, 0.175));
                        local _ = i;
                    end;
                end);
            end,

            throw = function(p21, p22, p23, p24) -- Line: 76
                -- upvalues: props (copy), cs (copy), u2 (copy), u3 (copy), ogsfx (copy)
                p21.bb["B-Ball"].Transparency = 1;
                local u25 = props.basketball["B-Ball"]:Clone();
                cs:AddTag(u25, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(u25, 5);
                u25.CanCollide = true;
                u25.CanTouch = true;
                u25.CanQuery = false;
                u25.Massless = false;
                u25.CollisionGroup = "nocol";
                u25.CFrame = p21.bb["B-Ball"].CFrame;
                u25.CustomPhysicalProperties = PhysicalProperties.new(nil, nil, 1, nil, 1);
                u25.Parent = workspace.Thrown;
                u25:SetNetworkOwner(u3);
                local v26 = u2.PrimaryPart.CFrame + u2.PrimaryPart.CFrame.lookVector * 50;
                local Vector3_new_ret = Vector3.new(0, -workspace.Gravity, 0);
                local u27 = 0;
                u25.Velocity = (v26.Position - u2.PrimaryPart.CFrame * Vector3.new(0, 0, -2) - Vector3_new_ret * 0.5 * 1 * 1) / 1;
                local u29 = u25.Touched:Connect(function(p28) -- Line: 98
                    -- upvalues: u27 (ref), u25 (copy), ogsfx (ref)
                    if p28:IsDescendantOf(workspace.Live) or tick() - u27 < 0.075 then
                        return;
                    end;

                    if math.abs(u25.Velocity.Y) < 4 then
                        return;
                    end;

                    u27 = tick();
                    ogsfx({
                        SoundId = "rbxassetid://14404844095",
                        Volume = 2,
                        Parent = u25,
                        PlaybackSpeed = Random.new():NextNumber(0.9, 1.1)
                    }):Play();
                end);
                task.delay(5, function() -- Line: 114
                    -- upvalues: u29 (ref)
                    u29:Disconnect();
                end);
            end
        }
    };
end;