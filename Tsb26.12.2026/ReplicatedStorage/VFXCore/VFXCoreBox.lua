-- ModuleScript: VFXCoreBox
-- Path: ReplicatedStorage/VFXCore/VFXCoreBox

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local u5 = {
    PART_BLACKLIST = {
        SpiderLegs = true
    },

    findCharacter = function(p1) -- Line: 35, Name: findCharacter
        for i = 1, 10 do
            if not p1 then
                return nil;
            end;

            if p1:FindFirstChild("Humanoid") and (p1:FindFirstChild("HumanoidRootPart") and not p1:FindFirstChild("FakeHumanoid")) then
                return p1;
            end;

            p1 = p1.Parent;
            local _ = i;
        end;

        return nil;
    end,

    accepts = function(p2, p3) -- Line: 48, Name: accepts
        if not p2 or p2 == p3 then
            return false;
        end;

        local Live = workspace:FindFirstChild("Live");

        if Live and not p2:IsDescendantOf(Live) then
            return false;
        end;

        if p2:FindFirstChild("SoftFrames") then
            return false;
        end;

        if p2:FindFirstChildOfClass("ForceField") then
            return false;
        end;

        local v4 = p2:FindFirstChildOfClass("Humanoid");

        return v4 and v4.Health > 0 and true or false;
    end
};

local function easeAlpha(p6, p7, p8) -- Line: 68
    -- upvalues: TweenService (copy)
    local v9 = p7 or "Linear";
    local v10 = p8 or "Out";

    if v9 == "Linear" then
        return p6;
    end;

    if v9 == "None" or v9 == "Step" then
        return 0;
    end;

    if v9 ~= "Sextic" then
        local v11 = Enum.EasingStyle[v9];

        if v11 then
            return TweenService:GetValue(p6, v11, Enum.EasingDirection[v10] or Enum.EasingDirection.InOut);
        end;

        return p6;
    end;

    if v10 == "In" then
        return p6 ^ 6;
    end;

    if v10 == "Out" then
        return 1 - (1 - p6) ^ 6;
    end;

    if p6 < 0.5 then
        return 32 * p6 ^ 6;
    end;

    return 1 - 32 * (1 - p6) ^ 6;
end;

