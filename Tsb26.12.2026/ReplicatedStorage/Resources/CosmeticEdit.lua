-- ModuleScript: CosmeticEdit
-- Path: ReplicatedStorage/Resources/CosmeticEdit

-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local RunService = game:GetService("RunService");
local u1 = {};
local u2 = { "Beam", "ParticleEmitter", "Trail", "Light" };

local function num(p3) -- Line: 8
    local v4 = tonumber(p3);

    return (not v4 or v4 ~= v4) and 0 or v4;
end;

local function round(p5, p6) -- Line: 16
    return math.floor(p5 / p6 + 0.5) * p6;
end;

local function isEffect(p7) -- Line: 20
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2) do
        if p7:IsA(v) then
            return true;
        end;
    end;

    return false;
end;

local function isAsh(p8) -- Line: 29
    local v9 = p8:GetAttribute("EditColor") or p8.Color;

    if typeof(v9) == "ColorSequence" then
        v9 = v9.Keypoints[1].Value or v9;
    end;

    if typeof(v9) ~= "Color3" then
        return false;
    end;

    local _, v10, v11 = v9:ToHSV();
    local v12;

    if v10 <= 0.05 then
        v12 = v11 < 0.5;
    else
        v12 = false;
    end;

    return v12;
end;

local function optionList(p13) -- Line: 39
    if p13 then
        p13 = p13.Edit;
    end;

    return p13 and (type(p13.Options) == "table" and p13.Options) or {};
end;

local function hasOption(p14, p15) -- Line: 44
    if p14 then
        p14 = p14.Edit;
    end;

    for _, v in ipairs(p14 and type(p14.Options) == "table" and (p14.Options or {}) or {}) do
        if v[2] == p15 then
            return true;
        end;
    end;

    return false;
end;

local function paintList(p16) -- Line: 53
    if p16 then
        p16 = p16.Edit;
    end;

    return p16 and (type(p16.Paint) == "table" and p16.Paint) or {};
end;

local function shiftColor(p17, p18, p19) -- Line: 58
    local v20, v21, v22 = p18:ToHSV();
    local v23, v24, v25 = p17:ToHSV();
    local v26, v27, v28 = p19:ToHSV();
    local Color3_fromHSV = Color3.fromHSV;

    if v21 > 0 then
        v27 = math.clamp(v27 * v24 / v21, 0, 1) or v27;
    end;

    if v22 > 0 then
        v28 = math.clamp(v28 * v25 / v22, 0, 1) or v28;
    end;

    return Color3_fromHSV((v26 + v23 - v20) % 1, v27, v28);
end;

function u1.recolor(p29, p30, p31) -- Line: 65
    -- upvalues: shiftColor (copy)
    if typeof(p29) ~= "ColorSequence" then
        return shiftColor(p29, p30, p31);
    end;

    local v32 = {};

    for _, v in ipairs(p29.Keypoints) do
        table.insert(v32, ColorSequenceKeypoint.new(v.Time, shiftColor(v.Value, p30, p31)));
    end;

    return ColorSequence.new(v32);
end;

local function hueColor(p33, p34, p35) -- Line: 76
    local _, v36, v37 = p34:ToHSV();
    local _, v38, v39 = p33:ToHSV();
    local v40, v41, v42 = p35:ToHSV();
    local Color3_fromHSV = Color3.fromHSV;

    if v36 > 0 then
        v41 = math.clamp(v41 * v38 / v36, 0, 1) or v41;
    end;

    if v37 > 0 then
        v42 = math.clamp(v42 * v39 / v37, 0, 1) or v42;
    end;

    return Color3_fromHSV(v40, v41, v42);
end;

local function hueValue(p43, p44, p45) -- Line: 83
    -- upvalues: hueColor (copy)
    if typeof(p43) ~= "ColorSequence" then
        return hueColor(p43, p44, p45);
    end;

    local v46 = {};

    for _, v in ipairs(p43.Keypoints) do
        table.insert(v46, ColorSequenceKeypoint.new(v.Time, hueColor(v.Value, p44, p45)));
    end;

    return ColorSequence.new(v46);
end;

function u1.colored(p47) -- Line: 94
    if typeof(p47) == "ColorSequence" then
        p47 = p47.Keypoints[1].Value or p47;
    end;

    local v48;

    if typeof(p47) == "Color3" then
        v48 = select(2, p47:ToHSV()) > 0.05;
    else
        v48 = false;
    end;

    return v48;
end;

local function tintColor(p49, p50, p51) -- Line: 99
    local Color3_new = Color3.new;
    local v52 = p49.R * p51.R / math.max(p50.R, 0.001);
    local math_clamp_ret = math.clamp(v52, 0, 1);
    local v53 = p49.G * p51.G / math.max(p50.G, 0.001);
    local math_clamp_ret2 = math.clamp(v53, 0, 1);
    local v54 = p49.B * p51.B / math.max(p50.B, 0.001);

    return Color3_new(math_clamp_ret, math_clamp_ret2, (math.clamp(v54, 0, 1)));
end;

local function tintValue(p55, p56, p57) -- Line: 107
    -- upvalues: tintColor (copy)
    if typeof(p55) ~= "ColorSequence" then
        return tintColor(p55, p56, p57);
    end;

    local v58 = {};

    for _, v in ipairs(p55.Keypoints) do
        table.insert(v58, ColorSequenceKeypoint.new(v.Time, tintColor(v.Value, p56, p57)));
    end;

    return ColorSequence.new(v58);
end;

local function mirror(p59) -- Line: 118
    local Components, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70 = p59:GetComponents();

    return CFrame.new(-Components, v60, v61, v62, -v63, -v64, -v65, v66, v67, -v68, v69, v70);
end;

local function mirrorAttachment(p71) -- Line: 123
    local Components, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82 = p71:GetComponents();

    return CFrame.new(-Components, v72, v73, -v74, -v75, v76, v77, v78, -v79, v80, v81, -v82);
end;

function u1.row(p83, p84) -- Line: 128
    for _, v in ipairs(p83) do
        if v[1] == p84 then
            return v;
        end;
    end;

    return nil;
