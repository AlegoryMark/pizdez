-- ModuleScript: Flames Of Atar
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Flames Of Atar

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local Lighting = game:GetService("Lighting");
    local Debris = game:GetService("Debris");
    local HttpService = game:GetService("HttpService");
    local u2 = {
        { 0, { "Body", "Left Arm", "XX1", "BeamU1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XX1", "Specs1V" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XX1", "Specs1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XXX1", "Fire1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XXX1", "Specs1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XXX1", "Specs1V" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XX1", "Fire1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "FireAura1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "FireAura2" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "AuraSpecs2V" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "C", "FireAura2" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XX2", "BeamO1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XXX2", "BeamOU1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XXX1", "BeamOU3" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XX1", "BeamO2" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XX1", "BeamO3" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XXX1", "BeamOU2" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XXX1", "BeamUU1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XX1", "BeamO1" }, "Enabled", false },
        { 0, { "FX", "FireCast2", "X", "WindB" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "Glow" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "AuraSpecs2" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "AuraSpecs1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "AuraSpecs1" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "AuraSpecs2" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "XXX1", "BeamOU1" }, "Enabled", false },
        { 0, { "Body", "Torso", "C", "Glow" }, "Enabled", false },
        { 0, { "Body", "Torso", "G", "Overlap" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "XXX1", "Specs1V" }, "Enabled", false },
        { 0, { "FX", "FireCast1", "X", "WindB" }, "Enabled", false },
        { 0, { "Body", "Torso", "BlurRemain2" }, "Enabled", false },
        { 0, { "Camera", "camera", "ScreenFX1", "BlurLoop1" }, "Enabled", false },
        { 0, { "Body", "Torso", "BlurRemain" }, "Enabled", false },
        { 0, { "Camera", "camera", "ScreenFXX1", "Blur" }, "Enabled", false },
        { 0, { "Camera", "camera", "ScreenFXX2", "Blur" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "XXX1", "Fire1" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "XXX1", "Specs1" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "XX1", "Specs1" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "AuraSpecs2V" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "XX1", "Specs1V" }, "Enabled", false },
        { 0, { "Body", "Left Arm", "FireBlur1" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "C", "FireAura2" }, "Enabled", false },
        { 0, { "Body", "Torso", "Smoke" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "FireAura2" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "XX1", "Fire1" }, "Enabled", false },
        { 0, { "Body", "Right Arm", "FireAura1" }, "Enabled", false },
        { 57, { "FX", "Cast", "C", "Rays" }, "Emit", 2 },
        { 57, { "FX", "Cast", "C", "Glow" }, "Emit", 1 },
        { 144, { "FX", "Steps", "S2V", "Wave1" }, "Emit", 3 },
        { 144, { "FX", "Steps", "S2V", "Wave2" }, "Emit", 3 },
        { 144, { "FX", "Steps", "S1V", "Wave1" }, "Emit", 3 },
        { 144, { "FX", "Steps", "S2", "Wave2" }, "Emit", 3 },
        { 144, { "FX", "Steps", "S1", "Smoke1" }, "Emit", 11 },
        { 144, { "FX", "Steps", "S1", "Smoke2" }, "Emit", 11 },
        { 144, { "FX", "Steps", "S1", "Smoke3" }, "Emit", 14 },
        { 144, { "FX", "Steps", "S1", "Wave1" }, "Emit", 3 },
        { 144, { "FX", "Steps", "S1", "Rocks2" }, "Emit", 11 },
        { 144, { "FX", "Steps", "S1", "Flash1" }, "Emit", 2 },
        { 144, { "FX", "Steps", "S1", "Rocks1" }, "Emit", 22 },
        { 144, { "FX", "Steps", "S1", "Crack" }, "Emit", 1 },
        { 144, { "FX", "Steps", "S1V", "Wave2" }, "Emit", 3 },
        { 144, { "FX", "Steps", "S1", "Wave2" }, "Emit", 3 },
        { 144, { "FX", "Steps", "S1", "Flash2" }, "Emit", 2 },
        { 144, { "FX", "Steps", "S2", "Flash1" }, "Emit", 2 },
        { 144, { "FX", "Steps", "S2", "Smoke3" }, "Emit", 14 },
        { 144, { "FX", "Steps", "S2", "Wave1" }, "Emit", 3 },
        { 144, { "FX", "Steps", "S2", "Crack" }, "Emit", 1 },
        { 144, { "FX", "Steps", "S2", "Smoke1" }, "Emit", 11 },
        { 144, { "FX", "Steps", "S2", "Smoke2" }, "Emit", 11 },
        { 144, { "FX", "Steps", "S2", "Rocks2" }, "Emit", 11 },
        { 144, { "FX", "Steps", "S2", "Rocks1" }, "Emit", 22 },
        { 144, { "FX", "Steps", "S2", "Flash2" }, "Emit", 2 },
        { 146, { "FX", "Steps", "S2", "Air1R" }, "Emit", 4 },
        { 146, { "FX", "Steps", "S1", "Air1L" }, "Emit", 4 },
        { 146, { "FX", "Steps", "S2", "Air2R" }, "Emit", 7 },
        { 146, { "FX", "Steps", "S2", "Air3R" }, "Emit", 4 },
        { 146, { "FX", "Steps", "S1", "Smoke4L" }, "Emit", 6 },
        { 146, { "FX", "Steps", "S1", "Air2L" }, "Emit", 7 },
        { 146, { "FX", "Steps", "S1", "Air3L" }, "Emit", 4 },
        { 170, { "FX", "Steps", "S2", "Air2R" }, "Emit", 7 },
        { 170, { "FX", "Steps", "S3", "Smoke4" }, "Emit", 6 },
        { 170, { "FX", "Steps", "S2", "Air3R" }, "Emit", 4 },
        { 170, { "FX", "Steps", "S2", "Air1R" }, "Emit", 4 },
        { 172, { "FX", "Steps", "S3", "Rocks1" }, "Emit", 22 },
        { 172, { "FX", "Steps", "S3", "Flash1" }, "Emit", 2 },
        { 172, { "FX", "Steps", "S3", "Rocks2" }, "Emit", 11 },
        { 172, { "FX", "Steps", "S3", "Flash2" }, "Emit", 2 },
        { 172, { "FX", "Steps", "S3", "Crack" }, "Emit", 1 },
        { 172, { "FX", "Steps", "S3", "Smoke2" }, "Emit", 11 },
        { 172, { "FX", "Steps", "S3", "Smoke1" }, "Emit", 11 },
        { 172, { "FX", "Steps", "S3", "Wave1" }, "Emit", 3 },
        { 172, { "FX", "Steps", "S3", "Wave2" }, "Emit", 3 },
        { 172, { "FX", "Steps", "S3", "Smoke3" }, "Emit", 14 },
        { 173, { "FX", "Steps", "S3", "Air2R" }, "Emit", 7 },
        { 173, { "FX", "Steps", "S3", "Air1R" }, "Emit", 4 },
        { 173, { "FX", "Steps", "S3", "Air3R" }, "Emit", 4 },
        { 196, { "FX", "Steps", "S4", "Smoke4" }, "Emit", 6 },
        { 196, { "FX", "Steps", "S1", "Air2L" }, "Emit", 7 },
        { 196, { "FX", "Steps", "S1", "Air1L" }, "Emit", 4 },
        { 196, { "FX", "Steps", "S1", "Smoke4L" }, "Emit", 6 },
        { 196, { "FX", "Steps", "S1", "Air3L" }, "Emit", 4 },
        { 198, { "FX", "Steps", "S4", "Air1R" }, "Emit", 4 },
        { 198, { "FX", "Steps", "S4", "Wave2" }, "Emit", 3 },
        { 198, { "FX", "Steps", "S4", "Rocks2" }, "Emit", 11 },
        { 198, { "FX", "Steps", "S4", "Wave1" }, "Emit", 3 },
        { 198, { "FX", "Steps", "S4", "Air3R" }, "Emit", 4 },
        { 198, { "FX", "Steps", "S4", "Air2R" }, "Emit", 7 },
        { 198, { "FX", "Steps", "S4", "Crack" }, "Emit", 1 },
        { 198, { "FX", "Steps", "S4", "Rocks1" }, "Emit", 22 },
        { 198, { "FX", "Steps", "S4", "Flash2" }, "Emit", 2 },
        { 198, { "FX", "Steps", "S4", "Smoke1" }, "Emit", 11 },
        { 198, { "FX", "Steps", "S4", "Flash1" }, "Emit", 2 },
        { 198, { "FX", "Steps", "S4", "Smoke2" }, "Emit", 11 },
        { 198, { "FX", "Steps", "S4", "Smoke3" }, "Emit", 14 },
        { 223, { "FX", "Steps", "S6", "Smoke4" }, "Emit", 6 },
        { 223, { "FX", "Steps", "S5", "Smoke4" }, "Emit", 6 },
        { 224, { "FX", "Steps", "S6", "Air3RV" }, "Emit", 4 },
        { 224, { "FX", "Steps", "S5", "Air3LV" }, "Emit", 4 },
        { 224, { "FX", "Steps", "S5", "Air2LV" }, "Emit", 7 },
        { 224, { "FX", "Steps", "S6", "Air1RV" }, "Emit", 4 },
        { 224, { "FX", "Steps", "S6", "Air2RV" }, "Emit", 7 },
        { 224, { "FX", "Steps", "S5", "Air1LV" }, "Emit", 4 },
        { 225, { "FX", "Steps", "S6", "Wave1" }, "Emit", 3 },
        { 225, { "FX", "Steps", "S6", "Wave2" }, "Emit", 3 },
        { 225, { "FX", "Steps", "S6", "Smoke3" }, "Emit", 14 },
        { 225, { "FX", "Steps", "S6", "Smoke1" }, "Emit", 11 },
        { 225, { "FX", "Steps", "S6", "Smoke2" }, "Emit", 11 },
        { 225, { "FX", "Steps", "S6", "Rocks2" }, "Emit", 11 },
        { 225, { "FX", "Steps", "S5", "Flash2" }, "Emit", 2 },
        { 225, { "FX", "Steps", "S6", "Crack" }, "Emit", 1 },
        { 225, { "FX", "Steps", "S5", "Rocks2" }, "Emit", 11 },
        { 225, { "FX", "Steps", "S5", "Wave1" }, "Emit", 3 },
        { 225, { "FX", "Steps", "S5", "Smoke1" }, "Emit", 11 },
        { 225, { "FX", "Steps", "S6", "Flash1" }, "Emit", 2 },
        { 225, { "FX", "Steps", "S6", "Flash2" }, "Emit", 2 },
        { 225, { "FX", "Steps", "S5", "Wave2" }, "Emit", 3 },
        { 225, { "FX", "Steps", "S5", "Rocks1" }, "Emit", 22 },
        { 225, { "FX", "Steps", "S5", "Crack" }, "Emit", 1 },
        { 225, { "FX", "Steps", "S6", "Rocks1" }, "Emit", 22 },
        { 225, { "FX", "Steps", "S5", "Smoke3" }, "Emit", 14 },
        { 225, { "FX", "Steps", "S5", "Flash1" }, "Emit", 2 },
        { 225, { "FX", "Steps", "S5", "Smoke2" }, "Emit", 11 },
        { 321, { "Body", "Right Arm", "X", "RemainR" }, "Enabled", true },
        { 325, { "Camera", "camera", "ScreenFX1", "WaveFlash1" }, "Emit", 2 },
        { 325, { "FX", "Swings", "C1", "Flash3" }, "Emit", 1 },
        { 325, { "FX", "Swings", "C1", "Flash2" }, "Emit", 1 },
        { 325, { "FX", "Swings", "C1", "Flash4" }, "Emit", 1 },
        { 325, { "FX", "Swings", "C1", "Trail2" }, "Emit", 2 },
        { 325, { "FX", "Swings", "C1", "Trail1" }, "Emit", 2 },
        { 325, { "FX", "Swings", "C1", "Trail3" }, "Emit", 2 },
        { 325, { "FX", "Swings", "C1", "Trail4" }, "Emit", 2 },
        { 325, { "FX", "Swings", "C1", "Flash1" }, "Emit", 1 },
        { 330, { "Camera", "camera", "ScreenFXX1", "Blur" }, "Enabled", true },
        { 330, { "Camera", "camera", "ScreenFXX2", "Blur" }, "Enabled", true },
        { 334, { "Body", "Right Arm", "X", "RemainR" }, "Enabled", false },
        { 334, { "Body", "Left Arm", "X", "RemainL" }, "Enabled", true },
        { 340, { "FX", "Swings", "C2", "Flash4" }, "Emit", 1 },
        { 340, { "FX", "Swings", "C2", "Flash3" }, "Emit", 1 },
        { 340, { "FX", "Swings", "C2", "Flash2" }, "Emit", 1 },
        { 340, { "FX", "Swings", "C2", "Trail4" }, "Emit", 2 },
        { 340, { "FX", "Swings", "C2", "Trail2" }, "Emit", 2 },
        { 340, { "FX", "Swings", "C2", "Flash1" }, "Emit", 1 },
        { 340, { "FX", "Swings", "C2", "Trail1" }, "Emit", 2 },
        { 340, { "FX", "Swings", "C2", "Trail3" }, "Emit", 2 },
        { 340, { "Camera", "camera", "ScreenFX1", "WaveFlash1" }, "Emit", 2 },
        { 350, { "Body", "Left Arm", "X", "RemainL" }, "Enabled", false },
        { 367, { "Body", "Left Leg", "X", "RemainLL" }, "Enabled", true },
        { 371, { "Camera", "camera", "ScreenFX1", "WaveFlash1" }, "Emit", 2 },
        { 371, { "FX", "Swings", "C3", "Trail2" }, "Emit", 2 },
        { 371, { "FX", "Swings", "C3", "Trail3" }, "Emit", 2 },
        { 371, { "FX", "Swings", "C3", "Trail4" }, "Emit", 2 },
        { 371, { "FX", "Swings", "C3", "Flash3" }, "Emit", 1 },
        { 371, { "FX", "Swings", "C3", "Trail1" }, "Emit", 2 },
        { 371, { "FX", "Swings", "C3", "Flash2" }, "Emit", 1 },
        { 371, { "FX", "Swings", "C3", "Flash1" }, "Emit", 1 },
        { 373, { "Body", "Left Leg", "X", "RemainLL" }, "Enabled", false },
        { 414, { "FX", "Swings", "C4", "Trail3" }, "Emit", 2 },
        { 414, { "Camera", "camera", "ScreenFX1", "WaveFlash1" }, "Emit", 2 },
        { 414, { "FX", "Swings", "C4", "Trail4" }, "Emit", 2 },
        { 414, { "FX", "Swings", "C4", "Trail1" }, "Emit", 2 },
        { 414, { "FX", "Swings", "C5", "Slash1" }, "Emit", 1 },
        { 414, { "FX", "Swings", "C4", "Flash1" }, "Emit", 1 },
        { 414, { "FX", "Swings", "C4", "Flash2" }, "Emit", 1 },
        { 414, { "FX", "Swings", "C4", "Trail2" }, "Emit", 2 },
        { 414, { "FX", "Swings", "C4", "Flash3" }, "Emit", 1 },
        { 414, { "FX", "Swings", "C5", "Slash5" }, "Emit", 2 },
        { 414, { "FX", "Swings", "C4", "Flash4" }, "Emit", 1 },
        { 414, { "FX", "Swings", "C5", "Slash4" }, "Emit", 1 },
        { 414, { "FX", "Swings", "C5", "Slash2" }, "Emit", 1 },
        { 414, { "FX", "Swings", "C5", "Slash3" }, "Emit", 1 },
        { 435, { "FX", "Teleport1", "Wind" }, "Emit", 9 },
        { 435, { "FX", "Teleport1", "Density" }, "Emit", 2 },
        { 435, { "FX", "Teleport1", "C", "Flash2" }, "Emit", 2 },
        { 435, { "FX", "Teleport1", "Blur4" }, "Emit", 9 },
        { 435, { "FX", "Teleport1", "Blur3" }, "Emit", 3 },
        { 435, { "FX", "Teleport1", "Blur1" }, "Emit", 2 },
        { 435, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "Enabled", true },
        { 435, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "TextureSpeed", 0.5 },
        { 435, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "TextureLength", 0.25 },
        { 435, { "FX", "Teleport1", "Blur2" }, "Emit", 2 },
        { 435, { "FX", "Teleport1", "Flash1" }, "Emit", 4 },
        { 435, { "Camera", "camera", "ScreenFX1", "BlurLoop1" }, "Enabled", true },
        { 435, { "Body", "Torso", "BlurRemain" }, "Enabled", true },
        { 435, { "Body", "Torso", "BlurRemain2" }, "Enabled", true },
        { 436, { "Camera", "camera", "ScreenFX1", "BlurLoop1" }, "Emit", 2 },
        { 439, { "FX", "Teleport1", "G", "Rocks1" }, "Emit", 22 },
        { 439, { "FX", "Teleport1", "G", "Rocks2" }, "Emit", 16 },
        { 439, { "FX", "Teleport1", "G", "Smoke1" }, "Emit", 11 },
        { 439, { "FX", "Teleport1", "G", "Smoke2" }, "Emit", 7 },
        { 439, { "FX", "Teleport1", "G", "Smoke3" }, "Emit", 14 },
        { 443, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "TextureLength", 0.1 },
        { 443, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "Enabled", false },
        { 443, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "TextureSpeed", 3 },
        { 447, { "FX", "Teleport2", "Flash1" }, "Emit", 6 },
        { 447, { "FX", "Teleport2", "G", "Rocks1" }, "Emit", 22 },
        { 447, { "FX", "Teleport2", "Blur4" }, "Emit", 9 },
        { 447, { "FX", "Teleport2", "Density" }, "Emit", 2 },
        { 447, { "FX", "Teleport2", "Blur2" }, "Emit", 2 },
        { 447, { "FX", "Teleport2", "G", "Rocks2" }, "Emit", 16 },
        { 447, { "FX", "Teleport2", "Blur3" }, "Emit", 3 },
        { 447, { "FX", "Teleport2", "C", "Flash2" }, "Emit", 2 },
        { 447, { "FX", "Teleport2", "G", "Smoke1" }, "Emit", 11 },
        { 447, { "FX", "Teleport2", "G", "Smoke3" }, "Emit", 14 },
        { 447, { "FX", "Teleport2", "Blur1" }, "Emit", 2 },
        { 447, { "FX", "Teleport2", "Wind" }, "Emit", 9 },
        { 447, { "FX", "Teleport2", "G", "Smoke2" }, "Emit", 7 },
        { 450, { "Camera", "camera", "ScreenFXX3", "SWindDir2" }, "TextureLength", 0.25 },
        { 450, { "Camera", "camera", "ScreenFXX3", "SWindDir2" }, "TextureSpeed", -0.5 },
        { 450, { "Camera", "camera", "ScreenFX1", "BlurLoop1" }, "Rate", 55 },
        { 450, { "Camera", "camera", "ScreenFXX3", "SWindDir2" }, "Enabled", true },
        { 462, { "Camera", "camera", "ScreenFXX3", "SWindDir2" }, "Enabled", false },
        { 462, { "Camera", "camera", "ScreenFXX3", "SWindDir2" }, "TextureSpeed", -3 },
        { 462, { "Camera", "camera", "ScreenFXX3", "SWindDir2" }, "TextureLength", 0.1 },
        { 467, { "FX", "Teleport3", "G", "Smoke3" }, "Emit", 14 },
        { 467, { "FX", "Teleport3", "Density" }, "Emit", 2 },
        { 467, { "FX", "Teleport3", "Flash1" }, "Emit", 6 },
        { 467, { "FX", "Teleport3", "C", "Flash2" }, "Emit", 2 },
        { 467, { "FX", "Teleport3", "Blur3" }, "Emit", 3 },
        { 467, { "FX", "Teleport3", "Blur4" }, "Emit", 9 },
        { 467, { "FX", "Teleport3", "Blur2" }, "Emit", 2 },
        { 467, { "FX", "Teleport3", "Blur1" }, "Emit", 2 },
        { 467, { "FX", "Teleport3", "G", "Rocks2" }, "Emit", 16 },
        { 467, { "FX", "Teleport3", "G", "Rocks1" }, "Emit", 22 },
        { 467, { "FX", "Teleport3", "G", "Smoke1" }, "Emit", 11 },
        { 467, { "FX", "Teleport3", "G", "Smoke2" }, "Emit", 7 },
        { 468, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "Enabled", true },
        { 468, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "TextureSpeed", 0.5 },
        { 468, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "TextureLength", 0.25 },
        { 471, { "Body", "Torso", "G", "Overlap" }, "Enabled", true },
        { 471, { "Body", "Torso", "Smoke" }, "Enabled", true },
        { 471, { "Body", "Torso", "C", "Glow" }, "Enabled", true },
        { 477, { "Body", "Torso", "BlurRemain" }, "Enabled", false },
        { 477, { "Body", "Torso", "BlurRemain2" }, "Enabled", false },
        { 479, { "Body", "Torso", "G", "Overlap" }, "Rate", 5.246 },
        { 479, { "Body", "Torso", "Smoke" }, "Rate", 6 },
        { 479, { "Body", "Torso", "C", "Glow" }, "Rate", 13 },
        { 480, { "Camera", "camera", "ScreenFX1", "BlurLoop1" }, "Rate", 0 },
        { 480, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "Enabled", false },
        { 480, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "TextureSpeed", 3 },
        { 480, { "Camera", "camera", "ScreenFX1", "BlurLoop1" }, "Enabled", false },
        { 480, { "Camera", "camera", "ScreenFXX3", "SWindDir" }, "TextureLength", 0.1 },
        { 484, { "Camera", "camera", "ScreenFXX1", "Blur" }, "Enabled", false },
        { 484, { "Camera", "camera", "ScreenFXX2", "Blur" }, "Enabled", false },
        { 518, { "Body", "Torso", "C", "Glow" }, "Enabled", false },
        { 518, { "Body", "Torso", "Smoke" }, "Enabled", false },
        { 518, { "Body", "Torso", "G", "Overlap" }, "Enabled", false },
        { 577, { "FX", "Swings2", "C1", "SpecsBall1" }, "Emit", 33 },
        { 577, { "FX", "Swings2", "C1", "Specs1" }, "Emit", 4 },
        { 577, { "FX", "Swings2", "C1", "SpecsBall2" }, "Emit", 6 },
        { 577, { "FX", "Swings2", "C1", "Specs2" }, "Emit", 4 },
        { 577, { "FX", "Swings2", "C1", "Wave" }, "Emit", 2 },
        { 577, { "FX", "Swings2", "C1", "Specs3" }, "Emit", 4 },
        { 577, { "FX", "Swings2", "C1", "Flash2" }, "Emit", 1 },
        { 577, { "FX", "Swings2", "C1", "Trail3" }, "Emit", 2 },
        { 577, { "FX", "Swings2", "C1", "Flash3" }, "Emit", 1 },
        { 577, { "FX", "Swings2", "C1", "Flash1" }, "Emit", 1 },
        { 577, { "FX", "Swings2", "C1", "Flash4" }, "Emit", 1 },
        { 585, { "FX", "Swings2", "C2", "Wind1" }, "Emit", 4 },
        { 585, { "FX", "Swings2", "C2", "Wave3" }, "Emit", 2 },
        { 585, { "FX", "Swings2", "C2", "Wave2" }, "Emit", 6 },
        { 585, { "FX", "Swings2", "C2", "Wave1" }, "Emit", 4 },
        { 591, { "FX", "FireCast1", "C1", "Density1V" }, "Emit", 1 },
        { 591, { "FX", "FireCast1", "C1", "Density2" }, "Emit", 1 },
        { 591, { "FX", "FireCast1", "C3", "Fireball" }, "Emit", 2 },
        { 591, { "FX", "FireCast1", "C2", "Density" }, "Emit", 1 },
        { 591, { "FX", "FireCast1", "C1", "Density3" }, "Emit", 1 },
        { 591, { "FX", "FireCast1", "C1", "Density2V" }, "Emit", 1 },
        { 591, { "FX", "FireCast1", "C1", "Density1" }, "Emit", 1 },
        { 602, { "Body", "Left Arm", "FireBlur1" }, "Enabled", true },
        { 602, { "FX", "FireCast1", "C2", "Glow" }, "Emit", 2 },
        { 624, { "FX", "Swings2", "C2", "Wave2" }, "Emit", 6 },
        { 624, { "FX", "Swings2", "C2", "Wave3" }, "Emit", 2 },
        { 624, { "FX", "Swings2", "C2", "Wave1" }, "Emit", 4 },
        { 624, { "FX", "Swings2", "C1", "Wave" }, "Emit", 2 },
        { 625, { "Body", "Left Arm", "Specs3" }, "Emit", 11 },
        { 625, { "Body", "Left Arm", "Specs2V" }, "Emit", 7 },
        { 625, { "Body", "Left Arm", "Specs4" }, "Emit", 11 },
        { 625, { "Body", "Left Arm", "Specs1V" }, "Emit", 11 },
        { 625, { "Body", "Left Arm", "Specs2" }, "Emit", 7 },
        { 625, { "Body", "Left Arm", "Specs1" }, "Emit", 11 },
        { 626, { "Body", "Left Arm", "Fireball1V" }, "Emit", 4 },
        { 626, { "Body", "Left Arm", "XXX1", "Specs1V" }, "Enabled", true },
        { 626, { "FX", "FireCast1", "C2", "Glow2" }, "Emit", 2 },
        { 626, { "Body", "Left Arm", "XXX1", "Specs1" }, "Enabled", true },
        { 626, { "Body", "Left Arm", "AuraSpecs1" }, "Enabled", true },
        { 626, { "Body", "Left Arm", "XX1", "Specs1V" }, "Enabled", true },
        { 626, { "Body", "Left Arm", "Specs5" }, "Emit", 33 },
        { 626, { "Body", "Left Arm", "XXX1", "Fire1" }, "Enabled", true },
        { 626, { "Body", "Left Arm", "FireAura1" }, "Enabled", true },
        { 626, { "Body", "Left Arm", "AuraSpecs2V" }, "Enabled", true },
        { 626, { "Body", "Left Arm", "AuraSpecs2" }, "Enabled", true },
        { 626, { "Body", "Left Arm", "Fireball2" }, "Emit", 11 },
        { 626, { "Body", "Left Arm", "Fireball1" }, "Emit", 11 },
        { 626, { "FX", "FireCast1", "X", "WindB" }, "TextureLength", 1 },
        { 626, { "Body", "Left Arm", "C", "FireAura2" }, "Enabled", true },
        { 626, { "Body", "Left Arm", "XX1", "Specs1" }, "Enabled", true },
        { 626, { "Body", "Left Arm", "XX1", "Fire1" }, "Enabled", true },
        { 626, { "FX", "FireCast1", "X", "WindB" }, "TextureSpeed", 1 },
        { 626, { "Body", "Left Arm", "FireAura2" }, "Enabled", true },
        { 626, { "FX", "FireCast1", "X", "WindB" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XXX1", "BeamOU1" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XX1", "BeamO1" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "Glow" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XXX1", "BeamUU1" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XX1", "BeamO2" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XX1", "BeamO3" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XX2", "BeamO1" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XXX1", "BeamOU2" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XXX1", "BeamOU3" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XXX2", "BeamOU1" }, "Enabled", true },
        { 627, { "Body", "Left Arm", "XX1", "BeamU1" }, "Enabled", true },
        { 632, { "Body", "Left Arm", "FireBlur1" }, "Enabled", false },
        { 644, { "FX", "FireCast1", "X", "WindB" }, "TextureSpeed", 1 },
        { 644, { "FX", "FireCast1", "X", "WindB" }, "Enabled", false },
        { 644, { "FX", "FireCast1", "X", "WindB" }, "TextureLength", 0.5 },
        { 668, { "FX", "Swings2", "C3", "Flash1" }, "Emit", 1 },
        { 668, { "FX", "Swings2", "C3", "Flash2" }, "Emit", 1 },
        { 668, { "FX", "Swings2", "C3", "Flash3" }, "Emit", 1 },
        { 668, { "FX", "Swings2", "C3", "Specs1" }, "Emit", 4 },
        { 668, { "FX", "Swings2", "C3", "Specs2" }, "Emit", 4 },
        { 668, { "FX", "Swings2", "C3", "Flash4" }, "Emit", 1 },
        { 668, { "FX", "Swings2", "C3", "SpecsBall2" }, "Emit", 6 },
        { 668, { "FX", "Swings2", "C3", "Wave" }, "Emit", 2 },
        { 668, { "FX", "Swings2", "C3", "SpecsBall1" }, "Emit", 33 },
        { 668, { "FX", "Swings2", "C3", "Specs3" }, "Emit", 4 },
        { 668, { "FX", "Swings2", "C3", "Trail3" }, "Emit", 2 },
        { 676, { "FX", "Swings2", "C4", "Wave3" }, "Emit", 2 },
        { 676, { "FX", "Swings2", "C4", "Wave2" }, "Emit", 6 },
        { 676, { "FX", "FireCast2", "C1", "Density1V" }, "Emit", 1 },
        { 676, { "FX", "Swings2", "C4", "Wave1" }, "Emit", 4 },
        { 676, { "FX", "FireCast2", "C1", "Density1" }, "Emit", 1 },
        { 676, { "FX", "FireCast2", "C3", "Fireball" }, "Emit", 2 },
        { 676, { "FX", "FireCast2", "C1", "Density2V" }, "Emit", 1 },
        { 676, { "FX", "FireCast2", "C1", "Density3" }, "Emit", 1 },
        { 676, { "FX", "FireCast2", "C1", "Density2" }, "Emit", 1 },
        { 676, { "FX", "FireCast2", "C2", "Density" }, "Emit", 1 },
        { 676, { "FX", "Swings2", "C4", "Wind1" }, "Emit", 4 },
        { 687, { "Body", "Right Arm", "FireBlur1" }, "Enabled", true },
        { 689, { "FX", "FireCast2", "C3", "Glow" }, "Emit", 2 },
        { 710, { "FX", "FireCast2", "C3", "Glow" }, "Emit", 2 },
        { 713, { "Body", "Right Arm", "XX1", "Fire1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XXX1", "Specs1V" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XXX1", "Specs1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "FireAura2" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XXX1", "Fire1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XX1", "Specs1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XX1", "BeamO1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XXX1", "BeamUU1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "Fireball1" }, "Emit", 11 },
        { 713, { "Body", "Right Arm", "XX1", "BeamO2" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "Fireball1V" }, "Emit", 4 },
        { 713, { "Body", "Right Arm", "Glow" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "Fireball2" }, "Emit", 11 },
        { 713, { "Body", "Right Arm", "XXX2", "BeamOU1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XX1", "BeamO3" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XX2", "BeamO1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XXX1", "BeamOU3" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XX1", "BeamU1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XXX1", "BeamOU2" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XXX1", "BeamOU1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "FireAura1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "XX1", "Specs1V" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "C", "FireAura2" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "Specs3" }, "Emit", 11 },
        { 713, { "Body", "Right Arm", "Specs2V" }, "Emit", 7 },
        { 713, { "Body", "Right Arm", "Specs4" }, "Emit", 11 },
        { 713, { "Body", "Right Arm", "Specs5" }, "Emit", 33 },
        { 713, { "FX", "FireCast2", "X", "WindB" }, "TextureLength", 0.5 },
        { 713, { "FX", "FireCast2", "X", "WindB" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "AuraSpecs1" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "AuraSpecs2" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "Specs1" }, "Emit", 11 },
        { 713, { "Body", "Right Arm", "Specs2" }, "Emit", 7 },
        { 713, { "Body", "Right Arm", "AuraSpecs2V" }, "Enabled", true },
        { 713, { "Body", "Right Arm", "Specs1V" }, "Emit", 11 },
        { 713, { "FX", "FireCast2", "X", "WindB" }, "TextureSpeed", 1 },
        { 720, { "FX", "FireCast2", "C3", "Glow" }, "Emit", 2 },
        { 726, { "Body", "Right Arm", "FireBlur1" }, "Enabled", false },
        { 732, { "FX", "FireCast2", "X", "WindB" }, "Enabled", false },
        { 732, { "FX", "FireCast2", "X", "WindB" }, "TextureLength", 0.5 },
        { 732, { "FX", "FireCast2", "X", "WindB" }, "TextureSpeed", 1 },
        { 747, { "FX", "Slash", "SlashArea3", "Specs1" }, "Emit", 2 },
        { 747, { "FX", "Slash", "SlashArea3", "Fireball2" }, "Emit", 2 },
        { 747, { "FX", "Slash", "SlashArea4", "Specs3" }, "Emit", 3 },
        { 747, { "FX", "Slash", "SlashArea3", "Specs3" }, "Emit", 3 },
        { 747, { "FX", "Slash", "SlashArea3", "Fireball1" }, "Emit", 4 },
        { 747, { "FX", "Slash", "SlashArea4", "Fireball1" }, "Emit", 4 },
        { 747, { "FX", "Slash", "SlashArea4", "Fireball3" }, "Emit", 1 },
        { 747, { "FX", "Slash", "SlashArea4", "Specs1" }, "Emit", 2 },
        { 747, { "FX", "Slash", "SlashArea2", "Specs3" }, "Emit", 3 },
        { 747, { "FX", "Slash", "SlashArea2", "Fireball2" }, "Emit", 2 },
        { 747, { "FX", "Slash", "SlashArea2", "Specs1" }, "Emit", 2 },
        { 747, { "FX", "Slash", "SlashArea1", "Fireball1" }, "Emit", 1 },
        { 747, { "FX", "Slash", "SlashArea1", "Specs1" }, "Emit", 2 },
        { 747, { "FX", "Slash", "SlashArea1", "Fireball3" }, "Emit", 1 },
        { 747, { "FX", "Slash", "SlashArea2", "Fireball1" }, "Emit", 4 },
        { 747, { "FX", "Slash", "SlashArea1", "Specs3" }, "Emit", 3 },
        { 872, { "FX", "Steps", "Specs4" }, "Emit", 6 },
        { 872, { "Body", "Left Arm", "Fireball1" }, "Emit", 11 },
        { 872, { "FX", "Steps", "S7", "Air1R" }, "Emit", 4 },
        { 872, { "Body", "Right Arm", "Specs5" }, "Emit", 33 },
        { 872, { "Body", "Right Arm", "Fireball2" }, "Emit", 11 },
        { 872, { "Body", "Right Arm", "Specs1V" }, "Emit", 11 },
        { 872, { "FX", "Steps", "S7", "Smoke1" }, "Emit", 11 },
        { 872, { "Body", "Left Arm", "Specs4" }, "Emit", 11 },
        { 872, { "Body", "Right Arm", "Fireball1V" }, "Emit", 4 },
        { 872, { "Body", "Right Arm", "Fireball1" }, "Emit", 11 },
        { 872, { "Body", "Left Arm", "Specs3" }, "Emit", 11 },
        { 872, { "Body", "Right Arm", "Specs2" }, "Emit", 7 },
        { 872, { "Body", "Left Arm", "Specs2V" }, "Emit", 7 },
        { 872, { "Body", "Right Arm", "Specs1" }, "Emit", 11 },
        { 872, { "FX", "Cast", "C", "Rays2" }, "Emit", 2 },
        { 872, { "Body", "Left Arm", "Specs2" }, "Emit", 7 },
        { 872, { "Body", "Right Arm", "Specs4" }, "Emit", 11 },
        { 872, { "Body", "Left Arm", "Fireball2" }, "Emit", 11 },
        { 872, { "Body", "Right Arm", "Specs3" }, "Emit", 11 },
        { 872, { "FX", "Steps", "S7", "Smoke3" }, "Emit", 14 },
        { 872, { "FX", "Steps", "S7", "Smoke2" }, "Emit", 7 },
        { 872, { "FX", "Cast", "C", "Glow2" }, "Emit", 1 },
        { 872, { "Body", "Right Arm", "Specs2V" }, "Emit", 7 },
        { 873, { "FX", "Steps", "Specs1V" }, "Emit", 11 },
        { 873, { "FX", "Steps", "Specs2V" }, "Emit", 7 },
        { 873, { "FX", "Steps", "Specs3" }, "Emit", 11 },
        { 873, { "FX", "Steps", "Specs2" }, "Emit", 7 },
        { 873, { "FX", "Steps", "Specs1" }, "Emit", 11 }
    };
    local u3 = { { 57, "highlightShine", {} }, { 586, "fistScreenTint", { -0.1, 0.1, 0.5, 0.1 } }, { 602, "fistScreenTint", { 0.2, 0.1, 0.3, 0.1 } }, { 612, "ImpactFrame", { 0.2 } }, { 676, "fistScreenTint", { -0.1, 0.1, 0.5, 0.1 } }, { 689, "fistScreenTint", { 0.2, 0.1, 0.3, 0.1 } }, { 689, "bloomTint", { 2, 200, 1.5, 0.1 } }, { 699, "ImpactFrame", { 0.2 } }, { 875, "fistScreenTint", { -0.17, 0.3, 0.3, 2 } } };

    local function find(p4, p5, p6, p7) -- Line: 478
        -- upvalues: find (copy)
        if #p5 < p6 then
            return p4;
        end;

        for _, child in p4:GetChildren() do
            if child.Name == p5[p6] and (not p7 or child:GetAttribute("FlamesOfAtar") == p7) then
                local v8 = find(child, p5, p6 + 1);

                if v8 then
                    return v8;
                end;
            end;
        end;
    end;

    local u18 = {
        highlightShine = function(p9) -- Line: 494, Name: highlightShine
            -- upvalues: TweenService (copy), Debris (copy)
            local Highlight = Instance.new("Highlight");
            Highlight.FillColor = Color3.new(1, 1, 1);
            Highlight.FillTransparency = 0.3;
            Highlight.OutlineTransparency = 1;
            Highlight.Parent = p9;
            TweenService:Create(Highlight, TweenInfo.new(1.3, Enum.EasingStyle.Exponential), {
                FillTransparency = 1
            }):Play();
            Debris:AddItem(Highlight, 1.3);
        end,

        fistScreenTint = function(p10, u11) -- Line: 504, Name: fistScreenTint
            -- upvalues: Lighting (copy), TweenService (copy), Debris (copy)
            local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
            ColorCorrectionEffect.Parent = Lighting;
            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.05), {
                Brightness = u11[1],
                Contrast = u11[2],
                Saturation = u11[3]
            }):Play();
            task.delay(u11[4], function() -- Line: 508
                -- upvalues: TweenService (ref), ColorCorrectionEffect (copy), u11 (copy), Debris (ref)
                TweenService:Create(ColorCorrectionEffect, TweenInfo.new(u11[4]), {
                    Brightness = 0,
                    Contrast = 0,
                    Saturation = 0
                }):Play();
                Debris:AddItem(ColorCorrectionEffect, u11[4]);
            end);
        end,

        bloomTint = function(p12, u13) -- Line: 514, Name: bloomTint
            -- upvalues: Lighting (copy), TweenService (copy), Debris (copy)
            local BloomEffect = Instance.new("BloomEffect");
            BloomEffect.Parent = Lighting;
            TweenService:Create(BloomEffect, TweenInfo.new(0.05), {
                Intensity = 2,
                Size = 200,
                Threshold = 1.5
            }):Play();
            task.delay(u13[4], function() -- Line: 518
                -- upvalues: TweenService (ref), BloomEffect (copy), u13 (copy), Debris (ref)
                TweenService:Create(BloomEffect, TweenInfo.new(u13[4]), {
                    Intensity = 1,
                    Size = 38,
                    Threshold = 1.565
                }):Play();
                Debris:AddItem(BloomEffect, u13[4]);
            end);
        end,

        ImpactFrame = function(p14, p15) -- Line: 524, Name: ImpactFrame
            -- upvalues: Lighting (copy), TweenService (copy), Debris (copy)
            local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
            ColorCorrectionEffect.Parent = Lighting;
            local u16 = p15[1] / 2;
            local v17 = TweenService:Create(ColorCorrectionEffect, TweenInfo.new(u16, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Contrast = 0.6
            });
            v17.Completed:Once(function() -- Line: 529
                -- upvalues: TweenService (ref), ColorCorrectionEffect (copy), u16 (copy), Debris (ref)
                TweenService:Create(ColorCorrectionEffect, TweenInfo.new(u16, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    Contrast = 0
                }):Play();
                Debris:AddItem(ColorCorrectionEffect, u16);
            end);
            v17:Play();
        end
    };
    local u19 = 0;

    local function easeBack(u20, u21, u22, u23, u24) -- Line: 538
        -- upvalues: u19 (ref), Players (copy), HttpService (copy), RunService (copy), TweenService (copy)
        if u21 ~= u19 or Players.LocalPlayer.Character ~= u20 then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local u25 = "FlamesOfAtar_CameraReturn_" .. HttpService:GenerateGUID(false);
        local os_clock_ret = os.clock();
        local u26 = Players.LocalPlayer:GetAttribute("S_FOV") or 70;
        RunService:BindToRenderStep(u25, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 545
            -- upvalues: u20 (copy), u21 (copy), u19 (ref), Players (ref), workspace_CurrentCamera (copy), u22 (copy), RunService (ref), u25 (copy), os_clock_ret (copy), u26 (copy), TweenService (ref), u23 (copy), u24 (copy)
            local v27 = u20:FindFirstChildOfClass("Humanoid");
            local DoingEmote = u20:FindFirstChild("DoingEmote");

            if u21 ~= u19 or (Players.LocalPlayer.Character ~= u20 or not (v27 and (v27.Health > 0 and (workspace.CurrentCamera == workspace_CurrentCamera and (workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and (not DoingEmote or DoingEmote == u22)))))) then
                RunService:UnbindFromRenderStep(u25);

                return;
            end;

            local v28 = (os.clock() - os_clock_ret) / 0.6;
            local math_clamp_ret = math.clamp(v28, 0, 1);

            if math_clamp_ret >= 1 then
                workspace_CurrentCamera.FieldOfView = u26;
                RunService:UnbindFromRenderStep(u25);

                return;
            end;

            local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            workspace_CurrentCamera.CFrame = u23:Lerp(workspace_CurrentCamera.CFrame, Value);
            workspace_CurrentCamera.FieldOfView = u24 + (u26 - u24) * Value;
        end);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p29) -- Line: 568, Name: StartupFunction
            -- upvalues: script (copy), Players (copy), u19 (ref), SoundService (copy), u1 (copy), find (copy), TweenService (copy), Debris (copy), easeBack (copy), RunService (copy), u2 (copy), u3 (copy), u18 (copy)
            local Char = p29.Char;
            local Bind = p29.Bind;
            local RealAnim = p29.RealAnim;
            local v30;

            if Char then
                v30 = Char:FindFirstChild("HumanoidRootPart");
            else
                v30 = Char;
            end;

            local v31;

            if Char then
                v31 = Char:FindFirstChildOfClass("Humanoid");
            else
                v31 = Char;
            end;

            if not (v30 and (v31 and (Bind and (RealAnim and Bind.Parent == Char)))) then
                return;
            end;

            local FlamesOfAtar = script.RealAssets.FlamesOfAtar;
            local Attribute = Bind:GetAttribute("Run");
            local u32 = Players.LocalPlayer.Character == Char;
            local DoingEmote = Char:FindFirstChild("DoingEmote");
            local u33;

            if u32 then
                u19 = u19 + 1;
                u33 = u19;
            else
                u33 = nil;
            end;

            local u34 = FlamesOfAtar.FX:Clone();
            u34.Name = "FlamesOfAtar_" .. Char.Name;
            local CFrame = v30.CFrame;

            for _, descendant in u34:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.CFrame = CFrame * descendant:GetAttribute("Offset");
                end;
            end;

            u34.Parent = workspace.Thrown;
            local u35 = {};

            for _, v in { 130855740776690, 125225676921330 } do
                local Sound = Instance.new("Sound");
                Sound.SoundId = "rbxassetid://" .. v;
                Sound.RollOffMaxDistance = 85;
                Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
                local v36;

                if u32 then
                    v36 = SoundService or v30;
                else
                    v36 = v30;
                end;

                Sound.Parent = v36;
                Sound:Play();
                Sound.Ended:Once(function() -- Line: 604
                    -- upvalues: Sound (copy)
                    Sound:Destroy();
                end);
                table.insert(u35, Sound);
            end;

            local u37 = nil;
            local CFrame2 = workspace.CurrentCamera.CFrame;
            local FieldOfView = workspace.CurrentCamera.FieldOfView;
            local u38, u39, u40;

            if u32 then
                local v41, v42, _, v43 = u1.cutsceneEvent({
                    EmoteCall = true,
                    ActualPart = "camera",
                    Anim = 126936033216517,
                    NoLerp = true,
                    NoFov = true,
                    Time = true,
                    deletiontime = 30,
                    Char = Char,
                    From = v30,
                    Offset = FlamesOfAtar.CameraRig:GetAttribute("Offset"),
                    SpecificRig = FlamesOfAtar.CameraRig,
                    AnimSent = RealAnim,
                    Bind = Bind,
                    TimePosition = RealAnim.TimePosition,
                    CustomSpeed = RealAnim.Speed
                });
                u38 = v41;
                u39 = v42;
                u40 = v43;

                if u39 then
                    u37 = u39:FindFirstChild("camera");

                    for _, descendant in u39:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            descendant.Transparency = 1;
                        end;
                    end;
                end;
            else
                u38 = nil;
                u40 = nil;
                u39 = nil;
            end;

            local u49 = {
                Camera = function(p44) -- Line: 631, Name: Camera
                    -- upvalues: u39 (ref), find (ref)
                    local v45 = u39 and find(u39, p44, 2);

                    return v45;
                end,

                FX = function(p46) -- Line: 634, Name: FX
                    -- upvalues: find (ref), u34 (copy)
                    return find(u34, p46, 2);
                end,

                Body = function(p47) -- Line: 637, Name: Body
                    -- upvalues: Char (copy), find (ref), Attribute (copy)
                    local v48 = Char:FindFirstChild(p47[2]);

                    if v48 then
                        v48 = find(v48, p47, 3, Attribute);
                    end;

                    return v48;
                end
            };

            local function apply(p50) -- Line: 642
                -- upvalues: u49 (copy)
                local u51 = u49[p50[2][1]](p50[2]);

                if not u51 then
                    return;
                end;

                local u52 = p50[3];
                local u53 = p50[4];

                if u52 ~= "Emit" then
                    pcall(function() -- Line: 655
                        -- upvalues: u51 (copy), u52 (copy), u53 (copy)
                        u51[u52] = u53;
                    end);

                    return;
                end;

                if shared.smartEmit then
                    shared.smartEmit(u51, u53);

                    return;
                end;

                u51:Emit(u53);
            end;

            local u54 = {};
            local u55 = false;
            local u56 = 1;
            local u57 = 1;
            local u58 = 0;
            local u59 = false;

            local function finish() -- Line: 663
                -- upvalues: u55 (ref), u54 (copy), u58 (ref), u35 (copy), TweenService (ref), u34 (copy), Debris (ref), u38 (ref), u40 (ref), u39 (ref), u32 (copy), easeBack (ref), Char (copy), u33 (ref), DoingEmote (copy), CFrame2 (ref), FieldOfView (ref)
                if u55 then
                    return;
                end;

                u55 = true;

                for _, v in u54 do
                    v:Disconnect();
                end;

                local u60 = u58 >= 1042;

                for _, v in u35 do
                    if v.Parent and not u60 then
                        local v61 = TweenService:Create(v, TweenInfo.new(0.4), {
                            Volume = 0
                        });
                        v61.Completed:Once(function() -- Line: 675
                            -- upvalues: v (copy)
                            v:Destroy();
                        end);
                        v61:Play();
                    end;
                end;

                for _, descendant in u34:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                        descendant.Enabled = false;
                    end;
                end;

                Debris:AddItem(u34, 4);
                task.spawn(function() -- Line: 687
                    -- upvalues: u38 (ref), u40 (ref), u39 (ref), u32 (ref), u60 (copy), easeBack (ref), Char (ref), u33 (ref), DoingEmote (ref), CFrame2 (ref), FieldOfView (ref)
                    if u38 then
                        pcall(u38);
                    end;

                    if u40 then
                        u40:Stop(0);
                    end;

                    if u39 and u39.Parent then
                        u39:Destroy();
                    end;

                    if u32 and u60 then
                        easeBack(Char, u33, DoingEmote, CFrame2, FieldOfView);
                    end;
                end);
            end;

            table.insert(u54, Bind.AncestryChanged:Connect(function() -- Line: 702
                -- upvalues: Bind (copy), Char (copy), finish (copy)
                if Bind.Parent ~= Char then
                    finish();
                end;
            end));
            table.insert(u54, v31.Died:Connect(finish));
            table.insert(u54, RealAnim.Stopped:Connect(finish));
            table.insert(u54, RunService.RenderStepped:Connect(function() -- Line: 709
                -- upvalues: u55 (ref), u58 (ref), RealAnim (copy), u40 (ref), u37 (ref), CFrame2 (ref), FieldOfView (ref), u59 (ref), u35 (copy), u2 (ref), u56 (ref), apply (copy), u3 (ref), u57 (ref), u18 (ref), Char (copy), u32 (copy)
                if u55 then
                    return;
                end;

                u58 = math.max(u58, RealAnim.TimePosition * 60 + 0.001);

                if u40 and u40.IsPlaying then
                    u40:AdjustSpeed(RealAnim.Speed);

                    if math.abs(u40.TimePosition - RealAnim.TimePosition) > 0.016666666666666666 then
                        u40.TimePosition = math.min(RealAnim.TimePosition, 17.499);
                    end;
                end;

                if u37 and u37.Parent then
                    workspace.CurrentCamera.FieldOfView = 46;
                    CFrame2 = u37.CFrame;
                    FieldOfView = 46;
                end;

                if not (u59 or (not u35[1].Parent or u35[1].TimePosition <= 0)) then
                    u59 = true;

                    for _, v in u35 do
                        v.TimePosition = RealAnim.TimePosition;
                    end;
                end;

                while u2[u56] and u58 >= u2[u56][1] do
                    apply(u2[u56]);
                    u56 = u56 + 1;
                end;

                while u3[u57] and u58 >= u3[u57][1] do
                    local v62 = u3[u57];

                    if v62[2] == "highlightShine" then
                        u18.highlightShine(Char);
                    elseif u32 then
                        u18[v62[2]](Char, v62[3]);
                    end;

                    u57 = u57 + 1;
                end;
            end));
        end
    };
end;