local function kfBracket(p12, p13) -- Line: 83
    if not p12.__sorted then
        table.sort(p12, function(p14, p15) -- Line: 85
            return (tonumber(p14.t) or 0) < (tonumber(p15.t) or 0);
        end);
        p12.__sorted = true;
    end;

    if p13 <= (tonumber(p12[1].t) or 0) then
        return p12[1], p12[1], 0;
    end;

    local v16 = p12[#p12];

    if (tonumber(v16.t) or 0) <= p13 then
        return v16, v16, 0;
    end;

    for i = 1, #p12 - 1 do
        local v17 = p12[i];
        local v18 = p12[i + 1];
        local v19 = tonumber(v17.t) or 0;
        local v20 = tonumber(v18.t) or 0;

        if v19 <= p13 and p13 <= v20 then
            local v21 = v20 - v19;

            return v17, v18, v21 > 0 and (p13 - v19) / v21 or 0;
        end;

        local _ = i;
    end;

    return v16, v16, 0;
end;

function u5.evalVec(p22, p23, p24, p25) -- Line: 104
    -- upvalues: kfBracket (copy), easeAlpha (copy)
    local v26 = type(p24) == "table" and p24 and p24 or p25;

    if type(p22) ~= "table" or type(p22.keyframes) ~= "table" then
        return v26;
    end;

    local keyframes = p22.keyframes;

    if #keyframes == 0 then
        return v26;
    end;

    if #keyframes == 1 then
        if type(keyframes[1].value) == "table" then
            v26 = keyframes[1].value or v26;
        end;

        return v26;
    end;

    local v27, v28, v29 = kfBracket(keyframes, p23);

    if type(v27.value) == "table" then
        v26 = v27.value or v26;
    end;

    local v30;

    if type(v28.value) == "table" then
        v30 = v28.value or v26;
    else
        v30 = v26;
    end;

    local v31 = easeAlpha(v29, v27.easing, v27.easingDir);

    return {
        x = (v26.x or 0) + ((v30.x or 0) - (v26.x or 0)) * v31,
        y = (v26.y or 0) + ((v30.y or 0) - (v26.y or 0)) * v31,
        z = (v26.z or 0) + ((v30.z or 0) - (v26.z or 0)) * v31
    };
end;

function u5.evalPairedRot(p32, p33) -- Line: 124
    -- upvalues: kfBracket (copy), easeAlpha (copy)
    if type(p32) ~= "table" or type(p32.keyframes) ~= "table" then
        return nil;
    end;

    local keyframes = p32.keyframes;

    if #keyframes == 0 then
        return nil;
    end;

    local v34 = false;

    for _, v in ipairs(keyframes) do
        if type(v.rot) == "table" then
            v34 = true;
            break;
        end;
    end;

    if not v34 then
        return nil;
    end;

    local function rotOf(p35) -- Line: 133
        return type(p35.rot) == "table" and p35.rot or {
            x = 0,
            y = 0,
            z = 0
        };
    end;

    if #keyframes == 1 then
        local v36 = keyframes[1];

        return type(v36.rot) == "table" and v36.rot or {
            x = 0,
            y = 0,
            z = 0
        };
    end;

    local v37, v38, v39 = kfBracket(keyframes, p33);
    local v40 = type(v37.rot) == "table" and (v37.rot or {
        x = 0,
        y = 0,
        z = 0
    }) or {
        x = 0,
        y = 0,
        z = 0
    };
    local v41 = type(v38.rot) == "table" and (v38.rot or {
        x = 0,
        y = 0,
        z = 0
    }) or {
        x = 0,
        y = 0,
        z = 0
    };
    local v42 = easeAlpha(v39, v37.easing, v37.easingDir);

    return {
        x = (v40.x or 0) + ((v41.x or 0) - (v40.x or 0)) * v42,
        y = (v40.y or 0) + ((v41.y or 0) - (v40.y or 0)) * v42,
        z = (v40.z or 0) + ((v41.z or 0) - (v40.z or 0)) * v42
    };
end;

function u5.base(p43, p44) -- Line: 151
    local v45 = nil;
    local v46 = p44:FindFirstChild("HumanoidRootPart") or p44.PrimaryPart;

    if p43.subPath and p43.subPath ~= "" then
        for i in tostring(p43.subPath):gmatch("[^%.]+") do
            if p44 then
                p44 = p44:FindFirstChild(i);
            end;
        end;

        if p44 then
            if p44:IsA("BasePart") then
                v46 = p44;
            elseif p44:IsA("Attachment") or p44:IsA("Bone") then
                v45 = p44.WorldCFrame;

                if p44.Parent and p44.Parent:IsA("BasePart") then
                    v46 = p44.Parent or v46;
                end;
            end;
        end;
    end;

    if not v45 then
        if not v46 then
            return nil, nil;
        end;

        v45 = v46.CFrame;
    end;

    return v45, v46;
end;

function u5.compose(p47, p48, p49, p50) -- Line: 182
    -- upvalues: u5 (copy)
    if not p48 then
        return nil;
    end;

    local v51, v52 = u5.base(p47, p48);

    if not v51 then
        return nil;
    end;

    local v53 = p49 or 0;
    local v54 = u5.evalVec(p47.offsetTrack, v53, p47.offset, {
        x = 0,
        y = 0,
        z = 0
    });
    local v55 = u5.evalVec(p47.rotationTrack, v53, p47.rotation, {
        x = 0,
        y = 0,
        z = 0
    });

    if type(p47.rotationTrack) ~= "table" or not p47.rotationTrack.animated then
        v55 = u5.evalPairedRot(p47.offsetTrack, v53) or v55;
    end;

    local v56 = u5.evalVec(p47.sizeTrack, v53, p47.size, {
        x = 4,
        y = 4,
        z = 4
    });
    local v57 = tonumber(v54.x) or 0;
    local v58 = tonumber(v54.y) or 0;
    local v59 = tonumber(v54.z) or 0;
    local v60 = tonumber(v56.x) or 4;
    local v61 = tonumber(v56.y) or 4;
    local v62 = tonumber(v56.z) or 4;
    local v63 = tonumber(p50);

    if v63 and (v63 ~= 1 and (v63 > 0 and v63 < (1 / 0))) then
        v57 = v57 * v63;
        v58 = v58 * v63;
        v59 = v59 * v63;
        v60 = v60 * v63;
        v61 = v61 * v63;
        v62 = v62 * v63;
    end;

    local CFrame_new_ret = CFrame.new(v57, v58, v59);
    local CFrame_fromEulerAnglesXYZ = CFrame.fromEulerAnglesXYZ;
    local v64 = tonumber(v55.x) or 0;
    local math_rad_ret = math.rad(v64);
    local v65 = tonumber(v55.y) or 0;
    local math_rad_ret2 = math.rad(v65);
    local v66 = tonumber(v55.z) or 0;
    local v67 = CFrame_new_ret * CFrame_fromEulerAnglesXYZ(math_rad_ret, math_rad_ret2, (math.rad(v66)));
    local math_max_ret = math.max(0.01, v60);
    local math_max_ret2 = math.max(0.01, v61);
    local math_max_ret3 = math.max(0.01, v62);
    local Vector3_new_ret = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);

    return v51 * v67, Vector3_new_ret, v52, v67;
end;

function u5.collect(p68, p69, p70, p71) -- Line: 221
    -- upvalues: u5 (copy)
    local v72 = p71 or {};

    for _, v in ipairs(p68) do
        if not (u5.PART_BLACKLIST[v.Name] or v.Parent and v.Parent:FindFirstChild("WEAPON")) then
            local v73 = u5.findCharacter(v);

            if v73 and (not p70[v73] and u5.accepts(v73, p69)) then
                p70[v73] = true;
                v72[#v72 + 1] = v73;
            end;
        end;
    end;

    return v72;
end;

function u5.sortClosest(p74, p75) -- Line: 239
    if #p74 < 2 then
        return p74;
    end;

    local v76;

    if p75 then
        v76 = p75:FindFirstChild("HumanoidRootPart") or p75.PrimaryPart;
    else
        v76 = p75;
    end;

    local v77 = v76 and v76.Position;

    if v77 then
        p75 = v77;
    elseif p75 then
        p75 = p75:GetPivot().Position;
    end;

    if not p75 then
        return p74;
    end;

    local u78 = {};

    for _, v in ipairs(p74) do
        local v79 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;
        u78[v] = ((v79 and v79.Position or v:GetPivot().Position) - p75).Magnitude;
    end;

    table.sort(p74, function(p80, p81) -- Line: 249
        -- upvalues: u78 (copy)
        return (u78[p80] or 0) < (u78[p81] or 0);
    end);

    return p74;
end;

function u5.contains(p82, p83, p84, p85) -- Line: 257
    local v86 = p85 or 0;
    local v87 = p82:PointToObjectSpace(p84);
    local v88 = p83.X * 0.5 + v86;
    local v89 = p83.Y * 0.5 + v86;
    local v90 = p83.Z * 0.5 + v86;
    local v91;

    if math.abs(v87.X) <= v88 and math.abs(v87.Y) <= v89 then
        v91 = math.abs(v87.Z) <= v90;
    else
        v91 = false;
    end;

    return v91;
end;

return u5;