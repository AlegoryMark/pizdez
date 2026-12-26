-- ModuleScript: Flashlight
-- Path: ReplicatedStorage/Emotes/Defs/Flashlight

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Idle = 17120870445,
        Animation = 17120866178,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Flashlight:Clone();
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Handle = v11.Handle;
            cs:AddTag(Handle, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v11.Name = "Handle";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
            p10.mesh = v11.SurfaceLight;
            ogsfx({
                SoundId = "rbxassetid://17120880738",
                Volume = 1,
                Parent = v11
            }):Play();
        end,

        Keyframes = {
            start = function(p12, p13) -- Line: 27
                p12.mesh.Enabled = true;
            end
        },
        End = { 17120873919, 0.983, {
                SoundId = "rbxassetid://12981981352",
                Volume = 1,
                Looped = false
            } }
    };
end;