-- ModuleScript: Garbage
-- Path: ReplicatedStorage/Emotes/Defs/Garbage

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 14498295360,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 6
                p10:AdjustSpeed(0);
            end
        },

        Startup = function(p11, p12, p13) -- Line: 11, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v14 = props.trashbag:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p11, v14);
            p13.Handle = v14;
            local v15 = v14:FindFirstChildOfClass("Motor6D");
            v15:SetAttribute("EmoteProperty", true);
            table.insert(p11, v15);
            p13.md = v15;
            v15.Part0 = u2.PrimaryPart;
            v15.Part1 = v14.Sphere;
            v15.Name = "Sphere";
            v15.Parent = u2.PrimaryPart;
            v14.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://14498158970",
                Volume = 1,
                Parent = v14.Sphere
            }):Play();
        end
    };
end;