-- ModuleScript: Skill
-- Path: ReplicatedStorage/VFXCore/Skills/Skill

-- Decompiled with Potassium's decompiler.

local v1 = {
    data = "{\"name\":\"Skill\",\"defaultBranch\":\"Branch 2\",\"roles\":[\"victim\",\"Axe Ult move 1\"],\"branches\":{\"Branch 2\":{\"server\":{\"cues\":[]},\"layers\":[]},\"Branch 1\":{\"server\":{\"cues\":[{\"marker\":\"vfx_7eeb9cb7\",\"name\":\"Movement\",\"kind\":\"movement\",\"id\":\"cue_7eeb9cb7\",\"t\":0.9166666666666666,\"duration\":0.033333333333333329,\"params\":{\"mvRayCheck\":false,\"subject\":\"victim\",\"mvFallout\":0.99,\"mvAerialDec\":0.2,\"mvAerial\":60,\"mvAffectY\":true,\"mvSpeed\":30}},{\"marker\":\"vfx_1b891d55\",\"name\":\"Hitbox\",\"kind\":\"hitbox\",\"id\":\"cue_1b891d55\",\"t\":1.0166666666666667,\"duration\":1,\"params\":{\"offset\":{\"y\":0.5666448291603334,\"x\":0,\"z\":-5.966238272103292},\"duration\":1,\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"from\":\"victim\",\"mode\":\"loop\",\"whitelist\":[\"Axe Ult move 1\"],\"size\":{\"y\":14.51184209514928,\"x\":4,\"z\":14.873059917836404}}},{\"marker\":\"vfx_1dcf0df7\",\"name\":\"Movement\",\"kind\":\"movement\",\"id\":\"cue_1dcf0df7\",\"t\":1.7333333333333335,\"duration\":0.10000000000000009,\"params\":{\"mvRayCheck\":false,\"subject\":\"victim\",\"mvFallout\":0.99,\"mvAerialDec\":0.2,\"mvAerial\":0,\"mvAffectY\":true,\"mvSpeed\":70}}]},\"layers\":[{\"visible\":true,\"blocks\":[{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"amount\":3,\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"size\":0.1,\"id\":\"d76084c2-a88b-4e01-8fc5-412e5b1b8247\",\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"craterWhitelist\":[{\"name\":\"Map\",\"path\":\"Workspace.Map\"}],\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"sizemult\":0.35,\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":1,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Anchor\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"d3c7db5d-1365-4ea7-98e1-184ea5bd6bc5\",\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"anchoredCFrame\":[64.88353729248047,2.8558311462402345,256.916748046875,1,0,0,0,1,0,0,0,1],\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"riseSpeed\":4,\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":3,\"x\":-1.5347748696804047,\"z\":7.024289131164551},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"name\":\"Crater\",\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.35,\"category\":\"Modules\",\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":411274476,\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"15c785e0-a39e-45fb-b179-296ee6a75234\",\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":0,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Ground\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"ref_part\",\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":1,\"x\":0,\"z\":8.179},\"name\":\"Reference Part\",\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.35,\"category\":\"Parts\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":48488846,\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"frMaxSize\":0.6,\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"088ceddf-9956-4dc2-98d5-277e0f8861e3\",\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":-77.47507522123816,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":2,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"flyingrocks-builtin\",\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Anchor\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"anchoredCFrame\":[64.883544921875,0.8558311462402344,265.0957336425781,1,0,0,0,1,0,0,0,1],\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"frSpreadAngle\":25,\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"frWhitelist\":[{\"name\":\"Map\",\"path\":\"Workspace.Map\"}],\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"FlyingRocks\",\"referenceTarget\":{\"id\":\"15c785e0-a39e-45fb-b179-296ee6a75234\",\"kind\":\"block\",\"name\":\"Reference Part\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.35,\"category\":\"Modules\",\"frMinSize\":0.2,\"frDirection\":\"Back\",\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":364861609,\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"58e30575-66ff-4988-92fb-fbe6bad848e3\",\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":3,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"camerashake\",\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"CameraShake\",\"rayDistance\":100,\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"csIntensity\":0.15,\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.35,\"category\":\"Modules\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"785e9cff-ede7-47c1-a81e-c5a6b8b52bc0\",\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":4,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"assetKey\":\"Skill_SparkImpact_785e9c\",\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":2,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"b2bbbfd7-57fc-4299-8017-37e171f49dda\",\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"name\":\"SparkImpact\",\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"id\":\"15c785e0-a39e-45fb-b179-296ee6a75234\",\"kind\":\"block\",\"name\":\"Reference Part\"},\"fxScale\":0.7,\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.35,\"category\":\"Effects\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"plRange\":8,\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"aff46a92-9357-4fe7-bf33-747994079ed9\",\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":905137714,\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"id\":\"15c785e0-a39e-45fb-b179-296ee6a75234\",\"kind\":\"block\",\"name\":\"Reference Part\"},\"subRow\":5,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"plTweenIn\":0.01,\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"plType\":\"Static\",\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"pointlight\",\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"plTweenOut\":0.25,\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"plSustain\":0,\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"PointLight\",\"plColor\":{\"y\":95,\"x\":255,\"z\":0},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"plPulseMin\":0.2,\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.35,\"category\":\"Modules\",\"plBrightness\":5,\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"plPulseRate\":2,\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"421d5b71-aeaa-4cbf-91bb-268d953496c6\",\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":180,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":3,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"assetKey\":\"Skill_DraggingSparks_421d5b\",\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Ground\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirRelative\":false,\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.20000000000000008,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"groundAnchor\":false,\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"b331a8fb-9e10-47b0-934b-a3c54d59f95c\",\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":-3},\"refSubPath\":\"zombie man axe>HandleR\",\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"DraggingSparks\",\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"groundWhitelist\":[{\"name\":\"Map\",\"path\":\"Workspace.Map\"}],\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.7333333333333333,\"category\":\"Effects\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"rtWhitelist\":[{\"name\":\"Map\",\"path\":\"Workspace.Map\"}],\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":270630220,\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"dfb315a2-cadf-4e10-be6c-887f26a81770\",\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":5,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMax\":0.6,\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.18333333333333336,\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatter\":0.5,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"rocktrail-builtin\",\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"RockTrail\",\"referenceTarget\":{\"id\":\"6eb286e5-a975-4d24-bfa4-36fac10418b1\",\"kind\":\"block\",\"name\":\"AxeRef\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMin\":0.3,\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.7833333333333333,\"category\":\"Modules\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":180,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"customName\":\"AxeRef\",\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"6eb286e5-a975-4d24-bfa4-36fac10418b1\",\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":6,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"ref_part\",\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":-1},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"refSubPath\":\"zombie man axe>HandleR\",\"name\":\"Reference Part\",\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.7833333333333333,\"category\":\"Parts\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":941809427,\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"7eeb9cb7-d32c-4b19-8739-066f21aae148\",\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeed\":30,\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":8,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"serverOwned\":true,\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.033333333333333329,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"movement-motion\",\"mvAerialDec\":0.2,\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"Movement\",\"mvFallout\":0.99,\"category\":\"Motion\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.9166666666666666,\"mvAffectY\":true,\"mvAerial\":60,\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"mvRayCheck\":false,\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":21330377,\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":-23.874224788989033,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"002d87fd-67c1-4905-9ad7-8b723f69e566\",\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":7,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"assetKey\":\"Skill_KickShockThin_002d87\",\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.2,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"name\":\"KickShock Thin\",\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.95,\"category\":\"Effects\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":670829170,\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"1dcf0df7-a7cd-45dc-94d9-54185b857b8b\",\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeed\":70,\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":9,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"serverOwned\":true,\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.10000000000000009,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"movement-motion\",\"mvAerialDec\":0.2,\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"Movement\",\"mvFallout\":0.99,\"category\":\"Motion\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":1.7333333333333335,\"mvAffectY\":true,\"mvAerial\":0,\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"mvRayCheck\":false,\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":903356808,\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":-3.5551259835670736,\"x\":95.65617314757179,\"z\":-92.40184014594417},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"703d57b9-aed8-44f6-944b-aa600bf1f76f\",\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":11,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"assetKey\":\"Skill_ExplosionShockwave_703d57\",\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"name\":\"ExplosionShockwave\",\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.95,\"category\":\"Effects\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":576505704,\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":-3.5551259835670736,\"x\":127.53764025667712,\"z\":-92.40184014594417},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"346c0248-2fe2-41e5-ab32-1b361407f109\",\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":10,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"assetKey\":\"Skill_ExplosionShockwave_346c02\",\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":-0.008283955045044423,\"x\":0.0034286961890757086,\"z\":0.08148057758808136},\"name\":\"ExplosionShockwave\",\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"fxScale\":1.2,\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.9833333333333333,\"category\":\"Effects\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":180,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"d15fa586-0b25-42b4-bcf1-639b72349d2a\",\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":12,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"assetKey\":\"Skill_SparkImpact_d15fa5\",\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":2,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"b2bbbfd7-57fc-4299-8017-37e171f49dda\",\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":-14.793237775564194},\"name\":\"SparkImpact\",\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"id\":\"15c785e0-a39e-45fb-b179-296ee6a75234\",\"kind\":\"block\",\"name\":\"Reference Part\"},\"fxScale\":2,\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.9333333333333334,\"category\":\"Effects\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"7f73a558-e5a8-4983-a885-d984f4c0e759\",\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":13,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"assetKey\":\"Skill_SweepKickbkl_7f73a5\",\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Ground\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":6.30769239233796,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"74b86fb7-8f5e-440e-92a1-4dc58a9d75df\",\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":2.067206859588623},\"name\":\"SweepKickbkl\",\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.95,\"category\":\"Effects\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"plRange\":8,\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"742aa22f-a07c-478a-938a-e66ef58468e9\",\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":1071219368,\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"id\":\"6eb286e5-a975-4d24-bfa4-36fac10418b1\",\"kind\":\"block\",\"name\":\"AxeRef\"},\"subRow\":14,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"plTweenIn\":0.2,\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.45,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"plType\":\"Static\",\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"pointlight\",\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"plTweenOut\":0.25,\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"plSustain\":0,\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"PointLight\",\"plColor\":{\"y\":95,\"x\":255,\"z\":0},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"plPulseMin\":0.2,\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.8333333333333334,\"category\":\"Modules\",\"plBrightness\":5,\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"plPulseRate\":2,\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":35.046581294220157,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"9c4569e5-a36e-44d4-90de-9743b1411a2b\",\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":15,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"assetKey\":\"lib_maybehitfdx_55be0b84\",\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Ground\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.38749999720603237,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"55be0b84-9bad-4693-8459-4f983894a47f\",\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":-5.391327261924744},\"name\":\"maybehitfdx\",\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.95,\"category\":\"Effects\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"frShapeMode\":\"Chunks\",\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"frSpeedMin\":60,\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":729358866,\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"frMaxSize\":1,\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"id\":\"9aec1186-7916-4f26-8335-220c87d344b7\",\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":40.11714466147129,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"frSpeedMax\":150,\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":16,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"flyingrocks-builtin\",\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Ground\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"frSpreadAngle\":25,\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"frWhitelist\":[{\"name\":\"Map\",\"path\":\"Workspace.Map\"}],\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"FlyingRocks\",\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.9666666666666667,\"category\":\"Modules\",\"frMinSize\":0.5,\"frDirection\":\"Front\",\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":54530765,\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"d4b97396-9bc4-4b79-9192-68ebd2f61ecf\",\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":17,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.11666666666666659,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"camerashake\",\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"CameraShake\",\"rayDistance\":100,\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"csIntensity\":0.15,\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.7666666666666667,\"category\":\"Modules\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":419467785,\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"f61917b6-e913-4e6e-90ee-a434dd03f2a4\",\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":9,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.11666666666666659,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"camerashake\",\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"CameraShake\",\"rayDistance\":100,\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"csIntensity\":0.15,\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.9166666666666666,\"category\":\"Modules\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"simSalt\":568000052,\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"a9163c83-bf30-4f1a-8769-550a690c05d8\",\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":17,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":0.21666666666666668,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"camerashake\",\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"CameraShake\",\"rayDistance\":100,\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"csIntensity\":1,\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0.9166666666666666,\"category\":\"Modules\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false}},{\"playbackSpeed\":1,\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"spdRandomAmt\":0.1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"offset\":{\"y\":0,\"x\":0,\"z\":0},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"Sound\",\"soundId\":\"rbxassetid://73720648017243\",\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"rollOffMode\":\"InverseTapered\",\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":0,\"category\":\"Sound\",\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"volRandom\":false,\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"sound\",\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"looped\":false,\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"spdRandom\":false,\"subRow\":18,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"duration\":2.2857142857142858,\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"volRandomAmt\":0.1,\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"rollOffMax\":500,\"volume\":1,\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"28150bb3-dc1c-4eff-ba3e-64982866b5f1\",\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"rollOffMin\":10,\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false}},{\"lgBloomSizeTrack\":{\"keyframes\":[],\"animated\":false},\"bcRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"lgExposureTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgFocusDistTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3MultTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxMode\":\"loop\",\"dcImg5ColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4ColorTrack\":{\"keyframes\":[],\"animated\":false},\"actions\":{\"onHit\":[{\"branchId\":2,\"type\":\"switchBranch\"}]},\"dcImg7MultTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistance\":100,\"rndRot\":{\"y\":180,\"x\":0,\"z\":0},\"offsetTrack\":{\"keyframes\":[],\"animated\":false},\"fzScaleTrack\":{\"keyframes\":[],\"animated\":false},\"rtPopChanceTrack\":{\"keyframes\":[],\"animated\":false},\"lgTintTrack\":{\"keyframes\":[],\"animated\":false},\"id\":\"1b891d55-b85f-48b8-acdc-8a2c0706be50\",\"rtLingerMinTrack\":{\"keyframes\":[],\"animated\":false},\"rotation\":{\"y\":0,\"x\":0,\"z\":0},\"fxScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBlurSizeTrack\":{\"keyframes\":[],\"animated\":false},\"lgBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8MultTrack\":{\"keyframes\":[],\"animated\":false},\"bcTransparencyTrack\":{\"keyframes\":[],\"animated\":false},\"mvFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxWhitelist\":[{\"name\":\"Axe Ult move 1\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1\"}],\"mvGotoDownTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1ColorTrack\":{\"keyframes\":[],\"animated\":false},\"groundDirTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgInFocusTrack\":{\"keyframes\":[],\"animated\":false},\"subRow\":19,\"lgLBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideTrack\":{\"keyframes\":[],\"animated\":false},\"lgFarIntTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTargetTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5RotTrack\":{\"keyframes\":[],\"animated\":false},\"lgNearIntTrack\":{\"keyframes\":[],\"animated\":false},\"lgContrastTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMinTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1MultTrack\":{\"keyframes\":[],\"animated\":false},\"positionType\":\"Weld\",\"bcTexLengthTrack\":{\"keyframes\":[],\"animated\":false},\"serverOwned\":true,\"dcImg6FpsTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomIntTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialTrack\":{\"keyframes\":[],\"animated\":false},\"bcColorTrack\":{\"keyframes\":[],\"animated\":false},\"lgSaturationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3ColorTrack\":{\"keyframes\":[],\"animated\":false},\"bcTexSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7RotTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth0Track\":{\"keyframes\":[],\"animated\":false},\"dcImg6ColorTrack\":{\"keyframes\":[],\"animated\":false},\"moHeightGainTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg1RotTrack\":{\"keyframes\":[],\"animated\":false},\"mvEndTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorTrack\":{\"keyframes\":[],\"animated\":false},\"plBrightnessTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidth1Track\":{\"keyframes\":[],\"animated\":false},\"moSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"duration\":1,\"dcImg7ColorTrack\":{\"keyframes\":[],\"animated\":false},\"mbRateTrack\":{\"keyframes\":[],\"animated\":false},\"rtScatterTrack\":{\"keyframes\":[],\"animated\":false},\"mvSideFalloutTrack\":{\"keyframes\":[],\"animated\":false},\"mvLimitTrack\":{\"keyframes\":[],\"animated\":false},\"groundDir\":{\"y\":-1,\"x\":0,\"z\":0},\"mvGotoTrack\":{\"keyframes\":[],\"animated\":false},\"bcWidthTrack\":{\"keyframes\":[],\"animated\":false},\"trWidthTrack\":{\"keyframes\":[],\"animated\":false},\"itemId\":\"hitbox\",\"offset\":{\"y\":0.5666448291603334,\"x\":0,\"z\":-5.966238272103292},\"lgIntensityTrack\":{\"keyframes\":[],\"animated\":false},\"dcColorScaleTrack\":{\"keyframes\":[],\"animated\":false},\"mvAerialDecTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6RotTrack\":{\"keyframes\":[],\"animated\":false},\"rayDistanceTrack\":{\"keyframes\":[],\"animated\":false},\"rtRateTrack\":{\"keyframes\":[],\"animated\":false},\"referenceTarget\":{\"kind\":\"rig\",\"name\":\"UserAwak2\",\"path\":\"Workspace.Projects.Zombie.Axe Ult move 1.UserAwak2\"},\"plColorTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg6MultTrack\":{\"keyframes\":[],\"animated\":false},\"name\":\"Hitbox\",\"rtRayDepthTrack\":{\"keyframes\":[],\"animated\":false},\"lgAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"bcArcTrack\":{\"keyframes\":[],\"animated\":false},\"mvMaxForceTrack\":{\"keyframes\":[],\"animated\":false},\"rtSmokeScaleTrack\":{\"keyframes\":[],\"animated\":false},\"lgBloomThreshTrack\":{\"keyframes\":[],\"animated\":false},\"spin\":{\"y\":0,\"x\":0,\"z\":0},\"dcSizeXTrack\":{\"keyframes\":[],\"animated\":false},\"bcRotSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"rtLingerMaxTrack\":{\"keyframes\":[],\"animated\":false},\"mvSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"volumeTrack\":{\"keyframes\":[],\"animated\":false},\"lgOutAmbientTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg3FpsTrack\":{\"keyframes\":[],\"animated\":false},\"time\":1.0166666666666667,\"category\":\"Logic\",\"dcImg1FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2ColorTrack\":{\"keyframes\":[],\"animated\":false},\"playbackSpeedTrack\":{\"keyframes\":[],\"animated\":false},\"spinTrack\":{\"keyframes\":[],\"animated\":false},\"plRangeTrack\":{\"keyframes\":[],\"animated\":false},\"moRadiusTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2RotTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSizeTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg5MultTrack\":{\"keyframes\":[],\"animated\":false},\"dcSizeZTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg7FpsTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg4RotTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg2FpsTrack\":{\"keyframes\":[],\"animated\":false},\"rotationTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8FpsTrack\":{\"keyframes\":[],\"animated\":false},\"hitboxSize\":{\"y\":14.51184209514928,\"x\":4,\"z\":14.873059917836404},\"rtSmokeChanceTrack\":{\"keyframes\":[],\"animated\":false},\"dcImg8RotTrack\":{\"keyframes\":[],\"animated\":false},\"rtSizeMaxTrack\":{\"keyframes\":[],\"animated\":false}}],\"name\":\"Layer 1\",\"hiddenSubRows\":{\"7\":true,\"9\":true,\"18\":true}}]}},\"engine\":2}",
    modules = {}
};
local modules = v1.modules;
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
game:GetService("Debris");
local v2 = {};

