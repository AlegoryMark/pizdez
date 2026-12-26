-- ModuleScript: Trajectory
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Rocks/Trajectory

-- Decompiled with Potassium's decompiler.

local v1 = {};

local function support(p2, p3, p4, p5) -- Line: 38
    local v6 = p2.XVector:Dot(p4);
    local v7 = math.abs(v6) * p3.X;
    local v8 = p2.YVector:Dot(p4);
    local v9 = v7 + math.abs(v8) * p3.Y;
    local v10 = p2.ZVector:Dot(p4);

    return (v9 + math.abs(v10) * p3.Z) * p5;
end;

local function spinCF(p11, p12, p13) -- Line: 44
    local Magnitude = p12.Magnitude;

    if Magnitude * p13 < 0.0001 then
        return p11;
    end;

    return CFrame.fromAxisAngle(p12 * (1 / Magnitude), Magnitude * p13) * p11;
end;

local function planeCrossTime(p14, p15, p16, p17, p18, p19, p20) -- Line: 56
    local v21 = 0.5 * p16:Dot(p17);
    local v22 = p15:Dot(p17);
    local v23 = p14:Dot(p17) - p18;

    if math.abs(v21) < 1e-6 then
        if math.abs(v22) < 1e-9 then
            return nil;
        end;

        if p20 and v22 > 0 then
            return nil;
        end;

        local v24 = -v23 / v22;

        if v24 >= 0 and v24 <= p19 then
            return v24;
        end;

        return nil;
    end;

    local v25 = v22 * v22 - 4 * v21 * v23;

    if v25 < 0 then
        return nil;
    end;

    local math_sqrt_ret = math.sqrt(v25);

    if p20 then
        local v26 = (-v22 - math_sqrt_ret) / (2 * v21);

        if v26 >= 0 and v26 <= p19 then
            return v26;
        end;

        return nil;
    end;

    local v27 = (-v22 - math_sqrt_ret) / (2 * v21);
    local v28 = (-v22 + math_sqrt_ret) / (2 * v21);

    if v28 >= v27 then
        local v29 = v27;
        v27 = v28;
        v28 = v29;
    end;

    if v28 >= 0 and v28 <= p19 then
        return v28;
    end;

    if v27 >= 0 and v27 <= p19 then
        return v27;
    end;

    return nil;
end;

local function restPose(p30, p31, p32) -- Line: 90
    local v33 = p30.XVector:Dot(p32);
    local v34 = p30.YVector:Dot(p32);
    local v35 = p30.ZVector:Dot(p32);
    local v36 = math.abs(v33) / math.max(p31.X, 0.05);
    local v37 = math.abs(v34) / math.max(p31.Y, 0.05);
    local v38 = math.abs(v35) / math.max(p31.Z, 0.05);
    local v39, v40;

    if v37 <= v36 and v38 <= v36 then
        v39 = p30.XVector * (v33 >= 0 and 1 or -1);
        v40 = p31.X;
    elseif v38 <= v37 then
        v39 = p30.YVector * (v34 >= 0 and 1 or -1);
        v40 = p31.Y;
    else
        v39 = p30.ZVector * (v35 >= 0 and 1 or -1);
        v40 = p31.Z;
    end;

    local v41 = v39:Dot(p32);
    local math_clamp_ret = math.clamp(v41, -1, 1);
    local v42 = v39:Cross(p32);

    if v42.Magnitude > 0.00001 and math_clamp_ret < 0.9999 then
        return CFrame.fromAxisAngle(v42.Unit, (math.acos(math_clamp_ret))) * p30, v40;
    end;

    return p30, v40;
end;

local function seekGround(p43, p44, p45, p46, p47, p48, p49, p50, p51, p52) -- Line: 117
    -- upvalues: support (copy), planeCrossTime (copy)
    local v53 = p43 + p44 * p51 + p45 * (0.5 * p51 * p51);

    while p51 < p52 do
        local math_min_ret = math.min(p51 + 0.5, p52);
        local v54 = p43 + p44 * math_min_ret + p45 * (math_min_ret * 0.5 * math_min_ret);
        local v55 = v54 - v53;

        if v55.Magnitude > 0.0001 then
            local Unit = v55.Unit;
            local v56 = support(p46, p48, Unit, p49);
            local v57 = p50(v53, v55 + Unit * v56);

            if v57 then
                local math_clamp_ret = math.clamp((v57.Position - v53).Magnitude / (v55.Magnitude + v56), 0, 1);
                local v58 = p51 + (math_min_ret - p51) * math_clamp_ret;
                local Magnitude = p47.Magnitude;

                if Magnitude * v58 >= 0.0001 then
                    p46 = CFrame.fromAxisAngle(p47 * (1 / Magnitude), Magnitude * v58) * p46;
                end;

                local v59 = support(p46, p48, v57.Normal, p49);
                local v60 = v57.Position:Dot(v57.Normal) + v59;

                return v57, planeCrossTime(p43, p44, p45, v57.Normal, v60, p52, true) or v58;
            end;

            v53 = v54;
            p51 = math_min_ret;
        else
            v53 = v54;
            p51 = math_min_ret;
        end;
    end;

    return nil, nil;
