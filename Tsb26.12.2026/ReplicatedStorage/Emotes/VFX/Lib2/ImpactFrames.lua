-- ModuleScript: ImpactFrames
-- Path: ReplicatedStorage/Emotes/VFX/Lib2/ImpactFrames

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local Folder = p1.Folder;
    local u2 = p1.Number == nil and 0.025 or (p1.Number or 0.025);
    local u3 = p1.DisableTween or false;
    local u4 = p1.tweeninfo or TweenInfo.new(u2, Enum.EasingStyle.Sine);
    local u5 = {};

    for _, child in pairs(Folder:GetChildren()) do
        u5[tonumber(child.Name)] = child;
    end;

    local BlurEffect = Instance.new("BlurEffect", workspace.CurrentCamera);
    BlurEffect.Size = p1.Blur or 0;

    local function excuteframes() -- Line: 17
        -- upvalues: u5 (copy), u3 (copy), u2 (copy), BlurEffect (copy), u4 (copy)
        for _, v in ipairs(u5) do
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v6 = v:Clone();
            v6.Parent = workspace_CurrentCamera;

            if u3 then
                task.wait(u2);
                v6:Destroy();
            else
                game.TweenService:Create(BlurEffect, u4, {
                    Size = 0
                }):Play();
                local v7 = game.TweenService:Create(v6, u4, {
                    Brightness = 0,
                    Contrast = 0,
                    Saturation = 0,
                    TintColor = Color3.new(1, 1, 1)
                });
                v7:Play();
                v7.Completed:Wait();
                v6:Destroy();
            end;
        end;

        BlurEffect:Destroy();
    end;

    if p1.yeild then
        excuteframes();

        return;
    end;

    task.spawn(excuteframes);
end;