local function buildRaycastParams(p3, p4) -- Line: 21
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;

    if not p3 or #p3 <= 0 then
        if type(p4) == "table" and #p4 > 0 then
            local v5 = {};

            for _, v in ipairs(p4) do
                if typeof(v) == "Instance" and v ~= workspace then
                    v5[#v5 + 1] = v;
                end;
            end;

            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = v5;
        end;

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = p3;

    return RaycastParams_new_ret;
end;

local function setCollisionGroupSafe(u6, p7) -- Line: 40
    local u8 = p7 or "Default";

    if not pcall(function() -- Line: 42
        -- upvalues: u6 (copy), u8 (copy)
        u6.CollisionGroup = u8;
    end) then
        u6.CollisionGroup = "Default";
    end;
end;

local function createRockPart(p9, p10, p11, p12) -- Line: 46
    local Part = Instance.new("Part");
    Part.Size = p9;
    Part.Material = p10 or Enum.Material.Slate;
    Part.Color = p11 or Color3.fromRGB(100, 100, 100);
    Part.Anchored = false;
    Part.CanCollide = true;
    Part.CanQuery = false;
    Part.CanTouch = true;
    Part.CastShadow = true;
    Part.Massless = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    local u13 = p12 or "Default";

    if not pcall(function() -- Line: 42
        -- upvalues: Part (copy), u13 (copy)
        Part.CollisionGroup = u13;
    end) then
        Part.CollisionGroup = "Default";
    end;

    return Part;
end;

local function parseOrigin(p14) -- Line: 63
    if typeof(p14) == "CFrame" then
        return p14;
    end;

    if typeof(p14) == "Vector3" then
        return CFrame.new(p14);
    end;

    if typeof(p14) == "Instance" and p14:IsA("BasePart") then
        return p14.CFrame;
    end;

    return CFrame.new(0, 0, 0);
end;

local function parseDirection(p15, p16) -- Line: 70
    if typeof(p15) == "Vector3" then
        return p15.Magnitude == 0 and Vector3.new(0, 1, 0) or p15.Unit;
    end;

    if typeof(p15) == "CFrame" then
        return p15.LookVector;
    end;

    if typeof(p15) == "string" then
        local v17 = p15:lower();

        if v17 == "front" then
            return p16.LookVector;
        end;

        if v17 == "back" then
            return -p16.LookVector;
        end;

        if v17 == "left" then
            return -p16.RightVector;
        end;

        if v17 == "right" then
            return p16.RightVector;
        end;

        if v17 == "up" then
            return p16.UpVector;
        end;

        if v17 == "down" then
            return -p16.UpVector;
        end;

        if v17 == "all" then
            local v18 = math.random() - 0.5;
            local v19 = math.random() - 0.5;
            local v20 = math.random() - 0.5;
            local Vector3_new_ret = Vector3.new(v18, v19, v20);

            return Vector3_new_ret.Magnitude > 0 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
        end;
    end;

    return p16 and p16.LookVector or Vector3.new(0, 1, 0);
end;

local function reflect(p21, p22, p23) -- Line: 92
    local v24 = p21:Dot(p22);

    return p21 - (1 + p23) * v24 * p22;
end;

local function applySurfaceFromHit(p25, u26, p27, p28) -- Line: 97
    if not (u26 and u26.Instance) then
        p25.Material = p27;
        p25.Color = p28;

        return;
    end;

    local Instance2 = u26.Instance;

    if not Instance2:IsA("Terrain") then
        if Instance2:IsA("BasePart") then
            p25.Material = Instance2.Material;
            p25.Color = Instance2.Color;

            return;
        end;

        p25.Material = u26.Material;
        p25.Color = p28;

        return;
    end;

    p25.Material = u26.Material;
    local success, result = pcall(function() -- Line: 104
        -- upvalues: u26 (copy)
        return workspace.Terrain:GetMaterialColor(u26.Material);
    end);

    if success then
        p28 = result or p28;
    end;

    p25.Color = p28;
end;

local function fadeAndDestroy(p29, p30) -- Line: 121
    -- upvalues: TweenService (copy)
    if not (p29 and p29.Parent) then
        return;
    end;

    local v31 = TweenService:Create(p29, TweenInfo.new(p30, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = Vector3.new(0, 0, 0),
        Transparency = 1
    });
    v31:Play();
    v31.Completed:Wait();

    if p29 then
        p29:Destroy();
    end;
end;

local function rayDown(p32, p33, p34) -- Line: 130
    return workspace:Raycast(p33, Vector3.new(0, -p34, 0), p32);
end;

local function snapToGround(p35, p36, p37) -- Line: 134
    local v38 = p36 + Vector3.new(0, p37 + 0.5, 0);
    local v39 = workspace:Raycast(v38, Vector3.new(0, -(p37 + 120), 0), p35);

    if v39 and v39.Position then
        return v39.Position + Vector3.new(0, p37, 0), v39.Normal;
    end;

    return nil, nil;
end;

local function getRestCFrame(p40, p41, p42, p43) -- Line: 142
    local Vector3_new_ret = Vector3.new(p42.X, 0, p42.Z);
    local CFrame_lookAt_ret = CFrame.lookAt(p40, p40 + (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret.Unit), p41);
    local v44 = (p43 or "right"):lower();

    return CFrame_lookAt_ret * CFrame.Angles(0, 0, (v44 == "flat" or (v44 == "up" or v44 == "down")) and 0 or (v44 == "right" and -1.5707963267948966 or (v44 == "left" and 1.5707963267948966 or 0)));
end;

local function simulateEdit(p45, p46, p47, p48, p49, p50, p51, p52) -- Line: 158
    -- upvalues: getRestCFrame (copy), TweenService (copy), fadeAndDestroy (copy)
    local v53 = p52.Gravity or workspace.Gravity;
    local v54 = p52.Drag or 0.15;
    local v55 = p52.Bounciness or 0.25;
    local v56 = p52.Friction or 0.2;
    local v57 = p52.MinSpeed or 1.2;
    local v58 = p52.MaxBounces or 5;
    local v59 = p52.Lifetime or 1;
    local v60 = p52.FadeTime or 0.35;
    local v61 = p52.HardLifetime or 12;
    local v62 = p52.Substeps or 3;
    local v63 = p52.LandSide or "right";
    local v64 = p52.RestTweenTime or 0.12;
    local v65 = p46.Size.Y * 0.5;
    local os_clock_ret = os.clock();
    local os_clock_ret2 = os.clock();
    local v66 = 0;
    local v67 = false;

    while p46 and p46.Parent do
        local os_clock_ret3 = os.clock();
        local v68 = os_clock_ret3 - os_clock_ret2;

        if v68 <= 0 then
            task.wait();
        else
            v67 = v61 <= os_clock_ret3 - os_clock_ret and true or v67;
            local v69 = (v68 > 0.05 and 0.05 or v68) / v62;

            for i = 1, v62 do
                if v67 then
                    break;
                end;

                p48 = (p48 + Vector3.new(0, -v53, 0) * v69) * math.max(0, 1 - v54 * v69);
                local v70 = p48 * v69;
                local v71;

                if v70.Magnitude > 0 then
                    v71 = workspace:Raycast(p47, v70, p45);
                else
                    v71 = nil;
                end;

                if v71 then
                    local Normal = v71.Normal;
                    p47 = v71.Position + Normal * 0.03;
                    local v72 = p48:Dot(Normal);
                    local v73 = p48 - (1 + v55) * v72 * Normal;
                    local v74 = v73:Dot(Normal);
                    p48 = Normal * v74 + (v73 - Normal * v74) * (1 - v56);
                    v66 = v66 + 1;

                    if v58 <= v66 then
                        v67 = true;
                        break;
                    end;
                else
                    p47 = p47 + v70;
                end;

                local v75 = p50 * v69;

                if v75.Magnitude > 0 then
                    p49 = p49 * CFrame.fromAxisAngle(v75.Unit, v75.Magnitude);
                end;

                p46.CFrame = CFrame.new(p47) * p49;
                local _ = i;
            end;

            if v67 then
                break;
            end;

            if p48.Magnitude < v57 then
                local v76 = p47 + Vector3.new(0, v65 + 0.5, 0);
                local v77 = workspace:Raycast(v76, Vector3.new(0, -(v65 + 120), 0), p45);
                local v78;

                if v77 and v77.Position then
                    v78 = v77.Position + Vector3.new(0, v65, 0);
                    local _ = v77.Normal;
                else
                    v78 = nil;
                end;

                if v78 then
                    break;
                end;
            end;

            task.wait();
        end;

        os_clock_ret2 = os_clock_ret3;
    end;

    if p46 and p46.Parent then
        local v79 = p46.Position + Vector3.new(0, v65 + 0.5, 0);
        local v80 = workspace:Raycast(v79, Vector3.new(0, -(v65 + 120), 0), p45);
        local v81, v82;

        if v80 and v80.Position then
            v81 = v80.Position + Vector3.new(0, v65, 0);
            v82 = v80.Normal;
        else
            v81 = nil;
            v82 = nil;
        end;

        if v81 and v82 then
            local v83 = getRestCFrame(v81, v82, p51, v63);
            p46.Anchored = true;
            p46.CanCollide = false;
            p46.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
            p46.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            local v84 = TweenService:Create(p46, TweenInfo.new(v64, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                CFrame = v83
            });
            v84:Play();
            v84.Completed:Wait();
        end;

        if v59 and v59 > 0 then
            task.wait(v59);
        end;

        fadeAndDestroy(p46, v60);
    end;
end;

local function spawnOneRock(u85, u86, p87, p88, p89) -- Line: 240
    -- upvalues: createRockPart (copy), applySurfaceFromHit (copy), TweenService (copy), RunService (copy), getRestCFrame (copy), fadeAndDestroy (copy), simulateEdit (copy)
    local u90 = type(u86.MinSize) == "number" and (u86.MinSize or 0.5) or 0.5;
    local v91 = type(u86.MaxSize) == "number" and (u86.MaxSize or 1) or 1;
    local v92 = u86.ShapeMode or "Random";
    local v93 = u86.SpeedMin or (u86.Speed or 35);
    local v94 = u86.SpeedMax or (u86.Speed or 35);
    local v95 = math.random() * (v94 - v93) + v93;
    local v96 = u86.Material or Enum.Material.Slate;
    local v97 = u86.Color or Color3.fromRGB(100, 100, 100);
    local math_rad_ret = math.rad(u86.SpreadAngle or 45);
    local v98 = u86.SpinAmount or 10;
    local v99 = u86.CollisionGroup or "Default";
    local u100 = u86.FadeTime or 0.35;
    local v101 = u86.HardLifetime or 12;
    local u102 = u86.Lifetime or 1;
    local u103 = u86.MaxBounces or 5;
    local u104 = u86.LandSide or "right";
    local u105 = u86.RestTweenTime or 0.12;
    local u106 = v91 - u90;

    local function _r() -- Line: 268
        -- upvalues: u106 (copy), u90 (copy)
        return math.random() * u106 + u90;
    end;

    local v107;

    if v92 == "Cube" then
        local v108 = math.random() * u106 + u90;
        v107 = Vector3.new(v108, v108, v108);
    elseif v92 == "Chunks" then
        local v109 = math.random() * u106 + u90;
        local v110 = v109 * (math.random() * 0.5 + 0.5);
        local v111 = v109 * (math.random() * 0.1 + 0.35);
        local v112 = v109 * (math.random() * 0.6 + 0.6);
        v107 = Vector3.new(v110, v111, v112);
    elseif v92 == "Plates" then
        local v113 = math.random() * u106 + u90;
        local v114 = v113 * (math.random() * 1.1 + 0.5);
        local v115 = v113 * (math.random() * 0.08 + 0.08);
        local v116 = v113 * (math.random() * 1.1 + 0.5);
        v107 = Vector3.new(v114, v115, v116);
    else
        local v117 = math.random() * u106 + u90;
        local v118 = math.random() * u106 + u90;
        local v119 = math.random() * u106 + u90;
        v107 = Vector3.new(v117, v118, v119);
    end;

    local u120 = createRockPart(v107, v96, v97, v99);

    if u120 then
        local v121 = (math.random() - 0.5) * 0.2;
        local v122 = (math.random() - 0.5) * 0.2;
        local v123 = (math.random() - 0.5) * 0.2;
        local Vector3_new_ret = Vector3.new(v121, v122, v123);
        local u124 = p87.Position + Vector3_new_ret;
        local v125 = workspace:Raycast(u124 + Vector3.new(0, 6, 0), Vector3.new(0, -100, 0), u85);

        if v125 and v125.Position then
            applySurfaceFromHit(u120, v125, v96, v97);
            u124 = v125.Position + Vector3.new(0, v107.Y / 2, 0);
        end;

        local CFrame_Angles = CFrame.Angles;
        local math_random_ret = math.random(0, 360);
        local math_rad_ret2 = math.rad(math_random_ret);
        local math_random_ret2 = math.random(0, 360);
        local math_rad_ret3 = math.rad(math_random_ret2);
        local math_random_ret3 = math.random(0, 360);
        local u126 = CFrame_Angles(math_rad_ret2, math_rad_ret3, (math.rad(math_random_ret3)));
        u120.CFrame = CFrame.new(u124) * u126;
        u120.Parent = p89;

        if u86.GlowStart == true then
            local Material = u120.Material;
            local Color = u120.Color;

            if u86.Ash == true then
                Material = Enum.Material.Slate;
                Color = Color3.new(0, 0, 0);
            end;

            u120.Material = Enum.Material.Neon;
            u120.Color = u86.GlowColor or Color3.new(1, 0, 0);
            local v127 = u86.GlowTweenMin or 1.2;
            local v128 = u86.GlowTweenMax or 1.5;

            if v128 < v127 then
                v128 = v127;
            end;

            local v129 = math.random() * (v128 - v127) + v127;
            TweenService:Create(u120, TweenInfo.new(v129), {
                Color = Color
            }):Play();
            task.delay(v129 * 0.4, function() -- Line: 334
                -- upvalues: u120 (copy), Material (ref)
                if u120 and u120.Parent then
                    u120.Material = Material;
                end;
            end);
        end;

        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ((math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret);
        local LookVector = (CFrame.lookAt(Vector3.new(0, 0, 0), p88) * CFrame_fromEulerAnglesXYZ_ret).LookVector;
        local u130 = LookVector * v95;
        local v131 = (math.random() - 0.5) * v98;
        local v132 = (math.random() - 0.5) * v98;
        local v133 = (math.random() - 0.5) * v98;
        local Vector3_new_ret2 = Vector3.new(v131, v132, v133);

        if RunService:IsRunning() then
            u120.Anchored = false;
            u120.CanCollide = true;
            u120.AssemblyLinearVelocity = u130;
            u120.AssemblyAngularVelocity = Vector3_new_ret2;
            local u134 = 0;
            local u135 = false;
            local u136 = nil;
            u136 = u120.Touched:Connect(function(p137) -- Line: 361
                -- upvalues: u135 (ref), u134 (ref), u103 (copy), u136 (ref), u120 (copy), u85 (copy), getRestCFrame (ref), LookVector (copy), u104 (copy), TweenService (ref), u105 (copy), u102 (copy), fadeAndDestroy (ref), u100 (copy)
                if u135 then
                    return;
                end;

                if not (p137 and p137:IsA("BasePart")) then
                    return;
                end;

                u134 = u134 + 1;

                if u103 <= u134 then
                    u135 = true;

                    if u136 then
                        u136:Disconnect();
                    end;

                    local v138 = u120.Size.Y * 0.5;
                    local v139 = u120.Position + Vector3.new(0, v138 + 0.5, 0);
                    local v140 = workspace:Raycast(v139, Vector3.new(0, -(v138 + 120), 0), u85);
                    local v141, v142;

                    if v140 and v140.Position then
                        v141 = v140.Position + Vector3.new(0, v138, 0);
                        v142 = v140.Normal;
                    else
                        v141 = nil;
                        v142 = nil;
                    end;

                    if v141 and v142 then
                        local v143 = getRestCFrame(v141, v142, LookVector, u104);
                        u120.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                        u120.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                        u120.Anchored = true;
                        u120.CanCollide = false;
                        TweenService:Create(u120, TweenInfo.new(u105, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = v143
                        }):Play();
                    end;

                    task.delay(u102, function() -- Line: 379
                        -- upvalues: u120 (ref), fadeAndDestroy (ref), u100 (ref)
                        if u120 and u120.Parent then
                            fadeAndDestroy(u120, u100);
                        end;
                    end);
                end;
            end);
            task.delay(v101, function() -- Line: 384
                -- upvalues: u120 (copy), u136 (ref), fadeAndDestroy (ref), u100 (copy)
                if u120 and u120.Parent then
                    if u136 then
                        u136:Disconnect();
                    end;

                    fadeAndDestroy(u120, u100);
                end;
            end);
        else
            u120.Anchored = true;
            u120.CanCollide = false;
            task.spawn(function() -- Line: 393
                -- upvalues: simulateEdit (ref), u85 (copy), u120 (copy), u124 (ref), u130 (copy), u126 (copy), Vector3_new_ret2 (copy), LookVector (copy), u86 (copy)
                simulateEdit(u85, u120, u124, u130, u126, Vector3_new_ret2, LookVector, u86);
            end);
        end;

        return u120;
    end;
end;

function v2.Play(p144) -- Line: 402
    -- upvalues: buildRaycastParams (copy), parseOrigin (copy), parseDirection (copy), spawnOneRock (copy)
    local v145 = p144 or {};
    local v146 = v145.Direction or "Up";
    local v147 = v145.Parent or (workspace:FindFirstChild("Effects") or workspace);
    local v148 = v145.Offset or Vector3.new(0, 0, 0);
    local v149 = buildRaycastParams(v145.Whitelist, v145.Ignore);
    local v150;

    if v145.AmountMax and v145.AmountMin then
        v150 = math.random(math.floor(v145.AmountMin), (math.floor(v145.AmountMax)));
    else
        v150 = v145.Amount or 6;
    end;

    local v151 = {};

    for i = 1, v150 do
        local v152 = parseOrigin(v145.Origin) * CFrame.new(v148);
        local v153 = spawnOneRock(v149, v145, v152, parseDirection(v146, v152), v147);
        local v154;

        if v153 then
            table.insert(v151, v153);
            v154 = i;
        else
            v154 = i;
        end;
    end;

    return v151;
end;

function v2.CreateSim(p155) -- Line: 434
    -- upvalues: buildRaycastParams (copy), parseOrigin (copy), createRockPart (copy), applySurfaceFromHit (copy), getRestCFrame (copy)
    local u156 = p155 or {};
    local u157 = ((u156.Seed or 1) - 1) % 2147483646 + 1;

    local function rand() -- Line: 438
        -- upvalues: u157 (ref)
        u157 = u157 * 48271 % 2147483647;

        return (u157 - 1) / 2147483646;
    end;

    local function rrange(p158, p159) -- Line: 442
        -- upvalues: u157 (ref)
        u157 = u157 * 48271 % 2147483647;

        return p158 + (u157 - 1) / 2147483646 * (p159 - p158);
    end;

    local u160 = u156.Parent or (workspace:FindFirstChild("Effects") or workspace);
    local u161 = buildRaycastParams(u156.Whitelist, u156.Ignore);
    local u162 = parseOrigin(u156.Origin) * CFrame.new(u156.Offset or Vector3.new(0, 0, 0));
    local u163 = type(u156.MinSize) == "number" and (u156.MinSize or 0.5) or 0.5;
    local u164 = type(u156.MaxSize) == "number" and (u156.MaxSize or 1) or 1;
    local u165 = u156.ShapeMode or "Random";
    local u166 = u156.SpeedMin or (u156.Speed or 35);
    local u167 = u156.SpeedMax or (u156.Speed or 35);
    local math_rad_ret = math.rad(u156.SpreadAngle or 45);
    local u168 = u156.SpinAmount or 10;
    local u169 = u156.Gravity or workspace.Gravity;
    local u170 = u156.Drag or 0.15;
    local u171 = u156.Bounciness or 0.25;
    local u172 = u156.Friction or 0.2;
    local u173 = u156.MinSpeed or 1.2;
    local u174 = u156.MaxBounces or 5;
    local u175 = u156.Lifetime or 1;
    local u176 = u156.FadeTime or 0.35;
    local math_min_ret = math.min(u156.HardLifetime or 12, 10);
    local u177 = u156.LandSide or "right";
    local u178 = u156.RestTweenTime or 0.12;
    local u179 = u156.Material or Enum.Material.Slate;
    local u180 = u156.Color or Color3.fromRGB(100, 100, 100);
    local OriginPath = u156.OriginPath;

    local function originCFAt(p181) -- Line: 473
        -- upvalues: OriginPath (copy), u162 (copy)
        if not OriginPath or #OriginPath == 0 then
            return u162;
        end;

        local v182 = OriginPath[1];
        local pos = v182.pos;
        local look = v182.look;

        for i = 2, #OriginPath do
            local v183 = OriginPath[i];

            if p181 <= v183.t then
                local v184 = v183.t - v182.t;
                local v185 = v184 > 0 and (math.clamp((p181 - v182.t) / v184, 0, 1) or 0) or 0;
                pos = v182.pos:Lerp(v183.pos, v185);

                if v182.look and v183.look then
                    look = v182.look:Lerp(v183.look, v185);
                end;

                break;
            end;

            pos = v183.pos;
            look = v183.look;
            v182 = v183;
            local _ = i;
        end;

        local v186 = typeof(look) == "Vector3" and look.Magnitude > 0.001 and look.Unit or u162.LookVector;

        return CFrame.lookAt(pos, pos + v186);
    end;

    local function dirFor(p187) -- Line: 493
        -- upvalues: u156 (ref), u157 (ref)
        local v188 = u156.Direction or "Up";

        if typeof(v188) == "Vector3" then
            return v188.Magnitude > 0 and v188.Unit or Vector3.new(0, 1, 0);
        end;

        if typeof(v188) == "CFrame" then
            return v188.LookVector;
        end;

        if type(v188) == "string" then
            local v189 = v188:lower();

            if v189 == "front" then
                return p187.LookVector;
            end;

            if v189 == "back" then
                return -p187.LookVector;
            end;

            if v189 == "left" then
                return -p187.RightVector;
            end;

            if v189 == "right" then
                return p187.RightVector;
            end;

            if v189 == "up" then
                return p187.UpVector;
            end;

            if v189 == "down" then
                return -p187.UpVector;
            end;

            if v189 == "all" then
                u157 = u157 * 48271 % 2147483647;
                local v190 = (u157 - 1) / 2147483646 - 0.5;
                u157 = u157 * 48271 % 2147483647;
                local v191 = (u157 - 1) / 2147483646 - 0.5;
                u157 = u157 * 48271 % 2147483647;
                local Vector3_new_ret = Vector3.new(v190, v191, (u157 - 1) / 2147483646 - 0.5);

                return Vector3_new_ret.Magnitude > 0 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
            end;
        end;

        return p187.LookVector;
    end;

    local u192 = {};
    local u193 = 0;

    local function bakeRock(p194, p195) -- Line: 518
        -- upvalues: u164 (copy), u163 (copy), u157 (ref), u165 (copy), createRockPart (ref), u179 (copy), u180 (copy), u156 (ref), u161 (copy), applySurfaceFromHit (ref), math_rad_ret (copy), dirFor (copy), u166 (copy), u167 (copy), u168 (copy), math_min_ret (copy), u169 (copy), u170 (copy), u171 (copy), u172 (copy), u174 (copy), u173 (copy), getRestCFrame (ref), u177 (copy), u178 (copy), u175 (copy), u176 (copy), u193 (ref), u160 (copy), u192 (ref)
        local u196 = u164 - u163;

        local function _() -- Line: 520
            -- upvalues: u157 (ref), u196 (copy), u163 (ref)
            u157 = u157 * 48271 % 2147483647;

            return (u157 - 1) / 2147483646 * u196 + u163;
        end;

        local v197;

        if u165 == "Cube" then
            u157 = u157 * 48271 % 2147483647;
            local v198 = (u157 - 1) / 2147483646 * u196 + u163;
            v197 = Vector3.new(v198, v198, v198);
        elseif u165 == "Chunks" then
            u157 = u157 * 48271 % 2147483647;
            local v199 = (u157 - 1) / 2147483646 * u196 + u163;
            u157 = u157 * 48271 % 2147483647;
            local v200 = v199 * ((u157 - 1) / 2147483646 * 0.5 + 0.5);
            u157 = u157 * 48271 % 2147483647;
            local v201 = v199 * ((u157 - 1) / 2147483646 * 0.1 + 0.35);
            u157 = u157 * 48271 % 2147483647;
            v197 = Vector3.new(v200, v201, v199 * ((u157 - 1) / 2147483646 * 0.6 + 0.6));
        elseif u165 == "Plates" then
            u157 = u157 * 48271 % 2147483647;
            local v202 = (u157 - 1) / 2147483646 * u196 + u163;
            u157 = u157 * 48271 % 2147483647;
            local v203 = v202 * ((u157 - 1) / 2147483646 * 1.1 + 0.5);
            u157 = u157 * 48271 % 2147483647;
            local v204 = v202 * ((u157 - 1) / 2147483646 * 0.08 + 0.08);
            u157 = u157 * 48271 % 2147483647;
            v197 = Vector3.new(v203, v204, v202 * ((u157 - 1) / 2147483646 * 1.1 + 0.5));
        else
            u157 = u157 * 48271 % 2147483647;
            local v205 = (u157 - 1) / 2147483646 * u196 + u163;
            u157 = u157 * 48271 % 2147483647;
            local v206 = (u157 - 1) / 2147483646 * u196 + u163;
            u157 = u157 * 48271 % 2147483647;
            v197 = Vector3.new(v205, v206, (u157 - 1) / 2147483646 * u196 + u163);
        end;

        local v207 = createRockPart(v197, u179, u180, u156.CollisionGroup);
        v207.Anchored = true;
        v207.CanCollide = false;
        u157 = u157 * 48271 % 2147483647;
        local v208 = ((u157 - 1) / 2147483646 - 0.5) * 0.2;
        u157 = u157 * 48271 % 2147483647;
        local v209 = ((u157 - 1) / 2147483646 - 0.5) * 0.2;
        u157 = u157 * 48271 % 2147483647;
        local v210 = p194.Position + Vector3.new(v208, v209, ((u157 - 1) / 2147483646 - 0.5) * 0.2);
        local v211 = workspace:Raycast(v210 + Vector3.new(0, 6, 0), Vector3.new(0, -100, 0), u161);

        if v211 and v211.Position then
            applySurfaceFromHit(v207, v211, u179, u180);
            v210 = v211.Position + Vector3.new(0, v197.Y / 2, 0);
        end;

        local CFrame_Angles = CFrame.Angles;
        u157 = u157 * 48271 % 2147483647;
        local math_rad_ret2 = math.rad((u157 - 1) / 2147483646 * 360);
        u157 = u157 * 48271 % 2147483647;
        local math_rad_ret3 = math.rad((u157 - 1) / 2147483646 * 360);
        u157 = u157 * 48271 % 2147483647;
        local v212 = CFrame_Angles(math_rad_ret2, math_rad_ret3, (math.rad((u157 - 1) / 2147483646 * 360)));
        u157 = u157 * 48271 % 2147483647;
        local v213 = ((u157 - 1) / 2147483646 - 0.5) * math_rad_ret;
        u157 = u157 * 48271 % 2147483647;
        local v214 = ((u157 - 1) / 2147483646 - 0.5) * math_rad_ret;
        u157 = u157 * 48271 % 2147483647;
        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(v213, v214, ((u157 - 1) / 2147483646 - 0.5) * math_rad_ret);
        local LookVector = (CFrame.lookAt(Vector3.new(0, 0, 0), (dirFor(p194))) * CFrame_fromEulerAnglesXYZ_ret).LookVector;
        local v215 = u166;
        u157 = u157 * 48271 % 2147483647;
        local v216 = LookVector * (v215 + (u157 - 1) / 2147483646 * (u167 - v215));
        u157 = u157 * 48271 % 2147483647;
        local v217 = ((u157 - 1) / 2147483646 - 0.5) * u168;
        u157 = u157 * 48271 % 2147483647;
        local v218 = ((u157 - 1) / 2147483646 - 0.5) * u168;
        u157 = u157 * 48271 % 2147483647;
        local Vector3_new_ret = Vector3.new(v217, v218, ((u157 - 1) / 2147483646 - 0.5) * u168);
        local v219 = {
            part = v207,
            size = v197,
            snaps = {},
            t0 = p195,
            baseMat = v207.Material,
            baseColor = v207.Color
        };

        if u156.GlowStart == true then
            local v220 = u156.GlowTweenMin or 1.2;
            local math_max_ret = math.max(u156.GlowTweenMax or 1.5, v220);
            u157 = u157 * 48271 % 2147483647;
            v219.glowDur = v220 + (u157 - 1) / 2147483646 * (math_max_ret - v220);
            v219.glowColor = u156.GlowColor or Color3.new(1, 0, 0);

            if u156.Ash == true then
                v219.baseMat = Enum.Material.Slate;
                v219.baseColor = Color3.new(0, 0, 0);
            end;
        end;

        local snaps = v219.snaps;
        local v221 = CFrame.new(v210) * v212;
        table.insert(snaps, v221);
        local v222 = false;
        local v223 = 0;
        local v224 = 0;

        while true do
            if v222 or v223 >= math_min_ret then
                v219.flightEnd = v223;
                local v225 = v197.Y * 0.5;
                local v226 = v210 + Vector3.new(0, v225 + 0.5, 0);
                local v227 = workspace:Raycast(v226, Vector3.new(0, -(v225 + 120), 0), u161);
                local v228, v229;

                if v227 and v227.Position then
                    v228 = v227.Position + Vector3.new(0, v225, 0);
                    v229 = v227.Normal;
                else
                    v228 = nil;
                    v229 = nil;
                end;

                if v228 and v229 then
                    v219.restCF = getRestCFrame(v228, v229, LookVector, u177);
                end;

                v219.restDur = u178;
                v219.fadeStart = v219.flightEnd + u178 + u175;
                v219.fadeTime = u176;
                v219.endT = v219.fadeStart + u176;

                if u193 < p195 + v219.endT then
                    u193 = p195 + v219.endT;
                end;

                v207.Parent = u160;
                table.insert(u192, v219);

                return;
            end;

            for i = 1, 3 do
                v216 = (v216 + Vector3.new(0, -u169, 0) * 0.005555555555555556) * math.max(0, 1 - u170 * 0.005555555555555556);
                local v230 = v216 * 0.005555555555555556;
                local v231;

                if v230.Magnitude > 0 then
                    v231 = workspace:Raycast(v210, v230, u161);
                else
                    v231 = nil;
                end;

                if v231 then
                    local Normal = v231.Normal;
                    v210 = v231.Position + Normal * 0.03;
                    local v232 = v216:Dot(Normal);
                    local v233 = v216 - (1 + u171) * v232 * Normal;
                    local v234 = v233:Dot(Normal);
                    v216 = Normal * v234 + (v233 - Normal * v234) * (1 - u172);
                    v224 = v224 + 1;

                    if u174 <= v224 then
                        v222 = true;
                        break;
                    end;
                else
                    v210 = v210 + v230;
                end;

                local v235 = Vector3_new_ret * 0.005555555555555556;
                local v236;

                if v235.Magnitude > 0 then
                    v212 = v212 * CFrame.fromAxisAngle(v235.Unit, v235.Magnitude);
                    v236 = i;
                else
                    v236 = i;
                end;
            end;

            v223 = v223 + 0.016666666666666666;
            local snaps2 = v219.snaps;
            local v237 = CFrame.new(v210) * v212;
            table.insert(snaps2, v237);
            local v238;

            if v222 or v216.Magnitude >= u173 then
                v238 = v210;
            else
                local v239 = v197.Y * 0.5;
                local v240 = v210 + Vector3.new(0, v239 + 0.5, 0);
                local v241 = workspace:Raycast(v240, Vector3.new(0, -(v239 + 120), 0), u161);

                if v241 and v241.Position then
                    v238 = v241.Position + Vector3.new(0, v239, 0);
                    local _ = v241.Normal;
                else
                    v238 = nil;
                end;

                if v238 then
                    local snaps3 = v219.snaps;
                    local v242 = CFrame.new(v238) * v212;
                    table.insert(snaps3, v242);
                    v222 = true;
                else
                    v238 = v210;
                end;
            end;

            v210 = v238;
        end;
    end;

    if u156.Continuous == true then
        local v243 = u156.Duration or 1;
        local v244 = u156.EmitRate or 10;
        local math_floor_ret = math.floor(u156.PerTick or 2);
        local math_max_ret = math.max(1, math_floor_ret);
        local v245 = 1 / (v244 <= 0 and 1 or v244);

        if v243 / v245 * math_max_ret > 400 then
            v245 = v243 * math_max_ret / 400;
        end;

        local v246 = 0;

        while v246 < v243 do
            local v247 = originCFAt(v246);

            for i = 1, math_max_ret do
                bakeRock(v247, v246);
                local _ = i;
            end;

            v246 = v246 + v245;
        end;
    else
        local v248;

        if u156.AmountMax and u156.AmountMin then
            local math_floor_ret = math.floor(u156.AmountMin);
            local v249 = math.floor(u156.AmountMax) + 0.999;
            u157 = u157 * 48271 % 2147483647;
            v248 = math.floor(math_floor_ret + (u157 - 1) / 2147483646 * (v249 - math_floor_ret));
        else
            v248 = u156.Amount or 6;
        end;

        for i = 1, v248 do
            bakeRock(u162, 0);
            local _ = i;
        end;
    end;

    if u193 <= 0 then
        u193 = (u156.Duration or 1) + 0.5;
    end;

    local v250 = {
        Frontier = u193,
        Length = u193
    };

    local function quadOut(p251) -- Line: 643
        return 1 - (1 - p251) * (1 - p251);
    end;

    local function quadIn(p252) -- Line: 644
        return p252 * p252;
    end;

    function v250.Advance() -- Line: 646
    end;

    function v250.Seek(p253, p254) -- Line: 648
        -- upvalues: u192 (ref)
        for _, v in ipairs(u192) do
            local part = v.part;

            if part and part.Parent then
                if p254 < v.t0 or v.t0 + v.endT <= p254 then
                    part.Transparency = 1;
                else
                    local v255 = p254 - v.t0;
                    local v256;

                    if v255 <= v.flightEnd then
                        local v257 = math.max(0, v255) / 0.016666666666666666;
                        local v258 = math.floor(v257) + 1;

                        if #v.snaps <= v258 then
                            v256 = v.snaps[#v.snaps];
                        else
                            v256 = v.snaps[v258]:Lerp(v.snaps[v258 + 1], v257 - math.floor(v257));
                        end;
                    elseif v.restCF then
                        local v259 = (v255 - v.flightEnd) / math.max(v.restDur, 0.001);
                        local math_clamp_ret = math.clamp(v259, 0, 1);
                        v256 = v.snaps[#v.snaps]:Lerp(v.restCF, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                    else
                        v256 = v.snaps[#v.snaps];
                    end;

                    local v260, v261;

                    if v.fadeStart < v255 then
                        local v262 = (v255 - v.fadeStart) / math.max(v.fadeTime, 0.001);
                        local math_clamp_ret = math.clamp(v262, 0, 1);
                        v260 = math_clamp_ret * math_clamp_ret;
                        v261 = math.max(1 - v260, 0.001);
                    else
                        v260 = 0;
                        v261 = 1;
                    end;

                    part.CFrame = v256;
                    part.Transparency = v260;
                    part.Size = v.size * v261;

                    if v.glowDur then
                        if v.glowDur <= v255 then
                            part.Material = v.baseMat;
                            part.Color = v.baseColor;
                        else
                            part.Material = v255 < v.glowDur * 0.4 and Enum.Material.Neon or v.baseMat;
                            local glowColor = v.glowColor;
                            local baseColor = v.baseColor;
                            local math_clamp_ret = math.clamp(v255 / v.glowDur, 0, 1);
                            part.Color = glowColor:Lerp(baseColor, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                        end;
                    end;
                end;
            end;
        end;
    end;

    function v250.Destroy(p263) -- Line: 694
        -- upvalues: u192 (ref)
        for _, v in ipairs(u192) do
            if v.part then
                v.part:Destroy();
            end;
        end;

        u192 = {};
    end;

    return v250;
end;

v2.FlyingRocks = v2.Play;
modules.FlyingRocks = v2;
local modules2 = v1.modules;
local TweenService2 = game:GetService("TweenService");
local RunService2 = game:GetService("RunService");
local v264 = {};

local function rnum(p265, p266) -- Line: 724
    return p265 + math.random() * (p266 - p265);
end;

local function u271(p267, p268, p269) -- Line: 726
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;

    if p267 and #p267 > 0 then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = p267;

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v270 = {};

    if p268 and p268 ~= workspace then
        v270[#v270 + 1] = p268;
    end;

    if type(p269) == "table" then
        for _, v in ipairs(p269) do
            if typeof(v) == "Instance" and v ~= workspace then
                v270[#v270 + 1] = v;
            end;
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v270;

    return RaycastParams_new_ret;
end;

local function getSmokeTemplate() -- Line: 756
    local RockTrail = game:GetService("ReplicatedStorage"):FindFirstChild("RockTrail");

    if RockTrail then
        RockTrail = RockTrail:FindFirstChild("UpSmoke");
    end;

    if RockTrail and RockTrail:IsA("ParticleEmitter") then
        return RockTrail:Clone();
    end;

    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "UpSmoke";
    ParticleEmitter.Texture = "rbxassetid://7216851605";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(91, 93, 105));
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.196, 3.005, 1.202),
        NumberSequenceKeypoint.new(0.87, 4.153, 0.601),
        NumberSequenceKeypoint.new(1, 4.208)
    });
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.606),
        NumberSequenceKeypoint.new(0.214, 0.756),
        NumberSequenceKeypoint.new(0.721, 0.75),
        NumberSequenceKeypoint.new(0.86, 0.85),
        NumberSequenceKeypoint.new(1, 1)
    });
    ParticleEmitter.Lifetime = NumberRange.new(1.6, 2.25);
    ParticleEmitter.Speed = NumberRange.new(0, 95);
    ParticleEmitter.Rate = 20;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-25, 25);
    ParticleEmitter.SpreadAngle = Vector2.new(-20, 20);
    ParticleEmitter.Acceleration = Vector3.new(0, -15, 0);
    ParticleEmitter.Drag = 8;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
    ParticleEmitter.Orientation = Enum.ParticleOrientation.FacingCamera;
    ParticleEmitter.ZOffset = 1;
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
    ParticleEmitter.Enabled = false;

    return ParticleEmitter;
