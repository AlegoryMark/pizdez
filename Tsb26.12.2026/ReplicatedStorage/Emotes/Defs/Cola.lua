-- ModuleScript: Cola
-- Path: ReplicatedStorage/Emotes/Defs/Cola

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local ts = p1.ts;

    return {
        HideWeapon = true,
        Animation = 17120842242,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.ColaTwo:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
            p10.mesh = v11.Mesh;
            ogsfx({
                SoundId = "rbxassetid://17120785426",
                Volume = 1,
                Parent = v11
            }):Play();
        end,

        Keyframes = {
            ["end"] = function(p12, p13) -- Line: 27
                -- upvalues: ts (copy)
                ts:Create(p12.mesh, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = Vector3.new()
                }):Play();
            end
        }
    };
end;