end;

function u1.read(u85, p86) -- Line: 137
    -- upvalues: HttpService (copy)
    local success, result = pcall(function() -- Line: 138
        -- upvalues: HttpService (ref), u85 (copy)
        return HttpService:JSONDecode(u85 or "{}");
    end);

    if success then
        if type(result) == "table" then
            success = result[p86];
        else
            success = false;
        end;
    end;

    return type(success) == "table" and success and success or {};
end;

function u1.limits(p87) -- Line: 145
    local v88 = p87 and p87.Edit or {};
    local v89 = typeof(v88.Move) == "Vector3" and (v88.Move or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local v90 = typeof(v88.Turn) == "Vector3" and (v88.Turn or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

    return (typeof(v88.MoveMin) == "Vector3" and v88.MoveMin or -v89):Min(v89), v89, -v90, v90;
end;

local function within(p91, p92, p93) -- Line: 153
    local v94 = tonumber(p91.X);
    local math_clamp_ret = math.clamp((not v94 or v94 ~= v94) and 0 or v94, p92.X, p93.X);
    local v95 = tonumber(p91.Y);
    local math_clamp_ret2 = math.clamp((not v95 or v95 ~= v95) and 0 or v95, p92.Y, p93.Y);
    local v96 = tonumber(p91.Z);
    local math_clamp_ret3 = math.clamp((not v96 or v96 ~= v96) and 0 or v96, p92.Z, p93.Z);

    return Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
end;

function u1.clamp(p97, p98, p99, p100, p101, p102) -- Line: 157
    -- upvalues: u1 (copy)
    local v103;

    if p97 then
        v103 = p97.Edit;
    else
        v103 = p97;
    end;

    local v104 = {};

    if not v103 then
        return v104;
    end;

    local v105, v106, v107, v108 = u1.limits(p97);

    if typeof(p98) == "Vector3" then
        local v109 = tonumber(p98.X);
        local math_clamp_ret = math.clamp((not v109 or v109 ~= v109) and 0 or v109, v105.X, v106.X);
        local v110 = tonumber(p98.Y);
        local math_clamp_ret2 = math.clamp((not v110 or v110 ~= v110) and 0 or v110, v105.Y, v106.Y);
        local v111 = tonumber(p98.Z);
        local math_clamp_ret3 = math.clamp((not v111 or v111 ~= v111) and 0 or v111, v105.Z, v106.Z);
        local Vector3_new_ret = Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);

        if Vector3_new_ret.Magnitude > 0.0001 then
            v104.m = { math.floor(Vector3_new_ret.X / 0.001 + 0.5) * 0.001, math.floor(Vector3_new_ret.Y / 0.001 + 0.5) * 0.001, math.floor(Vector3_new_ret.Z / 0.001 + 0.5) * 0.001 };
        end;
    end;

    if typeof(p99) == "Vector3" then
        local v112 = tonumber(p99.X);
        local math_clamp_ret = math.clamp((not v112 or v112 ~= v112) and 0 or v112, v107.X, v108.X);
        local v113 = tonumber(p99.Y);
        local math_clamp_ret2 = math.clamp((not v113 or v113 ~= v113) and 0 or v113, v107.Y, v108.Y);
        local v114 = tonumber(p99.Z);
        local math_clamp_ret3 = math.clamp((not v114 or v114 ~= v114) and 0 or v114, v107.Z, v108.Z);
        local Vector3_new_ret = Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);

        if Vector3_new_ret.Magnitude > 0.001 then
            v104.r = { math.floor(Vector3_new_ret.X / 0.1 + 0.5) * 0.1, math.floor(Vector3_new_ret.Y / 0.1 + 0.5) * 0.1, math.floor(Vector3_new_ret.Z / 0.1 + 0.5) * 0.1 };
        end;
    end;

    if v103.Color and typeof(p100) == "Color3" then
        v104.c = { math.floor(p100.R * 255 + 0.5), math.floor(p100.G * 255 + 0.5), (math.floor(p100.B * 255 + 0.5)) };
    end;

    if type(p101) == "table" then
        local v115 = {};
        local v116;

        if p97 then
            v116 = p97.Edit;
        else
            v116 = p97;
        end;

        for _, v in ipairs(v116 and type(v116.Options) == "table" and (v116.Options or {}) or {}) do
            if p101[v[2]] == true then
                v115[v[2]] = true;
            end;
        end;

        if next(v115) then
            v104.o = v115;
        end;
    end;

    if type(p102) == "table" then
        local v117 = {};

        if p97 then
            p97 = p97.Edit;
        end;

        for _, v in ipairs(p97 and type(p97.Paint) == "table" and (p97.Paint or {}) or {}) do
            local v118 = p102[v[1]];

            if typeof(v118) == "Color3" then
                v117[v[1]] = { math.floor(v118.R * 255 + 0.5), math.floor(v118.G * 255 + 0.5), (math.floor(v118.B * 255 + 0.5)) };
            end;
        end;

        if next(v117) then
            v104.p = v117;
        end;
    end;

    return v104;
end;