end;

local function resizeParticle(p272, p273) -- Line: 795
    local v274 = {};

    for _, v in ipairs(p272.Size.Keypoints) do
        table.insert(v274, NumberSequenceKeypoint.new(v.Time, v.Value * p273, v.Envelope * p273));
    end;

    p272.Size = NumberSequence.new(v274);
end;

local function makeRock(p275) -- Line: 803
    local Part = Instance.new("Part");
    Part.Size = p275;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = true;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part:SetAttribute("CanGoThroughCamera", true);

    return Part;
end;

local function propsAt(p276, p277, p278) -- Line: 836
    if type(p276) ~= "table" or #p276 == 0 then
        return p278;
    end;

    local v279 = p276[1];

    if p277 <= v279.t then
        return v279;
    end;

    for i = 2, #p276 do
        local v280 = p276[i];

        if p277 <= v280.t then
            local v281 = v280.t - v279.t;
            local v282 = v281 > 0 and ((p277 - v279.t) / v281 or 0) or 0;
            local v283 = {};

            for i2, v in pairs(v279) do
                local v284 = v280[i2];

                if i2 == "t" or (type(v) ~= "number" or type(v284) ~= "number") then
                    v283[i2] = v;
                else
                    v283[i2] = v + (v284 - v) * v282;
                end;
            end;

            return v283;
        end;

        v279 = v280;
        local _ = i;
    end;

    return p276[#p276];
end;

local function timedPuffKill(u285, u286) -- Line: 867
    task.spawn(function() -- Line: 868
        -- upvalues: u286 (copy), u285 (copy)
        local v287 = u286;

        while v287 > 0 do
            local task_wait_ret = task.wait(0.25);

            if not (u285 and u285.Parent) then
                return;
            end;

            v287 = v287 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
        end;

        if u285 and u285.Parent then
            u285:Destroy();
        end;
    end);
end;

function v264.Play(p288) -- Line: 883
    -- upvalues: u271 (copy), TweenService2 (copy), propsAt (copy), getSmokeTemplate (copy), resizeParticle (copy), RunService2 (copy)
    local v289 = p288 or {};
    local GetOrigin = v289.GetOrigin;

    if not GetOrigin then
        local Origin = v289.Origin;

        if typeof(Origin) == "Instance" then
            GetOrigin = function() -- Line: 889
                -- upvalues: Origin (copy)
                if Origin:IsA("Attachment") then
                    return Origin.WorldCFrame;
                end;

                if Origin:IsA("BasePart") then
                    return Origin.CFrame;
                end;

                return nil;
            end;
        elseif typeof(Origin) == "CFrame" then
            GetOrigin = function() -- Line: 895
                -- upvalues: Origin (copy)
                return Origin;
            end;
        else
            if typeof(Origin) ~= "Vector3" then
                return;
            end;

            GetOrigin = function() -- Line: 897
                -- upvalues: Origin (copy)
                return CFrame.new(Origin);
            end;
        end;
    end;

    local u290 = v289.Duration or 3;
    local v291 = v289.Rate or 60;
    local u292 = v291 <= 0 and 1 or v291;
    local u293 = v289.LingerMin or 5;
    local u294 = v289.LingerMax or 8;
    local u295 = {
        rate = u292,
        rayDepth = v289.RayDepth or 7,
        scatter = v289.Scatter or 3,
        sizeMin = v289.SizeMin or 0.6,
        sizeMax = v289.SizeMax or 2,
        popChance = v289.PopChance or 0.5,
        smokeChance = v289.SmokeChance or 0.33,
        smokeScale = v289.SmokeScale or 1,
        lingerMin = u293,
        lingerMax = u294
    };
    local PropsPath = v289.PropsPath;
    local u296 = {};
    local Parent = v289.Parent;

    if Parent == nil or Parent == workspace then
        Parent = workspace:FindFirstChild("Effects");

        if not Parent then
            Parent = Instance.new("Folder");
            Parent.Name = "Effects";
            Parent.Parent = workspace;
        end;
    end;

    local u297 = u271(v289.Whitelist, Parent, v289.Ignore);
    local u298 = {};
    local u299 = {};
    local u300 = true;
    local u301 = false;
    local u302 = 0;
    local u303 = 0;
    local u304 = nil;
    shared.__VFXCoreRockTrailActive = shared.__VFXCoreRockTrailActive or {};
    local u305 = tostring(math.random(1, 2147483647)) .. "_" .. tostring(os.clock());

    local function cleanup(u306) -- Line: 945
        -- upvalues: u301 (ref), u298 (copy), u296 (copy), u293 (copy), u294 (copy), TweenService2 (ref)
        if u301 then
            return;
        end;

        u301 = true;

        for _, v in ipairs(u298) do
            if v and v.Parent then
                local v307 = u306 and 0.05 + math.random() * 0.3 or u296[v];

                if not v307 then
                    local v308 = u293;
                    v307 = v308 + math.random() * (u294 - v308);
                end;

                task.delay(v307, function() -- Line: 951
                    -- upvalues: v (copy), u306 (copy), TweenService2 (ref)
                    if v and v.Parent then
                        local v309 = u306 and 0.15 + math.random() * 0.15 or 0.45 + math.random() * 0.35000000000000003;
                        TweenService2:Create(v, TweenInfo.new(v309, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = v.CFrame - Vector3.new(0, v.Size.Magnitude, 0)
                        }):Play();
                        task.delay(v309 + 0.05, function() -- Line: 960
                            -- upvalues: v (ref)
                            if v then
                                v:Destroy();
                            end;
                        end);
                    end;
                end);
            end;
        end;
    end;

    shared.__VFXCoreRockTrailActive[u305] = {
        stop = function(p310) -- Line: 967, Name: stop
            -- upvalues: u300 (ref), u304 (ref), u305 (copy), cleanup (copy)
            u300 = false;

            if u304 then
                u304:Disconnect();
                u304 = nil;
            end;

            shared.__VFXCoreRockTrailActive[u305] = nil;
            cleanup(p310);
        end,

        finish = function() -- Line: 977, Name: finishSoft
            -- upvalues: u300 (ref), cleanup (copy)
            if not u300 then
                return;
            end;

            u300 = false;
            cleanup(false);
        end
    };

    local function spawnOne() -- Line: 984
        -- upvalues: propsAt (ref), PropsPath (copy), u302 (ref), u295 (copy), GetOrigin (ref), u297 (copy), Parent (ref), u298 (copy), u296 (copy), TweenService2 (ref), u299 (copy), getSmokeTemplate (ref), resizeParticle (ref)
        local v311 = propsAt(PropsPath, u302, u295);
        local v312 = GetOrigin();

        if not v312 then
            return;
        end;

        local u313 = workspace:Raycast(v312.Position, Vector3.new(0, -v311.rayDepth, 0), u297);

        if not u313 then
            return;
        end;

        local Instance2 = u313.Instance;
        local Position = u313.Position;
        local sizeMin = v311.sizeMin;
        local sizeMax = v311.sizeMax;
        local v314 = sizeMin + math.random() * (sizeMax - sizeMin);
        local Vector3_new_ret = Vector3.new(v314, v314, v314);
        local Part = Instance.new("Part");
        Part.Size = Vector3_new_ret;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = true;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part:SetAttribute("CanGoThroughCamera", true);

        if Instance2 == workspace.Terrain then
            Part.Material = Enum.Material.Sand;
            Part.Color = Color3.fromRGB(227, 206, 157);

            if u313.Material and u313.Material ~= Enum.Material.Water then
                Part.Material = u313.Material;
                local success, result = pcall(function() -- Line: 999
                    -- upvalues: u313 (copy)
                    return workspace.Terrain:GetMaterialColor(u313.Material);
                end);

                if success and result then
                    Part.Color = result;
                end;
            end;
        else
            Part.Color = Instance2.Color;
            Part.Material = Instance2.Material;
        end;

        local CFrame_new = CFrame.new;
        local v315 = -v311.scatter;
        local scatter = v311.scatter;
        local v316 = Position.X + (v315 + math.random() * (scatter - v315));
        local v317 = -v311.scatter;
        local scatter2 = v311.scatter;
        local v318 = CFrame_new(v316, Position.Y, Position.Z + (v317 + math.random() * (scatter2 - v317)));
        local CFrame_Angles = CFrame.Angles;
        local math_random_ret = math.random(-360, 360);
        local math_rad_ret = math.rad(math_random_ret);
        local math_random_ret2 = math.random(-360, 360);
        local math_rad_ret2 = math.rad(math_random_ret2);
        local math_random_ret3 = math.random(-360, 360);
        Part.CFrame = v318 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
        local CFrame2 = Part.CFrame;
        Part.CFrame = Part.CFrame - Vector3.new(0, Part.Size.Y / 2, 0);
        Part.Parent = Parent;
        table.insert(u298, Part);
        local lingerMin = v311.lingerMin;
        local lingerMax = v311.lingerMax;
        u296[Part] = lingerMin + math.random() * (lingerMax - lingerMin);
        TweenService2:Create(Part, TweenInfo.new(0.2 + math.random() * 0.09999999999999998, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            CFrame = CFrame2
        }):Play();

        if math.random() < v311.popChance then
            local v319 = Part:Clone();
            v319.Size = v319.Size * (0.3 + math.random() * 0.3);
            v319.CFrame = CFrame2;
            v319.Parent = Parent;
            table.insert(u298, v319);
            local lingerMin2 = v311.lingerMin;
            local lingerMax2 = v311.lingerMax;
            u296[v319] = lingerMin2 + math.random() * (lingerMax2 - lingerMin2);
            local v320 = {
                boost = 0.15,
                part = v319
            };
            local math_random_ret4 = math.random(-2, 2);
            local math_random_ret5 = math.random(6, 10);
            v320.vel = Vector3.new(math_random_ret4, math_random_ret5, math.random(-2, 2)) * (3 + math.random() * 1);
            local v321 = -6 + math.random() * 12;
            local v322 = -6 + math.random() * 12;
            local v323 = -6 + math.random() * 12;
            v320.spin = Vector3.new(v321, v322, v323);
            v320.floor = Position.Y;
            table.insert(u299, v320);
        end;

        if math.random() < v311.smokeChance then
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = workspace.Terrain;
            Attachment.WorldPosition = Position;
            local v324 = getSmokeTemplate();
            v324.Parent = Attachment;
            v324.Color = ColorSequence.new(Instance2 == workspace.Terrain and Part.Color or Instance2.Color);
            v324.Lifetime = NumberRange.new(1.5, 3.5);
            v324.Acceleration = Vector3.new(0, -2, 0);
            v324.Speed = NumberRange.new(0, 0 + math.random() * 35);
            resizeParticle(v324, (0.4 + math.random() * 0.19999999999999996) * v311.smokeScale);
            shared.__VFXCoreEmitters = shared.__VFXCoreEmitters or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreEmitters[v324] = v324.TimeScale;
            v324:Emit(3);
            local u325 = 10;
            task.spawn(function() -- Line: 868
                -- upvalues: u325 (copy), Attachment (copy)
                local v326 = u325;

                while v326 > 0 do
                    local task_wait_ret = task.wait(0.25);

                    if not (Attachment and Attachment.Parent) then
                        return;
                    end;

                    v326 = v326 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
                end;

                if Attachment and Attachment.Parent then
                    Attachment:Destroy();
                end;
            end);
        end;
    end;

    local GetTime = v289.GetTime;
    u304 = RunService2.Heartbeat:Connect(function(p327) -- Line: 1061
        -- upvalues: GetTime (copy), u302 (ref), u299 (copy), u300 (ref), u290 (copy), cleanup (copy), u303 (ref), propsAt (ref), PropsPath (copy), u295 (copy), u292 (ref), spawnOne (copy), u304 (ref), u305 (copy)
        if GetTime then
            local success, result = pcall(GetTime);

            if success and type(result) == "number" then
                p327 = math.max(result - u302, 0);
                u302 = math.max(result, u302);
            else
                u302 = u302 + p327;
            end;
        else
            u302 = u302 + p327;
        end;

        local workspace_Gravity = workspace.Gravity;

        for i = #u299, 1, -1 do
            local v328 = u299[i];
            local part = v328.part;
            local v329;

            if part and part.Parent then
                if v328.boost > 0 then
                    v328.boost = v328.boost - p327;
                else
                    v328.vel = v328.vel - Vector3.new(0, workspace_Gravity * p327, 0);
                end;

                part.CFrame = CFrame.new(part.Position + v328.vel * p327) * (part.CFrame - part.Position) * CFrame.Angles(v328.spin.X * p327, v328.spin.Y * p327, v328.spin.Z * p327);

                if v328.vel.Y < 0 and part.Position.Y <= v328.floor + part.Size.Y / 2 then
                    part.CFrame = CFrame.new(part.Position.X, v328.floor + part.Size.Y / 2, part.Position.Z) * (part.CFrame - part.Position);
                    table.remove(u299, i);
                    v329 = i;
                else
                    v329 = i;
                end;
            else
                table.remove(u299, i);
                v329 = i;
            end;
        end;

        if u300 and u290 <= u302 then
            u300 = false;
            cleanup(false);
        end;

        if u300 then
            u303 = u303 + p327;
            local v330 = propsAt(PropsPath, u302, u295).rate or u292;
            local v331 = 1 / math.max(v330, 0.05);

            while v331 <= u303 do
                u303 = u303 - v331;
                spawnOne();
            end;
        elseif #u299 == 0 then
            if u304 then
                u304:Disconnect();
                u304 = nil;
            end;

            shared.__VFXCoreRockTrailActive[u305] = nil;
        end;
    end);
end;

function v264.CreateSim(p332) -- Line: 1126
    -- upvalues: u271 (copy), getSmokeTemplate (copy), propsAt (copy), resizeParticle (copy)
    local v333 = p332 or {};
    local Random_new_ret = Random.new(v333.Seed or 1);

    local function rr(p334, p335) -- Line: 1130
        -- upvalues: Random_new_ret (copy)
        return Random_new_ret:NextNumber(p334, p335);
    end;

    local function ri(p336, p337) -- Line: 1131
        -- upvalues: Random_new_ret (copy)
        return Random_new_ret:NextInteger(p336, p337);
    end;

    local v338 = v333.Duration or 1;
    local v339 = v333.Rate or 10;
    local v340 = v339 <= 0 and 1 or v339;

    if v338 / (1 / v340) > 240 then
        local _ = v338 / 240;
    end;

    local v341 = v333.RayDepth or 7;
    local v342 = {
        rate = v340,
        rayDepth = v341,
        scatter = v333.Scatter or 3,
        sizeMin = v333.SizeMin or 0.6,
        sizeMax = v333.SizeMax or 2,
        popChance = v333.PopChance or 0.5,
        smokeChance = v333.SmokeChance or 0.33,
        smokeScale = v333.SmokeScale or 1,
        lingerMin = v333.LingerMin or 5,
        lingerMax = v333.LingerMax or 8
    };
    local PropsPath = v333.PropsPath;
    local Parent = v333.Parent;

    if Parent == nil or Parent == workspace then
        Parent = workspace:FindFirstChild("Effects");

        if not Parent then
            Parent = Instance.new("Folder");
            Parent.Name = "Effects";
            Parent.Parent = workspace;
        end;
    end;

    local v343 = u271(v333.Whitelist, Parent, v333.Ignore);
    local u344 = v333.OriginPath or {};
    local u345 = getSmokeTemplate();
    local v346 = 0;

    local function originAt(p347) -- Line: 1167
        -- upvalues: u344 (copy)
        if #u344 == 0 then
            return nil;
        end;

        if #u344 == 1 then
            return u344[1].pos;
        end;

        local v348 = u344[1];

        for i = 2, #u344 do
            local v349 = u344[i];

            if p347 <= v349.t then
                local v350 = v349.t - v348.t;

                return v348.pos:Lerp(v349.pos, (math.clamp(v350 > 0 and ((p347 - v348.t) / v350 or 0) or 0, 0, 1)));
            end;

            v348 = v349;
            local _ = i;
        end;

        return u344[#u344].pos;
    end;

    local v351 = 0;
    local u352 = {};
    local u353 = {};
    local u354 = {};

    while v346 < v338 do
        local v355 = propsAt(PropsPath, v346, v342);
        local v356 = originAt(v346);

        if v356 then
            local u357 = workspace:Raycast(v356, Vector3.new(0, -v355.rayDepth, 0), v343);

            if u357 then
                local Instance2 = u357.Instance;
                local Position = u357.Position;
                local v358 = Random_new_ret:NextNumber(v355.sizeMin, v355.sizeMax);
                local Vector3_new_ret = Vector3.new(v358, v358, v358);
                local Part = Instance.new("Part");
                Part.Size = Vector3_new_ret;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = true;
                Part.TopSurface = Enum.SurfaceType.Smooth;
                Part.BottomSurface = Enum.SurfaceType.Smooth;
                Part:SetAttribute("CanGoThroughCamera", true);

                if Instance2 == workspace.Terrain then
                    Part.Material = Enum.Material.Sand;
                    Part.Color = Color3.fromRGB(227, 206, 157);

                    if u357.Material and u357.Material ~= Enum.Material.Water then
                        Part.Material = u357.Material;
                        local success, result = pcall(function() -- Line: 1213
                            -- upvalues: u357 (copy)
                            return workspace.Terrain:GetMaterialColor(u357.Material);
                        end);

                        if success and result then
                            Part.Color = result;
                        end;
                    end;
                else
                    Part.Color = Instance2.Color;
                    Part.Material = Instance2.Material;
                end;

                local CFrame_new_ret = CFrame.new(Position.X + Random_new_ret:NextNumber(-v355.scatter, v355.scatter), Position.Y, Position.Z + Random_new_ret:NextNumber(-v355.scatter, v355.scatter));
                local CFrame_Angles = CFrame.Angles;
                local v359 = Random_new_ret:NextInteger(-360, 360);
                local math_rad_ret = math.rad(v359);
                local v360 = Random_new_ret:NextInteger(-360, 360);
                local math_rad_ret2 = math.rad(v360);
                local v361 = Random_new_ret:NextInteger(-360, 360);
                local v362 = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v361)));
                local v363 = v362 - Vector3.new(0, v358 / 2, 0);
                local v364 = {
                    part = Part,
                    ogcfr = v362,
                    sunkCF = v363,
                    size = Part.Size,
                    t0 = v346,
                    popDur = Random_new_ret:NextNumber(0.2, 0.3),
                    sinkStart = v338 + Random_new_ret:NextNumber(v355.lingerMin, v355.lingerMax),
                    sinkDur = Random_new_ret:NextNumber(0.45, 0.8),
                    sinkDepth = Part.Size.Magnitude
                };
                v364.endT = v364.sinkStart + v364.sinkDur;

                if v351 < v364.endT then
                    v351 = v364.endT;
                end;

                Part.CFrame = v363;
                Part.Transparency = 1;
                Part.Parent = Parent;
                table.insert(u354, v364);

                if Random_new_ret:NextNumber(0, 1) < v355.popChance then
                    local v365 = Part:Clone();
                    v365.Size = Part.Size * Random_new_ret:NextNumber(0.3, 0.6);
                    local v366 = Random_new_ret:NextInteger(-2, 2);
                    local v367 = Random_new_ret:NextInteger(6, 10);
                    local v368 = Vector3.new(v366, v367, ri(-2, 2)) * Random_new_ret:NextNumber(3, 4);
                    local v369 = Random_new_ret:NextNumber(-6, 6);
                    local v370 = Random_new_ret:NextNumber(-6, 6);
                    local Vector3_new_ret2 = Vector3.new(v369, v370, rr(-6, 6));
                    local Position2 = v362.Position;
                    local v371 = v362 - v362.Position;
                    local v372 = { CFrame.new(Position2) * v371 };
                    local v373 = 0.15;
                    local v374 = 0;
                    local v375 = false;

                    while not v375 and v374 < 6 do
                        if v373 > 0 then
                            v373 = v373 - 0.016666666666666666;
                        else
                            v368 = v368 - Vector3.new(0, workspace.Gravity * 0.016666666666666666, 0);
                        end;

                        Position2 = Position2 + v368 * 0.016666666666666666;
                        v371 = v371 * CFrame.Angles(Vector3_new_ret2.X * 0.016666666666666666, Vector3_new_ret2.Y * 0.016666666666666666, Vector3_new_ret2.Z * 0.016666666666666666);

                        if v368.Y < 0 and Position2.Y <= Position.Y + v365.Size.Y / 2 then
                            Position2 = Vector3.new(Position2.X, Position.Y + v365.Size.Y / 2, Position2.Z);
                            v375 = true;
                        end;

                        v374 = v374 + 0.016666666666666666;
                        local v376 = CFrame.new(Position2) * v371;
                        table.insert(v372, v376);
                    end;

                    local v377 = {
                        part = v365,
                        snaps = v372,
                        size = v365.Size,
                        t0 = v346,
                        flightDur = v374,
                        sinkStart = v338 + Random_new_ret:NextNumber(v355.lingerMin, v355.lingerMax),
                        sinkDur = Random_new_ret:NextNumber(0.45, 0.8),
                        sinkDepth = v365.Size.Magnitude
                    };
                    v377.endT = v377.sinkStart + v377.sinkDur;

                    if v351 < v377.endT then
                        v351 = v377.endT;
                    end;

                    v365.CFrame = v372[1];
                    v365.Transparency = 1;
                    v365.Parent = Parent;
                    table.insert(u353, v377);
                end;

                if Random_new_ret:NextNumber(0, 1) < v355.smokeChance then
                    local v378 = {
                        t = v346,
                        pos = Position,
                        color = Instance2 == workspace.Terrain and Part.Color or Instance2.Color,
                        scale = Random_new_ret:NextNumber(0.4, 0.6) * v355.smokeScale,
                        speedMax = Random_new_ret:NextNumber(0, 35)
                    };
                    table.insert(u352, v378);
                end;
            end;
        end;

        local v379 = 1 / math.max(v355.rate or v340, 0.05);

        if v379 < v338 / 240 then
            v379 = v338 / 240;
        end;

        v346 = v346 + v379;
    end;

    if v351 <= 0 then
        v351 = v338 + 0.5;
    end;

    if #u354 == 0 and #u353 == 0 then
        warn(string.format("[RockTrail.Sim] baked 0 rocks (path samples=%d, rate=%.1f, rayDepth=%.1f)", #u344, v340, v341));
    end;

    local v380 = {
        Frontier = v351,
        Length = v351
    };
    local u381 = nil;
    local u382 = {};
    local u383 = false;
    local u384 = 0;
    local u385 = false;
    local u386 = nil;

    local function clearPuffs() -- Line: 1324
        -- upvalues: u382 (copy)
        for i, v in pairs(u382) do
            if v.att then
                v.att:Destroy();
            end;

            u382[i] = nil;
        end;
    end;

    local function spawnPuff(p387, p388, p389) -- Line: 1330
        -- upvalues: getSmokeTemplate (ref), resizeParticle (ref), u382 (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = p387.pos;
        local v390 = getSmokeTemplate();
        v390.Parent = Attachment;
        v390.Color = ColorSequence.new(p387.color);

        if p388 and p388 > 1 then
            v390.Lifetime = NumberRange.new(1.5 / p388, 3.5 / p388);
            v390.Speed = NumberRange.new(0, p387.speedMax * p388);
            v390.Acceleration = Vector3.new(0, -2, 0) * p388 * p388;
            v390.Drag = v390.Drag * p388;
            v390.RotSpeed = NumberRange.new(v390.RotSpeed.Min * p388, v390.RotSpeed.Max * p388);
        else
            v390.Lifetime = NumberRange.new(1.5, 3.5);
            v390.Speed = NumberRange.new(0, p387.speedMax);
            v390.Acceleration = Vector3.new(0, -2, 0);
        end;

        resizeParticle(v390, p387.scale);
        shared.__VFXCoreEmitters = shared.__VFXCoreEmitters or setmetatable({}, {
            __mode = "k"
        });
        shared.__VFXCoreEmitters[v390] = 1;

        if p388 then
            shared.__VFXCoreGovOverride = shared.__VFXCoreGovOverride or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreFFDirty = shared.__VFXCoreFFDirty or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreGovOverride[v390] = {
                ts = 1,
                untilT = os.clock() + (p389 or 0.15)
            };

            if p388 > 1 then
                shared.__VFXCoreFFDirty[v390] = p388;
            end;
        end;

        v390:Emit(3);
        u382[p387] = {
            att = Attachment,
            em = v390
        };
        local u391 = 15;
        task.spawn(function() -- Line: 868
            -- upvalues: u391 (copy), Attachment (copy)
            local v392 = u391;

            while v392 > 0 do
                local task_wait_ret = task.wait(0.25);

                if not (Attachment and Attachment.Parent) then
                    return;
                end;

                v392 = v392 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
            end;

            if Attachment and Attachment.Parent then
                Attachment:Destroy();
            end;
        end);
    end;

    local function reconstructSmoke(p393) -- Line: 1363
        -- upvalues: clearPuffs (copy), u352 (copy), spawnPuff (copy)
        clearPuffs();

        for _, v in ipairs(u352) do
            if v.t < p393 then
                local v394 = p393 - v.t;

                if v394 < 4 then
                    local v395 = 0.15;
                    local v396 = v394 / v395;

                    if v396 < 1 then
                        v395 = math.max(v394, 0.03);
                        v396 = 1;
                    end;

                    if v396 > 80 then
                        v396 = 80;
                        v395 = v394 / v396;
                    end;

                    spawnPuff(v, v396, v395);
                end;
            end;
        end;
    end;

    local function backOut(p397) -- Line: 1379
        return 1 + 2.70158 * (p397 - 1) ^ 3 + 1.70158 * (p397 - 1) ^ 2;
    end;

    local function sineIn(p398) -- Line: 1384
        return 1 - math.cos(p398 * 3.141592653589793 / 2);
    end;

    local function applySink(p399, p400, p401) -- Line: 1386
        if p399.endT <= p400 then
            return nil;
        end;

        if p399.sinkStart >= p400 then
            return p401;
        end;

        local v402 = (p400 - p399.sinkStart) / math.max(p399.sinkDur, 0.001);
        local v403 = math.clamp(v402, 0, 1) * 3.141592653589793 / 2;
        local v404 = 1 - math.cos(v403);

        return p401 - Vector3.new(0, p399.sinkDepth * v404, 0);
    end;

    function v380.Advance() -- Line: 1396
    end;

    function v380.Seek(p405, p406) -- Line: 1398
        -- upvalues: u354 (ref), u353 (ref), u381 (ref), u382 (copy), u383 (ref), u385 (ref), u386 (ref), u352 (copy), spawnPuff (copy), u384 (ref), reconstructSmoke (copy)
        for _, v in ipairs(u354) do
            local part = v.part;

            if part and part.Parent then
                if p406 < v.t0 or v.endT <= p406 then
                    part.Transparency = 1;
                else
                    part.Transparency = 0;
                    local v407 = p406 - v.t0;
                    local v408;

                    if v407 <= v.popDur then
                        local sunkCF = v.sunkCF;
                        local ogcfr = v.ogcfr;
                        local v409 = v407 / math.max(v.popDur, 0.001);
                        local math_clamp_ret = math.clamp(v409, 0, 1);
                        v408 = sunkCF:Lerp(ogcfr, 1 + 2.70158 * (math_clamp_ret - 1) ^ 3 + 1.70158 * (math_clamp_ret - 1) ^ 2);
                    else
                        v408 = v.ogcfr;
                    end;

                    local v410;

                    if v.endT <= p406 then
                        v410 = nil;
                    elseif v.sinkStart < p406 then
                        local v411 = (p406 - v.sinkStart) / math.max(v.sinkDur, 0.001);
                        local v412 = math.clamp(v411, 0, 1) * 3.141592653589793 / 2;
                        local v413 = 1 - math.cos(v412);
                        v410 = v408 - Vector3.new(0, v.sinkDepth * v413, 0);
                    else
                        v410 = v408;
                    end;

                    part.CFrame = v410 or v408;
                end;
            end;
        end;

        for _, v in ipairs(u353) do
            local part = v.part;

            if part and part.Parent then
                if p406 < v.t0 or v.endT <= p406 then
                    part.Transparency = 1;
                else
                    part.Transparency = 0;
                    local v414 = p406 - v.t0;
                    local v415;

                    if v414 <= v.flightDur then
                        local v416 = v414 / 0.016666666666666666;
                        local v417 = math.floor(v416) + 1;

                        if #v.snaps <= v417 then
                            v415 = v.snaps[#v.snaps];
                        else
                            v415 = v.snaps[v417]:Lerp(v.snaps[v417 + 1], v416 - math.floor(v416));
                        end;
                    else
                        v415 = v.snaps[#v.snaps];
                    end;

                    local v418;

                    if v.endT <= p406 then
                        v418 = nil;
                    elseif v.sinkStart < p406 then
                        local v419 = (p406 - v.sinkStart) / math.max(v.sinkDur, 0.001);
                        local v420 = math.clamp(v419, 0, 1) * 3.141592653589793 / 2;
                        local v421 = 1 - math.cos(v420);
                        v418 = v415 - Vector3.new(0, v.sinkDepth * v421, 0);
                    else
                        v418 = v415;
                    end;

                    part.CFrame = v418 or v415;
                end;
            end;
        end;

        if u381 ~= nil and p406 < u381 - 0.0001 then
            for i, v in pairs(u382) do
                if p406 < i.t then
                    if v.att then
                        v.att:Destroy();
                    end;

                    u382[i] = nil;
                end;
            end;
        end;

        if (tonumber(shared.__VFXCorePartScale) or 0) > 0 then
            u383 = true;
            u385 = false;
            u386 = nil;

            if u381 ~= nil and (u381 < p406 and p406 - u381 < 0.25) then
                for _, v in ipairs(u352) do
                    if u381 < v.t and (v.t <= p406 and not u382[v]) then
                        spawnPuff(v, nil, nil);
                    end;
                end;
            end;
        else
            if u383 then
                u383 = false;
                u385 = false;
                u386 = p406;
            elseif u381 == nil or math.abs(p406 - u381) > 0.0001 then
                u384 = os.clock();
                u385 = true;
            end;

            if u385 and os.clock() - u384 > 0.25 then
                u385 = false;

                if u386 == nil or math.abs(p406 - u386) > 0.02 then
                    u386 = p406;
                    reconstructSmoke(p406);
                end;
            end;
        end;

        u381 = p406;
    end;

    function v380.Destroy(p422) -- Line: 1492
        -- upvalues: clearPuffs (copy), u345 (copy), u354 (ref), u353 (ref)
        clearPuffs();

        if u345 then
            u345:Destroy();
        end;

        for _, v in ipairs(u354) do
            if v.part then
                v.part:Destroy();
            end;
        end;

        for _, v in ipairs(u353) do
            if v.part then
                v.part:Destroy();
            end;
        end;

        u354 = {};
        u353 = {};
    end;

    return v380;
end;

modules2.RockTrail = v264;
local modules3 = v1.modules;
local RunService3 = game:GetService("RunService");
local v423 = {};
local u424 = 0;
shared.__VFXCoreCameraShakeActive = shared.__VFXCoreCameraShakeActive or {};
local shared___VFXCoreCameraShakeActive = shared.__VFXCoreCameraShakeActive;

function v423.StopAll() -- Line: 1528
    -- upvalues: shared___VFXCoreCameraShakeActive (copy), RunService3 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i, v in pairs(shared___VFXCoreCameraShakeActive) do
        pcall(function() -- Line: 1531
            -- upvalues: RunService3 (ref), i (copy)
            RunService3:UnbindFromRenderStep(i);
        end);

        if workspace_CurrentCamera and (v.getOffset and not v.playing) then
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - v.getOffset();
        end;

        shared___VFXCoreCameraShakeActive[i] = nil;
    end;
end;

function v423.Play(p425) -- Line: 1539
    -- upvalues: u424 (ref), RunService3 (copy), shared___VFXCoreCameraShakeActive (copy)
    local v426 = p425 or {};
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local u427 = v426.Duration or 1;
    local u428 = v426.Intensity or 0.5;
    local u429 = v426.Decay ~= false;

    if type(v426.Targets) == "table" and #v426.Targets > 0 then
        local success, result = pcall(function() -- Line: 1552
            return game:GetService("Players").LocalPlayer;
        end);

        if not (success and result) then
            return;
        end;

        local Character = result.Character;
        local v430 = false;

        for _, v in ipairs(v426.Targets) do
            if v == result or Character and v == Character then
                v430 = true;
                break;
            end;
        end;

        if not v430 then
            return;
        end;
    end;

    if v426.Origin and v426.MaxDistance then
        local success, success = pcall(function() -- Line: 1570
            return game:GetService("Players").LocalPlayer;
        end);

        if success then
            if success then
                success = success.Character;
            end;
        end;

        if success then
            success = success.PrimaryPart or success:FindFirstChild("HumanoidRootPart");
        end;

        local Magnitude = ((success and success.Position or workspace_CurrentCamera.CFrame.Position) - v426.Origin).Magnitude;

        if v426.MaxDistance <= Magnitude then
            return;
        end;

        u428 = u428 * math.clamp(1 - Magnitude / v426.MaxDistance, 0, 1);

        if u428 <= 0.0001 then
            return;
        end;
    end;

    u424 = u424 + 1;
    local u431 = "VFXCoreShake_" .. tostring(u424) .. "_" .. tostring(math.random(1, 1000000000));
    local os_clock_ret = os.clock();
    local v432 = Enum.RenderPriority.Camera.Value + 1;
    local u433 = RunService3:IsRunning();
    local u434 = Vector3.new(0, 0, 0);
    local u435 = Vector3.new(0, 0, 0);
    local u436 = 0;
    shared___VFXCoreCameraShakeActive[u431] = {
        playing = u433,

        getOffset = function() -- Line: 1597, Name: getOffset
            -- upvalues: u434 (ref)
            return u434;
        end
    };
    RunService3:BindToRenderStep(u431, v432, function() -- Line: 1598
        -- upvalues: os_clock_ret (copy), u427 (copy), RunService3 (ref), u431 (copy), shared___VFXCoreCameraShakeActive (ref), u433 (copy), workspace_CurrentCamera (copy), u434 (ref), u428 (ref), u429 (copy), u436 (ref), u435 (ref)
        local v437 = os.clock() - os_clock_ret;

        if u427 <= v437 then
            RunService3:UnbindFromRenderStep(u431);
            shared___VFXCoreCameraShakeActive[u431] = nil;

            if not u433 then
                workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - u434;
            end;

            return;
        end;

        local v438 = u428;

        if u429 then
            v438 = v438 * math.max(0, 1 - v437 / u427);
        end;

        if u436 <= v437 then
            local v439 = (math.random() - 0.5) * 2 * v438;
            local v440 = (math.random() - 0.5) * 2 * v438;
            local v441 = (math.random() - 0.5) * 2 * v438;
            u435 = Vector3.new(v439, v440, v441);
            u436 = v437 + 0.022222222222222223;
        end;

        local v442 = u434:Lerp(u435, 0.35);

        if u433 then
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame + v442 - u434;
        else
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - u434 + v442;
        end;

        u434 = v442;
    end);
end;

function v423.CreateSim(p443) -- Line: 1639
    -- upvalues: u424 (ref), shared___VFXCoreCameraShakeActive (copy)
    local v444 = p443 or {};
    local u445 = v444.Duration or 1;
    local v446 = v444.Intensity or 0.5;
    local u447 = v444.Decay ~= false;
    local u448 = (v444.Seed or 1) % 997;
    local v449;

    if type(v444.Targets) == "table" and #v444.Targets > 0 then
        v449 = false;
        local success, result = pcall(function() -- Line: 1651
            return game:GetService("Players").LocalPlayer;
        end);
        local v450 = success and result and result.Character;

        for _, v in ipairs(v444.Targets) do
            if result and v == result or v450 and v == v450 then
                v449 = true;
                break;
            end;
        end;
    else
        v449 = true;
    end;

    local u451 = not v449 and 0 or v446;

    if v444.Origin and v444.MaxDistance then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v452 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0);
        local success, result = pcall(function() -- Line: 1665
            return game:GetService("Players").LocalPlayer;
        end);
        local v453 = success and result and result.Character;

        if v453 then
            v453 = v453.PrimaryPart or v453:FindFirstChild("HumanoidRootPart");
        end;

        if v453 then
            v452 = v453.Position;
        end;

        u451 = u451 * math.clamp(1 - (v452 - v444.Origin).Magnitude / v444.MaxDistance, 0, 1);
    end;

    local function offsetAt(p454) -- Line: 1673
        -- upvalues: u445 (copy), u447 (copy), u451 (ref), u448 (copy)
        if p454 < 0 or u445 < p454 then
            return Vector3.new(0, 0, 0);
        end;

        local v455 = u451 * (u447 and (math.max(0, 1 - p454 / u445) or 1) or 1);
        local v456 = (math.sin(p454 * 73.1 + u448) + math.sin(p454 * 127.3 + u448 * 2.1) * 0.5) * 0.66 * v455;
        local v457 = (math.sin(p454 * 89.7 + u448 * 3.7) + math.sin(p454 * 151.1 + u448 * 1.3) * 0.5) * 0.66 * v455;
        local v458 = math.sin(p454 * 61.3 + u448 * 4.9) * 0.4 * v455;

        return Vector3.new(v456, v457, v458);
    end;

    local v459 = {
        Frontier = u445,
        Length = u445
    };
    local u460 = Vector3.new(0, 0, 0);
    u424 = u424 + 1;
    local u461 = "VFXCoreShakeSim_" .. tostring(u424) .. "_" .. tostring(math.random(1, 1000000000));
    shared___VFXCoreCameraShakeActive[u461] = {
        playing = true,
        sim = true,

        getOffset = function() -- Line: 1694, Name: getOffset
            -- upvalues: u460 (ref)
            return u460;
        end
    };

    function v459.Advance() -- Line: 1696
    end;

    function v459.Seek(p462, p463) -- Line: 1698
        -- upvalues: offsetAt (copy), u460 (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not workspace_CurrentCamera then
            return;
        end;

        local v464 = offsetAt(p463);
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - u460 + v464;
        u460 = v464;
    end;

    function v459.Destroy(p465) -- Line: 1706
        -- upvalues: u460 (ref), shared___VFXCoreCameraShakeActive (ref), u461 (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera and u460.Magnitude > 0 then
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - u460;
        end;

        u460 = Vector3.new(0, 0, 0);
        shared___VFXCoreCameraShakeActive[u461] = nil;
    end;

    return v459;
end;

modules3.CameraShake = v423;
local modules4 = v1.modules;
local TweenService3 = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local Random_new_ret = Random.new();
local u466 = {
    DebrisLifetimeMin = 2.5,
    DebrisLifetimeMax = 3.5,
    DispersalTweenSeconds = 2,
    PostDispersalWait = 2,
    SweepMaxAgeSeconds = 60,
    SweepIntervalSeconds = 300,
    PartCacheLimit = 100,
    SmokeAttachmentLifetime = 9
};
local u467 = {};

function shared.resizeparticle(p468, p469, p470) -- Line: 1767
    local v471 = p470 or "Size";

    if v471 == "Speed" then
        p468.Speed = NumberRange.new(p468.Speed.Min * p469, p468.Speed.Max * p469);

        return;
    end;

    for _, v in pairs({ p468 }) do
        local v472 = {};

        for _, v3 in pairs(v[v471].Keypoints) do
            table.insert(v472, NumberSequenceKeypoint.new(v3.Time, v3.Value * p469, v3.Envelope));
        end;

        v[v471] = NumberSequence.new(v472);
    end;
end;

local function u478(p473, p474, p475, p476) -- Line: 1775
    -- upvalues: Random_new_ret (copy)
    local v477 = p476 or Random_new_ret;

    if not p474 and p473 then
        p474 = p473;
        p473 = 1;
    end;

    if not (p474 or p473) then
        p473 = 0;
        p474 = 1;
    end;

    if p475 then
        return v477:NextInteger(p473, p474);
    end;

    return v477:NextNumber(p473, p474);
end;

local function sfx(p479) -- Line: 1802
    local shared_sfx = shared.sfx;

    return type(shared_sfx) ~= "function" and {
        Play = function() -- Line: 1805, Name: Play
        end
    } or shared_sfx(p479);
end;

local function sandDebris(p480) -- Line: 1808
    -- upvalues: TweenService3 (copy), Random_new_ret (copy), u478 (copy)
    local v481 = 0.7;
    local v482 = 1;
    local v483;

    if v482 or not v481 then
        v483 = v481;
        v481 = v482;
    else
        v483 = 1;
    end;

    if not (v481 or v483) then
        v483 = 0;
        v481 = 1;
    end;

    TweenService3:Create(p480, TweenInfo.new(Random_new_ret:NextNumber(v483, v481), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = Vector3.new()
    }):Play();
    p480.Anchored = false;
    p480.CanCollide = false;
    p480.CanTouch = false;
    local v484 = p480:FindFirstChildOfClass("BodyVelocity");

    if v484 then
        game:GetService("Debris"):AddItem(v484, 0);
    end;

    local BodyVelocity = Instance.new("BodyVelocity");
    BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
    local v485 = -10;
    local v486 = 10;
    local v487;

    if v486 or not v485 then
        v487 = v485;
        v485 = v486;
    else
        v487 = 1;
    end;

    if not (v485 or v487) then
        v487 = 0;
        v485 = 1;
    end;

    local v488 = Random_new_ret:NextNumber(v487, v485);
    local v489 = 10;
    local v490 = 17.5;
    local v491;

    if v490 or not v489 then
        v491 = v489;
        v489 = v490;
    else
        v491 = 1;
    end;

    if not (v489 or v491) then
        v491 = 0;
        v489 = 1;
    end;

    local v492 = Random_new_ret:NextNumber(v491, v489) * 2;
    BodyVelocity.Velocity = Vector3.new(v488, v492, u478(-10, 10)) * 1.5;
    BodyVelocity.Parent = p480;
    game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
end;

local function u496(p493) -- Line: 1825
    if not p493 then
        return;
    end;

    if p493.ClassName ~= "Model" then
        local v494 = p493.Touched:Connect(function() -- Line: 1828
        end);
        local TouchingParts = p493:GetTouchingParts();
        v494:Disconnect();
        local v495 = {};

        for _, v in pairs(TouchingParts) do
            if v.Name ~= "InvisibleBorder" and v.Name ~= "InfBall" then
                table.insert(v495, v);
            end;
        end;

        return v495;
    end;
end;

local os_clock_ret = os.clock();

local function u500() -- Line: 1843
    -- upvalues: os_clock_ret (ref), u466 (copy), u467 (copy)
    if os.clock() - os_clock_ret > u466.SweepIntervalSeconds then
        os_clock_ret = os.clock();
        local Thrown = workspace:FindFirstChild("Thrown");

        if Thrown then
            local SweepMaxAgeSeconds = u466.SweepMaxAgeSeconds;

            for _, child in ipairs(Thrown:GetChildren()) do
                if child:IsA("Part") and (child:GetAttribute("Spawn") and not (table.find(u467, child) or (child:GetAttribute("DeletionImmunity") or SweepMaxAgeSeconds >= os.clock() - child:GetAttribute("Spawn")))) then
                    child:Destroy();
                end;
            end;
        end;

        return;
    end;

    if #u467 > u466.PartCacheLimit then
        for i = #u467, u466.PartCacheLimit + 1, -1 do
            local v497 = u467[i];
            u467[i] = nil;
            local v498;

            if v497 then
                v497:Destroy();
                v498 = i;
            else
                v498 = i;
            end;
        end;
    end;

    local v499 = rawget(u467, 1);

    if v499 and not v499.Parent then
        table.remove(u467, 1);

        return;
    end;

    if v499 and v499.Parent then
        table.remove(u467, 1);

        if v499.Name == "starterdeb" then
            v499.Name = "aa";
        end;

        v499.CollisionGroup = "Default";
        v499:SetAttribute("Spawn", os.clock());

        return v499;
    end;
end;

local function _(p501) -- Line: 1890
    p501:Destroy();
end;

local function u505(p502) -- Line: 1895
    local orig = p502.orig;
    local dir = p502.dir;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterDescendantsInstances = p502.Whitelist or (p502.Ignore or { workspace:FindFirstChild("World") });

    if p502.Whitelist then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    end;

    if p502.Blockcast then
        local v503 = workspace:Blockcast(orig, p502.Blockcast, dir, RaycastParams_new_ret);

        if v503 then
            return v503.Instance, v503.Position, v503.Material, v503.Normal;
        end;

        return;
    end;

    local v504 = workspace:Raycast(orig, dir, RaycastParams_new_ret);

    if v504 then
        return v504.Instance, v504.Position, v504.Material, v504.Normal;
    end;
end;

shared.ray = u505;

local function _(p506) -- Line: 1926
    p506.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    p506.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    p506.Velocity = Vector3.new(0, 0, 0);
end;

local function u512(p507, p508, p509) -- Line: 1932
    local v510 = p507:Dot(p508);
    local v511 = p507:Cross(p508);

    if v510 < -0.99999 then
        return CFrame.fromAxisAngle(p509, 3.141592653589793);
    end;

    return CFrame.new(0, 0, 0, v511.x, v511.y, v511.z, 1 + v510);
end;

local function u605(p513) -- Line: 1939
    -- upvalues: u478 (copy), u512 (copy), Random_new_ret (copy), u500 (copy), u496 (copy), TweenService3 (copy), sandDebris (copy), sfx (copy), Debris (copy), u466 (copy)
    if not p513.add then
        p513.add = {};
    end;

    local v514 = p513.sizemult or 1;
    local add = p513.add;
    local Random_new_ret2 = Random.new(p513.Seed or os.clock());
    local u515 = u478;

    local function v518(p516, p517) -- Line: 1946
        -- upvalues: u515 (copy), Random_new_ret2 (copy)
        return u515(p516, p517, nil, Random_new_ret2);
    end;

    if p513.amount then
        p513.amount = math.floor(p513.amount);
    end;

    local _ = add.less;
    local v519 = {};
    local u520, u521;

    if p513.new then
        u520 = p513.new[1];
        u521 = p513.new[2];
    else
        u520 = 5;
        u521 = 7;
    end;

    local CFrame_new_ret = CFrame.new(p513.cframe.p);
    local v522 = (u520 + u521) / 2;
    local v523 = p513.amount or 16;
    local v524 = CFrame_new_ret * u512(CFrame_new_ret.UpVector, p513.normal, Vector3.new(0, 1, 0));
    local CFrame_Angles = CFrame.Angles;
    local v525 = -360;
    local v526 = 360;

    if not v526 and v525 then
        v526 = v525;
        v525 = 1;
    end;

    if not (v526 or v525) then
        v525 = 0;
        v526 = 1;
    end;

    local v527 = (Random_new_ret2 or Random_new_ret):NextNumber(v525, v526);
    local v528 = v524 * CFrame_Angles(0, math.rad(v527), 0);
    local CFrame_Angles2 = CFrame.Angles;
    local v529 = -16;
    local v530 = 16;

    if not v530 and v529 then
        v530 = v529;
        v529 = 1;
    end;

    if not (v530 or v529) then
        v529 = 0;
        v530 = 1;
    end;

    local v531 = (Random_new_ret2 or Random_new_ret):NextNumber(v529, v530);
    local v532 = v528 * CFrame_Angles2(0, math.rad(v531), 0);
    local v533 = true;

    if u520 ~= 5 and u521 ~= 7 then
        p513.Double = 2;
    end;

    for i = 1, v523 do
        local v534 = i;

        for i2 = 1, p513.Double or 1 do
            local u535;

            if i2 > 1 then
                v522 = v522 + 1;
                u535 = v532;
            else
                u535 = v528;
            end;

            local math_sin_ret = math.sin((360 / v523 + 360 / v523 * v534) / 57.29577951308232);
            local math_cos_ret = math.cos((360 / v523 + 360 / v523 * v534) / 57.29577951308232);
            local v536 = u535 * CFrame.new(v522 * math_sin_ret, 0, v522 * math_cos_ret);
            local v537 = p513.Double and 0.35 or 0.2;
            local v538 = -v537;

            if not v537 and v538 then
                v537 = v538;
                v538 = 1;
            end;

            if not (v537 or v538) then
                v538 = 0;
                v537 = 1;
            end;

            local v539 = v536 + v536.lookVector * (Random_new_ret2 or Random_new_ret):NextNumber(v538, v537);
            local u540 = u500() or Instance.new("Part");
            u540.Anchored = true;
            u540.CanCollide = false;
            u540.CanTouch = true;
            u540.Material = p513.ground.Material;
            u540.Color = p513.ground.Color;
            u540.CFrame = v539 * CFrame.fromEulerAnglesXYZ(0, (360 / v523 + 360 / v523 * v534) / 57.29577951308232, 0);
            local CFrame2 = u540.CFrame;
            local CFrame_Angles3 = CFrame.Angles;
            local v541 = 6;
            local v542 = 42;

            if not v542 and v541 then
                v542 = v541;
                v541 = 1;
            end;

            if not (v542 or v541) then
                v541 = 0;
                v542 = 1;
            end;

            local v543 = -(Random_new_ret2 or Random_new_ret):NextNumber(v541, v542);
            u540.CFrame = CFrame2 * CFrame_Angles3(math.rad(v543), 0, 0);
            local v544 = 2;
            local v545 = 5;

            if not v545 and v544 then
                v545 = v544;
                v544 = 1;
            end;

            if not (v545 or v544) then
                v545 = 1;
                v544 = 0;
            end;

            local v546 = (Random_new_ret2 or Random_new_ret):NextNumber(v544, v545) * (i2 > 1 and 1.8 or (p513.Double and 1.35 or 1));
            local v547 = 1.9;
            local v548 = 2.4;

            if not v548 and v547 then
                v548 = v547;
                v547 = 1;
            end;

            if not (v548 or v547) then
                v548 = 1;
                v547 = 0;
            end;

            local v549 = (Random_new_ret2 or Random_new_ret):NextNumber(v547, v548);
            u540.Size = Vector3.new(v546, v549, v518(2, 6)) * v514;
            u540.CFrame = u540.CFrame * CFrame.new(0, -(u540.Size.Y / 3 + u540.Size.Z / 3) / 3, 0);
            u540.Transparency = 1;
            u540.Parent = workspace.Thrown;
            local CFrame3 = u540.CFrame;
            local v550 = u496(u540);
            local _ = i2;
            local v551 = {};
            local v552 = nil;
            local v553 = nil;

            for _, v in pairs(v550) do
                if v.Name ~= "invis" and v.Parent ~= workspace.Thrown then
                    if v.Material ~= p513.ground.Material then
                        v553 = v;
                    end;

                    table.insert(v551, v);
                end;

                if v == p513.ground then
                    v552 = p513.ground;
                end;

                local _ = v.Name == "Stadium";
            end;

            local CFrame4 = u540.CFrame;
            local CFrame_new_ret2 = CFrame.new(0, -3, -1.5);
            local CFrame_Angles4 = CFrame.Angles;
            local v554 = -11;
            local v555 = 11;

            if not v555 and v554 then
                v555 = v554;
                v554 = 1;
            end;

            if not (v555 or v554) then
                v554 = 0;
                v555 = 1;
            end;

            local v556 = (Random_new_ret2 or Random_new_ret):NextNumber(v554, v555);
            local math_rad_ret = math.rad(v556);
            local v557 = -11;
            local v558 = 11;

            if not v558 and v557 then
                v558 = v557;
                v557 = 1;
            end;

            if not (v558 or v557) then
                v557 = 0;
                v558 = 1;
            end;

            local v559 = (Random_new_ret2 or Random_new_ret):NextNumber(v557, v558);
            local math_rad_ret2 = math.rad(v559);
            local v560 = -11;
            local v561 = 11;

            if not v561 and v560 then
                v561 = v560;
                v560 = 1;
            end;

            if not (v561 or v560) then
                v561 = 1;
                v560 = 0;
            end;

            local v562 = (Random_new_ret2 or Random_new_ret):NextNumber(v560, v561);
            u540.CFrame = CFrame4 * (CFrame_new_ret2 * CFrame_Angles4(math_rad_ret, math_rad_ret2, (math.rad(v562))));
            u540.Transparency = 0;
            table.insert(v519, u540);
            local v563 = #v551 == 0 and true or (p513.ground:GetAttribute("Breakable") or not p513.ground.Anchored);
            local v564 = p513.angle and getangle(p513.anglecfr, CFrame3.Position) <= p513.angle;

            if v563 or v564 then
                if not haswater then
                    u540.Transparency = 1;
                end;
            else
                if p513.ground.Material == Enum.Material.Grass and v552 then
                    local Preload = workspace:FindFirstChild("Preload");
                    local v565 = Preload and Preload:FindFirstChild("Dirt");
                    v553 = v565 or v553;
                end;

                if v553 then
                    u540.Color = v553.Color;
                    u540.Material = v553.Material;
                end;
            end;

            if p513.glowStart then
                local Material = u540.Material;
                local Color = u540.Color;

                if p513.ash == true then
                    Material = Enum.Material.Slate;
                    Color = Color3.new(0, 0, 0);
                end;

                u540.Material = Enum.Material.Neon;
                u540.Color = p513.glowColor or Color3.new(1, 0, 0);
                local v566 = p513.glowTweenMin or 1.2;
                local v567 = p513.glowTweenMax or 1.5;

                if v567 < v566 then
                    v567 = v566;
                end;

                if not v567 and v566 then
                    v567 = v566;
                    v566 = 1;
                end;

                if not (v567 or v566) then
                    v566 = 0;
                    v567 = 1;
                end;

                local v568 = (Random_new_ret2 or Random_new_ret):NextNumber(v566, v567);
                TweenService3:Create(u540, TweenInfo.new(v568), {
                    Color = Color
                }):Play();
                task.delay(v568 * 0.4, function() -- Line: 2083
                    -- upvalues: u540 (copy), Material (ref)
                    if u540 and u540.Parent then
                        u540.Material = Material;
                    end;
                end);
            end;

            u540.Transparency = p513.ground.Transparency;

            if u540.Transparency >= 1 then
                u540.CanCollide = false;
                u540.CanTouch = false;
                u540.CanQuery = false;
            else
                u540.CanCollide = true;
            end;

            if u540.Velocity.magnitude > 0 then
                u540.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                u540.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                u540.Velocity = Vector3.new(0, 0, 0);
            end;

            if issand or haswater then
                u540.CFrame = CFrame3;
                sandDebris(u540);
            end;

            if v533 then
                v533 = false;
                local v569 = { "rbxassetid://3848076724", "rbxassetid://3848078820" };
                local v570 = { "rbxassetid://4307208601", "rbxassetid://4307207425", "rbxassetid://4307207693", "rbxassetid://4307205188", "rbxassetid://3778609188", "rbxassetid://3778608737", "rbxassetid://3744401196", "rbxassetid://4307204962" };
                local v571 = { "rbxassetid://4307204696", "rbxassetid://4307204452" };

                if issand then
                    local u572 = 1;

                    if not shared.recentdebris then
                        shared.recentdebris = {};
                    end;

                    local function adaptiveWait(p573) -- Line: 2136
                        return p573 >= 0.8 and 0.015 or 0.015 + (0.8 - p573) * 0.02;
                    end;

                    local u574 = (u520 + u521) / 12;
                    task.delay(u574 >= 0.8 and 0.015 or 0.015 + (0.8 - u574) * 0.02, function() -- Line: 2148
                        -- upvalues: u574 (copy), u535 (ref), sfx (ref), u572 (ref), u520 (ref), u521 (ref), Random_new_ret2 (copy), Random_new_ret (ref), Debris (ref)
                        local v575 = true;

                        for i3, v in pairs(shared.recentdebris) do
                            local v576 = v[1];
                            local _ = v[2];

                            if os.clock() - v[2] > 0.5 then
                                shared.recentdebris[i3] = nil;
                            elseif (v576.Position - v576.Position).magnitude <= 5 then
                                v575 = false;
                                break;
                            end;
                        end;

                        if v575 then
                            local v577 = u574 >= 0.8;

                            if v577 then
                                local shared_recentdebris = shared.recentdebris;
                                local v578 = { u535, os.clock() };
                                table.insert(shared_recentdebris, v578);
                                sfx({
                                    SoundId = ({ "rbxassetid://18922680029", "rbxassetid://18922679331", "rbxassetid://18922678743", "rbxassetid://18922678349" })[math.random(1, 4)],
                                    Volume = 1.35 / u572,
                                    CFrame = u535
                                }):Play();
                            end;

                            if haswater then
                                local v579 = (u520 + u521) / 12;
                                local v580 = v577 and { "rbxassetid://18922743710", "rbxassetid://18922743936", "rbxassetid://18922744361" } or { "rbxassetid://97900036122485", "rbxassetid://73075062841158", "rbxassetid://122164610127113", "rbxassetid://78182682399983", "rbxassetid://89999290123856", "rbxassetid://70534139031144" };
                                local v581 = 0;

                                if not v577 then
                                    v581 = v581 + 1;
                                end;

                                local v582 = {
                                    SoundId = v580[math.random(#v580)],
                                    Volume = 1.75 / u572 + math.max(v579 - 1, 0) + v581
                                };
                                local v583 = 0.9;
                                local v584 = 1.1;

                                if not v584 and v583 then
                                    v584 = v583;
                                    v583 = 1;
                                end;

                                if not (v584 or v583) then
                                    v583 = 0;
                                    v584 = 1;
                                end;

                                v582.PlaybackSpeed = (Random_new_ret2 or Random_new_ret):NextNumber(v583, v584);
                                v582.CFrame = u535;
                                sfx(v582):Play();
                                local v585 = game.ReplicatedStorage.Resources.Splash:Clone();
                                Debris:AddItem(v585, 5);
                                v585:ScaleTo(v579 + 0.3);
                                v585.PrimaryPart.CFrame = u535;
                                v585.Parent = workspace.Thrown;

                                for _, descendant in pairs(v585:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                                    end;
                                end;
                            end;
                        end;
                    end);
                elseif add.sounds and not p513.nosound then
                    local v586 = 1;
                    local v587 = {};
                    local v588 = #v571;
                    local v589 = nil;
                    local v590;

                    if v589 or not v588 then
                        v590 = v588;
                        v588 = v589;
                    else
                        v590 = 1;
                    end;

                    if not (v588 or v590) then
                        v588 = 1;
                        v590 = 0;
                    end;

                    v587.SoundId = v571[Random_new_ret:NextInteger(v590, v588)];
                    v587.Volume = 3.85 / v586;
                    v587.Parent = u540;
                    sfx(v587):Play();
                    local v591 = {};
                    local v592 = #v570;
                    local v593 = nil;
                    local v594;

                    if v593 or not v592 then
                        v594 = v592;
                        v592 = v593;
                    else
                        v594 = 1;
                    end;

                    if not (v592 or v594) then
                        v592 = 1;
                        v594 = 0;
                    end;

                    v591.SoundId = v570[Random_new_ret:NextInteger(v594, v592)];
                    v591.Volume = 4.3 / v586;
                    v591.Parent = u540;
                    sfx(v591):Play();
                    local v595 = {};
                    local v596 = #v569;
                    local v597 = nil;
                    local v598;

                    if v597 or not v596 then
                        v598 = v596;
                        v596 = v597;
                    else
                        v598 = 1;
                    end;

                    if not (v596 or v598) then
                        v596 = 1;
                        v598 = 0;
                    end;

                    v595.SoundId = v569[Random_new_ret:NextInteger(v598, v596)];
                    v595.Volume = 4.12 / v586;
                    v595.Parent = u540;
                    sfx(v595):Play();
                end;
            end;

            u540:SetAttribute("OGCframe", CFrame3);

            if not issand then
                local v599 = p513.RiseSpeed or 1;
                local v600 = 0.2;
                local v601 = 0.3;

                if not v601 and v600 then
                    v601 = v600;
                    v600 = 1;
                end;

                if not (v601 or v600) then
                    v600 = 0;
                    v601 = 1;
                end;

                TweenService3:Create(u540, TweenInfo.new((Random_new_ret2 or Random_new_ret):NextNumber(v600, v601) / (v599 <= 0 and 1 or v599), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = CFrame3
                }):Play();
            end;

            if issand or haswater then
                task.delay(1, function() -- Line: 2257
                    -- upvalues: u540 (copy)
                    u540:SetAttribute("OGCframe", nil);
                    u540.Anchored = true;
                    local v602 = u540;
                    v602.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    v602.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    v602.Velocity = Vector3.new(0, 0, 0);
                    u540.CFrame = CFrame.new(100000000, 100000000, 100000000);
                    u540:Destroy();
                end);
            else
                local v603 = p513.DebrisLifetime or add.keep;

                if not v603 then
                    local DebrisLifetimeMax = u466.DebrisLifetimeMax;
                    local DebrisLifetimeMin = u466.DebrisLifetimeMin;

                    if not DebrisLifetimeMax and DebrisLifetimeMin then
                        DebrisLifetimeMax = DebrisLifetimeMin;
                        DebrisLifetimeMin = 1;
                    end;

                    if not (DebrisLifetimeMax or DebrisLifetimeMin) then
                        DebrisLifetimeMax = 1;
                        DebrisLifetimeMin = 0;
                    end;

                    v603 = (Random_new_ret2 or Random_new_ret):NextNumber(DebrisLifetimeMin, DebrisLifetimeMax);
                end;

                local TweenInfo_new_ret = TweenInfo.new(u466.DispersalTweenSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

                if p513.dispersefast then
                    v603 = p513.dispersefast;
                end;

                if p513.customtween then
                    TweenInfo_new_ret = p513.customtween;
                end;

                task.delay(v603, function() -- Line: 2280
                    -- upvalues: add (copy), TweenService3 (ref), u540 (copy), u466 (ref), CFrame3 (copy), TweenInfo_new_ret (ref)
                    if add.keep then
                        TweenService3:Create(u540, TweenInfo.new(u466.DispersalTweenSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = CFrame3,
                            Size = u540.Size
                        }):Play();
                        task.wait(u466.DispersalTweenSeconds);
                    end;

                    TweenService3:Create(u540, TweenInfo_new_ret, {
                        CFrame = u540.CFrame * CFrame.new(0, -7, 0),
                        Size = u540.Size / 1.5
                    }):Play();
                    task.wait(u466.PostDispersalWait);
                    u540:SetAttribute("OGCframe", nil);
                    u540.Anchored = true;
                    local v604 = u540;
                    v604.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    v604.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    v604.Velocity = Vector3.new(0, 0, 0);
                    u540.CFrame = CFrame.new(100000000, 100000000, 100000000);
                    u540:Destroy();
                end);
            end;
        end;
    end;

    return v519;
end;

local function GroundCrater(p606) -- Line: 2310
    -- upvalues: u478 (copy), u505 (copy), u512 (copy), Debris (copy), u466 (copy), u605 (copy)
    if typeof(p606.start) == "Instance" then
        if p606.start:IsA("Attachment") then
            p606.start = p606.start.WorldPosition;
        else
            p606.start = p606.start.Position;
        end;
    end;

    local Random_new_ret2 = Random.new(p606.Seed);
    local u607 = u478;

    local function _(p608, p609) -- Line: 2321
        -- upvalues: u607 (copy), Random_new_ret2 (copy)
        return u607(p608, p609, nil, Random_new_ret2);
    end;

    local v610, v611, _, v612 = u505({
        orig = p606.start,
        dir = p606["end"],
        Whitelist = p606.Whitelist,
        Ignore = p606.Ignore
    });

    if p606.Sound then
        p606.Sound.CFrame = CFrame.new(v611);
        shared.sfx(p606.Sound):Play();
    end;

    if not v610 then
        return;
    end;

    local v613 = u512(CFrame.new(v611).UpVector, v612, Vector3.new(0, 1, 0));
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = v610;

    if not v610.Anchored or p606.smoked then
        Attachment.Parent = workspace.Terrain;
    end;

    Attachment.WorldCFrame = CFrame.new(v611) * v613;
    Debris:AddItem(Attachment, u466.SmokeAttachmentLifetime);
    local v614 = v610.Material == Enum.Material.Sand or v610.Material == Enum.Material.Snow;

    if not p606.NoCrater2 then
        u605({
            ground = v610,
            cframe = CFrame.new(v611),
            amount = (p606.amount or (v614 and 7 or 10)) / 1.25,
            normal = v612,
            sand = v614 and true or nil,
            add = {
                sounds = true
            },
            sizemult = p606.sizemult,
            new = { 5 * (p606.size or 1), 5.5 * (p606.size or 1) },
            nosound = p606.nosound,
            angle = p606.angle,
            dontcollide = p606.dontcollide,
            anglecfr = p606.anglecfr,
            nodebris = p606.nodebris,
            notiles = p606.notiles,
            Seed = p606.Seed,
            DebrisLifetime = p606.debrisLifetime or p606.DebrisLifetime,
            RiseSpeed = p606.RiseSpeed,
            glowStart = p606.glowStart,
            glowColor = p606.glowColor,
            glowTweenMin = p606.glowTweenMin,
            glowTweenMax = p606.glowTweenMax,
            ash = p606.ash,
            dispersefast = p606.dispersefast
        });
    end;
end;

modules4.Crater = {
    Config = u466,
    GroundCrater = GroundCrater,

    Play = function(p615) -- Line: 2413, Name: Play
        -- upvalues: GroundCrater (copy)
        local v616 = p615 or {};
        local v617 = v616.refPos or Vector3.new(0, 0, 0);
        local v618 = v616.rayDistance or 14;
        local v619 = type(shared.sfx) == "function";
        local v620 = {
            Whitelist = v616.Whitelist,
            Ignore = v616.Ignore,
            Parent = v616.Parent,
            start = v617 + Vector3.new(0, 5, 0),
            ["end"] = Vector3.new(0, -v618, 0),
            Seed = v616.Seed or math.random(1, 2000000000),
            amount = v616.amount or 8,
            sizemult = v616.sizemult or 2.75,
            size = v616.size or 1,
            RiseSpeed = v616.riseSpeed or (v616.RiseSpeed or 1)
        };
        local v621;

        if v616.nosound == nil then
            v621 = not v619;
        else
            v621 = v616.nosound or not v619;
        end;

        v620.nosound = v621;
        v620.NoCrater2 = v616.NoCrater2;
        v620.DebrisLifetime = v616.debrisLifetime or v616.DebrisLifetime;
        v620.glowStart = v616.glowStart;
        v620.glowColor = v616.glowColor;
        v620.glowTweenMin = v616.glowTweenMin;
        v620.glowTweenMax = v616.glowTweenMax;
        v620.ash = v616.ash;
        GroundCrater(v620);
    end,

    CreateSim = function(p622) -- Line: 2447, Name: CreateSim
        -- upvalues: u505 (copy), u466 (copy), u512 (copy)
        local v623 = p622 or {};
        local Random_new_ret2 = Random.new(v623.Seed or 1);

        local function v626(p624, p625) -- Line: 2450
            -- upvalues: Random_new_ret2 (copy)
            return Random_new_ret2:NextNumber(p624, p625);
        end;

        local v627 = {
            Frontier = 0.05,
            Length = 0.05,

            Advance = function() -- Line: 2453, Name: Advance
            end,

            Seek = function() -- Line: 2454, Name: Seek
            end,

            Destroy = function() -- Line: 2455, Name: Destroy
            end
        };
        local v628, v629, _, v630 = u505({
            orig = (v623.refPos or Vector3.new(0, 0, 0)) + Vector3.new(0, 5, 0),
            dir = Vector3.new(0, -(v623.rayDistance or 14), 0),
            Whitelist = v623.Whitelist,
            Ignore = v623.Ignore
        });

        if not (v628 and (v629 and v630)) then
            return v627;
        end;

        local v631 = v623.size or 1;
        local v632 = 5 * v631;
        local v633 = 5.5 * v631;
        local v634 = (v632 + v633) / 2;
        local math_floor_ret = math.floor((v623.amount or 8) / 1.25);
        local v635 = math_floor_ret < 1 and 1 or math_floor_ret;
        local v636 = v623.sizemult or 2.75;
        local v637 = v623.riseSpeed or 1;
        local v638 = v637 <= 0 and 1 or v637;
        local u639 = u466.DispersalTweenSeconds or 2;
        local v640 = (v632 == 5 or v633 == 7) and 1 or 2;
        local v641 = u512(CFrame.new(v629).UpVector, v630, Vector3.new(0, 1, 0));
        local v642 = CFrame.new(v629) * v641;
        local CFrame_Angles = CFrame.Angles;
        local v643 = Random_new_ret2:NextNumber(-360, 360);
        local v644 = v642 * CFrame_Angles(0, math.rad(v643), 0);
        local CFrame_Angles2 = CFrame.Angles;
        local v645 = Random_new_ret2:NextNumber(-16, 16);
        local v646 = v644 * CFrame_Angles2(0, math.rad(v645), 0);
        local v647 = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);
        local v648 = 0;
        local u649 = {};

        for i = 1, v635 do
            local v650 = i;

            for i2 = 1, v640 do
                local v651;

                if i2 > 1 then
                    v634 = v634 + 1;
                    v651 = v646;
                else
                    v651 = v644;
                end;

                local v652 = (360 / v635 + 360 / v635 * v650) / 57.29577951308232;
                local v653 = v651 * CFrame.new(v634 * math.sin(v652), 0, v634 * math.cos(v652));
                local v654 = v640 > 1 and 0.35 or 0.2;
                local v655 = v653 + v653.LookVector * Random_new_ret2:NextNumber(-v654, v654);
                local Part = Instance.new("Part");
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.TopSurface = Enum.SurfaceType.Smooth;
                Part.BottomSurface = Enum.SurfaceType.Smooth;
                Part.Material = v628.Material;
                Part.Color = v628.Color;
                local v656 = Random_new_ret2:NextNumber(2, 5) * (i2 > 1 and 1.8 or (v640 > 1 and 1.35 or 1));
                local v657 = Random_new_ret2:NextNumber(1.9, 2.4);
                local v658 = Vector3.new(v656, v657, v626(2, 6)) * v636;
                Part.Size = v658;
                local v659 = v655 * CFrame.fromEulerAnglesXYZ(0, v652, 0);
                local CFrame_Angles3 = CFrame.Angles;
                local v660 = -Random_new_ret2:NextNumber(6, 42);
                local v661 = v659 * CFrame_Angles3(math.rad(v660), 0, 0) * CFrame.new(0, -(v658.Y / 3 + v658.Z / 3) / 3, 0);
                local v662 = v661 * CFrame.new(0, -3, -1.5);
                local CFrame_Angles4 = CFrame.Angles;
                local v663 = Random_new_ret2:NextNumber(-11, 11);
                local math_rad_ret = math.rad(v663);
                local v664 = Random_new_ret2:NextNumber(-11, 11);
                local math_rad_ret2 = math.rad(v664);
                local v665 = Random_new_ret2:NextNumber(-11, 11);
                local v666 = v662 * CFrame_Angles4(math_rad_ret, math_rad_ret2, (math.rad(v665)));
                local v667 = {
                    part = Part,
                    og = v661,
                    startCF = v666,
                    baseSize = v658,
                    riseDur = Random_new_ret2:NextNumber(0.2, 0.3) / v638,
                    lifeEnd = v623.debrisLifetime or Random_new_ret2:NextNumber(u466.DebrisLifetimeMin or 2.5, u466.DebrisLifetimeMax or 3.5),
                    baseMat = Part.Material,
                    baseColor = Part.Color
                };
                v667.endT = v667.lifeEnd + u639;

                if v623.glowStart == true then
                    local v668 = v623.glowTweenMin or 1.2;
                    v667.glowDur = Random_new_ret2:NextNumber(v668, (math.max(v623.glowTweenMax or 1.5, v668)));
                    v667.glowColor = v623.glowColor or Color3.new(1, 0, 0);

                    if v623.ash == true then
                        v667.baseMat = Enum.Material.Slate;
                        v667.baseColor = Color3.new(0, 0, 0);
                    end;
                end;

                if v648 < v667.endT then
                    v648 = v667.endT;
                end;

                Part.CFrame = v666;
                Part.Parent = v647;
                table.insert(u649, v667);
                local _ = i2;
            end;
        end;

        local v669 = {
            Frontier = v648,
            Length = v648
        };

        local function _(p670) -- Line: 2544
            return 1 - (1 - p670) * (1 - p670);
        end;

        local function _(p671) -- Line: 2545
            return p671 * p671;
        end;

        function v669.Advance() -- Line: 2547
        end;

        function v669.Seek(p672, p673) -- Line: 2549
            -- upvalues: u649 (ref), u639 (copy)
            for _, v in ipairs(u649) do
                local part = v.part;

                if part and part.Parent then
                    if v.endT <= p673 or p673 < 0 then
                        part.Transparency = 1;
                    else
                        part.Transparency = 0;
                        local v674, v675;

                        if p673 <= v.riseDur then
                            local startCF = v.startCF;
                            local og = v.og;
                            local v676 = p673 / math.max(v.riseDur, 0.001);
                            local math_clamp_ret = math.clamp(v676, 0, 1);
                            v674 = startCF:Lerp(og, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                            v675 = v.baseSize;
                        elseif p673 <= v.lifeEnd then
                            v674 = v.og;
                            v675 = v.baseSize;
                        else
                            local v677 = (p673 - v.lifeEnd) / math.max(u639, 0.001);
                            local math_clamp_ret = math.clamp(v677, 0, 1);
                            local v678 = math_clamp_ret * math_clamp_ret;
                            v674 = v.og:Lerp(v.og * CFrame.new(0, -7, 0), v678);
                            v675 = v.baseSize:Lerp(v.baseSize / 1.5, v678);
                        end;

                        part.CFrame = v674;
                        part.Size = v675;

                        if v.glowDur then
                            if v.glowDur <= p673 then
                                part.Material = v.baseMat;
                                part.Color = v.baseColor;
                            else
                                part.Material = p673 < v.glowDur * 0.4 and Enum.Material.Neon or v.baseMat;
                                local glowColor = v.glowColor;
                                local baseColor = v.baseColor;
                                local math_clamp_ret = math.clamp(p673 / v.glowDur, 0, 1);
                                part.Color = glowColor:Lerp(baseColor, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                            end;
                        end;
                    end;
                end;
            end;
        end;

        function v669.Destroy(p679) -- Line: 2585
            -- upvalues: u649 (ref)
            for _, v in ipairs(u649) do
                if v.part then
                    v.part:Destroy();
                end;
            end;

            u649 = {};
        end;

        return v669;
    end
};

return v1;