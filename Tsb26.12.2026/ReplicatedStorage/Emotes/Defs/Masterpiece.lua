-- ModuleScript: Masterpiece
-- Path: ReplicatedStorage/Emotes/Defs/Masterpiece

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, u4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Tag = "masterpiece1",
        HideWeapon = true,
        Fix = true,
        Animation = 18897684855,
        Looped = true,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy), props (copy), u2 (copy), ogsfx (copy)
            if u4 then
                local v12 = props.Frame:Clone();
                v12:SetAttribute("EmoteProperty", true);
                table.insert(p8, v12);
                p10.Handle = v12;
                local m6d = v12.m6d;
                m6d:SetAttribute("EmoteProperty", true);
                table.insert(p8, m6d);
                p10.md = m6d;
                m6d.Part0 = u2.PrimaryPart;
                m6d.Part1 = v12;
                m6d.Name = "Frame";
                m6d.Parent = u2.PrimaryPart;
                v12.Parent = u2;

                return;
            end;

            ogsfx({
                SoundId = "rbxassetid://1840161104",
                Looped = true,
                Volume = 0.4,
                Parent = u2.PrimaryPart
            }):Play();
            local v13 = props.brush:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            p10.Handle = v13;
            local brush = v13.brush;
            brush:SetAttribute("EmoteProperty", true);
            table.insert(p8, brush);
            p10.md = brush;
            brush.Part0 = u2.PrimaryPart;
            brush.Part1 = v13;
            brush.Parent = u2.PrimaryPart;
            v13.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://18835321626",
                Volume = 1.5,
                Parent = v13
            }):Play();
            local v14 = props.palette:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p8, v14);
            p10.Handle = v14;
            local palette = v14.palette;
            palette:SetAttribute("EmoteProperty", true);
            table.insert(p8, palette);
            p10.md = palette;
            palette.Part0 = u2.PrimaryPart;
            palette.Part1 = v14;
            palette.Parent = u2.PrimaryPart;
            v14.Parent = u2;
        end,

        Dual = {
            DoBoth = false,
            NoLook = true,
            Attach = true,
            Freeze = false,
            NoRotate = (1 / 0),
            RotateCheck = true,
            Dist = CFrame.new(4, 0, 0),

            Callback = function(u15, u16, p17, p18) -- Line: 53, Name: Callback
                -- upvalues: ogsfx (copy)
                local v19, _ = ogsfx({
                    SoundId = "rbxassetid://18835337426",
                    Looped = true,
                    Volume = 1.5,
                    Parent = u16["Right Arm"]
                });
                v19:Play();
                local AnimationPlayer = require(u15.CharacterHandler:WaitForChild("AnimationPlayer"));
                local AnimationPlayer2 = require(u16.CharacterHandler:WaitForChild("AnimationPlayer"));
                local v21 = (function(p20) -- Line: 73
                    -- upvalues: AnimationPlayer2 (copy), u16 (copy)
                    return AnimationPlayer2.playAnimation(u16:FindFirstChild("Humanoid"), p20);
                end)(18897682478);
                v21.Priority = Enum.AnimationPriority.Action4;
                v21.Looped = true;
                v21:AdjustWeight(1);
                v21:Play();
                table.insert(p17, v21);
                local v23 = (function(p22) -- Line: 65
                    -- upvalues: AnimationPlayer (copy), u15 (copy)
                    return AnimationPlayer.playAnimation(u15:FindFirstChild("Humanoid"), p22);
                end)(18897686619);
                v23.Priority = Enum.AnimationPriority.Action4;
                v23.Looped = true;
                v23:AdjustWeight(1);
                v23:Play();
                table.insert(p17, v23);
            end
        },
        Keyframes = {
            freeze = function(p24, p25, p26) -- Line: 94
                p26:AdjustSpeed(0);
            end
        },
        AnimationFixes = { 18897684855, 18897682478, 18897686619 }
    };
end;