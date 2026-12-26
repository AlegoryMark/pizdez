-- ModuleScript: We Ball
-- Path: ReplicatedStorage/Emotes/Defs/We Ball

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local ts = p1.ts;

    return {
        HideWeapon = true,
        Animation = 13874117043,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://13874113188",
                Volume = 2.75,
                Looped = false
            } },

        Startup = function(p8) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy), ts (copy)
            local u9 = props.basketball:Clone();
            table.insert(p8, u9);
            u9:SetAttribute("EmoteProperty", true);
            local v10 = u9:FindFirstChildOfClass("Motor6D");
            table.insert(p8, v10);
            v10:SetAttribute("EmoteProperty", true);
            v10.Part0 = u2.PrimaryPart;
            v10.Parent = u2.PrimaryPart;
            v10.Part1 = u9.Handle;
            u9.Parent = u2;
            task.delay(5.233, function() -- Line: 26
                -- upvalues: u9 (copy)
                if u9 then
                    u9:Destroy();
                end;
            end);
            local v11 = ogsfx({
                SoundId = "rbxassetid://9046712764",
                Volume = 0,
                TimePosition = 0.4,
                Looped = false,
                Parent = u2.PrimaryPart
            });
            v11:SetAttribute("EmoteProperty", true);
            v11:Resume();
            ts:Create(v11, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Volume = 0.4
            }):Play();
            table.insert(p8, v11);
        end
    };
end;