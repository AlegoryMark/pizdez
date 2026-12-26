-- ModuleScript: Dodge
-- Path: ReplicatedStorage/Resources/Shinji/Effects/Dodge

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local u1 = nil;
ClientHooks.OnCharacter(function(p2) -- Line: 11
    -- upvalues: u1 (ref)
    u1 = p2:WaitForChild("HumanoidRootPart");
end);

return {
    ATH = function(p3) -- Line: 17, Name: ATH
        -- upvalues: SFXService (copy), TweenService (copy)
        local U = p3.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.Torso, "AntiTeamDefault");
        local Highlight = Instance.new("Highlight");
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.FillColor = Color3.fromRGB(255, 255, 255);
        Highlight.OutlineTransparency = 1;
        Highlight.FillTransparency = 0;
        local v4 = TweenService:Create(Highlight, TweenInfo.new(1.15, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            FillTransparency = 1
        });
        v4.Completed:Once(function() -- Line: 28
            -- upvalues: Highlight (copy)
            if Highlight ~= nil and Highlight.Parent ~= nil then
                Highlight:Destroy();
            end;
        end);
        Highlight.Parent = U;
        v4:Play();
    end,

    ATD = function(p5) -- Line: 38, Name: ATD
        -- upvalues: u1 (ref), TweenService (copy), VFXService (copy)
        for _, child in u1:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 240;
        BodyVelocity.Parent = u1;
        local v6 = TweenService:Create(NumberValue, TweenInfo.new(0.36, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Value = 5
        });
        v6.Completed:Once(function() -- Line: 51
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        v6:Play();
        task.spawn(function() -- Line: 57
            -- upvalues: BodyVelocity (copy), u1 (ref), NumberValue (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = -u1.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;
        end);
        VFXService.ShakeCamera(0, 0.4, 14, 0.25, 0.25, 0.25);
    end
};