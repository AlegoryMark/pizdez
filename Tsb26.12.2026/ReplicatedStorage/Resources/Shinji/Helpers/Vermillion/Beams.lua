-- ModuleScript: Beams
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Beams

-- Decompiled with Potassium's decompiler.

local BeamUtils = require(script:WaitForChild("BeamUtils"));
local BeamTween = require(script:WaitForChild("BeamTween"));

return table.freeze({
    Get = BeamUtils.Get,
    Set = BeamUtils.Set,
    Enable = BeamUtils.Enable,
    Disable = BeamUtils.Disable,
    Tween = BeamTween.Tween,
    FadeIn = BeamTween.FadeIn,
    FadeOut = BeamTween.FadeOut,
    TweenTextureSpeed = BeamTween.TweenTextureSpeed,
    PulseWidth = BeamTween.PulseWidth,
    Sequence = BeamTween.Sequence,
    BeamUtils = BeamUtils,
    BeamTween = BeamTween
});