-- ModuleScript: Lets Larp
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Lets Larp

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local CFrame_new_ret = CFrame.new(-0.6746, 1.6159, -1.0798);
    local CFrame_identity = CFrame.identity;

    local function emit(u2, u3) -- Line: 7
        local v4 = u2:GetAttribute("EmitDelay") or 0;

        if v4 > 0 then
            task.delay(v4, function() -- Line: 10
                -- upvalues: u2 (copy), u3 (copy)
                if u2.Parent then
                    u2:Emit(u3);
                end;
            end);

            return;
        end;

        u2:Emit(u3);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p5) -- Line: 22, Name: StartupFunction
            -- upvalues: script (copy), CFrame_new_ret (copy), CFrame_identity (copy), emit (copy)
            local Char = p5.Char;
            local Bind = p5.Bind;
            local RealAnim = p5.RealAnim;

            if Char then
                Char = Char:FindFirstChild("HumanoidRootPart");
            end;

            if not (Char and (Bind and (RealAnim and Bind:IsDescendantOf(game)))) then
                return;
            end;

            local v6 = script.RealAssets["Lets Larp"];

            local function place(p7, p8) -- Line: 30
                -- upvalues: Char (copy)
                local v9 = p7:Clone();
                v9.CFrame = Char.CFrame * p8;
                local Weld = Instance.new("Weld");
                Weld.Part0 = Char;
                Weld.Part1 = v9;
                Weld.C0 = p8;
                Weld.Parent = v9;
                v9.Parent = workspace.Thrown;

                return v9;
            end;

            local v10 = CFrame_new_ret;
            local u11 = v6.Orb:Clone();
            u11.CFrame = Char.CFrame * v10;
            local Weld = Instance.new("Weld");
            Weld.Part0 = Char;
            Weld.Part1 = u11;
            Weld.C0 = v10;
            Weld.Parent = u11;
            u11.Parent = workspace.Thrown;
            local v12 = CFrame_identity;
            local u13 = v6.Text:Clone();
            u13.CFrame = Char.CFrame * v12;
            local Weld2 = Instance.new("Weld");
            Weld2.Part0 = Char;
            Weld2.Part1 = u13;
            Weld2.C0 = v12;
            Weld2.Parent = u13;
            u13.Parent = workspace.Thrown;
            local Children = u11.Enable:GetChildren();
            table.insert(Children, u11.Spec22);
            local u14 = {};

            local function fire(p15) -- Line: 47
                -- upvalues: u14 (copy), Bind (copy), Children (copy), u11 (copy), emit (ref), u13 (copy)
                if u14[p15] or not Bind:IsDescendantOf(game) then
                    return;
                end;

                if p15 ~= "Orb" then
                    if p15 == "Text" then
                        u14[p15] = true;

                        for _, descendant in u13:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                emit(descendant, 1);
                            end;
                        end;
                    end;

                    return;
                end;

                u14[p15] = true;

                for _, v in Children do
                    v.Enabled = true;
                end;

                for _, child in u11.Emit:GetChildren() do
                    emit(child, child:GetAttribute("EmitCount"));
                end;
            end;

            local u16 = nil;
            u16 = Bind.AncestryChanged:Connect(function() -- Line: 70
                -- upvalues: Bind (copy), u16 (ref), u11 (copy), u13 (copy)
                if Bind:IsDescendantOf(game) then
                    return;
                end;

                u16:Disconnect();
                u11:Destroy();
                u13:Destroy();
            end);
            local u17 = RealAnim.KeyframeReached:Connect(fire);
            RealAnim.Stopped:Once(function() -- Line: 80
                -- upvalues: u17 (copy)
                u17:Disconnect();
            end);

            if RealAnim.TimePosition >= 0.767 then
                fire("Orb");
            end;

            if RealAnim.TimePosition >= 1 then
                fire("Text");
            end;
        end
    };
end;