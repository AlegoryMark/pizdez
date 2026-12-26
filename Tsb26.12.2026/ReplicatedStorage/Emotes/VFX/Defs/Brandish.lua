-- ModuleScript: Brandish
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Brandish

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local ts = p1.ts;

    return {
        Startup = function(p2) -- Line: 5, Name: Startup
            -- upvalues: script (copy), ts (copy)
            local Brandish = script.RealAssets.Brandish;
            local Char = p2.Char;
            local PrimaryPart = Char.PrimaryPart;
            local RealAnim = p2.RealAnim;

            local function emit(p3) -- Line: 11
                for _, descendant in ipairs(p3:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                    end;
                end;
            end;

            local function burst(p4, p5) -- Line: 18
                -- upvalues: PrimaryPart (copy), emit (copy)
                local v6 = p4:Clone();
                v6.CFrame = PrimaryPart.CFrame * p5;
                v6.Parent = workspace.Thrown;
                game.Debris:AddItem(v6, 4);
                emit(v6);
            end;

            local targChar = p2.targChar;
            local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, -5.8), Vector3.new(1, 0, 0), Vector3.new(0, 0, -1));
            local u7 = {};
            local u8 = nil;
            local u9 = nil;
            local u10 = nil;
            local u11 = Vector3.new(0, 0, 0);
            local u12 = false;

            local function hide(p13) -- Line: 30
                -- upvalues: u7 (copy)
                if p13:IsA("BasePart") or p13:IsA("Decal") then
                    u7[p13] = p13.LocalTransparencyModifier;
                    p13.LocalTransparencyModifier = 1;
                end;
            end;

            local Folder = Instance.new("Folder");
            Folder.Destroying:Connect(function() -- Line: 37
                -- upvalues: u12 (ref), u7 (copy), u8 (ref)
                if u12 then
                    return;
                end;

                for i, v in pairs(u7) do
                    if i.Parent then
                        i.LocalTransparencyModifier = v;
                    end;
                end;

                if u8 then
                    u8:Destroy();
                end;
            end);
            table.insert(p2.cleanup, Folder);

            local function stab() -- Line: 46
                -- upvalues: Char (copy), targChar (copy), u8 (ref), u7 (copy), u9 (ref), ts (ref), CFrame_fromMatrix_ret (copy)
                local Rapier = Char:FindFirstChild("Rapier");

                if Rapier then
                    Rapier = Rapier:FindFirstChild("HandleR");
                end;

                local v14 = targChar and targChar:FindFirstChild("Head");

                if not (Rapier and v14) then
                    return;
                end;

                u8 = v14:Clone();

                for _, descendant in ipairs(u8:GetDescendants()) do
                    if descendant:IsA("JointInstance") or (descendant:IsA("LuaSourceContainer") or descendant:IsA("ParticleEmitter")) then
                        descendant:Destroy();
                    end;
                end;

                u8.Name = "BrandishHead";
                u8.Anchored = false;
                u8.CanCollide = false;
                u8.CanQuery = false;
                u8.CanTouch = false;
                u8.Massless = true;
                u8.LocalTransparencyModifier = 0;

                if v14:IsA("BasePart") or v14:IsA("Decal") then
                    u7[v14] = v14.LocalTransparencyModifier;
                    v14.LocalTransparencyModifier = 1;
                end;

                for _, child in ipairs(v14:GetChildren()) do
                    if child:IsA("BasePart") or child:IsA("Decal") then
                        u7[child] = child.LocalTransparencyModifier;
                        child.LocalTransparencyModifier = 1;
                    end;
                end;

                for _, child in ipairs(targChar:GetChildren()) do
                    local v15 = child:IsA("Accessory") and child:FindFirstChild("Handle");
                    local v16;

                    if v15 then
                        v16 = v15:FindFirstChild("AccessoryWeld");
                    else
                        v16 = v15;
                    end;

                    if v16 and (v16.Part0 == v14 or v16.Part1 == v14) then
                        local v17 = v15:Clone();

                        for _, descendant in ipairs(v17:GetDescendants()) do
                            if descendant:IsA("JointInstance") then
                                descendant:Destroy();
                            end;
                        end;

                        v17.Anchored = false;
                        v17.CanCollide = false;
                        v17.CanQuery = false;
                        v17.CanTouch = false;
                        v17.Massless = true;
                        v17.LocalTransparencyModifier = 0;
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = u8;
                        Weld.Part1 = v17;
                        Weld.C0 = v14.CFrame:ToObjectSpace(v15.CFrame);
                        Weld.Parent = v17;
                        v17.Parent = u8;

                        if v15:IsA("BasePart") or v15:IsA("Decal") then
                            u7[v15] = v15.LocalTransparencyModifier;
                            v15.LocalTransparencyModifier = 1;
                        end;
                    end;
                end;

                u8.CFrame = v14.CFrame;
                u9 = Instance.new("Weld");
                u9.Part0 = Rapier;
                u9.Part1 = u8;
                u9.C0 = Rapier.CFrame:ToObjectSpace(v14.CFrame);
                u9.Parent = u8;
                u8.Parent = workspace.Thrown;
                ts:Create(u9, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    C0 = CFrame_fromMatrix_ret
                }):Play();
            end;

            local u22 = {
                { 8, function() -- Line: 113
                        -- upvalues: Char (copy), emit (copy)
                        task.spawn(function() -- Line: 114
                            -- upvalues: Char (ref), emit (ref)
                            local v18 = Char:FindFirstChild("Rapier") or Char:WaitForChild("Rapier", 0.5);

                            if v18 then
                                emit(v18);
                            end;
                        end);
                    end },
                { 204, function() -- Line: 119
                        -- upvalues: Brandish (copy), PrimaryPart (copy), emit (copy), stab (copy)
                        local Hit1 = Brandish.Hit1;
                        local CFrame_new_ret = CFrame.new(0.306, 0.094, -2.644);
                        local v19 = Hit1:Clone();
                        v19.CFrame = PrimaryPart.CFrame * CFrame_new_ret;
                        v19.Parent = workspace.Thrown;
                        game.Debris:AddItem(v19, 4);
                        emit(v19);
                        stab();
                    end },
                { 257, function() -- Line: 123
                        -- upvalues: Brandish (copy), PrimaryPart (copy), emit (copy)
                        local Out = Brandish.Out;
                        local CFrame_new_ret = CFrame.new(0.544, -0.406, -1.748);
                        local v20 = Out:Clone();
                        v20.CFrame = PrimaryPart.CFrame * CFrame_new_ret;
                        v20.Parent = workspace.Thrown;
                        game.Debris:AddItem(v20, 4);
                        emit(v20);
                    end },
                { 306, function() -- Line: 97, Name: flick
                        -- upvalues: u8 (ref), u9 (ref), u12 (ref), u11 (ref)
                        if not (u8 and u9) then
                            return;
                        end;

                        u12 = true;
                        u9:Destroy();
                        local v21 = u11;

                        if v21.Magnitude > 60 then
                            v21 = v21.Unit * 60;
                        end;

                        u8.Massless = false;
                        u8.CanCollide = true;
                        u8.AssemblyLinearVelocity = v21 + Vector3.new(0, 8, 0);
                        local math_random_ret = math.random(-15, 15);
                        local math_random_ret2 = math.random(-15, 15);
                        u8.AssemblyAngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(-15, 15));
                        game.Debris:AddItem(u8, 8);
                    end }
            };
            local u23 = 1;
            local cleanup = p2.cleanup;
            local RenderStepped = game:GetService("RunService").RenderStepped;
            table.insert(cleanup, RenderStepped:Connect(function(p24) -- Line: 127
                -- upvalues: RealAnim (copy), Char (copy), u10 (ref), u11 (ref), u22 (copy), u23 (ref)
                if not RealAnim.IsPlaying then
                    return;
                end;

                local v25 = RealAnim.TimePosition * 60;
                local Rapier = Char:FindFirstChild("Rapier");

                if Rapier then
                    Rapier = Rapier:FindFirstChild("HandleR");
                end;

                if Rapier then
                    local Position = (Rapier.CFrame * CFrame.new(0, 0, -5.8)).Position;

                    if u10 then
                        u11 = (Position - u10) / math.max(p24, 0.004166666666666667);
                    end;

                    u10 = Position;
                end;

                while u22[u23] and u22[u23][1] <= v25 do
                    u22[u23][2]();
                    u23 = u23 + 1;
                end;
            end));
        end
    };
end;