function u1.values(p119) -- Line: 205
    local v120;

    if p119 then
        v120 = p119.m;
    else
        v120 = p119;
    end;

    local v121;

    if p119 then
        v121 = p119.r;
    else
        v121 = p119;
    end;

    local v122;

    if p119 then
        v122 = p119.c;
    else
        v122 = p119;
    end;

    local v123;

    if p119 then
        v123 = p119.o;
    else
        v123 = p119;
    end;

    if p119 then
        p119 = p119.p;
    end;

    local v124;

    if type(v120) == "table" then
        local v125 = tonumber(v120[1]);
        local v126 = tonumber(v120[2]);
        local v127 = tonumber(v120[3]);
        v124 = Vector3.new((not v125 or v125 ~= v125) and 0 or v125, (not v126 or v126 ~= v126) and 0 or v126, (not v127 or v127 ~= v127) and 0 or v127) or Vector3.new(0, 0, 0);
    else
        v124 = Vector3.new(0, 0, 0);
    end;

    local v128;

    if type(v121) == "table" then
        local v129 = tonumber(v121[1]);
        local v130 = tonumber(v121[2]);
        local v131 = tonumber(v121[3]);
        v128 = Vector3.new((not v129 or v129 ~= v129) and 0 or v129, (not v130 or v130 ~= v130) and 0 or v130, (not v131 or v131 ~= v131) and 0 or v131) or Vector3.new(0, 0, 0);
    else
        v128 = Vector3.new(0, 0, 0);
    end;

    local v132;

    if type(v122) == "table" then
        local Color3_fromRGB = Color3.fromRGB;
        local v133 = tonumber(v122[1]);
        local math_clamp_ret = math.clamp((not v133 or v133 ~= v133) and 0 or v133, 0, 255);
        local v134 = tonumber(v122[2]);
        local math_clamp_ret2 = math.clamp((not v134 or v134 ~= v134) and 0 or v134, 0, 255);
        local v135 = tonumber(v122[3]);
        v132 = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((not v135 or v135 ~= v135) and 0 or v135, 0, 255))) or nil;
    else
        v132 = nil;
    end;

    local v136 = {};

    if type(v123) == "table" then
        for i, v in pairs(v123) do
            if type(i) == "string" and v == true then
                v136[i] = true;
            end;
        end;
    end;

    local v137 = {};

    if type(p119) == "table" then
        for i, v in pairs(p119) do
            if type(i) == "string" and type(v) == "table" then
                local Color3_fromRGB = Color3.fromRGB;
                local v138 = tonumber(v[1]);
                local math_clamp_ret = math.clamp((not v138 or v138 ~= v138) and 0 or v138, 0, 255);
                local v139 = tonumber(v[2]);
                local math_clamp_ret2 = math.clamp((not v139 or v139 ~= v139) and 0 or v139, 0, 255);
                local v140 = tonumber(v[3]);
                v137[i] = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((not v140 or v140 ~= v140) and 0 or v140, 0, 255)));
            end;
        end;
    end;

    return v124, v128, v132, v136, v137;
end;

local function welds(p141, p142) -- Line: 229
    local v143 = {};

    if not p142 then
        return v143;
    end;

    for _, descendant in ipairs(p141:GetDescendants()) do
        if descendant:IsA("Weld") and (descendant.Part0 == p142 and (descendant.Part1 and (descendant.Part1 == p141 or descendant.Part1:IsDescendantOf(p141)))) then
            table.insert(v143, descendant);
        end;
    end;

    return v143;
end;

function u1.prepare(p144, p145, p146) -- Line: 242
    -- upvalues: welds (copy), u2 (copy)
    local v147 = welds(p144, p145);

    for _, v in ipairs(v147) do
        if v:GetAttribute("EditBase") == nil then
            v:SetAttribute("EditBase", v.C0);
        end;
    end;

    if p144:GetAttribute("EditPivot") == nil and #v147 > 0 then
        local v148 = Vector3.new(0, 0, 0);
        local v149 = 0;

        for _, v in ipairs(v147) do
            local Attribute = v:GetAttribute("EditBase");

            for _, child in ipairs(v.Part1:GetChildren()) do
                if child:IsA("Attachment") then
                    v148 = v148 + (Attribute * child.CFrame).Position;
                    v149 = v149 + 1;
                end;
            end;
        end;

        if v149 == 0 then
            for _, v in ipairs(v147) do
                if v.Part1.Transparency < 1 then
                    v148 = v148 + v:GetAttribute("EditBase").Position;
                    v149 = v149 + 1;
                end;
            end;
        end;

        p144:SetAttribute("EditPivot", v149 > 0 and v148 / v149 or v147[1]:GetAttribute("EditBase").Position);
    end;

    if p146 then
        for _, v in ipairs(v147) do
            for _, descendant in ipairs(v.Part1:GetDescendants()) do
                if descendant:IsA("Attachment") and descendant:GetAttribute("EditAttach") == nil then
                    descendant:SetAttribute("EditAttach", descendant.CFrame);

                    if typeof(descendant:GetAttribute("SwayMin")) == "Vector3" and typeof(descendant:GetAttribute("SwayMax")) == "Vector3" then
                        descendant:SetAttribute("EditSwayMin", descendant:GetAttribute("SwayMin"));
                        descendant:SetAttribute("EditSwayMax", descendant:GetAttribute("SwayMax"));
                    end;
                end;
            end;
        end;
    end;

    for _, descendant in ipairs(p144:GetDescendants()) do
        local v150 = descendant;
        local v151 = false;

        for _, v in ipairs(u2) do
            if v150:IsA(v) then
                v151 = true;
                break;
            end;
        end;

        if v151 and v150:GetAttribute("EditColor") == nil then
            v150:SetAttribute("EditColor", v150.Color);
        end;
    end;

    return v147;
end;

local function syncPair(p152, p153) -- Line: 291
    local v154 = {};
    local v155 = {};

    for _, v in ipairs(p152) do
        if v.Part1:GetAttribute("EditPair") then
            table.insert(v154, v);
        else
            table.insert(v155, v);
        end;
    end;

    if not p153 then
        for _, v in ipairs(v154) do
            v.Part1:Destroy();
        end;

        return v155, {};
    end;

    if #v154 > 0 then
        return p152, {};
    end;

    local table_clone_ret = table.clone(v155);
    local v156 = {};

    for _, v in ipairs(v155) do
        local Part1 = v.Part1;
        local v157 = Part1:Clone();
        v157.Name = Part1.Name .. "Pair";
        v157:SetAttribute("EditPair", true);
        local v158 = v;
        local v159 = nil;

        for _, descendant in ipairs(v157:GetDescendants()) do
            if descendant:IsA("Weld") and descendant.Part1 == v157 then
                v159 = descendant;
                break;
            end;
        end;

        if not v159 then
            v159 = v158:Clone();
            v159.Part1 = v157;
            v159.Parent = v157;
        end;

        table.insert(table_clone_ret, v159);
        table.insert(v156, { v157, Part1.Parent });
    end;

    return table_clone_ret, v156;
end;

