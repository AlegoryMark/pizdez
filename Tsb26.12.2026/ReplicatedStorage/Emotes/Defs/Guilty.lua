-- ModuleScript: Guilty
-- Path: ReplicatedStorage/Emotes/Defs/Guilty

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local rnum = p1.rnum;
    local ts = p1.ts;

    return {
        Animation = 15092657164,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15092639799",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.sign:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            v11.Name = "Handle";
            m6d.Part0 = u2["Left Arm"];
            m6d.Part1 = v11.Handle;
            m6d.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            claploop = function(p12, p13, p14, p15) -- Line: 25
                -- upvalues: cs (copy), u2 (copy), script (copy), rnum (copy), ogsfx (copy)
                local Attachment = Instance.new("Attachment");
                cs:AddTag(Attachment, "emotestuff" .. u2.Name);
                Attachment.Parent = workspace.Terrain;
                game:GetService("Debris"):AddItem(Attachment, 5);
                local PrimaryPart = u2.PrimaryPart;
                Attachment.WorldPosition = (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position + Vector3.new(0, 2, 0);
                local v16 = script.ImpactGlow:Clone();
                v16.Parent = Attachment;
                shared.resizeparticle(v16, rnum(1, 1.2));
                v16:Emit(1);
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
            end,

            ["end"] = function(p17, p18, p19) -- Line: 61
                -- upvalues: ts (copy), u2 (copy)
                local sign = p17.Handle.sign;
                game:GetService("Debris"):AddItem(sign, 5);
                p17.Handle.Handle.sign:Destroy();
                sign.Parent = workspace.Thrown;
                ts:Create(sign, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new()
                }):Play();
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                BodyVelocity.Velocity = u2.PrimaryPart.CFrame.RightVector * -20;
                BodyVelocity.Velocity = BodyVelocity.Velocity + Vector3.new(0, 8, 0);
                BodyVelocity.Parent = sign;
                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
            end
        }
    };
end;