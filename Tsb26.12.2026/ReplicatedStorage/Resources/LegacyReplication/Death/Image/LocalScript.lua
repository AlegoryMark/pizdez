-- LocalScript: LocalScript
-- Path: ReplicatedStorage/Resources/LegacyReplication/Death/Image/LocalScript

-- Decompiled with Potassium's decompiler.

local _ = game.Players.LocalPlayer;
local script_Parent = script.Parent;
local v1 = game:service("TweenService");
v1:Create(script.Object.Value, TweenInfo.new(0.9, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
    Volume = 0
}):Play();
v1:Create(script_Parent, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
    ImageTransparency = 0
}):Play();
task.delay(0.15, function() -- Line: 12
    script.Parent.Parent:SetAttribute("Wow", true);
end);
task.wait(0.18);
v1:Create(script_Parent, TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
    ImageColor3 = Color3.new(1, 1, 1)
}):Play();
task.delay(0.4, function() -- Line: 20
    task.delay(0.07, function() -- Line: 21
        script.Object.Value:Stop();
    end);
    shared.sfx({
        SoundId = "rbxassetid://11343003352",
        Volume = 7,
        Parent = workspace
    }):Play();
end);