local function place(p160, p161, p162, p163) -- Line: 333
    -- upvalues: RunService (copy)
    local v164 = p161 * p160:GetAttribute("EditBase");

    if p162 then
        local Components, v165, v166, v167, v168, v169, v170, v171, v172, v173, v174, v175 = v164:GetComponents();
        v164 = CFrame.new(-Components, v165, v166, v167, -v168, -v169, -v170, v171, v172, -v173, v174, v175) or v164;
    end;

    p160.C0 = v164;

    if not p163 then
        return;
    end;

    local v176 = RunService:IsServer();

    for _, descendant in ipairs(p160.Part1:GetDescendants()) do
        local v177 = descendant:IsA("Attachment") and descendant:GetAttribute("EditAttach");

        if typeof(v177) == "CFrame" then
            if p162 then
                local Components, v178, v179, v180, v181, v182, v183, v184, v185, v186, v187, v188 = v177:GetComponents();
                v177 = CFrame.new(-Components, v178, v179, -v180, -v181, v182, v183, v184, -v185, v186, v187, -v188) or v177;
            end;

            local Attribute = descendant:GetAttribute("EditSwayMin");
            local Attribute2 = descendant:GetAttribute("EditSwayMax");
            local v189;

            if typeof(Attribute) == "Vector3" then
                v189 = typeof(Attribute2) == "Vector3";
            else
                v189 = false;
            end;

            if v189 then
                if p162 then
                    descendant:SetAttribute("SwayMin", (Vector3.new(-Attribute2.X, Attribute.Y, Attribute.Z)));
                    descendant:SetAttribute("SwayMax", (Vector3.new(-Attribute.X, Attribute2.Y, Attribute2.Z)));
                else
                    descendant:SetAttribute("SwayMin", Attribute);
                    descendant:SetAttribute("SwayMax", Attribute2);
                end;

                descendant:SetAttribute("SwayMirror", p162 or nil);
                descendant:SetAttribute("SwayRest", v177.Position);
            end;

            if v189 and not v176 then
                v177 = CFrame.new(descendant.Position) * v177.Rotation;
            end;

            if descendant.CFrame ~= v177 then
                descendant.CFrame = v177;
            end;
        end;
    end;
end;

function u1.templates(p190) -- Line: 367
    local v191 = {};

    for _, child in ipairs(p190:GetChildren()) do
        if child:IsA("SurfaceAppearance") and string.sub(child.Name, 1, 16) == "EditPaintSurface" then
            table.insert(v191, child);
        end;
    end;

    return v191;
end;

local function templateFor(p192, p193) -- Line: 377
    local v194 = p192:FindFirstChild("EditPaintSurface_" .. p193.Name) or p192:FindFirstChild("EditPaintSurface");

    if not (v194 and (v194:IsA("SurfaceAppearance") and v194)) then
        v194 = nil;
    end;

    return v194;
end;

local function syncPaint(p195, p196) -- Line: 382
    local EditPaintStore = p195:FindFirstChild("EditPaintStore");

    for _, descendant in ipairs(p195:GetDescendants()) do
        if descendant:IsA("MeshPart") and descendant:GetAttribute("EditPaintable") then
            local v197 = p195:FindFirstChild("EditPaintSurface_" .. descendant.Name) or p195:FindFirstChild("EditPaintSurface");

            if not (v197 and (v197:IsA("SurfaceAppearance") and v197)) then
                v197 = nil;
            end;

            local v198 = descendant:FindFirstChildOfClass("SurfaceAppearance");

            if p196 and (v197 and (v198 and not v198:GetAttribute("EditPaint"))) then
                if not EditPaintStore then
                    EditPaintStore = Instance.new("Folder");
                    EditPaintStore.Name = "EditPaintStore";
                    EditPaintStore.Parent = p195;
                end;

                v198:SetAttribute("EditPaintPart", descendant.Name);
                v198.Parent = EditPaintStore;
                local v199 = v197:Clone();
                v199.Name = "SurfaceAppearance";
                v199:SetAttribute("EditPaint", true);
                v199.Parent = descendant;
            elseif not p196 and (v198 and (v198:GetAttribute("EditPaint") and EditPaintStore)) then
                local v200 = descendant;

                for _, child in ipairs(EditPaintStore:GetChildren()) do
                    if child:GetAttribute("EditPaintPart") == v200.Name then
                        v198:Destroy();
                        child:SetAttribute("EditPaintPart", nil);
                        child.Parent = v200;
                        break;
                    end;
                end;
            end;
        end;
    end;
end;

local function scopeMap(p201) -- Line: 414
    local v202 = {};
    local v203 = nil;

    if p201 then
        p201 = p201.Edit;
    end;

    for _, v in ipairs(p201 and type(p201.Paint) == "table" and (p201.Paint or {}) or {}) do
        if type(v.Parts) == "table" then
            local v204 = v;

            for _, v2 in ipairs(v.Parts) do
                v202[v2] = v202[v2] or {};
                table.insert(v202[v2], v204);
            end;
        elseif v[2] == "Fx" then
            v203 = v;
        end;
    end;

    return v202, v203;
end;

local function regionOf(p205, p206, p207) -- Line: 429
    if not next(p206) then
        return nil;
    end;

    while p207 do
        local v208 = p206[p207.Name];

        if v208 then
            return v208;
        end;

        if p207 == p205 then
            break;
        end;

        p207 = p207.Parent;
    end;

    return nil;
end;

local function shownTransparency(p209) -- Line: 447
    local Attribute = p209:GetAttribute("EditShownT");

    if Attribute == nil then
        Attribute = p209.Transparency or Attribute;
    end;

    return Attribute;
end;

