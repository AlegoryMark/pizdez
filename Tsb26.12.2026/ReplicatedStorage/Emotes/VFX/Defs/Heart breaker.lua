-- ModuleScript: Heart breaker
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Heart breaker

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local u2 = {
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "PullEffect", "Mist2" },
            Keys = { { 0, false }, { 118, true }, { 206, false } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "PullEffect", "Mist1" },
            Keys = { { 0, false }, { 118, true }, { 206, false } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "PullEffect", "Mist3" },
            Keys = { { 0, false }, { 118, true }, { 206, false } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "PullEffect", "Glow" },
            Keys = { { 0, false }, { 118, true }, { 206, false } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "PullEffect", "Flare" },
            Keys = { { 0, false }, { 118, true }, { 206, false } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "PullEffect", "BackGlow" },
            Keys = { { 0, false }, { 118, true }, { 206, false } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "PullEffect", "Main2" },
            Keys = { { 0, false }, { 118, true } }
        },
        {
            Root = "User",
            Property = "Width0",
            Path = { "Right Arm", "PullEffect", "Main2" },
            Keys = { { 128, 0 }, { 141, 8 }, { 202, 8 }, { 210, 0 } }
        },
        {
            Root = "User",
            Property = "Width1",
            Path = { "Right Arm", "PullEffect", "Main2" },
            Keys = { { 128, 0 }, { 141, 3 }, { 202, 3 }, { 210, 0 } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "PullEffect", "Main1" },
            Keys = { { 0, false }, { 118, true } }
        },
        {
            Root = "User",
            Property = "Width0",
            Path = { "Right Arm", "PullEffect", "Main1" },
            Keys = { { 128, 0 }, { 141, 3 }, { 202, 3 }, { 210, 0 } }
        },
        {
            Root = "User",
            Property = "Width1",
            Path = { "Right Arm", "PullEffect", "Main1" },
            Keys = { { 128, 0 }, { 141, 1 }, { 202, 1 }, { 210, 0 } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "PullEffect", "Main3" },
            Keys = { { 0, false }, { 118, true } }
        },
        {
            Root = "User",
            Property = "Width0",
            Path = { "Right Arm", "PullEffect", "Main3" },
            Keys = { { 128, 0 }, { 141, 10 }, { 202, 10 }, { 210, 0 } }
        },
        {
            Root = "User",
            Property = "Width1",
            Path = { "Right Arm", "PullEffect", "Main3" },
            Keys = { { 128, 0 }, { 141, 3 }, { 202, 3 }, { 210, 0 } }
        },
        {
            Root = "Victim",
            Property = "Enabled",
            Path = { "Torso", "PullEnd", "BackGlow" },
            Keys = { { 0, false }, { 118, true }, { 210, false } }
        },
        {
            Root = "Victim",
            Property = "Enabled",
            Path = { "Torso", "PullEnd", "Glow" },
            Keys = { { 0, false }, { 118, true }, { 210, false } }
        },
        {
            Root = "Victim",
            Property = "Enabled",
            Path = { "Torso", "PullEnd", "Mist1" },
            Keys = { { 0, false }, { 118, true }, { 210, false } }
        },
        {
            Root = "Victim",
            Property = "Enabled",
            Path = { "Torso", "PullEnd", "Mist2" },
            Keys = { { 0, false }, { 118, true }, { 210, false } }
        },
        {
            Root = "Victim",
            Property = "Enabled",
            Path = { "Torso", "PullEnd", "Mist3" },
            Keys = { { 0, false }, { 118, true }, { 210, false } }
        },
        {
            Root = "World",
            Property = "Enabled",
            Path = { "FloatEffect", "Attachment", "Mist1" },
            Keys = { { 0, false }, { 102, true }, { 129, false } }
        },
        {
            Root = "World",
            Property = "Enabled",
            Path = { "FloatEffect", "Attachment", "Mist2" },
            Keys = { { 0, false }, { 102, true }, { 129, false } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Leg", "Mist1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Leg", "Mist2" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Torso", "Mist1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Torso", "Mist2" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Head", "Mist2" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Left Arm", "Mist1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Left Arm", "Mist2" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Left Leg", "Mist1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Left Leg", "Mist2" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "Mist1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "Mist2" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Head", "Mist1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Head", "Glow1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Left Arm", "Glow1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Left Leg", "Glow1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Arm", "Glow1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Right Leg", "Glow1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "User",
            Property = "Enabled",
            Path = { "Torso", "Glow1" },
            Keys = { { 0, false }, { 210, true } }
        },
        {
            Root = "Victim",
            Property = "Enabled",
            Path = { "Head", "Trail1", "Trail" },
            Keys = { { 0, false }, { 85, true }, { 97, false } }
        }
    };

    local function sample(p3, p4, p5) -- Line: 48
        local v6 = 1;

        while p3[v6 + 1] and p3[v6 + 1][1] <= p4 do
            v6 = v6 + 1;
        end;

        local v7 = p3[v6];
        local v8 = p3[v6 + 1];

        if p5 or not v8 then
            return v7[2];
        end;

        local math_clamp_ret = math.clamp((p4 - v7[1]) / (v8[1] - v7[1]), 0, 1);

        return v7[2] + (v8[2] - v7[2]) * math_clamp_ret;
    end;

    return {
        Startup = function(u9) -- Line: 57, Name: Startup
            -- upvalues: script (copy), u2 (copy), RunService (copy), sample (copy)
            local HeartBreaker = script.RealAssets.HeartBreaker;
            local u10 = HeartBreaker.FX:Clone();
            u10.Name = "HeartBreakerVFX";
            u10:SetAttribute("DelayDeletion", 2);
            local CFrame = u9.Char.HumanoidRootPart.CFrame;

            for _, child in ipairs(u10:GetChildren()) do
                child.CFrame = CFrame * child:GetAttribute("Offset");
            end;

            u10.Parent = workspace.Thrown;
            table.insert(u9.cleanup, u10);
            local v11 = {
                World = u10,
                User = {},
                Victim = {}
            };
            local u12 = { u10 };

            local function install(p13, p14, p15) -- Line: 68
                -- upvalues: u12 (copy), u9 (copy)
                for _, child in ipairs(p13:GetChildren()) do
                    local v16 = p14:FindFirstChild(child.Name);

                    if v16 then
                        p15[child.Name] = {};
                        local v17 = child;

                        for _, child2 in ipairs(child:GetChildren()) do
                            local v18 = child2:Clone();
                            v18:SetAttribute("HeartBreakerEffect", true);
                            v18:SetAttribute("DelayDeletion", 2);
                            v18.Parent = v16;
                            p15[v17.Name][v18.Name] = v18;
                            table.insert(u12, v18);
                            table.insert(u9.cleanup, v18);
                        end;
                    end;
                end;
            end;

            install(HeartBreaker.User, u9.Char, v11.User);
            install(HeartBreaker.Victim, u9.targChar, v11.Victim);
            local PullEffect = v11.User["Right Arm"].PullEffect;
            local PullEnd = v11.Victim.Torso.PullEnd;

            for _, child in ipairs(PullEffect:GetChildren()) do
                if child:IsA("Beam") then
                    child.Attachment0 = PullEnd;
                    child.Attachment1 = PullEffect;
                end;
            end;

            local Head = v11.Victim.Head;
            Head.Trail1.Trail.Attachment0 = Head.Trail1;
            Head.Trail1.Trail.Attachment1 = Head.Trail2;
            local u19 = {};

            for _, v in ipairs(u2) do
                local v20 = v11[v.Root];
                local v21 = v;

                for _, v2 in ipairs(v.Path) do
                    if typeof(v20) == "Instance" then
                        v20 = v20:FindFirstChild(v2);
                    else
                        v20 = v20[v2];
                    end;

                    local v22 = "Missing Heart breaker effect " .. table.concat(v21.Path, ".");
                    assert(v20, v22);
                end;

                table.insert(u19, {
                    Object = v20,
                    Property = v21.Property,
                    Keys = v21.Keys
                });
            end;

            local function disable(p23) -- Line: 105
                local function off(p24) -- Line: 106
                    if p24:IsA("ParticleEmitter") or (p24:IsA("Beam") or (p24:IsA("Trail") or p24:IsA("Light"))) then
                        p24.Enabled = false;
                    end;
                end;

                if p23:IsA("ParticleEmitter") or (p23:IsA("Beam") or (p23:IsA("Trail") or p23:IsA("Light"))) then
                    p23.Enabled = false;
                end;

                for _, descendant in ipairs(p23:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Light"))) then
                        descendant.Enabled = false;
                    end;
                end;
            end;

            local u25 = false;

            local function close() -- Line: 113
                -- upvalues: u25 (ref), u12 (copy), disable (copy)
                if u25 then
                    return;
                end;

                u25 = true;

                for _, v in ipairs(u12) do
                    disable(v);
                end;
            end;

            local Folder = Instance.new("Folder");
            Folder.Name = "HeartBreakerVFXCleanup";
            Folder.Destroying:Once(close);
            table.insert(u9.cleanup, Folder);
            table.insert(u9.cleanup, u9.RealAnim.Stopped:Once(close));

            if u9.Bind then
                table.insert(u9.cleanup, u9.Bind.AncestryChanged:Connect(function() -- Line: 123
                    -- upvalues: u9 (copy), u25 (ref), u12 (copy), disable (copy)
                    if not u9.Bind:IsDescendantOf(workspace) then
                        if u25 then
                            return;
                        end;

                        u25 = true;

                        for _, v in ipairs(u12) do
                            disable(v);
                        end;
                    end;
                end));
            end;

            local u26 = { { 92, "Slam" }, { 154, "FloorBurst" }, { 210, "TransformationBurst" } };
            local u27 = 1;
            local u28 = {};
            table.insert(u9.cleanup, RunService.RenderStepped:Connect(function() -- Line: 129
                -- upvalues: u25 (ref), u9 (copy), u19 (copy), sample (ref), u26 (copy), u27 (ref), u10 (copy), u28 (copy)
                if u25 then
                    return;
                end;

                local TimePosition = u9.RealAnim.TimePosition;
                local v29 = TimePosition * 60 + 0.001;

                for _, v in ipairs(u19) do
                    v.Object[v.Property] = sample(v.Keys, v29, v.Property == "Enabled");
                end;

                while u26[u27] and u26[u27][1] <= v29 do
                    for _, descendant in ipairs(u10[u26[u27][2]]:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                        end;
                    end;

                    u27 = u27 + 1;
                    task.wait();
                end;

                if v29 >= 209 then
                    for _, descendant in ipairs(u9.targChar:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CanCollide = false;
                        end;

                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            descendant.Transparency = 1;
                        end;
                    end;
                end;

                for _, v in ipairs({ u9.Char, u9.targChar }) do
                    for _, descendant in ipairs(v:GetDescendants()) do
                        if descendant:IsA("Sound") and (not u28[descendant] and (descendant.IsLoaded and (descendant.IsPlaying and (descendant.SoundId == "rbxassetid://138996217864912" or descendant.SoundId == "rbxassetid://123863559364118")))) then
                            descendant.TimePosition = TimePosition;
                            u28[descendant] = true;
                        end;
                    end;
                end;
            end));
        end
    };
end;