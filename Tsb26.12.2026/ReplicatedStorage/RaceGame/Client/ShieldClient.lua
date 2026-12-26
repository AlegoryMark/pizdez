-- LocalScript: ShieldClient
-- Path: ReplicatedStorage/RaceGame/Client/ShieldClient

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local ItemUse = require(KartShared:WaitForChild("ItemUse"));
local VfxPlayer = require(KartShared:WaitForChild("VfxPlayer"));
local EffectBudget = require(KartShared:WaitForChild("EffectBudget"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local ShieldEvent = KartShared:WaitForChild("ShieldEvent");
local ShieldAssets = RaceGame:WaitForChild("ShieldAssets");
local Shield = ShieldAssets:WaitForChild("Shield");
local Arc = ShieldAssets:WaitForChild("Arc");
local Broken = ShieldAssets:WaitForChild("Broken");
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(1, 0, 0), Vector3.new(-0, -0, -1), Vector3.new(0, 1, 0));
local CFrame_Angles_ret = CFrame.Angles(-0.10471975511965978, 0, 0);
local u1 = CFrame.Angles(0, 0, 0.17453292519943295) * CFrame_Angles_ret;
local Folder = Instance.new("Folder");
Folder.Name = "ShieldEffects";
Folder.Parent = workspace;
local Random_new_ret = Random.new();

local function between(p2) -- Line: 44
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextNumber(p2[1], p2[2]);
end;

local function isMine(p3) -- Line: 48
    -- upvalues: Targeting (copy), LocalPlayer (copy)
    local v4;

    if Targeting.userIdOf(p3) == LocalPlayer.UserId then
        v4 = not Targeting.isBot(p3);
    else
        v4 = false;
    end;

    return v4;
end;

local function tinted(p5) -- Line: 52
    -- upvalues: KartConfig (copy)
    local table_clone_ret = table.clone(p5);
    table_clone_ret.Color = KartConfig.ShieldColor;

    return table_clone_ret;
end;

local function smooth(p6) -- Line: 58
    local math_clamp_ret = math.clamp(p6, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function overshoot(p7, p8) -- Line: 63
    local v9 = math.clamp(p7, 0, 1) - 1;

    return 1 + (p8 + 1) * v9 * v9 * v9 + p8 * v9 * v9;
end;

local u10 = {};

for _, child in Broken:GetChildren() do
    local ShieldSize = KartConfig.ShieldSize;
    local v11 = child.WorldPivot.Position * ShieldSize;
    local v12 = {
        radius = 0.35,
        parts = {},
        offsets = {},
        middle = v11
    };

    for _, child2 in child:GetChildren() do
        local v13 = child2:Clone();
        v13.Size = child2.Size * ShieldSize;
        table.insert(v12.parts, v13);
        table.insert(v12.offsets, child2.CFrame.Rotation + (child2.Position * ShieldSize - v11));
    end;

    table.insert(u10, v12);
end;

local function groundParams() -- Line: 82
    -- upvalues: Folder (copy), Karts (copy), Players (copy), CollectionService (copy), Targeting (copy)
    local v14 = { Folder, Karts };

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v14, v.Character);
        end;
    end;

    for _, v in CollectionService:GetTagged(Targeting.DummyTag) do
        table.insert(v14, v);
    end;

    for _, v in { "SledWreckEffects", "LightningEffects", "InkEffects", "IceEffects", "IceCubeEffects", "IceCubes" } do
        local v15 = workspace:FindFirstChild(v);

        if v15 then
            table.insert(v14, v15);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v14;
    RaycastParams_new_ret.RespectCanCollide = true;

    return RaycastParams_new_ret;
end;

local u16 = {};

local function removeBit(p17) -- Line: 107
    -- upvalues: u16 (copy)
    for _, v in u16[p17].parts do
        v:Destroy();
    end;

    table.remove(u16, p17);
end;

local function flatOn(p18, p19) -- Line: 114
    local Normal = p19.Normal;
    local v20 = p18.RightVector - Normal * p18.RightVector:Dot(Normal);

    if v20.Magnitude < 0.01 then
        v20 = p18.LookVector - Normal * p18.LookVector:Dot(Normal);
    end;

    local v21;

    if p18.UpVector:Dot(Normal) >= 0 then
        v21 = Normal;
    else
        v21 = -Normal;
    end;

    return CFrame.fromMatrix(p19.Position + Normal * 0.1, v20.Unit, v21);
end;

local function stepBits(p22, p23, p24) -- Line: 124
    -- upvalues: u16 (copy), KartConfig (copy), flatOn (copy), Random_new_ret (copy)
    for i = #u16, 1, -1 do
        local v25, v26;
        local v27 = 0;

        while true do
            if v27 == 0 then
                v27 = -1;
                v26 = u16[i];

                if v26.landed then
                    v27 = 1;
                    continue;
                end;

                v26.age = v26.age + p22;
                v26.velocity = v26.velocity - Vector3.new(0, 1, 0) * KartConfig.ShieldPiecesGravity * p22;
                local v28 = v26.velocity * p22;
                local v29;

                if v28.Y < 0 then
                    v29 = v28 - Vector3.new(0, 1, 0) * v26.radius;
                else
                    v29 = v28;
                end;

                local v30 = workspace:Raycast(v26.cframe.Position, v29, v26.params);

                if v30 then
                    if v26.bounced then
                        local cframe = v26.cframe;
                        local v31 = flatOn(v26.cframe, v30);
                        v26.landed = 0;
                        v26.from = cframe;
                        v26.flat = v31;
                        local ShieldPiecesLieFor = KartConfig.ShieldPiecesLieFor;
                        v26.lieFor = Random_new_ret:NextNumber(ShieldPiecesLieFor[1], ShieldPiecesLieFor[2]);
                        v25 = i;
                    else
                        v26.bounced = true;
                        v26.velocity = (v26.velocity - 2 * v26.velocity:Dot(v30.Normal) * v30.Normal) * 0.42;
                        v26.spin = v26.spin * 0.5;
                        v26.cframe = v26.cframe.Rotation + v30.Position + v30.Normal * (v26.radius + 0.05);
                        v25 = i;
                    end;

                    v27 = 2;
                    continue;
                end;

                v26.cframe = (v26.cframe + v28) * CFrame.fromAxisAngle(v26.axis, v26.spin * p22);

                if v26.age <= 4 then
                    v25 = i;
                    v27 = 2;
                    continue;
                end;

                v25 = i;

                for _, v in u16[i].parts do
                    v:Destroy();
                end;

                table.remove(u16, v25);
                v27 = 4;
                continue;
            elseif v27 == 1 then
                v27 = -1;
                v26.landed = v26.landed + p22;
                local from = v26.from;
                local flat = v26.flat;
                local math_clamp_ret = math.clamp(v26.landed / 0.09, 0, 1);
                v26.cframe = from:Lerp(flat, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
                local v32 = (v26.landed - v26.lieFor) / KartConfig.ShieldPiecesFadeTime;

                if v32 >= 1 then
                    v27 = 3;
                    continue;
                end;

                if v32 > 0 then
                    v25 = i;

                    for _, v in v26.parts do
                        v.Transparency = v32 * v32;
                    end;
                else
                    v25 = i;
                end;

                v27 = 2;
                continue;
            elseif v27 == 2 then
                v27 = -1;

                for i2, v in v26.parts do
                    table.insert(p23, v);
                    table.insert(p24, v26.cframe * v26.offsets[i2]);
                end;

                v27 = 4;
                continue;
            elseif v27 == 3 then
                v27 = -1;
                v25 = i;

                for _, v in u16[i].parts do
                    v:Destroy();
                end;

                table.remove(u16, v25);
                v27 = 4;
                continue;
            elseif v27 == 4 then
                v27 = -1;
                break;
            else
                break;
            end;
        end;
    end;
end;

local u33 = {};

local function make(p34, p35) -- Line: 170
    -- upvalues: Random_new_ret (copy), Shield (copy), Arc (copy)
    local Part = Instance.new("Part");
    Part.Name = "ShieldRing";
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    local Model = Instance.new("Model");
    Model.Name = "Shields";
    local v36 = {
        show = 1,
        out = false,
        up = Vector3.new(0, 1, 0),
        target = p34,
        start = p35,
        since = p35,
        hub = Part,
        model = Model,
        shields = {},
        cframes = {},
        turn = Random_new_ret:NextNumber(0, 6.283185307179586)
    };

    for i = 1, 3 do
        local v37 = Shield:Clone();
        v37.Parent = Model;
        local Attachment = Instance.new("Attachment");
        local Attachment2 = Instance.new("Attachment");
        Attachment.Name = "Near" .. i;
        Attachment2.Name = "Far" .. i;
        Attachment.Parent = Part;
        Attachment2.Parent = Part;
        local v38 = Arc:Clone();
        v38.Attachment0 = Attachment;
        v38.Attachment1 = Attachment2;
        v38.Parent = Part;
        v36.shields[i] = {
            faded = -1,
            part = v37,
            angle = (i - 1) / 3 * 6.283185307179586,
            near = Attachment,
            far = Attachment2,
            arc = v38
        };
        local _ = i;
    end;

    return v36;
end;

local function setOut(p39, p40) -- Line: 208
    -- upvalues: Folder (copy)
    if p39.out == p40 then
        return;
    end;

    p39.out = p40;
    local v41;

    if p40 then
        v41 = Folder;
    else
        v41 = nil;
    end;

    p39.hub.Parent = v41;
    local v42;

    if p40 then
        v42 = Folder;
    else
        v42 = nil;
    end;

    p39.model.Parent = v42;
end;

local function remove(p43) -- Line: 217
    -- upvalues: u33 (copy)
    u33[p43.target] = nil;
    p43.hub:Destroy();
    p43.model:Destroy();
end;

local function floatIn(p44) -- Line: 223
    -- upvalues: KartConfig (copy)
    local v45 = 1 - math.clamp(p44, 0, 1);
    local v46 = v45 * v45 * v45;
    local v47 = -KartConfig.ShieldInTurn * 6.283185307179586 * v46;
    local ShieldRadius = KartConfig.ShieldRadius;
    local v48 = KartConfig.ShieldInRadius - 1;
    local v49 = math.clamp(p44, 0, 1) - 1;

    return v47, ShieldRadius * (1 + v48 * (1 - (1 + 1.9 * v49 * v49 * v49 + 0.9 * v49 * v49))), KartConfig.ShieldInHeight * v46;
end;

local math_rad_ret = math.rad(KartConfig.ShieldTrail);
local u50 = math.tan(math_rad_ret / 4) * 1.3333333333333333;

local function fadedArc(p51) -- Line: 234
    -- upvalues: Arc (copy)
    local v52 = {};

    for _, v in Arc.Transparency.Keypoints do
        table.insert(v52, NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * p51));
    end;

    return NumberSequence.new(v52);
end;

local function step(p53, p54, p55, p56, p57, p58) -- Line: 242
    -- upvalues: KartConfig (copy), u1 (copy), CFrame_fromMatrix_ret (copy), Shield (copy), CFrame_Angles_ret (copy), math_rad_ret (copy), u50 (copy), Arc (copy), fadedArc (copy)
    p53.up = p53.up:Lerp(p54.CFrame.UpVector, 1 - math.exp(-7 * p56));
    p53.turn = (p53.turn + KartConfig.ShieldSpin * 6.283185307179586 * p56) % 6.283185307179586;
    local Unit = p53.up.Unit;
    local v59 = Unit:Cross(Vector3.new(0, 0, 1));
    local v60 = p55 / KartConfig.ShieldTiltTime * 6.283185307179586 % 6.283185307179586;
    local CFrame_fromMatrix_ret2 = CFrame.fromMatrix(p54.Position + Unit * KartConfig.ShieldHeight, v59.Magnitude <= 0.01 and Vector3.new(1, 0, 0) or v59.Unit, Unit);
    local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
    local math_cos_ret = math.cos(v60);
    local math_sin_ret = math.sin(v60);
    local v61 = CFrame_fromMatrix_ret2 * CFrame_fromAxisAngle(Vector3.new(math_cos_ret, 0, math_sin_ret), (math.rad(KartConfig.ShieldTilt))) * CFrame.Angles(0, p53.turn, 0);
    table.insert(p57, p53.hub);
    table.insert(p58, v61);
    local math_clamp_ret = math.clamp(p53.show, 0, 1);
    local v62 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

    for i, v in p53.shields do
        local v63 = (p55 - p53.since - (i - 1) * KartConfig.ShieldInStagger) / KartConfig.ShieldInTime;
        local v64 = 1 - math.clamp(v63, 0, 1);
        local v65 = v64 * v64 * v64;
        local v66 = -KartConfig.ShieldInTurn * 6.283185307179586 * v65;
        local ShieldRadius = KartConfig.ShieldRadius;
        local v67 = KartConfig.ShieldInRadius - 1;
        local v68 = math.clamp(v63, 0, 1) - 1;
        local v69 = ShieldRadius * (1 + v67 * (1 - (1 + 1.9 * v68 * v68 * v68 + 0.9 * v68 * v68))) * (0.4 + 0.6 * v62);
        local v70 = KartConfig.ShieldInHeight * v65 + math.sin(p55 * 2.1 + i * 2) * KartConfig.ShieldBob;
        local ShieldSize = KartConfig.ShieldSize;
        local v71 = math.clamp(v63 / 0.6, 0, 1) - 1;
        local v72 = ShieldSize * math.max(1 + 2.2 * v71 * v71 * v71 + 1.2 * v71 * v71, 0) * v62;
        local math_clamp_ret2 = math.clamp(v63, 0, 1);
        local v73 = (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)) * 3.141592653589793;
        local v74 = v61 * CFrame.Angles(0, v.angle + v66, 0) * CFrame.new(0, v70, -v69) * CFrame.Angles(0, v73, 0) * u1 * CFrame_fromMatrix_ret;
        p53.cframes[i] = v74;
        local v75 = Shield.Size * math.max(v72, 0.01);

        if math.abs(v.part.Size.X - v75.X) > 0.002 then
            v.part.Size = v75;
        end;

        table.insert(p57, v.part);
        table.insert(p58, v74);
        local v76 = v63 - 0.12;
        local v77 = 1 - math.clamp(v76, 0, 1);
        local v78 = v77 * v77 * v77;
        local _ = -KartConfig.ShieldInTurn * 6.283185307179586 * v78;
        local ShieldRadius2 = KartConfig.ShieldRadius;
        local v79 = KartConfig.ShieldInRadius - 1;
        local v80 = math.clamp(v76, 0, 1) - 1;
        local v81 = KartConfig.ShieldInHeight * v78;
        local v82 = ShieldRadius2 * (1 + v79 * (1 - (1 + 1.9 * v80 * v80 * v80 + 0.9 * v80 * v80))) * (0.4 + 0.6 * v62);
        local v83 = Shield.Size.X * v72;
        local math_cos_ret2 = math.cos(v73);
        local v84 = v83 * math.abs(math_cos_ret2);
        local v85 = v.angle + v66 - 0.22 * v84 / v69;
        v.near.CFrame = CFrame.Angles(0, v85, 0) * CFrame.new(0, v70, 0.15 - v69) * CFrame_Angles_ret;
        v.far.CFrame = CFrame.Angles(0, v85 - math_rad_ret, 0) * CFrame.new(0, v81, -v82);
        local arc = v.arc;
        v.arc.CurveSize0 = u50 * v69;
        arc.CurveSize1 = u50 * v82;
        local v86 = Arc.Width0 * math.clamp(v72 / KartConfig.ShieldSize, 0, 1);

        if math.abs(v.arc.Width0 - v86) > 0.01 then
            v.arc.Width0 = v86;
        end;

        local math_clamp_ret3 = math.clamp((v63 - 0.15) / 0.5, 0, 1);
        local v87 = math.round(math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3) * v62 * 20) / 20;

        if v87 ~= v.faded then
            v.faded = v87;
            v.arc.Transparency = fadedArc(v87);
            v.arc.Enabled = v87 > 0;
        end;
    end;