local function paintRegion(p210, p211, p212, p213) -- Line: 452
    -- upvalues: u2 (copy), hueValue (copy), u1 (copy)
    if p211[2] == "SA" then
        if p210:IsA("SurfaceAppearance") then
            local Attribute = p210:GetAttribute("EditSAColor");

            if Attribute == nil then
                Attribute = p210.Color;
                p210:SetAttribute("EditSAColor", Attribute);
                p210:SetAttribute("EditSAEmissive", p210.EmissiveTint);
            end;

            p210.Color = p212 or Attribute;
        end;
    elseif p211[2] == "Flat" or p211[2] == "Hue" then
        local v214 = false;

        for _, v in ipairs(u2) do
            if p210:IsA(v) then
                v214 = true;
                break;
            end;
        end;

        if v214 then
            v214 = p210:GetAttribute("EditColor");
        end;

        if v214 ~= nil and v214 ~= false then
            if not p212 then
                p210.Color = v214;

                return;
            end;

            if p211[2] == "Hue" then
                p210.Color = hueValue(v214, p213, p212);

                return;
            end;

            p210.Color = p210:IsA("Light") and p212 and p212 or ColorSequence.new(p212);
        end;
    elseif p210:IsA("BasePart") then
        local Attribute = p210:GetAttribute("EditPartColor");

        if Attribute == nil then
            local Attribute2 = p210:GetAttribute("EditShownT");

            if Attribute2 == nil then
                Attribute2 = p210.Transparency or Attribute2;
            end;

            if Attribute2 < 1 then
                Attribute = p210.Color;
                p210:SetAttribute("EditPartColor", Attribute);
            end;
        end;

        if Attribute ~= nil then
            if p211[2] == "Part" then
                p210.Color = p212 or Attribute;

                return;
            end;

            if p212 then
                Attribute = u1.recolor(Attribute, p213, p212) or Attribute;
            end;

            p210.Color = Attribute;
        end;
    else
        if p211[2] ~= "Part" and p210:IsA("SurfaceAppearance") then
            local Attribute = p210:GetAttribute("EditSAColor");
            local Attribute2 = p210:GetAttribute("EditSAEmissive");

            if Attribute == nil then
                Attribute = p210.Color;
                Attribute2 = p210.EmissiveTint;
                p210:SetAttribute("EditSAColor", Attribute);
                p210:SetAttribute("EditSAEmissive", Attribute2);
            end;

            if p212 then
                Attribute = u1.recolor(Attribute, p213, p212) or Attribute;
            end;

            p210.Color = Attribute;

            if p212 then
                Attribute2 = u1.recolor(Attribute2, p213, p212) or Attribute2;
            end;

            p210.EmissiveTint = Attribute2;

            return;
        end;

        if p211[2] ~= "Part" then
            local v215 = false;

            for _, v in ipairs(u2) do
                if p210:IsA(v) then
                    v215 = true;
                    break;
                end;
            end;

            if v215 then
                local Attribute = p210:GetAttribute("EditColor");

                if Attribute ~= nil then
                    if p212 then
                        Attribute = u1.recolor(Attribute, p213, p212) or Attribute;
                    end;

                    p210.Color = Attribute;
                end;
            end;
        end;
    end;
end;

local function applyHide(p216, p217, p218) -- Line: 504
    -- upvalues: scopeMap (copy), regionOf (copy)
    local v219 = {};
    local v220;

    if p217 then
        v220 = p217.Edit;
    else
        v220 = p217;
    end;

    for _, v in ipairs(v220 and type(v220.Options) == "table" and (v220.Options or {}) or {}) do
        local v221;

        if type(v[2]) == "string" then
            v221 = string.match(v[2], "^Hide:(.+)$");
        else
            v221 = false;
        end;

        if v221 then
            v219[v221] = p218[v[2]] == true;
        end;
    end;

    if not next(v219) then
        return;
    end;

    local v222 = scopeMap(p217);

    for _, descendant in ipairs(p216:GetDescendants()) do
        local v223 = descendant;
        local v224 = nil;

        for _, v in ipairs(regionOf(p216, v222, descendant) or {}) do
            if v219[v[1]] ~= nil then
                v224 = v224 or v219[v[1]];
            end;
        end;

        if v224 ~= nil then
            if v223:IsA("BasePart") then
                local Attribute = v223:GetAttribute("EditShownT");

                if Attribute == nil then
                    Attribute = v223.Transparency;
                    v223:SetAttribute("EditShownT", Attribute);
                end;

                v223.Transparency = v224 and 1 or Attribute;
            elseif v223:IsA("ParticleEmitter") then
                local Attribute = v223:GetAttribute("EditRate");

                if Attribute == nil then
                    Attribute = v223.Rate;
                    v223:SetAttribute("EditRate", Attribute);
                end;

                v223.Rate = v224 and 0 or Attribute;
            elseif v223:IsA("Beam") then
                local Attribute = v223:GetAttribute("EditWidth");

                if Attribute == nil then
                    Attribute = Vector2.new(v223.Width0, v223.Width1);
                    v223:SetAttribute("EditWidth", Attribute);
                end;

                if v224 then
                    v223.Width0 = 0;
                    v223.Width1 = 0;
                else
                    local Y = Attribute.Y;
                    v223.Width0 = Attribute.X;
                    v223.Width1 = Y;
                end;
            elseif v223:IsA("Light") or v223:IsA("Trail") then
                local Attribute = v223:GetAttribute("EditEnabled");

                if Attribute == nil then
                    Attribute = v223.Enabled;
                    v223:SetAttribute("EditEnabled", Attribute);
                end;

                v223.Enabled = not v224 and Attribute;
            end;
        end;
    end;
end;

