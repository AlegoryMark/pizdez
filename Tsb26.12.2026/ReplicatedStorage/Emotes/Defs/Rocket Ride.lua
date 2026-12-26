-- ModuleScript: Rocket Ride
-- Path: ReplicatedStorage/Emotes/Defs/Rocket Ride

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 16584466961,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = { {
                SoundId = "rbxassetid://1837322223",
                Volume = 0.4,
                TimePosition = 0.5,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.rocket:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            v11.Parent = u2;

            for _, child in pairs(v11:GetChildren()) do
                if child.Name ~= "Rocket" and child:IsA("BasePart") then
                    child.Transparency = 1;
                end;
            end;

            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = v11.Base;
            Weld.C0 = CFrame.new(-0.0188751221, -2.70935678, 0.0000305175781, 0, 0, 1, 0, 1, 0, -1, 0, 0);
            Weld.Parent = v11;
            ogsfx({
                SoundId = "rbxassetid://9119414082",
                Volume = 0.3,
                Looped = true,
                Parent = v11.Rocket
            }):Play();
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://16584484676";
            v11.AnimationController:LoadAnimation(Animation):Play();
        end
    };
end;