end;

function v1.ballistic(p61, p62, p63, p64) -- Line: 144
    return {
        impactT = nil,
        hit = nil,
        restT = (1 / 0),
        segs = {
            {
                kind = 1,
                t0 = 0,
                p0 = p61,
                v0 = p62,
                rot0 = p63,
                w = p64
            }
        }
    };
end;

function v1.build(p65, p66, p67, p68, p69, p70, p71, p72, p73, p74, p75) -- Line: 159
    -- upvalues: support (copy), planeCrossTime (copy), seekGround (copy), restPose (copy)
    local v76;

    if p75 == nil then
        v76 = false;
    else
        v76 = p75.offWalls == true;
    end;

    local v77;

    if p75 == nil then
        v77 = false;
    else
        v77 = p75.fromRest == true;
    end;

    local v78;

    if p75 == nil then
        v78 = nil;
    else
        v78 = p75.airTime or nil;
    end;

    local v79 = {};
    local Vector3_new_ret = Vector3.new(0, -p71, 0);
    local v80 = 0;
    local v81 = 0;
    local v82 = {
        impactT = nil,
        hit = nil,
        restT = (1 / 0),
        segs = v79
    };
    local v83 = 0;

    while true do
        if v80 > 3 then
            return v82;
        end;

        local v84 = v80 == 0 and 6 or 4;
        local v85 = math.max(p66.Y, 0) / math.max(p71, 1) * 2 + 1.5;
        local math_min_ret = math.min(v85, 6);
        local v86 = math_min_ret / v84;
        local v87 = p65;
        local v88 = nil;
        local v89 = nil;

        for i = 1, v84 do
            local v90 = i * v86;
            local v91 = v87 + p66 * v90 + Vector3_new_ret * (0.5 * v90 * v90);
            local v92 = v91 - p65;

            if v92.Magnitude > 0.0001 then
                local Unit = v92.Unit;
                local v93 = support(p67, p69, Unit, p70);
                local v94 = p74(p65, v92 + Unit * v93);

                if v94 then
                    local math_clamp_ret = math.clamp((v94.Position - p65).Magnitude / (v92.Magnitude + v93), 0, 1);
                    local v95 = (i - 1) * v86 + v86 * math_clamp_ret;
                    local Magnitude = p68.Magnitude;
                    local v96;

                    if Magnitude * v95 < 0.0001 then
                        v96 = p67;
                    else
                        v96 = CFrame.fromAxisAngle(p68 * (1 / Magnitude), Magnitude * v95) * p67;
                    end;

                    local v97 = support(v96, p69, v94.Normal, p70);
                    local v98 = v94.Position:Dot(v94.Normal) + v97;
                    v89 = planeCrossTime(v87, p66, Vector3_new_ret, v94.Normal, v98, math_min_ret, v77) or v95;
                    v88 = v94;
                    break;
                end;
            end;

            local _ = i;
            p65 = v91;
        end;

        if not (v88 or (not v78 or math_min_ret >= v78 - v83)) then
            v88, v89 = seekGround(v87, p66, Vector3_new_ret, p67, p68, p69, p70, p74, math_min_ret, v78 - v83);
        end;

        if not v88 then
            v79[#v79 + 1] = {
                kind = 1,
                t0 = v83,
                p0 = v87,
                v0 = p66,
                rot0 = p67,
                w = p68
            };

            return v82;
        end;

        local Normal = v88.Normal;
        local v99 = p66 + Vector3_new_ret * v89;
        local Magnitude = p68.Magnitude;
        local v100;

        if Magnitude * v89 < 0.0001 then
            v100 = p67;
        else
            v100 = CFrame.fromAxisAngle(p68 * (1 / Magnitude), Magnitude * v89) * p67;
        end;

        local v101 = support(v100, p69, Normal, p70);
        p65 = v87 + p66 * v89 + Vector3_new_ret * (0.5 * v89 * v89);
        v79[#v79 + 1] = {
            kind = 1,
            t0 = v83,
            p0 = v87,
            v0 = p66,
            rot0 = p67,
            w = p68
        };
        v83 = v83 + v89;

        if not v82.impactT then
            v82.impactT = v83;
            v82.hit = v88;
        end;

        local v102 = v99:Dot(Normal);
        local v103 = v99 - Normal * v102;

        if v76 and (Normal.Y <= 0.3 and v81 < 4) then
            v81 = v81 + 1;
            p66 = v103 * (1 - p73) + Normal * math.max(-v102 * p72, 4);
        else
            if -v102 * p72 <= 6 or (Normal.Y <= 0.3 or v80 >= 3) then
                local Magnitude2 = v103.Magnitude;
                local math_max_ret = math.max(p73 * p71 * 0.5, 10);
                local math_min_ret2 = math.min(Magnitude2 / math_max_ret, 2);
                local v104 = Magnitude2 > 0.001 and v103.Unit or Vector3.new(1, 0, 0);
                local v105, v106 = restPose(v100, p69, Normal);
                local u107 = v88.Position:Dot(Normal);

                local function planeSeat(p108, p109) -- Line: 257
                    -- upvalues: Normal (copy), u107 (copy)
                    return p108 + Normal * (u107 + p109 - p108:Dot(Normal));
                end;

                local v110 = p65 + Normal * (u107 + v101 - p65:Dot(Normal));
                local v111 = v110 + v104 * (Magnitude2 * math_min_ret2 - math_max_ret * 0.5 * math_min_ret2 * math_min_ret2);
                local v112 = v111 + Normal * (u107 + v106 * p70 - v111:Dot(Normal));
                v79[#v79 + 1] = {
                    kind = 2,
                    t0 = v83,
                    dur = math.max(math_min_ret2, 0.15),
                    p0 = v110,
                    p1 = v112,
                    rot0 = v100,
                    rotF = v105
                };
                local v113 = v83 + math.max(math_min_ret2, 0.15);
                v79[#v79 + 1] = {
                    kind = 3,
                    t0 = v113,
                    cf = v105 + v112
                };
                v82.restT = v113;
                v82.restNormal = Normal;

                return v82;
            end;

            v80 = v80 + 1;
            p66 = v103 * (1 - p73) + Normal * (-v102 * p72);
            local v114 = Normal:Cross(v103);

            if v114.Magnitude > 0.0001 and v103.Magnitude > 0.5 then
                p68 = v114.Unit * (v103.Magnitude / math.max(v101, 0.1));
            end;
        end;

        p67 = v100;
    end;