end;

local function burst(p88, p89) -- Line: 294
    -- upvalues: Targeting (copy), LocalPlayer (copy), CameraShake (copy), KartConfig (copy), ScreenFlash (copy), KartSfx (copy), VfxPlayer (copy), groundParams (copy), u10 (copy), EffectBudget (copy), Random_new_ret (copy), Folder (copy), u16 (copy)
    local target = p88.target;
    local v90;

    if Targeting.userIdOf(target) == LocalPlayer.UserId then
        v90 = not Targeting.isBot(target);
    else
        v90 = false;
    end;

    if v90 then
        CameraShake.add(KartConfig.ShieldBreakShake);
        local flash = ScreenFlash.flash;
        local table_clone_ret = table.clone(KartConfig.ShieldBreakFlash);
        table_clone_ret.Color = KartConfig.ShieldColor;
        flash(table_clone_ret);
    end;

    KartSfx.play("ShieldBreak", p89, {
        skip = 0.09
    });

    if not p88.out then
        return;
    end;

    VfxPlayer.play("ShieldBreak", p89, CFrame.new(0, KartConfig.ShieldHeight - 0.4, 0));
    local v91 = p89.Position + p88.up * KartConfig.ShieldHeight;
    local v92 = p89.AssemblyLinearVelocity * KartConfig.ShieldPiecesCarry;
    local v93 = groundParams();
    local v94 = #u10 * EffectBudget.share();
    local math_ceil_ret = math.ceil(v94);
    local math_max_ret = math.max(math_ceil_ret, 1);

    for _, v in p88.cframes do
        local v95 = (v.Position - v91) * Vector3.new(1, 0, 1);
        local v96 = v95.Magnitude <= 0.01 and Vector3.new(1, 0, 0) or v95.Unit;
        local v97 = (Vector3.new(0, 1, 0)):Cross(v96);
        local v98 = v;

        for i = 1, math_max_ret do
            local v99 = u10[i];
            local v100 = v98 * CFrame.new(v99.middle);
            local v101 = {
                age = 0,
                parts = {},
                offsets = v99.offsets,
                cframe = v100
            };
            local ShieldPiecesOutward = KartConfig.ShieldPiecesOutward;
            local v102 = v96 * Random_new_ret:NextNumber(ShieldPiecesOutward[1], ShieldPiecesOutward[2]) + v97 * KartConfig.ShieldPiecesRound + v92;
            local ShieldPiecesUpward = KartConfig.ShieldPiecesUpward;
            v101.velocity = v102 + Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(ShieldPiecesUpward[1], ShieldPiecesUpward[2]) + (v100.Position - v98.Position) * 9;
            v101.axis = Random_new_ret:NextUnitVector();
            local ShieldPiecesSpin = KartConfig.ShieldPiecesSpin;
            v101.spin = Random_new_ret:NextNumber(ShieldPiecesSpin[1], ShieldPiecesSpin[2]);
            v101.params = v93;
            v101.radius = v99.radius;
            local _ = i;

            for i2, v2 in v99.parts do
                local v103 = v2:Clone();
                v103.CFrame = v100 * v99.offsets[i2];
                v103.Parent = Folder;
                v101.parts[i2] = v103;
            end;

            table.insert(u16, v101);
        end;
    end;
