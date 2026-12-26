-- ModuleScript: Box
-- Path: ReplicatedStorage/Emotes/Defs/Box

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, u7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Idle = 17122254184,
        Animation = 17122214043,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(u8, p9, p10, p11, u12) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy), u7 (copy)
            local u13 = props.Carboard:Clone();
            u13:SetAttribute("EmoteProperty", true);
            table.insert(u8, u13);
            p10.Handle = u13;
            local Handle = u13.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(u8, Handle);
            p10.md = Handle;
            u13.Name = "Base";
            Handle.Part0 = u2.PrimaryPart;
            Handle.Part1 = u13.Base;
            Handle.Parent = u2.PrimaryPart;
            u13.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17122337086",
                Volume = 1,
                TimePosition = 0.25,
                Parent = u13.Base
            }):Resume();
            task.spawn(function() -- Line: 25
                -- upvalues: u7 (ref), u8 (copy), ogsfx (ref), u13 (copy), u12 (copy), u2 (ref)
                local v14 = u7(17122265672);
                v14:AdjustWeight(35);
                table.insert(u8, v14);
                local v15 = ogsfx({
                    SoundId = "rbxassetid://17122337244",
                    Volume = 0.15,
                    Looped = true,
                    Parent = u13.Base
                });

                while task.wait() and not u12.interrupted do
                    if u12.interrupted or not u2.Parent then
                        v14:Stop();
                        break;
                    end;

                    if u2.Humanoid.MoveDirection == Vector3.new() then
                        if v14.IsPlaying then
                            v14:Stop(0.3);
                        end;

                        v15:Stop();
                    else
                        v15:Resume();

                        if not v14.IsPlaying then
                            v14:Play(0.3);
                        end;
                    end;
                end;

                v14:AdjustWeight(0.01);
                v14:Stop();
            end);
        end
    };
end;