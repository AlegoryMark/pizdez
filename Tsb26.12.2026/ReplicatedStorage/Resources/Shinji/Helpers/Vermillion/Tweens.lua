-- ModuleScript: Tweens
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Tweens

-- Decompiled with Potassium's decompiler.

local TweenInstance = require(script:WaitForChild("TweenInstance"));
local TweenGroup = require(script:WaitForChild("TweenGroup"));
local TweenUtils = require(script:WaitForChild("TweenUtils"));
local Spin = require(script:WaitForChild("Spin"));

return table.freeze({
    TweenInstance = TweenInstance,
    TweenGroup = TweenGroup,
    TweenUtils = TweenUtils,
    Spin = Spin,
    Tween = TweenInstance.Tween,
    Quick = TweenInstance.Quick,
    SetProperty = TweenInstance.SetProperty,
    Group = TweenGroup.new,
    Lerp = TweenUtils.Lerp,
    Ease = TweenUtils.Ease,
    Presets = TweenUtils.Presets
});