local function applyPaint(p225, p226, u227, u228) -- Line: 561
    -- upvalues: scopeMap (copy), RunService (copy), syncPaint (copy), regionOf (copy), u2 (copy), paintRegion (copy), u1 (copy), tintValue (copy)
    local v229 = nil;
    local v230 = nil;
    local v231 = nil;
    local v232 = nil;
    local v233 = nil;
    local v234 = nil;
    local v235 = nil;
    local v236 = nil;
    local v237 = false;
    local v238 = false;
    local v239 = nil;
    local v240 = nil;
    local v241 = nil;
    local v242 = nil;
    local v243 = nil;
    local v244 = nil;
    local v245 = nil;
    local v246 = nil;
    local v247 = nil;
    local v248;

    if p226 then
        v248 = p226.Edit;
    else
        v248 = p226;
    end;

    local u249 = v248 and type(v248.Paint) == "table" and (v248.Paint or {}) or {};
    local v250, v251 = scopeMap(p226);

    local function effective(p252) -- Line: 568
        -- upvalues: u228 (copy), u249 (copy), u227 (copy)
        if p252.Follow and not u228["Split:" .. p252[1]] then
            for _, v in ipairs(u249) do
                if v[1] == p252.Follow then
                    return u227[v[1]], v[3];
                end;
            end;
        end;

        return u227[p252[1]], p252[3];
    end;

    for _, v in ipairs(u249) do
        if type(v.Parts) ~= "table" and v[2] ~= "Fx" then
            local v253 = u227[v[1]];
            v237 = v237 or v253 ~= nil;

            if v[2] == "Tint" then
                v229 = v253 or v[3];
            elseif v[2] == "Glow" then
                v230 = v253 or v[3];
                v231 = v[3];
                v238 = v253 ~= nil;
            elseif v[2] == "All" then
                v233 = v[3];
                v232 = v253;
            elseif v[2] == "Set" then
                v235 = v[3];
                v234 = v253;
            elseif v[2] == "Under" then
                v236 = v253 or v[3];
            elseif v[2] == "SetSA" then
                v247 = v[3];
                v246 = v253;
            elseif v[2] == "GrayFx" then
                v243 = v[3];
                v242 = v253;
            elseif v[2] == "ColoredFx" then
                v245 = v[3];
                v244 = v253;
            elseif v[2] == "Breathe" then
                if v240 then
                    v241 = v253 or v[3];
                else
                    v240 = v[3];
                    v239 = v253;
                end;
            end;
        end;
    end;

    if v240 then
        p225:SetAttribute("BreathRef", v240);
        p225:SetAttribute("BreathMain", v239 or v240);
        p225:SetAttribute("BreathAlt", v241 or (v239 or v240));
    end;

    if RunService:IsServer() and (v229 or v230) then
        syncPaint(p225, v237);
    end;

    local Descendants = p225:GetDescendants();

    if p225:IsA("BasePart") then
        table.insert(Descendants, 1, p225);
    end;

    for _, v in ipairs(Descendants) do
        local v254 = regionOf(p225, v250, v);
        local v255, v256;

        if v251 then
            v255 = v;
            v256 = false;

            for _, v2 in ipairs(u2) do
                if v255:IsA(v2) then
                    v256 = true;
                    break;
                end;
            end;
        else
            v255 = v;
            v256 = v251;
        end;

        if v256 and (not v251.Follow or u228["Split:" .. v251[1]]) then
            paintRegion(v255, v251, u227[v251[1]], v251[3]);
        elseif v254 then
            for _, v2 in ipairs(v254) do
                paintRegion(v255, v2, effective(v2));
            end;
        elseif v256 then
            paintRegion(v255, v251, effective(v251));
        elseif v255:IsA("SurfaceAppearance") then
            if v255:GetAttribute("EditPaint") then
                if v229 then
                    v255.Color = v229;
                end;

                if v230 then
                    v255.EmissiveTint = v230;
                end;
            elseif (v233 or (v235 or v247)) and (v255.Parent and v255.Parent:IsA("MeshPart")) then
                local Attribute = v255:GetAttribute("EditSAColor");
                local Attribute2 = v255:GetAttribute("EditSAEmissive");

                if Attribute == nil then
                    Attribute = v255.Color;
                    Attribute2 = v255.EmissiveTint;
                    v255:SetAttribute("EditSAColor", Attribute);
                    v255:SetAttribute("EditSAEmissive", Attribute2);
                end;

                if v247 then
                    v255.Color = v246 or Attribute;
                elseif v235 then
                    v255.Color = v234 or Attribute;
                else
                    if v232 then
                        Attribute = u1.recolor(Attribute, v233, v232) or Attribute;
                    end;

                    v255.Color = Attribute;

                    if v232 then
                        Attribute2 = u1.recolor(Attribute2, v233, v232) or Attribute2;
                    end;

                    v255.EmissiveTint = Attribute2;
                end;
            end;
        elseif v255:IsA("BasePart") then
            if v236 and v255:GetAttribute("EditPaintable") then
                local Attribute = v255:GetAttribute("EditPartColor");

                if Attribute == nil then
                    Attribute = v255.Color;
                    v255:SetAttribute("EditPartColor", Attribute);
                end;

                v255.Color = v237 and v236 and v236 or Attribute;
            elseif v233 or v235 and not v255:FindFirstChildOfClass("SurfaceAppearance") then
                local Attribute = v255:GetAttribute("EditPartColor");

                if Attribute == nil and v255.Transparency < 1 then
                    Attribute = v255.Color;
                    v255:SetAttribute("EditPartColor", Attribute);
                end;

                if Attribute ~= nil then
                    if v235 then
                        v255.Color = v234 or Attribute;
                    else
                        if v232 then
                            Attribute = u1.recolor(Attribute, v233, v232) or Attribute;
                        end;

                        v255.Color = Attribute;
                    end;
                end;
            end;
        else
            local v257, v258;

            if v243 or v245 then
                local v259 = false;

                for _, v2 in ipairs(u2) do
                    if v255:IsA(v2) then
                        v259 = true;
                        break;
                    end;
                end;

                if v259 then
                    local Attribute = v255:GetAttribute("EditColor");

                    if Attribute ~= nil then
                        if u1.colored(Attribute) then
                            if v245 and v244 then
                                Attribute = u1.recolor(Attribute, v245, v244) or Attribute;
                            end;

                            v255.Color = Attribute;
                        else
                            if v243 and v242 then
                                Attribute = tintValue(Attribute, v243, v242) or Attribute;
                            end;

                            v255.Color = Attribute;
                        end;
                    end;
                elseif v231 or (v233 or v240) then
                    v257 = false;

                    for _, v2 in ipairs(u2) do
                        if v255:IsA(v2) then
                            v257 = true;
                            break;
                        end;
                    end;

                    if v257 then
                        v258 = v255:GetAttribute("EditColor");

                        if v258 ~= nil then
                            if v231 then
                                if v238 then
                                    v258 = u1.recolor(v258, v231, v230) or v258;
                                end;

                                v255.Color = v258;
                            elseif v233 then
                                if v232 then
                                    v258 = u1.recolor(v258, v233, v232) or v258;
                                end;

                                v255.Color = v258;
                            elseif u1.colored(v258) then
                                if v239 then
                                    v258 = u1.recolor(v258, v240, v239) or v258;
                                end;

                                v255.Color = v258;
                            end;
                        end;
                    end;
                end;
            elseif v231 or (v233 or v240) then
                v257 = false;

                for _, v2 in ipairs(u2) do
                    if v255:IsA(v2) then
                        v257 = true;
                        break;
                    end;
                end;

                if v257 then
                    v258 = v255:GetAttribute("EditColor");

                    if v258 ~= nil then
                        if v231 then
                            if v238 then
                                v258 = u1.recolor(v258, v231, v230) or v258;
                            end;

                            v255.Color = v258;
                        elseif v233 then
                            if v232 then
                                v258 = u1.recolor(v258, v233, v232) or v258;
                            end;

                            v255.Color = v258;
                        elseif u1.colored(v258) then
                            if v239 then
                                v258 = u1.recolor(v258, v240, v239) or v258;
                            end;

                            v255.Color = v258;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

