-- ModuleScript: Around My Way
-- Path: ReplicatedStorage/Emotes/Defs/Around My Way

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, u7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Idle = 18897673759,
        Animation = 18897679922,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {},
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy), cs (copy), u4 (copy), u3 (copy), ogsfx (copy), u7 (copy)
            local u11 = props.BoomBox:Clone();
            u11:SetAttribute("EmoteProperty", true);
            local BoomBox = u11.BoomBox;
            BoomBox:SetAttribute("EmoteProperty", true);
            BoomBox.Part0 = u2.PrimaryPart;
            BoomBox.Part1 = u11;
            BoomBox.Parent = u2.PrimaryPart;
            u11.Parent = u2;
            cs:AddTag(u11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            task.delay(0.25, function() -- Line: 22
                -- upvalues: u11 (copy), ogsfx (ref)
                if u11.Parent then
                    ogsfx({
                        SoundId = "rbxassetid://18843532846",
                        Volume = 1,
                        Parent = u11
                    }):Play();
                end;
            end);
            task.spawn(function() -- Line: 32
                -- upvalues: u7 (ref), u11 (copy), ogsfx (ref)
                local v12 = u7(18897676267);

                repeat
                    task.wait();
                until v12.IsPlaying or not u11.Parent;

                if v12.IsPlaying then
                    task.wait(2.51);

                    if not u11.Parent then
                        return;
                    end;

                    ogsfx({
                        SoundId = "rbxassetid://18843484198",
                        TimePosition = 2.51,
                        Volume = 1,
                        CFrame = u11.CFrame
                    }):Resume();
                end;
            end);
            ogsfx({
                SoundId = "rbxassetid://1843676441",
                Volume = 1,
                Looped = true,
                Parent = u11
            }):Play();
        end,

        End = { 18897676267, 3.217, {
                SoundId = "rbxassetid://18843483804",
                Volume = 1,
                Looped = false
            } }
    };
end;