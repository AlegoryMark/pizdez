-- ModuleScript: Snowball
-- Path: ReplicatedStorage/Emotes/Defs/Snowball

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Infinite = true,
        Animation = 93094222682042,
        Idle = 108144977825967,
        Looped = false,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = { {
                SoundId = "rbxassetid://123492905764821",
                ParentTorso = true,
                Volume = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 20, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Snowball:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Snowball = v11.Snowball;
            Snowball:SetAttribute("EmoteProperty", true);
            table.insert(p8, Snowball);
            p10.md = Snowball;
            Snowball.Part0 = u2.PrimaryPart;
            Snowball.Part1 = v11;
            Snowball.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://127749554517948",
                Volume = 2,
                Parent = v11
            }):Play();
            ogsfx({
                SoundId = "rbxassetid://84849690170635",
                Looped = true,
                Volume = 0.65,
                Parent = v11
            }):Play();
            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            }, 0.567);
            table.insert(p8, shared_cfolder_ret);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            task.delay(0, function() -- Line: 48
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
        end,

        Keyframes = {}
    };
end;