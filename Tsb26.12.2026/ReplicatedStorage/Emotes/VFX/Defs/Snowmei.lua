-- ModuleScript: Snowmei
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Snowmei

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local Debris = game:GetService("Debris");
    local CollectionService = game:GetService("CollectionService");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local Snowmei = script.RealAssets.Snowmei;
    local CloneGlow = script.Parent.CloneGlow;
    local u2 = {};

    local function flash(p3) -- Line: 15
        -- upvalues: CloneGlow (copy), Debris (copy)
        local v4 = CloneGlow:Clone();
        v4.Parent = p3;
        v4:Emit(5);
        Debris:AddItem(v4, v4.Lifetime.Max + 1);
    end;

    local function hide(p5, u6) -- Line: 22
        -- upvalues: RunService (copy)
        local u7 = {};

        local function add(p8) -- Line: 24
            -- upvalues: u7 (copy)
            if u7[p8] ~= nil then
                return;
            end;

            if p8:IsA("BasePart") or p8:IsA("Decal") then
                u7[p8] = p8.LocalTransparencyModifier;

                return;
            end;

            if (p8:IsA("ParticleEmitter") or (p8:IsA("Beam") or p8:IsA("Trail"))) and p8.Enabled then
                u7[p8] = true;
                p8.Enabled = false;
            end;
        end;

        for _, descendant in p5:GetDescendants() do
            add(descendant);
        end;

        local u9 = p5.DescendantAdded:Connect(add);
        RunService:BindToRenderStep(u6, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 39
            -- upvalues: u7 (copy)
            for i, v in u7 do
                if v ~= true then
                    i.LocalTransparencyModifier = 1;
                end;
            end;
        end);

        return function() -- Line: 46
            -- upvalues: u9 (copy), RunService (ref), u6 (copy), u7 (copy)
            u9:Disconnect();
            RunService:UnbindFromRenderStep(u6);

            for i, v in u7 do
                if i.Parent then
                    if v == true then
                        i.Enabled = true;
                    else
                        i.LocalTransparencyModifier = v;
                    end;
                end;
            end;
        end;
    end;

    local function visuals(u10) -- Line: 61
        -- upvalues: u2 (copy), CloneGlow (copy), Debris (copy), hide (copy), Snowmei (copy), SoundService (copy), CollectionService (copy), TweenService (copy)
        local Parent = u10.Parent;
        local u11;

        if Parent then
            u11 = Parent:FindFirstChild("HumanoidRootPart");
        else
            u11 = Parent;
        end;

        if not (u11 and (u10:IsDescendantOf(game) and not u2[u10])) then
            return;
        end;

        u2[u10] = true;

        if workspace:GetServerTimeNow() - (u10:GetAttribute("SpawnedAt") or 0) < 1 then
            local v12 = CloneGlow:Clone();
            v12.Parent = u11;
            v12:Emit(5);
            Debris:AddItem(v12, v12.Lifetime.Max + 1);
        end;

        local u13 = hide(Parent, "Snowmei_" .. u10.Name);
        local u14 = Snowmei.Snowmei:Clone();
        u14.Name = "Snowmei_" .. Parent.Name;
        u14:PivotTo(u11.CFrame * CFrame.new(0, -3, 0));
        local Weld = Instance.new("Weld");
        local Body = u14.Body;
        Weld.Part0 = u11;
        Weld.Part1 = Body;
        Weld.C0 = u11.CFrame:ToObjectSpace(u14.Body.CFrame);
        Weld.Parent = u14.Body;
        u14.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local u15 = Snowmei.Music:Clone();
        u15.SoundGroup = SoundService:FindFirstChild("Sounds");
        CollectionService:AddTag(u15, "EmoteMusic");
        u15.Parent = u11;
        u15:Play();
        local u16 = nil;
        u16 = u10.AncestryChanged:Connect(function() -- Line: 88
            -- upvalues: u10 (copy), u16 (ref), u2 (ref), u11 (copy), CloneGlow (ref), Debris (ref), u13 (copy), u14 (copy), TweenService (ref), u15 (copy)
            if u10:IsDescendantOf(game) then
                return;
            end;

            u16:Disconnect();
            u2[u10] = nil;

            if u11.Parent then
                local v17 = CloneGlow:Clone();
                v17.Parent = u11;
                v17:Emit(5);
                Debris:AddItem(v17, v17.Lifetime.Max + 1);
            end;

            u13();
            u14:Destroy();
            local v18 = TweenService:Create(u15, TweenInfo.new(0.4), {
                Volume = 0
            });
            v18.Completed:Once(function() -- Line: 100
                -- upvalues: u15 (ref)
                u15:Destroy();
            end);
            v18:Play();
        end);
    end;

    local u19 = false;

    return {
        CanRotate = true,

        Watch = function() -- Line: 108, Name: watch
            -- upvalues: u19 (ref), RunService (copy), Snowmei (copy), CloneGlow (copy), CollectionService (copy), visuals (copy)
            if u19 or not RunService:IsClient() then
                return;
            end;

            u19 = true;
            task.spawn(function() -- Line: 113
                -- upvalues: Snowmei (ref), CloneGlow (ref)
                pcall(function() -- Line: 114
                    -- upvalues: Snowmei (ref), CloneGlow (ref)
                    local v20 = { Snowmei, CloneGlow };
                    game:GetService("ContentProvider"):PreloadAsync(v20);
                end);
            end);
            CollectionService:GetInstanceAddedSignal("SnowmeiEmote"):Connect(function(p21) -- Line: 118
                -- upvalues: visuals (ref)
                task.spawn(visuals, p21);
            end);

            for _, v in CollectionService:GetTagged("SnowmeiEmote") do
                task.spawn(visuals, v);
            end;
        end
    };
end;