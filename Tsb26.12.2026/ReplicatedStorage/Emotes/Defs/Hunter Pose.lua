-- ModuleScript: Hunter Pose
-- Path: ReplicatedStorage/Emotes/Defs/Hunter Pose

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 78615192673057,
        Idle = 123794818363362,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        Sounds = { {
                SoundId = "rbxassetid://117253563855238",
                Volume = 2,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy), cs (copy), u4 (copy), u3 (copy)
            local u11 = props.RockBig:Clone();
            u11.Parent = u2;
            u11.Anchored = true;
            u11:SetAttribute("EmoteProperty", true);
            table.insert(p8, u11);
            cs:AddTag(u11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            spawn(function() -- Line: 20
                -- upvalues: u11 (copy), u2 (ref)
                local v12 = tick();

                while task.wait() and (tick() - v12 < 0.5 and u11) do
                    if not u11.Parent then
                        return;
                    end;

                    u11.CFrame = u2.PrimaryPart.CFrame * CFrame.new(0, -1.5, 4);
                end;
            end);
        end
    };
end;