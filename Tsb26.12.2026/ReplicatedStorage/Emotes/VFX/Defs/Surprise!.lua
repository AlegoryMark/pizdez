-- ModuleScript: Surprise!
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Surprise!

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local _ = p1.script;

    return {
        CanRotate = true,

        StartupFunction = function(p2) -- Line: 6, Name: StartupFunction
            local Bind = p2.Bind;

            if not Bind then
                return;
            end;

            local TweenService = game:GetService("TweenService");
            local u3 = nil;

            local function fadeExit() -- Line: 13
                -- upvalues: Bind (copy), u3 (ref), TweenService (copy)
                local Attribute = Bind:GetAttribute("PairExitFade");

                if not Attribute then
                    return;
                end;

                if u3 then
                    u3:Disconnect();
                    u3 = nil;
                end;

                local v4 = 0.3 - (workspace:GetServerTimeNow() - Attribute);

                if v4 <= 0 then
                    return;
                end;

                local Folder = Instance.new("Folder");
                Folder.Name = "PairPropFade";
                Folder.Parent = workspace.Thrown;

                for _, descendant in ipairs(Bind:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        local v5 = descendant:Clone();
                        local v6 = descendant;

                        for _, descendant2 in ipairs(v5:GetDescendants()) do
                            if descendant2:IsA("JointInstance") or (descendant2:IsA("WeldConstraint") or descendant2:IsA("LuaSourceContainer")) then
                                descendant2:Destroy();
                            end;
                        end;

                        v5.Anchored = true;
                        v5.CanCollide = false;
                        v5.CanTouch = false;
                        v5.CanQuery = false;
                        v5.CFrame = v6.CFrame;
                        v5.Parent = Folder;
                        v6.LocalTransparencyModifier = 1;
                        TweenService:Create(v5, TweenInfo.new(v4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();

                        for _, descendant2 in ipairs(v5:GetDescendants()) do
                            if descendant2:IsA("Decal") or descendant2:IsA("Texture") then
                                TweenService:Create(descendant2, TweenInfo.new(v4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;
                    end;
                end;

                game:GetService("Debris"):AddItem(Folder, v4 + 0.05);
            end;

            u3 = Bind:GetAttributeChangedSignal("PairExitFade"):Connect(fadeExit);
            Bind.Destroying:Once(function() -- Line: 55
                -- upvalues: u3 (ref)
                if u3 then
                    u3:Disconnect();
                end;
            end);
            fadeExit();
        end
    };
end;