end;

function v1.evaluate(p115, p116, p117) -- Line: 275
    local segs = p115.segs;
    local v118 = segs[1];

    for i = 2, #segs do
        if segs[i].t0 > p116 then
            break;
        end;

        v118 = segs[i];
        local _ = i;
    end;

    if v118.kind ~= 1 then
        if v118.kind ~= 2 then
            return v118.cf;
        end;

        local math_clamp_ret = math.clamp((p116 - v118.t0) / v118.dur, 0, 1);
        local v119 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);

        return v118.rot0:Lerp(v118.rotF, v119) + v118.p0:Lerp(v118.p1, v119);
    end;

    local math_max_ret = math.max(p116 - v118.t0, 0);
    local v120 = v118.p0 + v118.v0 * math_max_ret + Vector3.new(0, -0.5 * p117 * math_max_ret * math_max_ret, 0);
    local rot0 = v118.rot0;
    local w = v118.w;
    local Magnitude = w.Magnitude;

    if Magnitude * math_max_ret >= 0.0001 then
        rot0 = CFrame.fromAxisAngle(w * (1 / Magnitude), Magnitude * math_max_ret) * rot0;
    end;

    return rot0 + v120;
end;

function v1.velocity(p121, p122, p123) -- Line: 296
    local segs = p121.segs;
    local v124 = segs[1];

    for i = 2, #segs do
        if segs[i].t0 > p122 then
            break;
        end;

        v124 = segs[i];
        local _ = i;
    end;

    if v124.kind == 1 then
        local math_max_ret = math.max(p122 - v124.t0, 0);

        return v124.v0 + Vector3.new(0, -p123 * math_max_ret, 0), v124.w;
    end;

    if v124.kind ~= 2 then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0);
    end;

    local math_clamp_ret = math.clamp((p122 - v124.t0) / v124.dur, 0, 1);

    return (v124.p1 - v124.p0) * ((1 - math_clamp_ret) * 2 / v124.dur), Vector3.new(0, 0, 0);
end;

return v1;