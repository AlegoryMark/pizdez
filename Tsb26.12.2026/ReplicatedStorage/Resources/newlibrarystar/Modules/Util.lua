-- ModuleScript: Util
-- Path: ReplicatedStorage/Resources/newlibrarystar/Modules/Util

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");

return {
    scaleModel = function(p1: userdata, p2: userdata, p3: number) -- Line: 5, Name: scaleModel
        -- upvalues: Debris (copy), TweenService (copy)
        local Model = Instance.new("Model");
        Model.Name = "ScaleTemp";
        Model.Parent = workspace:FindFirstChild("Thrown") or workspace;
        p1.Parent = Model;
        Debris:AddItem(Model, 5);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Parent = Model;
        NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 13
            -- upvalues: Model (copy), NumberValue (copy)
            Model:ScaleTo(NumberValue.Value);
        end);
        TweenService:Create(NumberValue, p2, {
            Value = p3
        }):Play();
    end
};