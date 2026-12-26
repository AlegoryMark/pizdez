-- ModuleScript: Dispatch
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Dispatch

-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Shared = require(script_Parent.Shared);
local Bench = Shared.Bench;
local Effects = script_Parent.Effects;
local CONTINUE = Shared.CONTINUE;
local Config = Shared.Config;
local v1 = 0;
local v2 = {
    Effect = {},
    Type = {},
    effect = {}
};
local u3 = {};
local u4 = {};
local u5 = {};
local v6 = {};

for i, v, v3, v4, v5 in string.gmatch(
    "Effect\tDeath Screen\tE01_E04\tDeathScreen\t1\nEffect\t_GAMEFREEZE\tE01_E04\tGAMEFREEZE\t1\nEffect\tBlackflash Effect\tE01_E04\tBlackflashEffect\t1\nEffect\tprint\tE01_E04\tPrint\t1\nEffect\tBarrage Finisher Done\tE01_E04\tBarrageFinisherDone\t1\nEffect\tBarrage Finisher\tE01_E04\tBarrageFinisher\t1\nEffect\tBlaze Surge Debris\tE01_E04\tBlazeSurgeDebris\t1\nEffect\tDiveEvents\tE01_E04\tDiveEvents\t1\nEffect\tSweepEvents\tE01_E04\tSweepEvents\t1\nEffect\tTremmorCam\tE01_E04\tTremmorCam\t1\nEffect\tTownHall\tE01_E04\tTownHall\t1\nEffect\tShatterEvents\tE01_E04\tShatterEvents\t2\nEffect\tPhoenixFlareEvents\tE01_E04\tPhoenixFlareEvents\t2\nEffect\tLightningKickEvents\tE01_E04\tLightningKickEvents\t2\nEffect\tLightningKickEvents\tE01_E04\tLightningKickEvents_2\t2\nEffect\tJustMod\tE01_E04\tJustMod\t2\nEffect\tBest Brother\tE01_E04\tBestBrother\t2\nEffect\tAura Bind\tE01_E04\tAuraBind\t2\nEffect\tShermy Bind\tE01_E04\tShermyBind\t2\nEffect\tBlink Emote\tE01_E04\tBlinkEmote\t2\nEffect\tFrozen Lock\tE01_E04\tFrozenLock\t2\nEffect\tIce Spawn\tE01_E04\tIceSpawn\t3\nEffect\tAirstrike\tE01_E04\tAirstrike\t3\nEffect\tIce Spear\tE01_E04\tIceSpear\t3\nEffect\tIce Hammer\tE01_E04\tIceHammer\t3\nEffect\tJudgement Chain\tE01_E04\tJudgementChain\t3\nEffect\tIce Path\tE01_E04\tIcePath\t3\nEffect\tIce Stomp\tE01_E04\tIceStomp\t3\nEffect\tSerious Slap\tE01_E04\tSeriousSlap\t3\nEffect\tWindstorm Finisher\tE01_E04\tWindstormFinisher\t3\nEffect\tHead First Lerp\tE01_E04\tHeadFirstLerp\t3\nEffect\tCover Floor\tE01_E04\tCoverFloor\t3\nEffect\tCollateralRuinVFX\tE01_E04\tCollateralRuinVFX\t4\nEffect\tSorcerer Wall Combo\tE01_E04\tSorcererWallCombo\t4\nEffect\tHead First\tE01_E04\tHeadFirst\t4\nEffect\tEnable Spectate\tE01_E04\tEnableSpectate\t4\nEffect\tTeam Marker\tE01_E04\tTeamMarker\t4\nEffect\tDestruction\tE01_E04\tDestruction\t4\nEffect\tHiCheck\tE01_E04\tHiCheck\t5\nEffect\tRemoveBlock\tE01_E04\tRemoveBlock\t5\nEffect\tRemoveAll\tE01_E04\tRemoveAll\t5\nEffect\tUpdateBlock\tE01_E04\tUpdateBlock\t5\nEffect\tFlareMovement\tE01_E04\tFlareMovement\t5\nEffect\tKickMoveMovement\tE01_E04\tKickMoveMovement\t5\nEffect\tAntiMove\tE01_E04\tAntiMove\t5\nEffect\tVault Scene\tE01_E04\tVaultScene\t5\nEffect\tPortal Spawn\tE01_E04\tPortalSpawn\t5\nEffect\tCoins\tE01_E04\tCoins\t5\nEffect\tBreak Rock\tE01_E04\tBreakRock\t5\nEffect\tSet Collision\tE01_E04\tSetCollision\t5\nEffect\tkjclientstuff2\tE01_E04\tKjclientstuff2\t5\nEffect\tkjclientstuff\tE01_E04\tKjclientstuff\t5\nEffect\tWhite Hit\tE01_E04\tWhiteHit\t5\nEffect\tKJ Wall Combo\tE05_E07\tKJWallCombo\t5\nEffect\tAfterimage Aura\tE05_E07\tAfterimageAura\t5\nEffect\tDropkickWholeMoveSequence\tE05_E07\tDropkickWholeMoveSequence\t5\nEffect\tDropKickStartUpSpeedLines\tE05_E07\tDropKickStartUpSpeedLines\t5\nEffect\tRestore Core\tE05_E07\tRestoreCore\t5\nEffect\tFirstImpact\tE05_E07\tFirstImpact\t5\nEffect\tKJImpact\tE05_E07\tKJImpact\t6\nEffect\tKJ Awaken\tE05_E07\tKJAwaken\t6\nEffect\tKJJumpBack\tE05_E07\tKJJumpBack\t6\nEffect\tSpinnerDownwardMesh\tE05_E07\tSpinnerDownwardMesh\t6\nEffect\tEndingWind\tE05_E07\tEndingWind\t6\nEffect\tKJSpin\tE05_E07\tKJSpin\t6\nEffect\tKJKick\tE05_E07\tKJKick\t6\nEffect\tKJUppercut\tE05_E07\tKJUppercut\t6\nEffect\tKJPunch\tE05_E07\tKJPunch\t6\nEffect\tSwift Sweep\tE05_E07\tSwiftSweep\t6\nEffect\tDeath FX2\tE05_E07\tDeathFX2\t6\nEffect\tDeath FX\tE05_E07\tDeathFX\t6\nEffect\tPurple Awaken\tE05_E07\tPurpleAwaken\t6\nEffect\tHeadFirst\tE05_E07\tHeadFirst\t6\nEffect\tCopy Me\tE05_E07\tCopyMe\t6\nEffect\tCopy TP\tE05_E07\tCopyTP\t6\nEffect\tGenericSlam\tE05_E07\tGenericSlam\t6\nEffect\tGenericSlash\tE05_E07\tGenericSlash\t6\nEffect\tCrabBeam\tE05_E07\tCrabBeam\t6\nEffect\tFang Effects\tE05_E07\tFangEffects\t6\nEffect\tClaw Effects\tE05_E07\tClawEffects\t6\nEffect\tLast Breath New\tE08_E11\tLastBreathNew\t6\nEffect\tRisingFist\tE08_E11\tRisingFist\t6\nEffect\tUnlimited Flex Works\tE08_E11\tUnlimitedFlexWorks\t6\nEffect\tFissure\tE08_E11\tFissure\t6\nEffect\tSerious Trashcan\tE08_E11\tSeriousTrashcan\t6\nEffect\tPlasma\tE08_E11\tPlasma\t6\nEffect\tSerious Sneeze\tE08_E11\tSeriousSneeze\t6\nEffect\tRailgun\tE08_E11\tRailgun\t6\nEffect\tWeboom\tE08_E11\tWeboom\t6\nEffect\tWhirlwindDrop\tE08_E11\tWhirlwindDrop\t6\nEffect\tSkyRuler\tE08_E11\tSkyRuler\t7\nEffect\tVanishingKick\tE08_E11\tVanishingKick\t7\nEffect\tFlyingKicks\tE08_E11\tFlyingKicks\t7\nEffect\tEsper Awk\tE08_E11\tEsperAwk\t7\nEffect\tExpulsive Push Finisher\tE08_E11\tExpulsivePushFinisher\t7\nEffect\tRicochet\tE08_E11\tRicochet\t7\nEffect\tMeteor Effect\tE08_E11\tMeteorEffect\t7\nEffect\tExpulsive Push\tE08_E11\tExpulsivePush\t7\nEffect\tPurple Light\tE12_E15\tPurpleLight\t7\nEffect\tPsychic Light\tE12_E15\tPsychicLight\t7\nEffect\tStoic Bomb\tE12_E15\tStoicBomb\t7\nEffect\tStone Coffin\tE12_E15\tStoneCoffin\t7\nEffect\tDragonPassive\tE12_E15\tDragonPassive\t7\nEffect\tHand Down Slam\tE12_E15\tHandDownSlam\t7\nEffect\tIgnition Burst Finisher\tE12_E15\tIgnitionBurstFinisher\t7\nEffect\tWhirlwind Kick Finisher\tE12_E15\tWhirlwindKickFinisher\t7\nEffect\tWindstorm Fury\tE12_E15\tWindstormFury\t7\nEffect\tTerrible Tornado\tE12_E15\tTerribleTornado\t7\nEffect\tShatter Pulse\tE12_E15\tShatterPulse\t7\nEffect\tEsper Burst Pull\tE12_E15\tEsperBurstPull\t7\nEffect\tCrushing Pull\tE12_E15\tCrushingPull\t7\nEffect\tFlash Strike\tE12_E15\tFlashStrike\t7\nEffect\tFive Season Atk\tE12_E15\tFiveSeasonAtk\t7\nEffect\tFive Season Camera\tE12_E15\tFiveSeasonCamera\t7\nEffect\tFive Season Startup\tE12_E15\tFiveSeasonStartup\t7\nEffect\tFire Awk\tE12_E15\tFireAwk\t7\nEffect\tPinpoint Finisher\tE16_E19\tPinpointFinisher\t7\nEffect\tQuick Slashes\tE16_E19\tQuickSlashes\t7\nEffect\tAccurate Dash Check\tE16_E19\tAccurateDashCheck\t7\nEffect\tSunblitz Ready\tE16_E19\tSunblitzReady\t7\nEffect\tSunblitz Effects\tE16_E19\tSunblitzEffects\t7\nEffect\tAtomicSlash Effects\tE16_E19\tAtomicSlashEffects\t7\nEffect\tSunrise Effects\tE16_E19\tSunriseEffects\t7\nEffect\tSunset Effects\tE16_E19\tSunsetEffects\t7\nEffect\tSunset Cage\tE16_E19\tSunsetCage\t7\nEffect\tSplit Second Counter Finisher\tE16_E19\tSplitSecondCounterFinisher\t7\nEffect\tNinjaBurstClones\tE16_E19\tNinjaBurstClones\t7\nEffect\tSplit Second Counter\tE16_E19\tSplitSecondCounter\t7\nEffect\tPinpoint Wind\tE16_E19\tPinpointWind\t7\nEffect\tPinpoint Wave\tE16_E19\tPinpointWave\t8\nEffect\tPinpoint Last\tE16_E19\tPinpointLast\t8\nEffect\tPinpoint Wind 2\tE16_E19\tPinpointWind2\t8\nEffect\tPinpoint Cy\tE16_E19\tPinpointCy\t8\nEffect\tCamera Spoof\tE16_E19\tCameraSpoof\t8\nEffect\tDelayed Camera\tE16_E19\tDelayedCamera\t8\nEffect\tLight\tE16_E19\tLight\t8\nEffect\tTweenService1\tE16_E19\tTweenService1\t8\nEffect\tTween To\tE16_E19\tTweenTo\t8\nEffect\tPhoton Dive Sword Scale\tE16_E19\tPhotonDiveSwordScale\t8\nEffect\tPhoton Dive Slam\tE16_E19\tPhotonDiveSlam\t8\nEffect\tDeath Blow Slam\tE16_E19\tDeathBlowSlam\t8\nEffect\tBat Throw\tE16_E19\tBatThrow\t8\nEffect\tFoul Bounce\tE16_E19\tFoulBounce\t8\nEffect\tRage Aura\tE16_E19\tRageAura\t8\nEffect\tHead Bash Sound\tE16_E19\tHeadBashSound\t8\nEffect\tHead Bash Ground\tE16_E19\tHeadBashGround\t8\nEffect\tHomerun Hold FX\tE16_E19\tHomerunHoldFx\t8\nEffect\tThrashing Grab Root\tE16_E19\tThrashingGrabRoot\t8\nEffect\tThrashing Finisher Sound\tE16_E19\tThrashingFinisherSound\t8\nEffect\tBat Swing Mesh\tE16_E19\tBatSwingMesh\t8\nEffect\tBat Swing Mesh 2\tE16_E19\tBatSwingMesh2\t8\nEffect\tWeakest Dummy\tE16_E19\tWeakestDummy\t8\nEffect\tBat Camera\tE16_E19\tBatCamera\t8\nEffect\tFinal Bat Slam\tE16_E19\tFinalBatSlam\t8\nEffect\tBlue\tE16_E19\tBlue\t8\nEffect\tDarken Environment\tE16_E19\tDarkenEnvironment\t8\nEffect\tSkill Builder Darken Environment\tE16_E19\tSkillBuilderDarkenEnvironment\t8\nEffect\tStrength Difference\tE16_E19\tStrengthDifference\t8\nEffect\tBrutal Beatdown\tE20_E22\tBrutalBeatdown\t8\nEffect\tTornado Move\tE20_E22\tTornadoMove\t8\nEffect\tAir Trail\tE20_E22\tAirTrail\t8\nEffect\tRotate\tE20_E22\tRotate\t8\nEffect\tFix CFrame\tE20_E22\tFixCFrame\t8\nEffect\tHighlightMe\tE20_E22\tHighlightMe\t8\nEffect\tUltIndicator\tE20_E22\tUltIndicator\t8\nEffect\tBat Debris\tE20_E22\tBatDebris\t8\nEffect\tBezierTween\tE20_E22\tBezierTween\t8\nEffect\tSystem Message\tE20_E22\tSystemMessage\t8\nEffect\tNinja Run Start\tE20_E22\tNinjaRunStart\t8\nEffect\tNinja Sprint Step\tE20_E22\tNinjaSprintStep\t8\nEffect\tNinja Run Start 2\tE20_E22\tNinjaRunStart2\t8\nEffect\tNinja Run Charge\tE20_E22\tNinjaRunCharge\t8\nEffect\tNinja Run Heavy\tE20_E22\tNinjaRunHeavy\t8\nEffect\tFinal Ninja Slash\tE20_E22\tFinalNinjaSlash\t8\nEffect\tLookAt Camera\tE20_E22\tLookAtCamera\t8\nEffect\tAfterimage Vanish\tE20_E22\tAfterimageVanish\t8\nEffect\tNinja Afterimage Ultimate\tE20_E22\tNinjaAfterimageUltimate\t8\nEffect\tNotification\tE20_E22\tNotification\t8\nEffect\tVote Teleport\tE20_E22\tVoteTeleport\t8\nEffect\tPart0nil\tE20_E22\tPart0nil\t8\nEffect\tNinja Flash\tE20_E22\tNinjaFlash\t9\nEffect\tIncinerate Screen\tE20_E22\tIncinerateScreen\t9\nEffect\tTween Weld\tE20_E22\tTweenWeld\t9\nEffect\tJust Tween\tE20_E22\tJustTween\t9\nEffect\tFollow Up\tE20_E22\tFollowUp\t9\nEffect\tDog Variant\tE20_E22\tDogVariant\t9\nEffect\tFly End\tE20_E22\tFlyEnd\t9\nEffect\tFly Start\tE20_E22\tFlyStart\t9\nEffect\tSerious Punch Camera\tE20_E22\tSeriousPunchCamera\t9\nEffect\tSerious Punch\tE20_E22\tSeriousPunch\t9\nEffect\tReplicate Projectile\tE20_E22\tReplicateProjectile\t9\nEffect\tFajinDebri\tE20_E22\tFajinDebri\t9\nEffect\tIncinerate Debris\tE20_E22\tIncinerateDebris\t9\nEffect\tHollow Purple Rock Trail\tE20_E22\tHollowPurpleRockTrail\t9\nEffect\tTween Neon\tE20_E22\tTweenNeon\t9\nEffect\tWinner\tE20_E22\tWinner\t9\nEffect\tMusic Transition\tE20_E22\tMusicTransition\t9\nEffect\tBreak Model\tE20_E22\tBreakModel\t10\nEffect\tShake Tree\tE20_E22\tShakeTree\t10\nEffect\tCooldown\tE20_E22\tCooldown\t11\nEffect\tResetCooldowns\tE20_E22\tResetCooldowns\t11\nEffect\tRemove Tag\tE20_E22\tRemoveTag\t11\nEffect\tBig Slam\tE20_E22\tBigSlam\t11\nEffect\tHunter Grind\tE20_E22\tHunterGrind\t11\nEffect\tGround Stomp\tE20_E22\tGroundStomp\t11\nEffect\tSmooth Grab\tE20_E22\tSmoothGrab\t12\nEffect\tDoppelganger\tE20_E22\tDoppelganger\t12\nEffect\tCopy CFrame\tE20_E22\tCopyCFrame\t12\nEffect\tFollow\tE20_E22\tFollow\t12\nEffect\tDash CD\tE20_E22\tDashCD\t12\nEffect\tCircle Debris\tE20_E22\tCircleDebris\t12\nEffect\tOmnipunch\tE23_E25\tOmnipunch\t12\nEffect\tSet Core\tE23_E25\tSetCore\t12\nEffect\tTable Flip Time\tE23_E25\tTableFlipTime\t12\nEffect\tTable Flip\tE23_E25\tTableFlip\t12\nEffect\tTable Camera\tE23_E25\tTableCamera\t12\nEffect\tDeath Punch\tE23_E25\tDeathPunch\t12\nEffect\tDeath Counter\tE23_E25\tDeathCounter\t12\nEffect\tSpeed Up\tE23_E25\tSpeedUp\t12\nEffect\tMenacing\tE23_E25\tMenacing\t12\nEffect\tDeath Screen 2\tE23_E25\tDeathScreen2\t12\nEffect\tSet Properties\tE23_E25\tSetProperties\t12\nEffect\tWhiteout\tE23_E25\tWhiteout\t12\nEffect\tCCE RR\tE23_E25\tCCERR\t12\nEffect\tSphere Effect\tE23_E25\tSphereEffect\t12\nEffect\tShoveFinish\tE23_E25\tShoveFinish\t12\nEffect\tBlood Effect\tE23_E25\tBloodEffect\t12\nEffect\tVelocity Up\tE23_E25\tVelocityUp\t12\nEffect\tWavey Velocity\tE23_E25\tWaveyVelocity\t12\nEffect\tVelocity Forward\tE23_E25\tVelocityForward\t12\nEffect\tVelocity Aerial\tE23_E25\tVelocityAerial\t12\nEffect\tStay Velocity\tE23_E25\tStayVelocity\t12\nEffect\tPunch Barrage\tE23_E25\tPunchBarrage\t12\nEffect\tRobot Circles\tE23_E25\tRobotCircles\t13\nEffect\tTween Root\tE23_E25\tTweenRoot\t13\nEffect\tBreakJoints\tE23_E25\tBreakJoints\t13\nEffect\tBackhand\tE23_E25\tBackhand\t13\nEffect\tCamshake\tE23_E25\tCamshake\t13\nEffect\tBodyGyro\tE23_E25\tBodyGyro\t13\nEffect\tGammaPerspective\tE23_E25\tGammaPerspective\t13\nEffect\tGANG\tE23_E25\tGANG\t13\nEffect\tBFFS\tE23_E25\tBFFS\t13\nEffect\tFightC\tE23_E25\tFightC\t13\nEffect\tMoveEditAfterimage\tE23_E25\tMoveEditAfterimage\t13\nEffect\tFlowing Water Afterimage\tE23_E25\tFlowingWaterAfterimage\t14\nEffect\tAfterimage\tE23_E25\tAfterimage\t14\nEffect\tDebris Line\tE23_E25\tDebrisLine\t14\nEffect\tGround Crater\tE26_E29\tGroundCrater\t14\nEffect\tTrinityFinish\tE26_E29\tTrinityFinish\t14\nEffect\tWall Collision\tE26_E29\tWallCollision\t14\nEffect\tTweenSfx\tE26_E29\tTweenSfx\t15\nEffect\tadjustgamma\tE26_E29\tAdjustgamma\t16\nEffect\tfixtransparency\tE26_E29\tFixtransparency\t17\nEffect\tPreloadcosmic\tE26_E29\tPreloadcosmic\t18\nEffect\tmorerolloff\tE26_E29\tMorerolloff\t19\nType\tGodSlayerSlow\tE26_E29\tGodSlayerSlow\t20\nType\tGodSlayerVicUp\tE26_E29\tGodSlayerVicUp\t21\nType\tGodSlayerCam\tE26_E29\tGodSlayerCam\t22\nType\tRipChargeCam\tE26_E29\tRipChargeCam\t23\nType\tRipChargeCamHit\tE26_E29\tRipChargeCamHit\t24\nType\tRipperWhiffLand\tE26_E29\tRipperWhiffLand\t25\nType\tRipperWhiffSlam\tE26_E29\tRipperWhiffSlam\t26\nEffect\tUlt1PreTP\tE26_E29\tUlt1PreTP\t27\nEffect\tChangeTransparency\tE26_E29\tChangeTransparency\t28\neffect\tspecialknockback\tE26_E29\tSpecialknockback\t29\nEffect\treplicateimages\tE26_E29\tReplicateimages\t30\nEffect\treplicatecollisions\tE26_E29\tReplicatecollisions\t31\nEffect\tbruhhaveto\tE26_E29\tBruhhaveto\t32\nType\tElectricM1s\tE26_E29\tElectricM1s\t33\nEffect\tadsjddsd\tE26_E29\tAdsjddsd\t34\nType\tLineWork\tE26_E29\tLineWork\t35\nType\tVariantSetup\tE26_E29\tVariantSetup\t36\nEffect\tHunterInteraction\tE26_E29\tHunterInteraction\t37\nEffect\tMissileStart\tE26_E29\tMissileStart\t38\nEffect\tShotgunblast\tE26_E29\tShotgunblast\t39\nEffect\tGun Barrage Hit\tE26_E29\tGunBarrageHit\t40\nEffect\tBlastBreakerStart\tE26_E29\tBlastBreakerStart\t41\nEffect\tArmFling\tE26_E29\tArmFling\t42\nEffect\ttweenroll\tE26_E29\tTweenroll\t43\nType\tanimbindmovement\tE26_E29\tAnimbindmovement\t44\nEffect\tCyborgInteraction\tE26_E29\tCyborgInteraction\t45\nType\tForceCFrame\tE26_E29\tForceCFrame\t46\nType\tTweenFov\tE26_E29\tTweenFov\t47\nType\tFhEffects\tE26_E29\tFhEffects\t48\nEffect\tSpacethrowRig\tE26_E29\tSpacethrowRig\t49\nType\tPivotClient\tE26_E29\tPivotClient\t50\nType\tSunriseFinisher\tE26_E29\tSunriseFinisher\t51\nType\tCutsceneReplication\tE26_E29\tCutsceneReplication\t52\nEffect\tPrepareMap\tE26_E29\tPrepareMap\t53\nEffect\tWeaponDrop\tE26_E29\tWeaponDrop\t54\nType\tMechMoveConquest\tE26_E29\tMechMoveConquest\t55\nType\tportalmove\tE26_E29\tPortalmove\t56\nType\tsplitcan\tE26_E29\tSplitcan\t57\nType\tTableMovement\tE26_E29\tTableMovement\t58\nType\tAxe Replication\tE26_E29\tAxeReplication\t59\nType\tmonsterawaken\tE26_E29\tMonsterawaken\t60\nType\tGrabOffsetMove\tE26_E29\tGrabOffsetMove\t61\nType\tPauseAnim\tE26_E29\tPauseAnim\t62\nType\tParticleAssurance\tE26_E29\tParticleAssurance\t63\nType\tblitzstart\tE30_E33\tBlitzstart\t64\nType\tPlaneFly\tE30_E33\tPlaneFly\t65\nType\tTrashcanGrab\tE30_E33\tTrashcanGrab\t66\nType\tSmoothTransition\tE30_E33\tSmoothTransition\t67\nType\tMonsterF\tE30_E33\tMonsterF\t68\nType\tMonsterHit\tE30_E33\tMonsterHit\t69\nType\tTrinityPassive\tE30_E33\tTrinityPassive\t70\nType\tArmReplication\tE30_E33\tArmReplication\t71\nType\tMonsterIntroVfx\tE30_E33\tMonsterIntroVfx\t72\nType\tAerialCrimsonFinisher\tE30_E33\tAerialCrimsonFinisher\t73\nType\tCloneReplication\tE30_E33\tCloneReplication\t74\nType\tUpRootLol\tE30_E33\tUpRootLol\t75\nType\tMechDashMovement\tE30_E33\tMechDashMovement\t76\nType\tTendrilSwing\tE30_E33\tTendrilSwing\t77\nType\tDoomFinisher\tE30_E33\tDoomFinisher\t78\nType\tMonster Wall Combo\tE30_E33\tMonsterWallCombo\t79\nType\tReParent\tE30_E33\tReParent\t80\nType\tDec\tE30_E33\tDec\t81\nType\tTendrilHit\tE30_E33\tTendrilHit\t82\nType\tMonsterFunction\tE30_E33\tMonsterFunction\t83\nEffect\tSetMechCache\tE30_E33\tSetMechCache\t84\nType\tMechWeld\tE30_E33\tMechWeld\t85\nType\tMouseData\tE30_E33\tMouseData\t86\nType\tNoVolume\tE30_E33\tNoVolume\t87\nType\tChangeText\tE30_E33\tChangeText\t88\nType\tSmoothAnimStop\tE30_E33\tSmoothAnimStop\t89\nType\tcameramax\tE30_E33\tCameramax\t90\nType\tDestroySfx\tE30_E33\tDestroySfx\t91\nType\tHitboxPartMovement\tE30_E33\tHitboxPartMovement\t92\nEffect\ttweensfx\tE30_E33\tTweensfx\t93\nType\tPlayerGuiSfx\tE30_E33\tPlayerGuiSfx\t94\nType\tMechHits\tE30_E33\tMechHits\t95\nType\tMechDash\tE30_E33\tMechDash\t96\nType\tDragRocks\tE30_E33\tDragRocks\t97\nType\tMechHit\tE34_E37\tMechHit\t98\nType\tMechSlice\tE34_E37\tMechSlice\t99\nType\tMechMovement\tE34_E37\tMechMovement\t100\nEffect\tcosmicaura\tE34_E37\tCosmicaura\t101\nEffect\tReposition\tE34_E37\tReposition\t102\nType\tBusterTakeoff\tE34_E37\tBusterTakeoff\t103\nType\tHideHumanoidProperties\tE34_E37\tHideHumanoidProperties\t104\nType\tCanSkip\tE34_E37\tCanSkip\t105\nType\tDestroyEmoteData\tE34_E37\tDestroyEmoteData\t106\nType\tMechSpawn\tE34_E37\tMechSpawn\t107\nType\tDCNew\tE34_E37\tDCNew\t108\nType\tFlashStrikeFinisher\tE34_E37\tFlashStrikeFinisher\t109\nType\tMonsterSmash\tE34_E37\tMonsterSmash\t110\nType\tAirVariantAnim\tE34_E37\tAirVariantAnim\t111\nType\tMonsterMove\tE34_E37\tMonsterMove\t112\nType\tMovePlayer\tE34_E37\tMovePlayer\t113\nType\tHeavyKick\tE34_E37\tHeavyKick\t114\nType\tEmoteFriends\tE34_E37\tEmoteFriends\t115\nType\tDeadlySliceFinisher\tE34_E37\tDeadlySliceFinisher\t116\nType\tfloorslamtrinitytear\tE34_E37\tFloorslamtrinitytear\t117\nType\tTrinityTearFinisher\tE38_E41\tTrinityTearFinisher\t118\nType\tRobotFinisher\tE38_E41\tRobotFinisher\t119\nType\tShrinkUser\tE38_E41\tShrinkUser\t120\nType\tBlackholeVfx\tE38_E41\tBlackholeVfx\t121\nType\tIceSlashMove\tE38_E41\tIceSlashMove\t122\nType\tIceSkateParts\tE38_E41\tIceSkateParts\t123\nType\tFixPhysicsLoop\tE38_E41\tFixPhysicsLoop\t124\nType\tIceHammerCurrent\tE38_E41\tIceHammerCurrent\t125\nType\tForceCollision\tE38_E41\tForceCollision\t126\nType\thidewall\tE38_E41\tHidewall\t127\nType\tGrandFissureFinisher\tE38_E41\tGrandFissureFinisher\t128\nType\tUfwFinalPunch\tE38_E41\tUfwFinalPunch\t129\nType\tDomainUFW\tE38_E41\tDomainUFW\t130\nType\tFlashTemp\tE38_E41\tFlashTemp\t131\nType\timed\tE38_E41\tImed\t132\nType\texpecting imed\tE38_E41\tExpectingImed\t132\nType\tUnlimited Flex Works VFX\tE38_E41\tUnlimitedFlexWorksVFX\t133\nType\tTurretShot\tE38_E41\tTurretShot\t134\nType\tMeleeEffectCustom\tE38_E41\tMeleeEffectCustom\t135\nType\tHeadFirstFinisher\tE38_E41\tHeadFirstFinisher\t136\nType\tRobotSlam\tE38_E41\tRobotSlam\t137\nType\tRobotGrab\tE38_E41\tRobotGrab\t138\nType\tKjCounter\tE38_E41\tKjCounter\t139\nType\tInfRoll\tE38_E41\tInfRoll\t140\nType\treplicatehumthing\tE38_E41\tReplicatehumthing\t141\nType\tReplicateEmoteVfx\tE38_E41\tReplicateEmoteVfx\t142\nType\tEldenLoopDragon\tE38_E41\tEldenLoopDragon\t143\nType\tRageCcEmote\tE38_E41\tRageCcEmote\t144\nType\tTrinityTearStab\tE38_E41\tTrinityTearStab\t145\nType\tStepLog\tE38_E41\tStepLog\t146\nEffect\ttransp\tE38_E41\tTransp\t147\nEffect\tZombieCounterSequence\tE38_E41\tZombieCounterSequence\t148\nType\tGammaShake\tE38_E41\tGammaShake\t149\nType\tGammaRise\tE38_E41\tGammaRise\t150\nEffect\tUlt1Clones\tE38_E41\tUlt1Clones\t151\nEffect\tchartransparencytween\tE38_E41\tChartransparencytween\t152\nEffect\tZombieCounterFlash\tE38_E41\tZombieCounterFlash\t153\nType\tBlitzHitEffect\tE38_E41\tBlitzHitEffect\t154\nEffect\tArsenalWheel\tE42_E45\tArsenalWheel\t155\nEffect\tDoomShoot\tE42_E45\tDoomShoot\t156\nEffect\tDoomShootBig\tE42_E45\tDoomShootBig\t157\nEffect\tDoomShootCC\tE42_E45\tDoomShootCC\t158\nEffect\tSniper3rd\tE42_E45\tSniper3rd\t159\nEffect\tSniperWhiz\tE42_E45\tSniperWhiz\t189\nEffect\tSniper3rdOld\tE42_E45\tSniper3rdOld\t190\nEffect\tZombieArmFling\tE42_E45\tZombieArmFling\t160\nEffect\tGrindTrigger\tE42_E45\tGrindTrigger\t161\nEffect\tGrindContact\tE42_E45\tGrindContact\t162\nEffect\tGrindMovement\tE42_E45\tGrindMovement\t163\nEffect\tGrindFall\tE42_E45\tGrindFall\t164\nEffect\tGrindFallHit\tE42_E45\tGrindFallHit\t165\nEffect\tGrindLand\tE42_E45\tGrindLand\t166\nEffect\tStayPut\tE42_E45\tStayPut\t167\nEffect\tStayPutVFX\tE42_E45\tStayPutVFX\t168\nEffect\tDevastationCharge\tE42_E45\tDevastationCharge\t169\nEffect\tDevastation Camera\tE42_E45\tDevastationCamera\t170\nEffect\tDevastation Cut\tE42_E45\tDevastationCut\t171\nEffect\tDevastationHitFlash\tE42_E45\tDevastationHitFlash\t172\nEffect\tFirst Raw\tE42_E45\tFirstRaw\t173\nEffect\tMap Split Debris\tE42_E45\tMapSplitDebris\t174\nEffect\tZombieSpawnSfx\tE42_E45\tZombieSpawnSfx\t175\nEffect\tZombieRunHitbox\tE42_E45\tZombieRunHitbox\t176\nEffect\tZombieChokeAnchor\tE42_E45\tZombieChokeAnchor\t177\nEffect\tZombiePhoneThrow\tE42_E45\tZombiePhoneThrow\t178\nEffect\tZombieAirstrike\tE42_E45\tZombieAirstrike\t179\nEffect\tFNFStep\tE42_E45\tFNFStep\t180\nEffect\tFNFPreload\tE42_E45\tFNFPreload\t181\nEffect\tFNFStart\tE42_E45\tFNFStart\t182\nEffect\tFNFResult\tE42_E45\tFNFRelay\t183\nEffect\tFNFScore\tE42_E45\tFNFRelay\t184\nEffect\tFNFCancel\tE42_E45\tFNFRelay\t185\nEffect\tFNFSpeakerDrop\tE42_E45\tFNFSpeakerDrop\t186\nEffect\tFNFAudience\tE42_E45\tFNFAudience\t187\nEffect\tFlashyKicksVFX\tE42_E45\tFlashyKicksVFX\t191\nEffect\tQuickKicks2VFX\tE30_E33\tQuickKicks2VFX\t192\nEffect\tStrafingJet\tE30_E33\tStrafingJet\t193\nEffect\tCutThroughSlash\tE30_E33\tCutThroughSlash\t194\nEffect\tCutThroughCam\tE30_E33\tCutThroughCam\t195\nEffect\tCutThroughPreload\tE30_E33\tCutThroughPreload\t196\nEffect\tMacheteBarrageVFX\tE30_E33\tMacheteBarrageVFX\t197\nEffect\tCutThroughDismember\tE30_E33\tCutThroughDismember\t198\nEffect\tSpeedblitzCinematic\tE30_E33\tSpeedblitzCinematic\t199\nEffect\tComboGrindTrail\tE30_E33\tComboGrindTrail\t205\nEffect\tComboBurst\tE30_E33\tComboBurst\t206\nEffect\tTornadoDrill\tE30_E33\tTornadoDrill\t200\nEffect\tDomainCinematic\tE30_E33\tDomainCinematic\t201\nEffect\tDomainTransition\tE30_E33\tDomainTransition\t202\nEffect\tHunterLastMove\tE30_E33\tHunterLastMove\t203\nEffect\tDomainCinematicV2\tE30_E33\tDomainCinematicV2\t204\nEffect\tSky Hole\tE20_E22\tSkyHole\t207\nEffect\tCutThroughGround\tE30_E33\tCutThroughGround\t209\nEffect\tZombieBurrow\tE30_E33\tZombieBurrow\t210\nEffect\tSkyHighThrow\tE30_E33\tSkyHighThrow\t211\nEffect\tZombieHeli\tE30_E33\tZombieHeli\t212\nEffect\tQuickKicksFlip\tE30_E33\tQuickKicksFlip\t208\nEffect\tTrinity Tear Variant\tE38_E41\tTrinityTearVariant\t213\nEffect\tTrinity Tear Burst\tE38_E41\tTrinityTearBurst\t214\nEffect\tCutThroughWhiff\tE30_E33\tCutThroughWhiff\t215\nEffect\tCutThroughFX\tE30_E33\tCutThroughFX\t216\nEffect\tLineDrive\tE30_E33\tLineDrive\t217\nEffect\tSixFeetCut\tE30_E33\tSixFeetCut\t218\nEffect\tMacheteComboFX\tE30_E33\tMacheteComboFX\t219\nEffect\tRanked Intro\tE42_E45\tRankedIntro\t220\nEffect\tShinji\tE42_E45\tShinji\t220\nEffect\tVirus Overlord\tE42_E45\tVirusOverlord\t220\nEffect\tTrashcanEvent\tE42_E45\tTrashcanEvent\t221\n",
    "(%w+)\t([^\t\n]*)\t([^\t\n]+)\t([^\t\n]+)\t(%d+)"
) do
    v1 = v1 + 1;
    local v7 = v2[i][v];

    if not v7 then
        v7 = {};
        v2[i][v] = v7;
    end;

    local v8 = {
        v1,
        tonumber(v5),
        v3,
        v4,
        nil,
        nil,
        v
    };
    table.insert(v7, v8);

    if not u4[v3] then
        u4[v3] = "NR " .. v3;
        table.insert(u3, v3);
    end;
