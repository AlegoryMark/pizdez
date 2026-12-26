-- ModuleScript: PlayAttachment
-- Path: ReplicatedStorage/Emotes/VFX/Lib2/PlayAttachment

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");

return function(p1, p2, p3) -- Line: 2
    -- upvalues: TweenService (copy)
    for _, descendant in pairs(p1:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attributes = descendant:GetAttributes();
            local u4 = Attributes.EmitDuration or 0;
            task.delay(Attributes.EmitDelay, function() -- Line: 10
                -- upvalues: u4 (copy), descendant (copy), Attributes (copy)
                if u4 > 0 then
                    task.defer(function() -- Line: 12
                        -- upvalues: descendant (ref), u4 (ref)
                        shared.vfxrate(descendant);
                        descendant.Enabled = true;
                        task.wait(u4);
                        descendant.Enabled = false;
                    end);

                    return;
                end;

                shared.smartEmit(descendant, Attributes.EmitCount);
            end);
        end;

        if descendant:IsA("Beam") then
            local Attributes = descendant:GetAttributes();
            local Duration = Attributes.Duration;
            local u5 = not (p3 and p3.TweenTime) and 0.5 or p3.TweenTime;

            local function Shut_OFF() -- Line: 37
                -- upvalues: TweenService (ref), descendant (copy), u5 (ref)
                TweenService:Create(descendant, TweenInfo.new(u5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Width1 = 0,
                    Width0 = 0
                }):Play();
            end;

            (function() -- Line: 40, Name: Turn_ON
                -- upvalues: TweenService (ref), descendant (copy), u5 (ref), Attributes (copy)
                TweenService:Create(descendant, TweenInfo.new(u5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Width1 = Attributes.Width1,
                    Width0 = Attributes.Width0
                }):Play();
            end)();

            if Duration then
                task.delay(Duration, function() -- Line: 47
                    -- upvalues: Shut_OFF (copy)
                    Shut_OFF();
                end);
            end;
        end;
    end;

    if p2 then
        game.Debris:AddItem(p1, p2);
    end;
end;