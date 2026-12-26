-- ModuleScript: Cheers
-- Path: ReplicatedStorage/Emotes/Defs/Cheers

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local ts = p1.ts;

    return {
        HideWeapon = true,
        Tag = "chers",
        Animation = 15486180872,
        Looped = false,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy), props (copy)
            ogsfx({
                SoundId = "rbxassetid://3929467449",
                Volume = 0.5,
                PlaybackSpeed = 1.5,
                Parent = u2.PrimaryPart
            }):Play();
            local v12 = props.Colaa:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local Handle = v12.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v12.Name = "Handle";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v12;
            Handle.Parent = u2["Right Arm"];
            v12.Parent = u2;
        end,

        Dual = {
            DoBoth = false,
            Dist = 3.5,
            NoRotate = 3.15,

            Callback = function(p13, p14, p15, p16) -- Line: 26, Name: Callback
                -- upvalues: ogsfx (copy)
                local v17, v18 = ogsfx({
                    SoundId = "rbxassetid://15486190633",
                    Volume = 1,
                    CFrame = CFrame.new()
                });
                v18.Parent = p13.PrimaryPart;
                v18.WorldPosition = (p13.PrimaryPart.CFrame * CFrame.new(0, 0, -p16 / 2)).Position;
                v17:Play();
            end
        },
        Keyframes = {
            ["end"] = function(p19) -- Line: 40
                -- upvalues: ts (copy)
                ts:Create(p19.Handle["Bloxy Cola Decoration"].Mesh, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = Vector3.new()
                }):Play();
            end
        }
    };
end;