end;

local u104 = 0;
RunService.RenderStepped:Connect(function(p105) -- Line: 341, Name: update
    -- upvalues: u33 (copy), u16 (copy), u104 (ref), Targeting (copy), make (copy), KartSfx (copy), LocalPlayer (copy), ScreenFlash (copy), KartConfig (copy), burst (copy), CollectionService (copy), EffectBudget (copy), Folder (copy), step (copy), VfxPlayer (copy), stepBits (copy)
    if not next(u33) and #u16 == 0 then
        if os.clock() < u104 then
            return;
        end;

        u104 = os.clock() + 0.05;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local v106 = {};
    local v107 = {};
    local v108 = {};

    for _, v in Targeting.all() do
        local Attribute = v:GetAttribute("ShieldStart");
        local v109 = u33[v];

        if Attribute or v109 then
            local v110;
            local v109, v110;
            local v111 = 0;

            while true do
                if v111 == 0 then
                    v111 = -1;
                    v107[v] = true;
                    v110 = Targeting.rootOf(v);

                    if Attribute and (not v109 or v109.start ~= Attribute) then
                        v111 = 1;
                        continue;
                    end;

                    if Attribute or v109.dropping then
                        v111 = 2;
                        continue;
                    end;

                    local Attribute2 = v:GetAttribute("ShieldBroke");

                    if not Attribute2 or v109.start > Attribute2 then
                        v109.dropping = true;
                        v111 = 2;
                        continue;
                    end;

                    burst(v109, v110);
                    u33[v109.target] = nil;
                    v109.hub:Destroy();
                    v109.model:Destroy();
                    v111 = 5;
                    continue;
                elseif v111 == 1 then
                    v111 = -1;

                    if v109 then
                        u33[v109.target] = nil;
                        v109.hub:Destroy();
                        v109.model:Destroy();
                    end;

                    v109 = make(v, Attribute);
                    u33[v] = v109;
                    v109.up = v110.CFrame.UpVector;

                    if ServerTimeNow - Attribute < 0.6 then
                        KartSfx.play("ShieldUp", v110);
                        local v112;

                        if Targeting.userIdOf(v) == LocalPlayer.UserId then
                            v112 = not Targeting.isBot(v);
                        else
                            v112 = false;
                        end;

                        if v112 then
                            local flash = ScreenFlash.flash;
                            local table_clone_ret = table.clone(KartConfig.ShieldUpFlash);
                            table_clone_ret.Color = KartConfig.ShieldColor;
                            flash(table_clone_ret);
                        end;
                    else
                        v109.pulsed = true;
                    end;

                    v111 = 2;
                    continue;
                elseif v111 == 2 then
                    v111 = -1;

                    if not (v109.dropping or (v:GetAttribute("Boulder") or CollectionService:HasTag(v, "SledWrecked"))) then
                        if v109.show < 1 then
                            if v109.show <= 0 then
                                v109.since = ServerTimeNow;
                                v109.show = 1;
                            else
                                v109.show = math.min(v109.show + p105 / KartConfig.ShieldAwayTime, 1);
                            end;
                        end;

                        v111 = 3;
                        continue;
                    end;

                    v109.show = math.max(v109.show - p105 / KartConfig.ShieldAwayTime, 0);

                    if v109.show <= 0 then
                        v111 = 4;
                        continue;
                    end;

                    v111 = 3;
                    continue;
                elseif v111 == 3 then
                    v111 = -1;
                    local v113 = EffectBudget.near(v110.Position, KartConfig.EffectRange);

                    if v109.out ~= v113 then
                        v109.out = v113;
                        local v114;

                        if v113 then
                            v114 = Folder;
                        else
                            v114 = nil;
                        end;

                        v109.hub.Parent = v114;
                        local v115;

                        if v113 then
                            v115 = Folder;
                        else
                            v115 = nil;
                        end;

                        v109.model.Parent = v115;
                    end;

                    if v109.out then
                        step(v109, v110, ServerTimeNow, p105, v108, v106);

                        if not v109.pulsed and ServerTimeNow - v109.since >= 2 * KartConfig.ShieldInStagger + KartConfig.ShieldInTime * 0.72 then
                            v109.pulsed = true;
                            VfxPlayer.play("ShieldUp", v110, CFrame.new(0, 0.15 - v110.Size.Y / 2, 0));
                        end;
                    end;

                    v111 = 5;
                    continue;
                elseif v111 == 4 then
                    v111 = -1;

                    if v109.dropping then
                        u33[v109.target] = nil;
                        v109.hub:Destroy();
                        v109.model:Destroy();
                    elseif v109.out ~= false then
                        v109.out = false;
                        v109.hub.Parent = nil;
                        v109.model.Parent = nil;
                    end;

                    v111 = 5;
                    continue;
                elseif v111 == 5 then
                    v111 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;

    for i, v in u33 do
        if not v107[i] then
            u33[v.target] = nil;
            v.hub:Destroy();
            v.model:Destroy();
        end;
    end;

    if #u16 > 0 then
        stepBits(p105, v108, v106);
    end;

    if #v108 > 0 then
        workspace:BulkMoveTo(v108, v106, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end);

function ItemUse.handlers.Shield(p116) -- Line: 430
    -- upvalues: ShieldEvent (copy)
    ShieldEvent:FireServer();

    return true;
end;

local u117 = {};

local function hook(u118) -- Line: 436
    -- upvalues: u117 (copy), ShieldEvent (copy)
    if u118:IsA("Tool") and (u118:GetAttribute("Shield") and not u117[u118]) then
        u117[u118] = true;
        u118.Activated:Connect(function() -- Line: 439
            -- upvalues: ShieldEvent (ref)
            ShieldEvent:FireServer();
        end);
        u118.Destroying:Connect(function() -- Line: 442
            -- upvalues: u117 (ref), u118 (copy)
            u117[u118] = nil;
        end);
    end;
end;

LocalPlayer.CharacterAdded:Connect(function(p119) -- Line: 447, Name: watchCharacter
    -- upvalues: hook (copy)
    p119.ChildAdded:Connect(hook);

    for _, child in p119:GetChildren() do
        hook(child);
    end;
end);

if LocalPlayer.Character then
    local Character = LocalPlayer.Character;
    Character.ChildAdded:Connect(hook);

    for _, child in Character:GetChildren() do
        hook(child);
    end;
end;