end;

local Effect = v2.Effect;
local Type = v2.Type;
local effect = v2.effect;

local function loadModule(p9) -- Line: 499
    -- upvalues: u5 (copy), Bench (copy), Effects (copy), u4 (copy)
    local v10 = u5[p9];

    if v10 == nil then
        v10 = Bench.load(Effects[p9], u4[p9]) or false;
        u5[p9] = v10;
    end;

    return v10;
end;

local function handlerOf(p11) -- Line: 508
    -- upvalues: u5 (copy), Bench (copy), Effects (copy), u4 (copy)
    local v12 = p11[5];

    if v12 == nil then
        local v13 = p11[3];
        local v14 = u5[v13];

        if v14 == nil then
            v14 = Bench.load(Effects[v13], u4[v13]) or false;
            u5[v13] = v14;
        end;

        if v14 then
            v12 = v14[p11[4]] or false;
        else
            v12 = false;
        end;

        p11[5] = v12;
        p11[6] = "NR " .. p11[7];
    end;

    return v12;
end;

local function runEntry(p15, p16, p17, p18, p19) -- Line: 521
    -- upvalues: u5 (copy), Bench (copy), Effects (copy), u4 (copy), CONTINUE (copy)
    local v20 = p15[5];

    if not v20 then
        v20 = p15[5];

        if v20 == nil then
            local v21 = p15[3];
            local v22 = u5[v21];

            if v22 == nil then
                v22 = Bench.load(Effects[v21], u4[v21]) or false;
                u5[v21] = v22;
            end;

            if v22 then
                v20 = v22[p15[4]] or false;
            else
                v20 = false;
            end;

            p15[5] = v20;
            p15[6] = "NR " .. p15[7];
        end;
    end;

    if not v20 then
        return CONTINUE;
    end;

    local v23 = Bench.call(p15[6], u4[p15[3]], v20, p16, p17, p18, p19);

    if v23 and v23[1] == CONTINUE then
        return CONTINUE;
    end;

    return v23;
