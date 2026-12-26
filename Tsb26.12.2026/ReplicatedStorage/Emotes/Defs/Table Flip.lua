-- ModuleScript: Table Flip
-- Path: ReplicatedStorage/Emotes/Defs/Table Flip

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 15438946008,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15438974600",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Table:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Part0 = u2.HumanoidRootPart;
            Handle.Part1 = v11;
            Handle.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end,

        Keyframes = {
            go = function(p12, p13, p14, p15) -- Line: 24
                -- upvalues: props (copy), cs (copy), u2 (copy), u3 (copy), ogsfx (copy)
                local u16 = 0;
                local u17 = props.Table:Clone();
                cs:AddTag(u17, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(u17, 5);
                u17.CanCollide = true;
                u17.CanTouch = true;
                u17.CanQuery = false;
                u17.Massless = false;
                u17.CollisionGroup = "nocol";
                u17.CFrame = p12.Handle.CFrame;
                p12.Handle:Destroy();
                u17.Parent = workspace.Thrown;
                local Attachment = Instance.new("Attachment", u17);
                Attachment.Position = Vector3.new(0, -0.25, 0.25);
                local LinearVelocity = Instance.new("LinearVelocity", Attachment);
                LinearVelocity.MaxForce = 40000;
                LinearVelocity.VectorVelocity = u2.PrimaryPart.CFrame.lookVector * 35 + Vector3.new(0, 60, 0);
                LinearVelocity.Attachment0 = Attachment;
                game:GetService("Debris"):AddItem(LinearVelocity, 0.15);
                u17:SetNetworkOwner(u3);
                local u19 = u17.Touched:Connect(function(p18) -- Line: 47
                    -- upvalues: u16 (ref), u17 (copy), ogsfx (ref)
                    if p18:IsDescendantOf(workspace.Live) or tick() - u16 < 0.075 then
                        return;
                    end;

                    if math.abs(u17.Velocity.Y) < 2 then
                        return;
                    end;

                    u16 = (1 / 0);
                    ogsfx({
                        SoundId = "rbxassetid://15438974803",
                        Volume = 2,
                        Parent = u17
                    }):Play();
                    ogsfx({
                        SoundId = "rbxassetid://9120957636",
                        Volume = 1,
                        Parent = u17
                    }):Play();
                end);
                task.delay(5, function() -- Line: 68
                    -- upvalues: u19 (ref)
                    u19:Disconnect();
                end);
            end
        }
    };
end;