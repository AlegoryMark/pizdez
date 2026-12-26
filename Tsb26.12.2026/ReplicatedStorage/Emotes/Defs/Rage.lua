-- ModuleScript: Rage
-- Path: ReplicatedStorage/Emotes/Defs/Rage

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 15290188901,
        Looped = false,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Keyboard.Handle:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.kb = v11.Keyboard;
            local v12 = props.Keyboard.M6D:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            v12.Name = "Handle";
            v12.Part0 = u2.HumanoidRootPart;
            v12.Part1 = v11;
            v12.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
            local v13 = ogsfx({
                SoundId = "rbxassetid://15290205166",
                TimePosition = 0.25,
                Volume = 2,
                Parent = v11
            });
            v13:Resume();
            p10.s = v13;
        end,

        Keyframes = {
            ["end"] = function(p14, p15, p16) -- Line: 29
                -- upvalues: cs (copy), u2 (copy), u3 (copy)
                local v17 = p14.kb:Clone();
                cs:AddTag(v17, "emotestuff" .. u2.Name);
                p14.kb.Transparency = 1;
                game:GetService("Debris"):AddItem(v17, 5);
                v17.CanCollide = true;
                v17.CanTouch = true;
                v17.CanQuery = false;
                v17.Massless = false;
                v17.CollisionGroup = "nocol";
                v17.CFrame = p14.kb.CFrame;
                v17.CustomPhysicalProperties = PhysicalProperties.new(nil, nil, 1, nil, 1);
                v17.Parent = workspace.Thrown;

                if p14.s then
                    p14.s.Parent = v17;
                end;

                v17:SetNetworkOwner(u3);
                v17.Velocity = Vector3.new(0, -50, 0);
                local math_random_ret = math.random(-90, 90);
                local math_random_ret2 = math.random(-90, 90);
                v17.AssemblyAngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(-90, 90));
            end
        }
    };
end;