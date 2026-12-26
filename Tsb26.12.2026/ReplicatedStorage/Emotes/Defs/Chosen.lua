-- ModuleScript: Chosen
-- Path: ReplicatedStorage/Emotes/Defs/Chosen

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;
    local ts = p1.ts;

    return {
        Idle = 18897538537,
        Animation = 18897534746,
        Fix = true,
        Stun = "Slowed",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://18843153605",
                Volume = 1.2,
                Looped = false,
                ParentTorso = true
            },
            [0.5] = {
                SoundId = "rbxassetid://1838611838",
                Volume = 0.5,
                Looped = true,
                TimePosition = 33,
                Smooth = true
            }
        },

        Startup = function(p8) -- Line: 22, Name: Startup
            -- upvalues: u2 (copy), props (copy), cs (copy), u4 (copy), u3 (copy), ts (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            }, 2.067);
            table.insert(p8, shared_cfolder_ret);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            task.delay(0, function() -- Line: 30
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
            local v9 = props.chosenparticles:Clone();
            v9:SetAttribute("EmoteProperty", true);
            cs:AddTag(v9, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local u10 = {};

            for _, child in pairs(v9:GetChildren()) do
                if child:IsA("Beam") and child.Enabled then
                    table.insert(u10, { child, child.Width1 });
                    child.Enabled = false;
                    child.Width1 = 0;
                end;
            end;

            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = v9;
            Weld.C0 = CFrame.new(
                -1.32054138,
                4.14816093,
                1.88685989,
                1,
                0,
                0,
                0,
                0.965925872,
                0.258818984,
                0,
                -0.258818984,
                0.965925872
            );
            Weld.Parent = v9;
            v9.Parent = u2;
            task.delay(2, function() -- Line: 53
                -- upvalues: u10 (copy), ts (ref)
                for _, v in pairs(u10) do
                    local v11 = v[1];
                    v11.Enabled = true;
                    ts:Create(v11, TweenInfo.new(1 + math.random(), Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Width1 = v[2]
                    }):Play();
                end;
            end);
        end,

        FixAnimations = { 18897538537, 18897534746, 18897540724 },
        End = { 18897540724, 2.133, {
                SoundId = "rbxassetid://15443922202",
                Volume = 1,
                Looped = false
            } }
    };
end;