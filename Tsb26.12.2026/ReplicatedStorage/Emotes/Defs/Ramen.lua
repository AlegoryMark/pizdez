-- ModuleScript: Ramen
-- Path: ReplicatedStorage/Emotes/Defs/Ramen

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;
    local ts = p1.ts;

    return {
        HideWeapon = true,
        Infinite = true,
        IdleKeyframes = true,
        Idle = 15503362953,
        Animation = 15503201875,
        Looped = false,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://15503358454",
                Volume = 2,
                Looped = false
            },
            [0.01] = {
                SoundId = "rbxassetid://1842247132",
                Volume = 0.15,
                Looped = true
            }
        },
        Keyframes = {
            clap = function(u8, p9, u10) -- Line: 21
                -- upvalues: ts (copy), ogsfx (copy), u2 (copy)
                task.delay(0.2, function() -- Line: 22
                    -- upvalues: u10 (copy), u8 (copy)
                    if not u10.IsPlaying then
                        return;
                    end;

                    for _, v in pairs({ u8.stickRight, u8.stickLeft }) do
                        if v:GetAttribute("OG4") then
                            v.Attachment1.Position = v:GetAttribute("OG");
                            v.Attachment0.Position = v:GetAttribute("OG4");
                        end;
                    end;

                    u8.stickRight.Enabled = true;
                    u8.stickLeft.Enabled = true;
                end);
                task.delay(1.15, function() -- Line: 37
                    -- upvalues: u10 (copy), u8 (copy), ts (ref)
                    if not u10.IsPlaying then
                        return;
                    end;

                    for _, v in pairs({ u8.stickRight, u8.stickLeft }) do
                        if not v:GetAttribute("OG") then
                            v:SetAttribute("OG", v.Attachment1.Position);
                        end;

                        if not v:GetAttribute("OG4") then
                            v:SetAttribute("OG4", v.Attachment0.Position);
                        end;

                        v.Attachment1.Position = v:GetAttribute("OG");
                        v.Attachment0.Position = v:GetAttribute("OG4");
                        v.Enabled = true;
                        ts:Create(v.Attachment1, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            WorldPosition = v.Attachment0.WorldPosition
                        }):Play();

                        if not v:GetAttribute("OG2") then
                            v:SetAttribute("OG2", v.Width1);
                        end;

                        if not v:GetAttribute("OG3") then
                            v:SetAttribute("OG3", v.Width0);
                        end;

                        ts:Create(v, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Width1 = 0,
                            Width0 = 0
                        }):Play();
                    end;
                end);
                ogsfx({
                    SoundId = "rbxassetid://15503358374",
                    Volume = 2,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            claploop = function(u11, p12, u13) -- Line: 77
                -- upvalues: ts (copy), ogsfx (copy), u2 (copy)
                task.delay(0.4, function() -- Line: 78
                    -- upvalues: u13 (copy), u11 (copy), ts (ref), ogsfx (ref)
                    if not u13.IsPlaying then
                        return;
                    end;

                    for _, v in pairs({ u11.stickRight, u11.stickLeft }) do
                        ts:Create(v.Attachment1, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Position = v:GetAttribute("OG")
                        }):Play();
                        ts:Create(v, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Width1 = v:GetAttribute("OG2"),
                            Width0 = v:GetAttribute("OG3")
                        }):Play();
                    end;

                    task.delay(2.89, function() -- Line: 94
                        -- upvalues: u13 (ref), u11 (ref), ts (ref), ogsfx (ref)
                        if not u13.IsPlaying then
                            return;
                        end;

                        for _, v in pairs({ u11.stickRight, u11.stickLeft }) do
                            ts:Create(v.Attachment0, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                WorldPosition = v.Attachment1.WorldPosition
                            }):Play();
                            ogsfx({
                                SoundId = "rbxassetid://344167846",
                                Volume = 0.08,
                                Parent = u11.Handle
                            }):Play();
                            task.delay(0.5, function() -- Line: 110
                                -- upvalues: u13 (ref), v (copy)
                                if not u13.IsPlaying then
                                    return;
                                end;

                                v.Enabled = false;
                            end);
                        end;
                    end);
                end);
                u11.stickRight.Enabled = true;
                u11.stickLeft.Enabled = true;
                ogsfx({
                    SoundId = "rbxassetid://15503358531",
                    Volume = 2,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        },

        Startup = function(p14, p15, p16) -- Line: 132, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v17 = script.Ramen.Handle:Clone();
            v17:SetAttribute("EmoteProperty", true);
            table.insert(p14, v17);
            p16.Handle = v17;
            local Handle = v17.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p14, Handle);
            p16.md = Handle;
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v17;
            Handle.Parent = u2["Left Arm"];
            v17.Parent = u2;

            for _, v in pairs({ "stickLeft", "stickRight" }) do
                local v18 = script.Ramen[v]:Clone();
                v18:SetAttribute("EmoteProperty", true);
                table.insert(p14, v18);
                v18.Parent = u2["Right Arm"];
                local v19 = v18[v];
                v19:SetAttribute("EmoteProperty", true);
                table.insert(p14, v19);
                v19.Part0 = u2["Right Arm"];
                v19.Part1 = v18;
                v19.Parent = u2["Right Arm"];
                v18.Beam.Attachment0 = v18.Attachment;
                v18.Beam.Attachment1 = v17.Bowl.Noodles[string.gsub(v18.Name, "stick", "")];
                v18.Beam.Enabled = false;
                p16[v] = v18.Beam;
            end;
        end
    };
end;