end;

local function walk(p24, p25, p26, p27, p28) -- Line: 533
    -- upvalues: u5 (copy), Bench (copy), Effects (copy), u4 (copy), CONTINUE (copy)
    local v29 = nil;

    for i = 1, #p24 do
        local v30 = p24[i];
        local v31;

        if v30[2] == v29 then
            v31 = i;
        else
            v29 = v30[2];
            local v32 = v30[5];

            if not v32 then
                v32 = v30[5];

                if v32 == nil then
                    local v33 = v30[3];
                    local v34 = u5[v33];

                    if v34 == nil then
                        v34 = Bench.load(Effects[v33], u4[v33]) or false;
                        u5[v33] = v34;
                    end;

                    if v34 then
                        v32 = v34[v30[4]] or false;
                    else
                        v32 = false;
                    end;

                    v30[5] = v32;
                    v30[6] = "NR " .. v30[7];
                end;
            end;

            local v35;

            if v32 then
                v35 = Bench.call(v30[6], u4[v30[3]], v32, p25, p26, p27, p28);

                if v35 and v35[1] == CONTINUE then
                    v35 = CONTINUE;
                end;
            else
                v35 = CONTINUE;
            end;

            if v35 ~= CONTINUE then
                if v35 then
                    return table.unpack(v35, 1, v35.n);
                end;

                return;
            end;

            v31 = i;
        end;
    end;
