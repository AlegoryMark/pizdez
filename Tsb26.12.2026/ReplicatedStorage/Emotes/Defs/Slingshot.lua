-- ModuleScript: Slingshot
-- Path: ReplicatedStorage/Emotes/Defs/Slingshot

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 16598695404,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://16598662412",
                Volume = 1,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.slingshot:Clone();
            v11:SetAttribute("EmoteProperty", true);
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            cs:AddTag(m6d, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            m6d.Part0 = u2["Right Arm"];
            m6d.Part1 = v11.Handle;
            m6d.Name = "Handle";
            m6d.Parent = u2["Right Arm"];
            v11.Parent = u2["Right Arm"];
            p10.rock = v11.rock;
            p10.rock.Trail.Enabled = false;
        end,

        Keyframes = {
            go = function(p12, p13, p14) -- Line: 27
                -- upvalues: cs (copy), u2 (copy), u3 (copy)
                local v15 = p12.rock:Clone();
                cs:AddTag(v15, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(v15, 5);
                v15.CanCollide = false;
                v15.CanTouch = true;
                v15.CanQuery = false;
                v15.Massless = false;
                v15.CollisionGroup = "nocol";
                v15.CFrame = p12.rock.CFrame;
                v15.Trail.Enabled = true;
                p12.rock:Destroy();
                v15.Parent = workspace.Thrown;
                shared.sfx({
                    SoundId = "rbxassetid://9120435415",
                    Volume = 2,
                    Parent = v15
                }):Play();
                local Attachment = Instance.new("Attachment", v15);
                Attachment.Position = Vector3.new(0, 0, 0);
                local LinearVelocity = Instance.new("LinearVelocity", Attachment);
                LinearVelocity.MaxForce = 40000;
                LinearVelocity.VectorVelocity = u2.PrimaryPart.CFrame.lookVector * 200 + Vector3.new(0, 20, 0);
                LinearVelocity.Attachment0 = Attachment;
                game:GetService("Debris"):AddItem(LinearVelocity, 0.15);
                v15:SetNetworkOwner(u3);
            end
        }
    };
end;