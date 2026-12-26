-- ModuleScript: Umbrella
-- Path: ReplicatedStorage/Emotes/Defs/Umbrella

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 14056388573,
        Looped = false,
        Stun = "Slowed",
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 6
                p10:AdjustSpeed(0);
            end,

            open = function(p11, p12, p13) -- Line: 10
                local umbrella = p11.umbrella;

                if not umbrella then
                    return;
                end;

                game:service("TweenService"):Create(umbrella.TopUmbrella.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Scale = Vector3.new(1.1, 0.75, 1.1),
                    Offset = Vector3.new(0, 1, 0)
                }):Play();
            end
        },

        Startup = function(p14, p15, p16) -- Line: 23, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy), props (copy)
            ogsfx({
                SoundId = "rbxassetid://13875814315",
                Volume = 2.5,
                Parent = u2.PrimaryPart
            }):Play();
            local v17 = props.Umbrella:Clone();
            table.insert(p14, v17);
            v17:SetAttribute("EmoteProperty", true);
            local v18 = v17:FindFirstChildOfClass("Motor6D");
            table.insert(p14, v18);
            v18:SetAttribute("EmoteProperty", true);
            v18.Part0 = u2["Right Arm"];
            v18.Parent = u2["Right Arm"];
            v18.Part1 = v17.Handle;
            v17.TopUmbrella.Mesh.Offset = Vector3.new(0, 0, 0);
            v17.TopUmbrella.Mesh.Scale = Vector3.new(0.1, 1.5, 0.1);
            v17.Parent = u2;
            p16.umbrella = v17;
        end
    };
end;