function u1.apply(p260, p261, p262, p263) -- Line: 700
    -- upvalues: u1 (copy), RunService (copy), syncPair (copy), place (copy), welds (copy), applyHide (copy), applyPaint (copy)
    if not (p260 and (p261 and (p262 and p262.Edit))) then
        return;
    end;

    local v264;

    if p262 then
        v264 = p262.Edit;
    else
        v264 = p262;
    end;

    local v265 = false;

    for _, v in ipairs(v264 and type(v264.Options) == "table" and (v264.Options or {}) or {}) do
        if v[2] == "Pair" then
            v265 = true;
            break;
        end;
    end;

    local v266;

    if v265 then
        v266 = v265;
    else
        local v267;

        if p262 then
            v267 = p262.Edit;
        else
            v267 = p262;
        end;

        v266 = false;

        for _, v in ipairs(v267 and type(v267.Options) == "table" and (v267.Options or {}) or {}) do
            if v[2] == "Mirror" then
                v266 = true;
                break;
            end;
        end;
    end;

    local v268, v269, v270, v271, v272 = u1.values(p263);
    local v273 = u1.prepare(p260, p261, v266);
    local v274 = typeof(p262.Edit.Pivot) == "Vector3" and p262.Edit.Pivot or (p260:GetAttribute("EditPivot") or Vector3.new(0, 0, 0));
    local v275 = CFrame.new(v268) * CFrame.new(v274) * CFrame.Angles(math.rad(v269.X), math.rad(v269.Y), (math.rad(v269.Z))) * CFrame.new(-v274);
    local v276;

    if v265 then
        v276 = v271.Pair == true;
    else
        v276 = v265;
    end;

    local v277;

    if p262 then
        v277 = p262.Edit;
    else
        v277 = p262;
    end;

    local v278 = false;

    for _, v in ipairs(v277 and type(v277.Options) == "table" and (v277.Options or {}) or {}) do
        if v[2] == "Mirror" then
            v278 = true;
            break;
        end;
    end;

    if v278 then
        if v271.Mirror == true then
            v278 = not v276;
        else
            v278 = false;
        end;
    end;

    local v279;

    if v265 and RunService:IsServer() then
        v273, v279 = syncPair(v273, v276);
    else
        v279 = {};
    end;

    for _, v in ipairs(v273) do
        place(v, v275, v.Part1:GetAttribute("EditPair") == true ~= v278, v266);
    end;

    for _, v in ipairs(v279) do
        v[1].Parent = v[2];
    end;

    if type(p262.Edit.Limbs) == "table" and p261.Parent then
        for _, v in ipairs(p262.Edit.Limbs) do
            local v280 = p261.Parent:FindFirstChild(v);

            if v280 and v280 ~= p261 then
                local v281;

                if type(p262.Edit.MirrorLimbs) == "table" then
                    v281 = table.find(p262.Edit.MirrorLimbs, v) ~= nil;
                else
                    v281 = false;
                end;

                local v282;

                if v281 then
                    v282 = Vector3.new(-v268.X, v268.Y, v268.Z) or v268;
                else
                    v282 = v268;
                end;

                local v283;

                if v281 then
                    v283 = Vector3.new(v269.X, -v269.Y, -v269.Z) or v269;
                else
                    v283 = v269;
                end;

                local v284;

                if v281 then
                    v284 = Vector3.new(-v274.X, v274.Y, v274.Z) or v274;
                else
                    v284 = v274;
                end;

                local v285 = CFrame.new(v282) * CFrame.new(v284) * CFrame.Angles(math.rad(v283.X), math.rad(v283.Y), (math.rad(v283.Z))) * CFrame.new(-v284);

                for _, v2 in ipairs((welds(p260, v280))) do
                    if v2:GetAttribute("EditBase") == nil then
                        v2:SetAttribute("EditBase", v2.C0);
                    end;

                    v2.C0 = v285 * v2:GetAttribute("EditBase");
                end;
            end;
        end;
    end;

    if p262.Edit.Color then
        for _, descendant in ipairs(p260:GetDescendants()) do
            local Attribute = descendant:GetAttribute("EditColor");

            if Attribute ~= nil then
                if v270 then
                    descendant.Color = descendant:IsA("Light") and v270 and v270 or ColorSequence.new(v270);
                else
                    descendant.Color = Attribute;
                end;
            end;
        end;
    end;

    local v286;

    if p262 then
        v286 = p262.Edit;
    else
        v286 = p262;
    end;

    local v287 = false;

    for _, v in ipairs(v286 and type(v286.Options) == "table" and (v286.Options or {}) or {}) do
        if v[2] == "Still" then
            v287 = true;
            break;
        end;
    end;

    if v287 then
        p260:SetAttribute("BreathOff", v271.Still == true and true or nil);
    end;

    local v288;

    if p262 then
        v288 = p262.Edit;
    else
        v288 = p262;
    end;

    local v289 = false;

    for _, v in ipairs(v288 and type(v288.Options) == "table" and (v288.Options or {}) or {}) do
        if v[2] == "NoAsh" then
            v289 = true;
            break;
        end;
    end;

    if v289 then
        for _, descendant in ipairs(p260:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local v290 = descendant:GetAttribute("EditColor") or descendant.Color;

                if typeof(v290) == "ColorSequence" then
                    v290 = v290.Keypoints[1].Value or v290;
                end;

                local v291;

                if typeof(v290) == "Color3" then
                    local _, v292, v293 = v290:ToHSV();

                    if v292 <= 0.05 then
                        v291 = v293 < 0.5;
                    else
                        v291 = false;
                    end;
                else
                    v291 = false;
                end;

                if v291 then
                    local Attribute = descendant:GetAttribute("EditRate");

                    if Attribute == nil then
                        Attribute = descendant.Rate;
                        descendant:SetAttribute("EditRate", Attribute);
                    end;

                    descendant.Rate = v271.NoAsh == true and 0 or Attribute;
                end;
            end;
        end;
    end;

    local v294;

    if p262 then
        v294 = p262.Edit;
    else
        v294 = p262;
    end;

    local v295 = false;

    for _, v in ipairs(v294 and type(v294.Options) == "table" and (v294.Options or {}) or {}) do
        if v[2] == "NoBeams" then
            v295 = true;
            break;
        end;
    end;

    if v295 then
        for _, descendant in ipairs(p260:GetDescendants()) do
            if descendant:IsA("Beam") then
                local Attribute = descendant:GetAttribute("EditWidth");

                if Attribute == nil then
                    Attribute = Vector2.new(descendant.Width0, descendant.Width1);
                    descendant:SetAttribute("EditWidth", Attribute);
                end;

                if v271.NoBeams == true then
                    descendant.Width0 = 0;
                    descendant.Width1 = 0;
                else
                    local Y = Attribute.Y;
                    descendant.Width0 = Attribute.X;
                    descendant.Width1 = Y;
                end;
            end;
        end;
    end;

    local v296;

    if p262 then
        v296 = p262.Edit;
    else
        v296 = p262;
    end;

    local v297 = false;

    for _, v in ipairs(v296 and type(v296.Options) == "table" and (v296.Options or {}) or {}) do
        if v[2] == "NoParticles" then
            v297 = true;
            break;
        end;
    end;

    if v297 then
        for _, descendant in ipairs(p260:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local Attribute = descendant:GetAttribute("EditRate");

                if Attribute == nil then
                    Attribute = descendant.Rate;
                    descendant:SetAttribute("EditRate", Attribute);
                end;

                descendant.Rate = v271.NoParticles == true and 0 or Attribute;
            end;
        end;
    end;

    local v298;

    if p262 then
        v298 = p262.Edit;
    else
        v298 = p262;
    end;

    for _, v in ipairs(v298 and type(v298.Options) == "table" and (v298.Options or {}) or {}) do
        local v299;

        if type(v[2]) == "string" then
            v299 = string.match(v[2], "^NoFx:(.+)$");
        else
            v299 = false;
        end;

        if v299 then
            local v300 = v;

            for _, descendant in ipairs(p260:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant.Name == v299 then
                    local Attribute = descendant:GetAttribute("EditRate");

                    if Attribute == nil then
                        Attribute = descendant.Rate;
                        descendant:SetAttribute("EditRate", Attribute);
                    end;

                    descendant.Rate = v271[v300[2]] == true and 0 or Attribute;
                end;
            end;
        end;
    end;

    local v301;

    if p262 then
        v301 = p262.Edit;
    else
        v301 = p262;
    end;

    local v302 = false;

    for _, v in ipairs(v301 and type(v301.Options) == "table" and (v301.Options or {}) or {}) do
        if v[2] == "Float" then
            v302 = true;
            break;
        end;
    end;

    if v302 and (p260:IsA("Model") and p260.PrimaryPart) then
        if v271.Float == true then
            game:GetService("CollectionService"):AddTag(p260.PrimaryPart, "CosmeticFloat");
        else
            game:GetService("CollectionService"):RemoveTag(p260.PrimaryPart, "CosmeticFloat");
        end;
    end;

    local v303;

    if p262 then
        v303 = p262.Edit;
    else
        v303 = p262;
    end;

    local v304 = false;

    for _, v in ipairs(v303 and type(v303.Options) == "table" and (v303.Options or {}) or {}) do
        if v[2] == "Hover" then
            v304 = true;
            break;
        end;
    end;

    if v304 and (p260:IsA("Model") and p260.PrimaryPart) then
        p260.PrimaryPart:SetAttribute("Hover", v271.Hover == true and true or nil);
    end;

    applyHide(p260, p262, v271);
    local v305;

    if p262 then
        v305 = p262.Edit;
    else
        v305 = p262;
    end;

    if #(v305 and type(v305.Paint) == "table" and (v305.Paint or {}) or {}) > 0 then
        applyPaint(p260, p262, v272, v271);
    end;
end;

function u1.awakenAccessory(p306) -- Line: 826
    local v307;

    if type(p306) == "table" and p306[4] == "cosmetic" then
        v307 = not p306.Weapon and p306[1] ~= "Blocky Body";
    else
        v307 = false;
    end;

    return v307;
end;

local u308 = {};

function u1.awakenOnly(u309, p310, p311) -- Line: 831
    -- upvalues: u1 (copy), u308 (copy)
    if type(u309) ~= "string" or (type(p311) ~= "string" or not u1.awakenAccessory(p310)) then
        return false;
    end;

    local v312 = u308[u309];

    if not v312 then
        local success, result = pcall(function() -- Line: 837
            -- upvalues: u309 (copy)
            return game:GetService("HttpService"):JSONDecode(u309);
        end);
        v312 = not (success and (type(result) == "table" and result)) and {} or result;
        table.clear(u308);
        u308[u309] = v312;
    end;

    local v313 = v312[p310[1]];
    local v314;

    if type(v313) == "table" then
        v314 = v313[p311] == true;
    else
        v314 = false;
    end;

    return v314;
end;

return u1;