end;

local function byOrder(p36, p37) -- Line: 551
    return p36[1] < p37[1];
end;

local function append(p38, p39) -- Line: 555
    if p39 then
        table.move(p39, 1, #p39, #p38 + 1, p38);
    end;
end;

function v6.run(p40, p41, p42, p43) -- Line: 561
    -- upvalues: Effect (copy), Type (copy), effect (copy), walk (copy), byOrder (copy)
    local v44 = Effect[p41];
    local v45 = Type[p40.Type];
    local v46 = effect[p40.effect];

    if v45 ~= nil or v46 ~= nil then
        if v44 == nil and v46 == nil then
            return walk(v45, p40, p41, p42, p43);
        end;

        if v44 == nil and v45 == nil then
            return walk(v46, p40, p41, p42, p43);
        end;

        local v47 = {};

        if v44 then
            table.move(v44, 1, #v44, #v47 + 1, v47);
        end;

        if v45 then
            table.move(v45, 1, #v45, #v47 + 1, v47);
        end;

        if v46 then
            table.move(v46, 1, #v46, #v47 + 1, v47);
        end;

        table.sort(v47, byOrder);

        return walk(v47, p40, p41, p42, p43);
    end;

    if v44 then
        return walk(v44, p40, p41, p42, p43);
    end;
end;

function v6.preload() -- Line: 586
    -- upvalues: u3 (copy), u5 (copy), Bench (copy), Effects (copy), u4 (copy), Config (copy)
    for _, v in ipairs(u3) do
        if u5[v] == nil then
            if u5[v] == nil then
                u5[v] = Bench.load(Effects[v], u4[v]) or false;
            end;

            task.wait(Config.PreloadGap);
        end;
    end;
end;

v6.modules = u5;

return v6;