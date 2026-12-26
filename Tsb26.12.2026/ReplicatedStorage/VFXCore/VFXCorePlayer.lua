-- ModuleScript: VFXCorePlayer
-- Path: ReplicatedStorage/VFXCore/VFXCorePlayer

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local u3 = {
    Version = 42,
    EmitScale = 1,
    Warnings = false,

    _clampScale = function(p1) -- Line: 67, Name: _clampScale
        local v2 = tonumber(p1);

        if v2 == nil or (v2 ~= v2 or (v2 <= 0 or v2 == (1 / 0))) then
            return nil;
        end;

        return math.clamp(v2, 0.01, 100);
    end
};

local function num(p4, p5) -- Line: 77
    local v6 = tonumber(p4);

    if v6 ~= nil and v6 then
        p5 = v6;
    end;

    return p5;
end;

local function _(p7, p8, p9, p10) -- Line: 79
    if typeof(p7) == "Vector3" then
        return p7;
    end;

    if type(p7) ~= "table" then
        return Vector3.new(p8 or 0, p9 or 0, p10 or 0);
    end;

    local v11 = tonumber(p7.x);
    local v12 = tonumber(p7.y);
    local v13 = tonumber(p7.z);

    return Vector3.new((v11 == nil or not v11) and (p8 or 0) or v11, (v12 == nil or not v12) and (p9 or 0) or v12, (v13 == nil or not v13) and (p10 or 0) or v13);
end;

local function parseVec(p14, p15, p16, p17) -- Line: 85
    local v18, v19, v20 = tostring(p14 or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");

    if not v18 then
        return Vector3.new(p15 or 0, p16 or 0, p17 or 0);
    end;

    local v21 = tonumber(v18) or 0;
    local v22 = tonumber(v19) or 0;
    local v23 = tonumber(v20) or 0;

    return Vector3.new(v21, v22, v23);
end;

local function parseRange(p24) -- Line: 92
    local v25, v26 = tostring(p24 or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v27 = tonumber(v25);
    local v28 = tonumber(v26);

    if not (v27 and v28) then
        return nil;
    end;

    if v28 >= v27 then
        local v29 = v27;
        v27 = v28;
        v28 = v29;
    end;

    return v28, v27;
end;

local function parseCF12(p30) -- Line: 102
    local v31 = {};

    for i in tostring(p30 or ""):gmatch("-?[%d%.eE+-]+") do
        v31[#v31 + 1] = tonumber(i);

        if #v31 == 12 then
            break;
        end;
    end;

    if #v31 == 12 then
        local success, result = pcall(CFrame.new, unpack(v31));

        if success then
            return result;
        end;
    end;

    return nil;
end;

local function warnOnce(p32, p33, p34) -- Line: 115
    -- upvalues: u3 (copy)
    p32._warned = p32._warned or {};

    if not p32._warned[p33] then
        p32._warned[p33] = true;

        if not u3.Warnings then
            return;
        end;

        if type(p34) == "function" then
            p34 = p34();
        end;

        warn("[VFXCore] " .. p34);
    end;
end;

local TweenService = game:GetService("TweenService");
local u35 = {
    Linear = Enum.EasingStyle.Linear,
    Sine = Enum.EasingStyle.Sine,
    Back = Enum.EasingStyle.Back,
    Quad = Enum.EasingStyle.Quad,
    Cubic = Enum.EasingStyle.Cubic,
    Quart = Enum.EasingStyle.Quart,
    Quint = Enum.EasingStyle.Quint,
    Expo = Enum.EasingStyle.Exponential,
    Exponential = Enum.EasingStyle.Exponential,
    Circ = Enum.EasingStyle.Circular,
    Circular = Enum.EasingStyle.Circular,
    Bounce = Enum.EasingStyle.Bounce,
    Elastic = Enum.EasingStyle.Elastic
};
local u36 = {};
local u37 = {};
local u38 = {
    linear = true
};

local function easeResolve(p39, p40) -- Line: 153
    -- upvalues: u38 (copy), u35 (copy)
    local v41 = tostring(p39 or "Linear");

    if v41 == "Linear" or (v41 == "None" or v41 == "Step") then
        return u38;
    end;

    local v42 = tostring(p40 or "Out");

    if v41 == "Sextic" then
        return {
            sextic = v42 == "In" and 1 or (v42 == "InOut" and 2 or 3)
        };
    end;

    local Out = Enum.EasingDirection.Out;

    if v42 == "In" then
        Out = Enum.EasingDirection.In;
    elseif v42 == "InOut" then
        Out = Enum.EasingDirection.InOut;
    end;

    return {
        es = u35[v41] or Enum.EasingStyle.Quad,
        ed = Out
    };
end;

local function easeKind(p43, p44) -- Line: 166
    -- upvalues: easeResolve (copy), u37 (copy), u36 (copy)
    if p43 ~= p43 or p44 ~= p44 then
        return easeResolve(p43, p44);
    end;

    local v45;

    if p43 == nil then
        v45 = u37;
    else
        v45 = p43;
    end;

    local v46 = u36[v45];

    if not v46 then
        v46 = {};
        u36[v45] = v46;
    end;

    local v47;

    if p44 == nil then
        v47 = u37;
    else
        v47 = p44;
    end;

    local v48 = v46[v47];

    if not v48 then
        v48 = easeResolve(p43, p44);
        v46[v47] = v48;
    end;

    return v48;
end;

local function ease(p49, p50, p51) -- Line: 185
    -- upvalues: easeKind (copy), TweenService (copy)
    local math_clamp_ret = math.clamp(p49, 0, 1);
    local v52 = easeKind(p50, p51);

    if v52.linear then
        return math_clamp_ret;
    end;

    local sextic = v52.sextic;

    if not sextic then
        return TweenService:GetValue(math_clamp_ret, v52.es, v52.ed);
    end;

    if sextic == 1 then
        return math_clamp_ret ^ 6;
    end;

    if sextic ~= 2 then
        return 1 - (1 - math_clamp_ret) ^ 6;
    end;

    if math_clamp_ret < 0.5 then
        return 32 * math_clamp_ret ^ 6;
    end;

    return 1 - 32 * (1 - math_clamp_ret) ^ 6;
end;

local u57 = {
    sorted = function(p53) -- Line: 208, Name: sorted
        local v54;

        if p53 then
            v54 = p53.keyframes;
        else
            v54 = p53;
        end;

        if not v54 or #v54 == 0 then
            return nil;
        end;

        if not p53._rtSorted then
            table.sort(v54, function(p55, p56) -- Line: 212
                return (p55.t or 0) < (p56.t or 0);
            end);
            p53._rtSorted = true;
        end;

        return v54;
    end
};

function u57.step(p58, p59) -- Line: 221
    -- upvalues: u57 (copy)
    local v60 = u57.sorted(p58);

    if not v60 then
        return nil;
    end;

    if p59 <= (v60[1].t or 0) then
        return v60[1].value;
    end;

    local value = v60[1].value;

    for _, v in ipairs(v60) do
        if (v.t or 0) > p59 then
            break;
        end;

        value = v.value;
    end;

    return value;
end;

local function lerpV(p61, p62, p63) -- Line: 232
    if type(p61) == "table" and type(p62) == "table" then
        return {
            x = (p61.x or 0) + ((p62.x or 0) - (p61.x or 0)) * p63,
            y = (p61.y or 0) + ((p62.y or 0) - (p61.y or 0)) * p63,
            z = (p61.z or 0) + ((p62.z or 0) - (p61.z or 0)) * p63
        };
    end;

    local v64 = tonumber(p61) or 0;

    return v64 + ((tonumber(p62) or 0) - v64) * p63;
end;

function u57.eval(p65, p66) -- Line: 245
    -- upvalues: u57 (copy), lerpV (copy), ease (copy)
    local v67 = u57.sorted(p65);

    if not v67 then
        return nil;
    end;

    if #v67 == 1 then
        return v67[1].value;
    end;

    if p66 <= (v67[1].t or 0) then
        return v67[1].value;
    end;

    if (v67[#v67].t or 0) <= p66 then
        return v67[#v67].value;
    end;

    for i = 1, #v67 - 1 do
        local v68 = v67[i];
        local v69 = v67[i + 1];

        if (v68.t or 0) <= p66 and p66 <= (v69.t or 0) then
            local v70 = (v69.t or 0) - (v68.t or 0);

            return lerpV(v68.value, v69.value, ease(v70 > 0 and ((p66 - (v68.t or 0)) / v70 or 0) or 0, v68.easing, v68.easingDir));
        end;

        local _ = i;
    end;

    return v67[#v67].value;
end;

function u57.evalRot(p71, p72) -- Line: 263
    -- upvalues: u57 (copy), lerpV (copy), ease (copy)
    local v73 = u57.sorted(p71);

    if not v73 then
        return nil;
    end;

    local v74 = false;

    for _, v in ipairs(v73) do
        if type(v.rot) == "table" then
            v74 = true;
            break;
        end;
    end;

    if not v74 then
        return nil;
    end;

    local function rotOf(p75, p76) -- Line: 271
        local v77 = type(p75.rot) == "table" and p75.rot or (p76 and (type(p76.rot) == "table" and p76.rot) or nil);

        return v77 and {
            x = v77.x or 0,
            y = v77.y or 0,
            z = v77.z or 0
        } or {
            x = 0,
            y = 0,
            z = 0
        };
    end;

    if #v73 == 1 then
        return rotOf(v73[1]);
    end;

    if p72 <= (v73[1].t or 0) then
        return rotOf(v73[1], v73[2]);
    end;

    if (v73[#v73].t or 0) <= p72 then
        return rotOf(v73[#v73], v73[#v73 - 1]);
    end;

    for i = 1, #v73 - 1 do
        local v78 = v73[i];
        local v79 = v73[i + 1];

        if (v78.t or 0) <= p72 and p72 <= (v79.t or 0) then
            local v80 = (v79.t or 0) - (v78.t or 0);
            local v81 = v80 > 0 and ((p72 - (v78.t or 0)) / v80 or 0) or 0;

            return lerpV(rotOf(v78, v79), rotOf(v79, v78), ease(v81, v78.easing, v78.easingDir));
        end;

        local _ = i;
    end;

    return rotOf(v73[#v73], v73[#v73 - 1]);
end;

local function evalProp(p82, p83, p84) -- Line: 292
    -- upvalues: u57 (copy)
    local v85 = p82[p83 .. "Track"];

    if v85 and v85.animated then
        local v86 = u57.eval(v85, p84);

        if v86 ~= nil then
            return v86;
        end;
    end;

    return p82[p83];
end;

local u90 = {
    subPath = function(p87, p88) -- Line: 307, Name: subPath
        for i in tostring(p88 or ""):gmatch("[^/>]+") do
            local v89 = i:match("^%s*(.-)%s*$");

            if #v89 > 0 and p87 then
                p87 = p87:FindFirstChild(v89);
            end;
        end;

        return p87;
    end
};

local function blockLabel(p91) -- Line: 323
    local customName = p91.customName;

    if type(customName) == "string" and customName ~= "" then
        return customName;
    end;

    return tostring(p91.name or "");
end;

local function blockBinding(p92, p93) -- Line: 341
    if type(p93.refs) ~= "table" then
        return nil;
    end;

    local customName = p92.customName;

    if type(customName) ~= "string" or customName == "" then
        customName = tostring(p92.name or "");
    end;

    if customName == "" then
        return nil;
    end;

    local v94 = p93.refs[customName];

    if type(v94) == "string" or typeof(v94) == "Instance" then
        return v94;
    end;

    return nil;
end;

local function toCF(u95) -- Line: 353
    if u95 == nil then
        return nil;
    end;

    local v96 = typeof(u95);

    if v96 == "CFrame" then
        return u95;
    end;

    if v96 == "Vector3" then
        return CFrame.new(u95);
    end;

    if v96 ~= "table" then
        if v96 == "Instance" then
            if u95:IsA("BasePart") then
                return u95.CFrame;
            end;

            if u95:IsA("Attachment") then
                return u95.WorldCFrame;
            end;

            local v97 = u95:IsA("Model") and (u95.PrimaryPart or (u95:FindFirstChild("HumanoidRootPart") or u95:FindFirstChildWhichIsA("BasePart")));

            if v97 then
                return v97.CFrame;
            end;
        end;

        return nil;
    end;

    if #u95 >= 12 then
        local success, result = pcall(CFrame.new, unpack(u95, 1, 12));

        if success then
            return result;
        end;
    end;

    if #u95 == 3 then
        local success, result = pcall(function() -- Line: 366
            -- upvalues: u95 (copy)
            return CFrame.new(u95[1], u95[2], u95[3]);
        end);

        if success then
            return result;
        end;
    end;

    local v98 = u95.x or u95.X;
    local v99 = u95.y or u95.Y;
    local v100 = u95.z or u95.Z;

    if type(v98) == "number" and (type(v99) == "number" and type(v100) == "number") then
        return CFrame.new(v98, v99, v100);
    end;

    return nil;
end;

function u90.resolve(p101, p102, p103, p104, p105) -- Line: 389
    -- upvalues: toCF (copy), u90 (copy), warnOnce (copy)
    local v106 = (p104 or 0) + 1;

    if v106 > 5 then
        return nil;
    end;

    local referenceTarget = p101.referenceTarget;
    local v107 = nil;

    if type(referenceTarget) == "table" then
        local name = referenceTarget.name;
        local refs = p102.refs;

        if refs then
            if name then
                refs = p102.refs[name];
            else
                refs = name;
            end;
        end;

        if typeof(refs) == "Instance" then
            v107 = refs;
        elseif refs == nil or (type(refs) == "string" or not toCF(refs)) then
            if referenceTarget.kind == "block" and (referenceTarget.id and (p103 and p103.blockById)) then
                local v108 = p103.blockById[tostring(referenceTarget.id)];

                if v108 and v108 ~= p101 then
                    v107 = u90.resolve(v108, p102, p103, v106, p105);
                end;
            elseif referenceTarget.kind == "rig" or referenceTarget.path == "__anchor__" then
                v107 = p102.character;
            elseif p102.character and name then
                v107 = p102.character:FindFirstChild(name, true);
            end;
        else
            v107 = nil;
        end;
    elseif p102.character then
        v107 = p102.character;
    end;

    local v109 = p101.refSubPath == nil and "" or (tostring(p101.refSubPath) or "");
    local v110;

    if type(p102.refs) == "table" then
        local customName = p101.customName;

        if type(customName) ~= "string" or customName == "" then
            customName = tostring(p101.name or "");
        end;

        if customName == "" then
            v110 = nil;
        else
            v110 = p102.refs[customName];

            if type(v110) ~= "string" and typeof(v110) ~= "Instance" then
                v110 = nil;
            end;
        end;
    else
        v110 = nil;
    end;

    local customName = p101.customName;

    if type(customName) ~= "string" or customName == "" then
        customName = tostring(p101.name or "");
    end;

    if typeof(v110) == "Instance" then
        v107 = v110;
        v109 = "";
    elseif type(v110) == "string" then
        v109 = v110;
    end;

    if v107 and v109 ~= "" then
        local v111 = u90.subPath(v107, v109);

        if v111 then
            v107 = v111;
        elseif p103 then
            local v112 = "sub:" .. tostring(p101.id or customName);

            if not (p103._warned and p103._warned[v112]) then
                local v113 = {};
                local v114 = {};

                for _, child in ipairs(v107:GetChildren()) do
                    if child:IsA("Model") or (child:IsA("Folder") or (child:IsA("Tool") or child:IsA("Accessory"))) then
                        v113[#v113 + 1] = child.Name;
                    else
                        v114[#v114 + 1] = child.Name;
                    end;
                end;

                warnOnce(p103, v112, ("block \'%s\': Ref Sub Path \'%s\'%s not found under %s -- using the rig root.\n    models there: %s\n    other children: %s\n    Fix: handle:bind(%q, \"<path under the rig>\") right after play(), or refs = { [%q] = \"<path>\" } in play()."):format(customName, v109, type(v110) == "string" and " (from :bind)" or "", v107:GetFullName(), #v113 > 0 and table.concat(v113, ", ") or "none", #v114 > 0 and table.concat(v114, ", ") or "none", customName, customName));
            end;
        end;
    end;

    if v107 and (v107:IsA("Model") and not p105) then
        v107 = v107.PrimaryPart or (v107:FindFirstChild("HumanoidRootPart") or v107:FindFirstChildWhichIsA("BasePart"));
    end;

    return v107;
end;

local function deepCopy(p115) -- Line: 473
    -- upvalues: deepCopy (copy)
    if type(p115) ~= "table" then
        return p115;
    end;

    local v116 = {};

    for i, v in pairs(p115) do
        v116[i] = deepCopy(v);
    end;

    return v116;
end;

local function activeWL(p117) -- Line: 483
    -- upvalues: u3 (copy)
    if p117 then
        p117 = p117.whitelist;
    end;

    if type(p117) == "table" and #p117 > 0 then
        return p117;
    end;

    local DefaultWhitelist = u3.DefaultWhitelist;

    if type(DefaultWhitelist) == "table" and #DefaultWhitelist > 0 then
        return DefaultWhitelist;
    end;

    return nil;
end;

local function wlOverride(p118) -- Line: 499
    -- upvalues: u3 (copy)
    if p118 and p118.whitelistOverride ~= nil then
        return p118.whitelistOverride == true;
    end;

    return u3.WhitelistOverride == true;
end;

local u119 = nil;

local function groundProject(u120, p121, p122, p123) -- Line: 521
    -- upvalues: u119 (ref), warnOnce (copy)
    local v124 = u120.groundAnchor ~= false;

    if v124 and (p122 and (p122._groundCF and p122._groundCF[u120])) then
        return p122._groundCF[u120];
    end;

    if not v124 and (p122 and p122._groundMemo) then
        local v125 = p122._groundMemo[u120];

        if v125 and v125.base == p123 then
            return v125.cf;
        end;
    end;

    local v126 = u120.groundDir or {
        x = 0,
        y = -1,
        z = 0
    };
    local v127 = tonumber(v126.x);
    local v128 = tonumber(v126.y);
    local v129 = tonumber(v126.z);
    local Vector3_new_ret = Vector3.new((v127 == nil or not v127) and 0 or v127, (v128 == nil or not v128) and -1 or v128, (v129 == nil or not v129) and 0 or v129);
    local v130;

    if Vector3_new_ret.Magnitude > 1e-6 then
        local groundDirRelative = u120.groundDirRelative;

        if groundDirRelative == nil and true or groundDirRelative then
            Vector3_new_ret = p123:VectorToWorldSpace(Vector3_new_ret);
        end;

        if Vector3_new_ret.Magnitude > 1e-6 then
            local math_max_ret = math.max(p122 and (p122.scale or 1) or 1, 1);
            local v131 = tonumber(u120.rayLift);
            local v132 = math.max((v131 == nil or not v131) and 0 or v131, 0) * math_max_ret;
            local v133 = p123.Position - Vector3_new_ret.Unit * v132;
            local Unit = Vector3_new_ret.Unit;
            local v134 = tonumber(u120.rayDistance);
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.IgnoreWater = true;
            local v135 = u119(u120.groundWhitelist, p121, p122);

            if v135 then
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret.FilterDescendantsInstances = v135;
                v130 = p123;
            else
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                local v136 = {};

                if p122 and p122.container then
                    v136[#v136 + 1] = p122.container;
                end;

                if p121.character then
                    v136[#v136 + 1] = p121.character;
                end;

                if workspace.CurrentCamera then
                    v136[#v136 + 1] = workspace.CurrentCamera;
                end;

                v130 = p123;

                for _, v in ipairs({ "Effects", "Thrown", "Live" }) do
                    local v137 = workspace:FindFirstChild(v);

                    if v137 then
                        v136[#v136 + 1] = v137;
                    end;
                end;

                RaycastParams_new_ret.FilterDescendantsInstances = v136;
            end;

            local v138 = workspace:Raycast(v133, Unit * (((v134 == nil or not v134) and 100 or v134) * math_max_ret + v132), RaycastParams_new_ret);

            if v138 then
                local Normal = v138.Normal;
                local v139 = v130.LookVector - Normal * v130.LookVector:Dot(Normal);

                if v139.Magnitude < 0.0001 then
                    v139 = v130.UpVector - Normal * v130.UpVector:Dot(Normal);
                end;

                if v139.Magnitude < 0.0001 then
                    p123 = v130 - v130.Position + v138.Position;
                else
                    p123 = CFrame.lookAt(v138.Position, v138.Position + v139.Unit, Normal);
                end;
            elseif p122 then
                warnOnce(p122, "ground:" .. tostring(u120.id or u120.name), function() -- Line: 593
                    -- upvalues: u120 (copy), math_max_ret (copy)
                    local v140 = tostring(u120.name);
                    local v141 = tonumber(u120.rayDistance);

                    return ("block \'%s\' is positionType=Ground but the ray found no surface within %d studs -- it stays at its unprojected base."):format(v140, (math.floor(((v141 == nil or not v141) and 100 or v141) * math_max_ret)));
                end);
            end;
        else
            v130 = p123;
        end;
    else
        v130 = p123;
    end;

    if not (v124 and p122) then
        if p122 then
            p122._groundMemo = p122._groundMemo or {};
            p122._groundMemo[u120] = {
                base = v130,
                cf = p123
            };
        end;

        return p123;
    end;

    p122._groundCF = p122._groundCF or {};
    p122._groundCF[u120] = p123;

    return p123;
end;

local function blockBaseCF(u142, u143, p144) -- Line: 610
    -- upvalues: toCF (copy), groundProject (copy), u90 (copy), warnOnce (copy)
    local u145 = u142.positionType or "Weld";

    if u145 == "Anchor" and u142.anchoredCFrame then
        local anchoredCFrame = u142.anchoredCFrame;
        local v146 = nil;

        if typeof(anchoredCFrame) ~= "CFrame" then
            if type(anchoredCFrame) == "table" and #anchoredCFrame >= 12 then
                local v147;
                v147, anchoredCFrame = pcall(CFrame.new, unpack(anchoredCFrame, 1, 12));

                if not v147 then
                    anchoredCFrame = v146;
                end;
            else
                anchoredCFrame = v146;
            end;
        end;

        if anchoredCFrame then
            if p144.rebaseFor and not u142.__worldAnchored then
                local v148 = p144.rebaseFor(u142);

                if v148 then
                    local v149 = p144.scale or 1;
                    local anchorOriginCF = p144.anchorOriginCF;

                    if v149 ~= 1 and anchorOriginCF then
                        local v150 = anchorOriginCF:Inverse() * anchoredCFrame;

                        return v148 * anchorOriginCF * CFrame.new(v150.Position * v149) * v150.Rotation;
                    end;

                    anchoredCFrame = v148 * anchoredCFrame;
                end;
            end;

            return anchoredCFrame;
        end;
    end;

    local referenceTarget = u142.referenceTarget;
    local v151;

    if type(referenceTarget) == "table" then
        v151 = referenceTarget.name or nil;
    else
        v151 = nil;
    end;

    local v152 = v151 and u143.refs and u143.refs[v151];
    local v153 = v152 ~= nil and typeof(v152) ~= "Instance" and toCF(v152);

    if v153 then
        if u145 == "Ground" then
            return groundProject(u142, u143, p144, v153);
        end;

        return v153;
    end;

    local v154 = u90.resolve(u142, u143, p144);

    if v154 and v154:IsA("BasePart") then
        if u145 == "Ground" then
            return groundProject(u142, u143, p144, v154.CFrame);
        end;

        return v154.CFrame;
    end;

    local v155 = nil;

    if u143.character then
        local v156 = u143.character.PrimaryPart or u143.character:FindFirstChild("HumanoidRootPart");

        if v156 then
            v155 = v156.CFrame;
        end;
    end;

    local v157 = v155 or toCF(u143.origin);

    if v157 then
        if u145 == "Ground" then
            return groundProject(u142, u143, p144, v157);
        end;

        return v157;
    end;

    if p144 then
        warnOnce(p144, "noBase:" .. tostring(u142.id or u142.name), function() -- Line: 688
            -- upvalues: u142 (copy), u145 (copy), u143 (copy)
            return ("block \'%s\' (positionType=%s, reference=%s): nothing to position it -- no reference resolved, bindings.character=%s, bindings.origin=%s. Playing at the WORLD ORIGIN."):format(tostring(u142.name), tostring(u145), type(u142.referenceTarget) == "table" and (tostring(u142.referenceTarget.name) or "nil") or "nil", u143.character and "set" or "nil", u143.origin == nil and "nil" or ("a " .. typeof(u143.origin) or "nil"));
        end);
    end;

    return CFrame.new();
end;

local u158 = nil;
local u159 = nil;

local function skillLocal(p160, p161) -- Line: 707
    if p161.localOf then
        return p161.localOf(p160);
    end;

    return (p161.clock or 0) - (p160.time or 0);
end;

local function rndRotCF(p162) -- Line: 717
    if p162.rndRotOn ~= true or type(p162.rndRot) ~= "table" then
        return nil;
    end;

    local __rndRotCF = p162.__rndRotCF;

    if __rndRotCF ~= nil then
        return __rndRotCF or nil;
    end;

    local rndRot = p162.rndRot;
    local v163 = tonumber(rndRot.x);
    local v164 = (v163 == nil or not v163) and 0 or v163;
    local v165 = tonumber(rndRot.y);
    local v166 = (v165 == nil or not v165) and 0 or v165;
    local v167 = tonumber(rndRot.z);
    local v168 = (v167 == nil or not v167) and 0 or v167;

    if v164 == 0 and (v166 == 0 and v168 == 0) then
        p162.__rndRotCF = false;

        return nil;
    end;

    local v169 = tostring(p162.id);
    local v170 = v169:match("^[^#&@~]+") or v169;
    local v171 = 0;

    for _, v in utf8.codes(v170 .. "#" .. tostring(p162.__evAnchorIndex or 0)) do
        v171 = (v171 * 31 + v) % 2147483647;
    end;

    local v172 = tonumber(p162.simSalt);
    local Random_new_ret = Random.new((v171 + ((v172 == nil or not v172) and 0 or v172)) % 2147483647);
    local v173 = Random_new_ret:NextNumber(-v164, v164);
    local v174 = Random_new_ret:NextNumber(-v166, v166);
    local v175 = Random_new_ret:NextNumber(-v168, v168);
    local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(math.rad(v173), math.rad(v174), (math.rad(v175)));
    p162.__rndRotCF = CFrame_fromEulerAnglesXYZ_ret;

    return CFrame_fromEulerAnglesXYZ_ret;
end;

local function spinCFAt(p176, p177) -- Line: 745
    -- upvalues: u57 (copy)
    local spin = p176.spin;

    if type(spin) ~= "table" then
        return nil;
    end;

    local spinTrack = p176.spinTrack;
    local u178;

    if type(spinTrack) == "table" then
        u178 = spinTrack.animated;

        if u178 then
            if type(spinTrack.keyframes) == "table" then
                u178 = #spinTrack.keyframes > 0;
            else
                u178 = false;
            end;
        end;
    else
        u178 = false;
    end;

    if not u178 then
        local v179 = tonumber(spin.x);

        if ((v179 == nil or not v179) and 0 or v179) == 0 then
            local v180 = tonumber(spin.y);

            if ((v180 == nil or not v180) and 0 or v180) == 0 then
                local v181 = tonumber(spin.z);

                if ((v181 == nil or not v181) and 0 or v181) == 0 then
                    return nil;
                end;
            end;
        end;
    end;

    local v182 = tonumber(p176.duration);
    local math_clamp_ret = math.clamp(p177 or 0, 0, (v182 == nil or not v182) and 0 or v182);
    local u183;

    if u178 then
        u183 = u57.sorted(spinTrack);
    else
        u183 = u178;
    end;

    local function integ(u184) -- Line: 753
        -- upvalues: u178 (copy), spin (copy), math_clamp_ret (copy), u183 (copy)
        if not u178 then
            local v185 = tonumber(spin[u184]);

            return ((v185 == nil or not v185) and 0 or v185) * math_clamp_ret;
        end;

        local function kv(p186) -- Line: 755
            -- upvalues: u184 (copy)
            local v187;

            if type(p186.value) == "table" then
                local v188 = tonumber(p186.value[u184]);
                v187 = (v188 == nil or not v188) and 0 or v188 or 0;
            else
                v187 = 0;
            end;

            return v187;
        end;

        local v189 = 0;
        local v190 = 0;
        local v191 = u183[1];
        local v192;

        if type(v191.value) == "table" then
            local v193 = tonumber(v191.value[u184]);
            v192 = (v193 == nil or not v193) and 0 or v193 or 0;
        else
            v192 = 0;
        end;

        for _, v in ipairs(u183) do
            local v194 = tonumber(v.t);
            local v195 = (v194 == nil or not v194) and 0 or v194;
            local v196;

            if type(v.value) == "table" then
                local v197 = tonumber(v.value[u184]);
                v196 = (v197 == nil or not v197) and 0 or v197 or 0;
            else
                v196 = 0;
            end;

            if math_clamp_ret <= v195 then
                local v198 = v195 - v190;

                if v198 > 1e-6 then
                    v196 = v192 + (v196 - v192) * ((math_clamp_ret - v190) / v198) or v196;
                end;

                return v189 + (v192 + v196) * 0.5 * math.max(math_clamp_ret - v190, 0);
            end;

            if v190 < v195 then
                v189 = v189 + (v192 + v196) * 0.5 * (v195 - v190);
            end;

            v190 = math.max(v195, v190);
            v192 = v196;
        end;

        return v189 + v192 * math.max(math_clamp_ret - v190, 0);
    end;

    local CFrame_fromEulerAnglesXYZ = CFrame.fromEulerAnglesXYZ;
    local v199 = integ("x");
    local math_rad_ret = math.rad(v199);
    local v200 = integ("y");
    local math_rad_ret2 = math.rad(v200);
    local v201 = integ("z");

    return CFrame_fromEulerAnglesXYZ(math_rad_ret, math_rad_ret2, (math.rad(v201)));
end;

local function blockWorldCF(p202, p203, p204, p205) -- Line: 772
    -- upvalues: u158 (ref), u159 (ref), groundProject (copy), blockWorldCF (copy), blockBaseCF (copy), u57 (copy), rndRotCF (copy), spinCFAt (copy)
    local v206 = nil;

    if p202.__evOwner and u158 then
        local referenceTarget = p202.referenceTarget;

        if referenceTarget == nil or type(referenceTarget) == "table" and referenceTarget.path == "__anchor__" then
            if p202.__evSlot == "contact" and u159 then
                local success, result = pcall(u159, p202.__evOwner, p203, p204);

                if success then
                    if type(result) == "table" then
                        success = result.paths;
                    else
                        success = false;
                    end;
                end;

                if success and #success > 0 then
                    local v207 = tonumber(p202.__evAnchorIndex);
                    local math_floor_ret = math.floor((v207 == nil or not v207) and 1 or v207);
                    local v208 = success[(math.max(math_floor_ret, 1) - 1) % #success + 1];

                    if v208 and typeof(v208.contactCF) == "CFrame" then
                        if v208.relPv and not v208.birthFix then
                            pcall(u158, p202.__evOwner, p203, p204, (p202.time or 0) + (p205 or 0), p202.__evAnchorIndex);
                        end;

                        v206 = v208.birthFix and v208.birthFix * v208.contactCF or v208.contactCF;
                    end;
                end;
            end;

            v206 = v206 or u158(p202.__evOwner, p203, p204, (p202.time or 0) + (p205 or 0), p202.__evAnchorIndex);

            if v206 and (p202.positionType == "Ground" and p202.__evSlot ~= "contact") then
                v206 = groundProject(p202, p203, p204, v206);
            end;
        end;
    end;

    if not v206 then
        local referenceTarget = p202.referenceTarget;

        if type(referenceTarget) == "table" and (referenceTarget.kind == "block" and (referenceTarget.id and p204.blockById)) then
            local v209 = p204.blockById[tostring(referenceTarget.id)];

            if v209 and v209 ~= p202 then
                p204._refDepth = (p204._refDepth or 0) + 1;

                if p204._refDepth < 5 then
                    local v210 = (p202.time or 0) + (p205 or 0);
                    local v211 = p204.fzOff and (p204.fzOff(v209) - p204.fzOff(p202) or 0) or 0;
                    local success, result = pcall(blockWorldCF, v209, p203, p204, v210 - (v209.time or 0) + v211);

                    if success then
                        v206 = result;
                    end;
                end;

                p204._refDepth = p204._refDepth - 1;
            end;
        end;
    end;

    local v212 = v206 or blockBaseCF(p202, p203, p204);
    local offsetTrack = p202.offsetTrack;
    local v213;

    if offsetTrack and offsetTrack.animated then
        v213 = u57.eval(offsetTrack, p205);

        if v213 == nil then
            v213 = p202.offset;
        end;
    else
        v213 = p202.offset;
    end;

    local rotationTrack = p202.rotationTrack;
    local v214;

    if rotationTrack and rotationTrack.animated then
        v214 = u57.eval(rotationTrack, p205);

        if v214 == nil then
            v214 = p202.rotation;
        end;
    else
        v214 = p202.rotation;
    end;

    local offsetTrack2 = p202.offsetTrack;

    if offsetTrack2 and (offsetTrack2.animated and not (p202.rotationTrack and p202.rotationTrack.animated)) then
        v214 = u57.evalRot(offsetTrack2, p205) or v214;
    end;

    if typeof(v213) ~= "Vector3" then
        if type(v213) == "table" then
            local v215 = tonumber(v213.x);
            local v216 = tonumber(v213.y);
            local v217 = tonumber(v213.z);
            v213 = Vector3.new((v215 == nil or not v215) and 0 or v215, (v216 == nil or not v216) and 0 or v216, (v217 == nil or not v217) and 0 or v217);
        else
            v213 = Vector3.new(0, 0, 0);
        end;
    end;

    local v218 = v213 * (p204.scale or 1);

    if typeof(v214) ~= "Vector3" then
        if type(v214) == "table" then
            local v219 = tonumber(v214.x);
            local v220 = tonumber(v214.y);
            local v221 = tonumber(v214.z);
            v214 = Vector3.new((v219 == nil or not v219) and 0 or v219, (v220 == nil or not v220) and 0 or v220, (v221 == nil or not v221) and 0 or v221);
        else
            v214 = Vector3.new(0, 0, 0);
        end;
    end;

    local v222 = v212 * CFrame.new(v218);

    if v214.Magnitude > 0.0001 then
        v222 = v222 * CFrame.fromEulerAnglesXYZ(math.rad(v214.X), math.rad(v214.Y), (math.rad(v214.Z)));
    end;

    local v223 = rndRotCF(p202);

    if v223 then
        v222 = v222 * v223;
    end;

    local v224 = spinCFAt(p202, p205);

    if v224 then
        v222 = v222 * v224;
    end;

    return v222;
end;

local function groundTintInst(u225, u226, u227) -- Line: 854
    pcall(function() -- Line: 855
        -- upvalues: u225 (copy), u226 (copy), u227 (copy)
        if u225:IsA("BasePart") then
            u225.Color = u225.Color:Lerp(u226, u227);
            local v228 = u225:FindFirstChildOfClass("SpecialMesh");

            if v228 and v228.TextureId ~= "" then
                v228.VertexColor = v228.VertexColor:Lerp(Vector3.new(u226.R, u226.G, u226.B), u227);
            end;
        elseif u225:IsA("Decal") or u225:IsA("Texture") then
            u225.Color3 = u225.Color3:Lerp(u226, u227);
        end;
    end);
end;

local HttpService2 = game:GetService("HttpService");
local u229 = {};
local u230 = { 0, 0, 0.215, 0.61, 0.355, 1, 1, 1 };
local u231 = {};
local u232 = 0;
local u233 = setmetatable({}, {
    __mode = "k"
});
local u234 = setmetatable({}, {
    __mode = "k"
});

local function bez(p235, p236, p237, p238, p239) -- Line: 877
    local v240 = 1 - p239;

    return v240 * v240 * v240 * p235 + 3 * v240 * v240 * p239 * p236 + 3 * v240 * p239 * p239 * p237 + p239 * p239 * p239 * p238;
end;

local function dbez(p241, p242, p243, p244, p245) -- Line: 882
    local v246 = 1 - p245;

    return 3 * v246 * v246 * (p242 - p241) + 6 * v246 * p245 * (p243 - p242) + 3 * p245 * p245 * (p244 - p243);
end;

local function rawCurve(p247, p248) -- Line: 887
    local v249 = (#p247 - 2) // 6;

    if v249 < 1 then
        return p248;
    end;

    local v250 = -1;

    for i = 0, v249 - 1 do
        if p247[i * 6 + 1] <= p248 and p248 < p247[i * 6 + 7] then
            v250 = i;
            break;
        end;

        local _ = i;
    end;

    if v250 < 0 then
        return p247[v249 * 6 + 2];
    end;

    local v251 = v250 * 6;
    local v252 = p247[v251 + 1];
    local v253 = p247[v251 + 2];
    local v254 = p247[v251 + 3];
    local v255 = p247[v251 + 4];
    local v256 = p247[v251 + 5];
    local v257 = p247[v251 + 6];
    local v258 = p247[v251 + 7];
    local v259 = p247[v251 + 8];
    local v260 = v252 < v258 and ((p248 - v252) / (v258 - v252) or 0) or 0;

    for i = 1, 5 do
        local v261 = 1 - v260;
        local v262 = 3 * v261 * v261 * (v254 - v252) + 6 * v261 * v260 * (v256 - v254) + 3 * v260 * v260 * (v258 - v256);

        if v262 == 0 then
            break;
        end;

        local v263 = 1 - v260;
        local v264 = (v263 * v263 * v263 * v252 + 3 * v263 * v263 * v260 * v254 + 3 * v263 * v260 * v260 * v256 + v260 * v260 * v260 * v258 - p248) / v262;
        v260 = math.clamp(v260 - v264, 0, 1);

        if math.abs(v264) < 0.001 then
            break;
        end;

        local _ = i;
    end;

    local v265 = 1 - v260;

    return v265 * v265 * v265 * v253 + 3 * v265 * v265 * v260 * v255 + 3 * v265 * v260 * v260 * v257 + v260 * v260 * v260 * v259;
end;

local function prep(p266) -- Line: 911
    -- upvalues: u233 (copy), rawCurve (copy)
    local v267 = u233[p266];

    if v267 then
        return v267;
    end;

    local table_create_ret = table.create(65);

    for i = 0, 64 do
        table_create_ret[i + 1] = rawCurve(p266, i / 64);
        local _ = i;
    end;

    local table_create_ret2 = table.create(65);
    table_create_ret2[1] = 0;

    for i = 1, 64 do
        table_create_ret2[i + 1] = table_create_ret2[i] + (table_create_ret[i] + table_create_ret[i + 1]) * 0.5 / 64;
        local _ = i;
    end;

    local v268 = {
        s = table_create_ret,
        a = table_create_ret2
    };
    u233[p266] = v268;

    return v268;
end;

local function curveOf(p269) -- Line: 924
    -- upvalues: u230 (copy)
    if p269 == "OC" then
        return u230;
    end;

    if type(p269) == "table" then
        return p269;
    end;

    return nil;
end;

function u229.curve(p270, p271) -- Line: 930
    -- upvalues: u230 (copy), prep (copy)
    local math_clamp_ret = math.clamp(p271 ~= p271 and 0 or p271, 0, 1);

    if p270 == "OC" then
        p270 = u230;
    elseif type(p270) ~= "table" then
        p270 = nil;
    end;

    if not p270 then
        return math_clamp_ret;
    end;

    local v272 = prep(p270);
    local v273 = math_clamp_ret * 64;
    local math_floor_ret = math.floor(v273);

    if math_floor_ret >= 64 then
        return v272.s[65];
    end;

    return v272.s[math_floor_ret + 1] + (v272.s[math_floor_ret + 2] - v272.s[math_floor_ret + 1]) * (v273 - math_floor_ret);
end;

function u229.area(p274, p275) -- Line: 943
    -- upvalues: u230 (copy), prep (copy)
    local math_clamp_ret = math.clamp(p275, 0, 1);

    if p274 == "OC" then
        p274 = u230;
    elseif type(p274) ~= "table" then
        p274 = nil;
    end;

    if not p274 then
        return math_clamp_ret * math_clamp_ret * 0.5;
    end;

    local v276 = prep(p274);
    local v277 = math_clamp_ret * 64;
    local math_floor_ret = math.floor(v277);

    if math_floor_ret >= 64 then
        return v276.a[65];
    end;

    local v278 = v277 - math_floor_ret;
    local v279 = v276.s[math_floor_ret + 1];

    return v276.a[math_floor_ret + 1] + (v279 + (v279 + (v276.s[math_floor_ret + 2] - v279) * v278)) * 0.5 * v278 / 64;
end;

function u229.warp(p280, p281) -- Line: 957
    -- upvalues: u229 (copy)
    if type(p280) ~= "table" then
        return p281;
    end;

    local v282 = p280[1] or 1;
    local v283 = p280[2] or 1;
    local v284 = p280[3] or 0;

    if v284 <= 0 then
        return v283 * p281;
    end;

    local v285 = p281 / v284;

    if v285 <= 1 then
        return v284 * (v282 * v285 + (v283 - v282) * u229.area(p280[4], v285));
    end;

    return v284 * (v282 + (v283 - v282) * u229.area(p280[4], 1)) + v283 * (p281 - v284);
end;

function u229.speed(p286, p287) -- Line: 966
    -- upvalues: u229 (copy)
    if type(p286) ~= "table" then
        return 1;
    end;

    local v288 = p286[1] or 1;
    local v289 = p286[2] or 1;
    local v290 = p286[3] or 0;

    if v290 <= 0 or v290 <= p287 then
        return v289;
    end;

    return v288 + (v289 - v288) * u229.curve(p286[4], p287 / v290);
end;

local function toLin(p291) -- Line: 973
    if p291 <= 0.04045 then
        return p291 / 12.92;
    end;

    return ((p291 + 0.055) / 1.055) ^ 2.4;
end;

local function toSrgb(p292) -- Line: 978
    if p292 <= 0.0031308 then
        return 12.92 * p292;
    end;

    return 1.055 * p292 ^ 0.4166666666666667 - 0.055;
end;

local function cbrt(p293) -- Line: 983
    if p293 < 0 then
        return -(-p293) ^ 0.3333333333333333;
    end;

    return p293 ^ 0.3333333333333333;
end;

local function oklab(p294, p295, p296) -- Line: 988
    local math_clamp_ret = math.clamp(p294, 0, 1);
    local v297;

    if math_clamp_ret <= 0.04045 then
        v297 = math_clamp_ret / 12.92;
    else
        v297 = ((math_clamp_ret + 0.055) / 1.055) ^ 2.4;
    end;

    local math_clamp_ret2 = math.clamp(p295, 0, 1);
    local v298;

    if math_clamp_ret2 <= 0.04045 then
        v298 = math_clamp_ret2 / 12.92;
    else
        v298 = ((math_clamp_ret2 + 0.055) / 1.055) ^ 2.4;
    end;

    local math_clamp_ret3 = math.clamp(p296, 0, 1);
    local v299;

    if math_clamp_ret3 <= 0.04045 then
        v299 = math_clamp_ret3 / 12.92;
    else
        v299 = ((math_clamp_ret3 + 0.055) / 1.055) ^ 2.4;
    end;

    local v300 = 0.4122214708 * v297 + 0.5363325363 * v298 + 0.0514459929 * v299;
    local v301;

    if v300 < 0 then
        v301 = -(-v300) ^ 0.3333333333333333;
    else
        v301 = v300 ^ 0.3333333333333333;
    end;

    local v302 = 0.2119034982 * v297 + 0.6806995451 * v298 + 0.1073969566 * v299;
    local v303;

    if v302 < 0 then
        v303 = -(-v302) ^ 0.3333333333333333;
    else
        v303 = v302 ^ 0.3333333333333333;
    end;

    local v304 = 0.0883024619 * v297 + 0.2817188376 * v298 + 0.6299787005 * v299;
    local v305;

    if v304 < 0 then
        v305 = -(-v304) ^ 0.3333333333333333;
    else
        v305 = v304 ^ 0.3333333333333333;
    end;

    return 0.2104542553 * v301 + 0.793617785 * v303 - 0.0040720468 * v305, 1.9779984951 * v301 - 2.428592205 * v303 + 0.4505937099 * v305, 0.0259040371 * v301 + 0.7827717662 * v303 - 0.808675766 * v305;
end;

local function fromOklab(p306, p307, p308) -- Line: 998
    local v309 = p306 + 0.3963377774 * p307 + 0.2158037573 * p308;
    local v310 = p306 - 0.1055613458 * p307 - 0.0638541728 * p308;
    local v311 = p306 - 0.0894841775 * p307 - 1.291485548 * p308;
    local v312 = v309 * v309 * v309;
    local v313 = v310 * v310 * v310;
    local v314 = v311 * v311 * v311;
    local Color3_new = Color3.new;
    local math_clamp_ret = math.clamp(4.0767416621 * v312 - 3.3077115913 * v313 + 0.2309699292 * v314, 0, 1);
    local v315;

    if math_clamp_ret <= 0.0031308 then
        v315 = 12.92 * math_clamp_ret;
    else
        v315 = 1.055 * math_clamp_ret ^ 0.4166666666666667 - 0.055;
    end;

    local math_clamp_ret2 = math.clamp(-1.2684380046 * v312 + 2.6097574011 * v313 - 0.3413193965 * v314, 0, 1);
    local v316;

    if math_clamp_ret2 <= 0.0031308 then
        v316 = 12.92 * math_clamp_ret2;
    else
        v316 = 1.055 * math_clamp_ret2 ^ 0.4166666666666667 - 0.055;
    end;

    local math_clamp_ret3 = math.clamp(-0.0041960863 * v312 - 0.7034186147 * v313 + 1.707614701 * v314, 0, 1);
    local v317;

    if math_clamp_ret3 <= 0.0031308 then
        v317 = 12.92 * math_clamp_ret3;
    else
        v317 = 1.055 * math_clamp_ret3 ^ 0.4166666666666667 - 0.055;
    end;

    return Color3_new(v315, v316, v317);
end;

local function decodeVal(u318) -- Line: 1009
    if type(u318) == "table" then
        if u318.c then
            local c = u318.c;

            return {
                k = "c",
                r = c[1] or 0,
                g = c[2] or 0,
                b = c[3] or 0,
                ok = u318.ok == 1 and true or u318.ok == true
            };
        end;

        if u318.ns then
            return {
                k = "s",
                ns = u318.ns
            };
        end;

        if u318.e then
            local success, result = pcall(function() -- Line: 1017
                -- upvalues: u318 (copy)
                return Enum[u318.e][u318.v];
            end);

            return {
                k = "e",
                item = success and result and result or nil
            };
        end;

        if #u318 == 3 then
            return {
                k = "v",
                x = u318[1],
                y = u318[2],
                z = u318[3]
            };
        end;
    else
        if type(u318) == "number" then
            return {
                k = "n",
                n = u318
            };
        end;

        if type(u318) == "boolean" then
            return {
                k = "b",
                b = u318
            };
        end;
    end;

    return nil;
end;

local function lerpVal(p319, p320, p321, p322) -- Line: 1030
    -- upvalues: oklab (copy), fromOklab (copy)
    local k = p319.k;

    if k == "n" then
        return (p319.n + (p320.n - p319.n) * p321) * p322;
    end;

    if k == "v" then
        return Vector3.new(p319.x + (p320.x - p319.x) * p321, p319.y + (p320.y - p319.y) * p321, p319.z + (p320.z - p319.z) * p321) * p322;
    end;

    if k == "c" then
        if not p319.ok then
            return Color3.new(p319.r + (p320.r - p319.r) * p321, p319.g + (p320.g - p319.g) * p321, p319.b + (p320.b - p319.b) * p321);
        end;

        if not p319.lab then
            p319.lab = { oklab(p319.r, p319.g, p319.b) };
        end;

        if not p320.lab then
            p320.lab = { oklab(p320.r, p320.g, p320.b) };
        end;

        local lab = p319.lab;
        local lab2 = p320.lab;

        return fromOklab(lab[1] + (lab2[1] - lab[1]) * p321, lab[2] + (lab2[2] - lab[2]) * p321, lab[3] + (lab2[3] - lab[3]) * p321);
    end;

    if k ~= "s" then
        if k == "b" then
            if p321 >= 0.5 then
                return p320.b;
            end;

            return p319.b;
        end;

        if k ~= "e" then
            return nil;
        end;

        if p321 >= 0.5 then
            return p320.item;
        end;

        return p319.item;
    end;

    local ns = p319.ns;
    local ns2 = p320.ns;
    local table_create_ret = table.create(#ns);

    for i = 1, #ns do
        local v323 = ns[i];
        local v324 = ns2[i] or ns[i];
        table_create_ret[i] = NumberSequenceKeypoint.new(v323[1], v323[2] + (v324[2] - v323[2]) * p321, (v323[3] or 0) + ((v324[3] or 0) - (v323[3] or 0)) * p321);
        local _ = i;
    end;

    return NumberSequence.new(table_create_ret);
end;

local function scaleSeq(p325, p326) -- Line: 1062
    local Keypoints = p325.Keypoints;
    local table_create_ret = table.create(#Keypoints);

    for i, v in ipairs(Keypoints) do
        local Value = v.Value;
        local v327;

        if p326 <= 1 then
            v327 = Value * p326;
        else
            v327 = Value + (1 - Value) * (p326 - 1);
        end;

        table_create_ret[i] = NumberSequenceKeypoint.new(v.Time, math.clamp(v327, 0, 1), v.Envelope);
    end;

    return NumberSequence.new(table_create_ret);
end;

local function blendSeq(p328, p329) -- Line: 1073
    if p329 <= 0 then
        return p328;
    end;

    local Keypoints = p328.Keypoints;
    local table_create_ret = table.create(#Keypoints);

    for i, v in ipairs(Keypoints) do
        table_create_ret[i] = NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * (1 - p329), v.Envelope);
    end;

    return NumberSequence.new(table_create_ret);
end;

local function parse(u330) -- Line: 1083
    -- upvalues: u231 (ref), u232 (ref), HttpService2 (copy), decodeVal (copy)
    local v331 = u231[u330];

    if v331 ~= nil then
        return v331;
    end;

    if u232 > 2000 then
        u231 = {};
        u232 = 0;
    end;

    local success, result = pcall(function() -- Line: 1090
        -- upvalues: HttpService2 (ref), u330 (copy)
        return HttpService2:JSONDecode(u330);
    end);
    local v332;

    if success and (type(result) == "table" and type(result.t) == "table") then
        local v333 = (1 / 0);
        local v334 = {};
        local v335 = {};
        local v336 = {};
        local v337 = 0;

        for _, v in ipairs(result.t) do
            if type(v) == "table" then
                v.t0 = tonumber(v.t0) or 0;
                local v338 = tonumber(v.d) or 0;
                v.d = math.max(v338, 0);

                if v.a ~= nil then
                    v.va = decodeVal(v.a);
                end;

                if v.b ~= nil then
                    v.vb = decodeVal(v.b);
                end;

                local v339;

                if v.k == "p" then
                    v339 = not (v.va and v.vb and v.va.k == v.vb.k);
                else
                    v339 = false;
                end;

                local v340 = not v339;
                local v341 = tonumber(v.e) or (v.t1 and tonumber(v.t1) or v.t0 + v.d);
                v.e = v341;

                if v340 then
                    if v337 >= v341 then
                        v341 = v337;
                    end;
                else
                    v341 = v337;
                end;

                if v340 and v.t0 < v333 then
                    v333 = v.t0;
                end;

                if v340 and (v.k == "sp" or v.k == "scr") then
                    v334[#v334 + 1] = v;
                    v337 = v341;
                elseif v340 then
                    local v342 = v.p or (v.k == "en" and "Enabled" or (v.k == "fb" and "Texture" or (v.k == "ts" and "Transparency" or (v.k == "tsp" and "TextureSpeed" or nil))));

                    if v342 then
                        v.p = v342;

                        if not v335[v342] then
                            v335[v342] = {
                                en = false
                            };
                            v336[#v336 + 1] = v342;
                        end;

                        table.insert(v335[v342], v);

                        if v.k == "en" then
                            v335[v342].en = true;
                            v337 = v341;
                        else
                            v337 = v341;
                        end;
                    else
                        v337 = v341;
                    end;
                else
                    v337 = v341;
                end;
            end;
        end;

        v332 = {
            props = v335,
            order = v336,
            special = v334,
            maxE = v337,
            d0 = tonumber(result.d0) or (v333 < (1 / 0) and v333 and v333 or 0)
        };
    else
        v332 = false;
    end;

    u231[u330] = v332;
    u232 = u232 + 1;

    return v332;
end;

local function pickTrack(p343, p344) -- Line: 1130
    local v345 = (-1 / 0);
    local v346 = (-1 / 0);
    local v347 = (-1 / 0);
    local v348 = (-1 / 0);
    local v349 = nil;
    local v350 = nil;

    for i = 1, #p343 do
        local v351 = p343[i];
        local v352;

        if v351.t0 <= p344 and (not v351.t1 or v351.t1 > p344) then
            local v353 = v351.pr or 0;

            if p344 < v351.e then
                if v345 < v353 or v353 == v345 and v346 <= v351.t0 then
                    v346 = v351.t0;
                    v349 = v351;
                    v345 = v353;
                    v352 = i;
                else
                    v352 = i;
                end;
            elseif v347 < v351.e or v351.e == v347 and v348 <= v353 then
                v347 = v351.e;
                v350 = v351;
                v348 = v353;
                v352 = i;
            else
                v352 = i;
            end;
        else
            v352 = i;
        end;
    end;

    return v349 or v350;
end;

local function progress(p354, p355) -- Line: 1149
    -- upvalues: u229 (copy)
    local v356 = u229.warp(p354.w, p355 - p354.t0);
    local d = p354.d;

    return d > 0 and v356 / d or 1;
end;

local function tsScaleAt(p357, p358) -- Line: 1155
    -- upvalues: u229 (copy)
    local v359 = tonumber(p357.a) or 1;
    local v360 = (tonumber(p357.b) or v359) - v359;
    local curve = u229.curve;
    local c = p357.c;
    local v361 = u229.warp(p357.w, p358 - p357.t0);
    local d = p357.d;

    return v359 + v360 * curve(c, d > 0 and v361 / d or 1);
end;

local function evalTrack(p362, p363, p364, p365) -- Line: 1161
    -- upvalues: u229 (copy), lerpVal (copy)
    local k = p362.k;

    if k == "tsp" then
        local v366 = p363 - p362.t0;
        local v367 = tonumber(p362.bd) or 0;
        local v368 = v367 > 0 and (u229.curve(p362.bc, v366 / v367) or 1) or 1;
        local v369 = tonumber(p362.b0) or 0;

        return (v369 + ((tonumber(p362.b1) or v369) - v369) * v368) * u229.speed(p362.w, v366);
    end;

    local v370 = u229.warp(p362.w, p363 - p362.t0);
    local d = p362.d;
    local v371 = d > 0 and v370 / d or 1;

    if p362.r and v371 >= 1 then
        if k == "p" then
            return lerpVal(p362.va, p362.va, 0, p365);
        end;

        return p364;
    end;

    local v372 = u229.curve(p362.c, v371);

    if k == "p" then
        return lerpVal(p362.va, p362.vb, v372, p365);
    end;

    if k ~= "fb" then
        return nil;
    end;

    local f = p362.f;

    if type(f) ~= "table" or #f == 0 then
        return nil;
    end;

    local v373 = #f;
    local math_floor_ret = math.floor(v373 * v372 + 0.5);
    local math_max_ret = math.max(math_floor_ret, 1);
    local v374 = f[math.clamp(math_max_ret, 1, v373)];

    return "rbxassetid://" .. tostring(v374);
end;

local u375 = {
    Width0 = true,
    Width1 = true,
    CurveSize0 = true,
    CurveSize1 = true
};

local function shiftOf(p376, p377) -- Line: 1191
    if p377.d0 == nil then
        return 0;
    end;

    local v378 = tonumber(p376:GetAttribute("EmitDelay"));

    return v378 == nil and 0 or v378 - p377.d0;
end;

local function scanRoot(p379) -- Line: 1198
    -- upvalues: u234 (copy), parse (copy)
    local v380 = u234[p379];

    if v380 then
        return v380;
    end;

    local u381 = {};
    local u382 = 0;
    local u383 = false;
    local u384 = false;

    local function visit(u385, p386) -- Line: 1204
        -- upvalues: parse (ref), u381 (copy), u382 (ref), u383 (ref), u384 (ref)
        local Attribute = u385:GetAttribute("MFX");
        local v387 = type(Attribute) == "string" and (#Attribute > 0 and parse(Attribute));

        if v387 then
            local v388 = u385:IsA("Beam");
            local v389 = {
                sp = v387,
                base = {},
                last = {},
                tsS = {},
                beam = v388
            };
            local v390 = not v388 and u385:IsA("Trail");
            v389.trail = v390;

            if not p386 then
                v389.inst = u385;
            end;

            for _, v in ipairs(v387.order) do
                local success, result = pcall(function() -- Line: 1213
                    -- upvalues: u385 (copy), v (copy)
                    return u385[v];
                end);

                if success then
                    v389.base[v] = result;
                end;
            end;

            u381[#u381 + 1] = v389;
            local maxE = v387.maxE;
            local v391;

            if v387.d0 == nil then
                v391 = 0;
            else
                local v392 = tonumber(u385:GetAttribute("EmitDelay"));
                v391 = v392 == nil and 0 or v392 - v387.d0;
            end;

            local v393 = maxE + math.max(v391, 0);

            if u382 < v393 then
                u382 = v393;
            end;

            for _, v in ipairs(v387.special) do
                if v.k == "sp" then
                    u383 = true;
                end;

                if v.k == "scr" then
                    u384 = true;
                end;
            end;
        end;
    end;

    visit(p379, true);

    local function walk(p394) -- Line: 1227
        -- upvalues: visit (copy), walk (copy)
        for _, child in ipairs(p394:GetChildren()) do
            if child.Name ~= "VFXCoreMeshLive" and (not child:IsA("BasePart") or child:GetAttribute("VFXCoreMeshSpec") ~= true) then
                visit(child, false);
                walk(child);
            end;
        end;
    end;

    walk(p379);
    local v395 = {
        items = u381,
        maxE = u382,
        needRoot = u383,
        hasScr = u384
    };
    u234[p379] = v395;

    return v395;
end;

function u229.has(p396) -- Line: 1241
    -- upvalues: scanRoot (copy)
    if typeof(p396) == "Instance" then
        return #scanRoot(p396).items > 0;
    end;

    return false;
end;

function u229.forget(p397) -- Line: 1246
    -- upvalues: u234 (copy)
    u234[p397] = nil;
end;

function u229.hasScr(p398) -- Line: 1250
    -- upvalues: scanRoot (copy)
    if typeof(p398) == "Instance" then
        return scanRoot(p398).hasScr;
    end;

    return false;
end;

function u229.maxEnd(p399) -- Line: 1255
    -- upvalues: scanRoot (copy)
    return typeof(p399) ~= "Instance" and 0 or scanRoot(p399).maxE;
end;

local function applySpecial(u400, u401, p402, p403, p404, p405, p406) -- Line: 1260
    -- upvalues: u229 (copy)
    if p402.k ~= "sp" then
        if p402.k == "scr" then
            if not u401:IsA("BasePart") then
                return;
            end;

            if p403 < p402.t0 or p402.t1 and p402.t1 <= p403 then
                return;
            end;

            local u407 = p404 and p404.cam or workspace.CurrentCamera;

            if not u407 then
                return;
            end;

            if not u400.baseZ then
                u400.baseZ = u401.Size.Z;
            end;

            local u408 = tonumber(p402.dist) or 1.5;
            local v409 = math.rad(u407.FieldOfView) / 2;
            local u410 = math.tan(v409) * 2 * u408;
            local ViewportSize = u407.ViewportSize;
            local u411 = u410 * (ViewportSize.X / math.max(ViewportSize.Y, 1));
            local u412 = p402.sc or { 1, 1, 1 };
            local u413 = p402.op or { 0, 0, 0 };
            local u414 = p402.ro or { 0, 0, 0 };
            pcall(function() -- Line: 1304
                -- upvalues: u401 (copy), u411 (copy), u412 (copy), u410 (copy), u400 (copy), u407 (copy), u408 (copy), u413 (copy), u414 (copy)
                local math_max_ret = math.max(u411 * (u412[1] or 1), 0.001);
                local math_max_ret2 = math.max(u410 * (u412[2] or 1), 0.001);
                local math_max_ret3 = math.max(u400.baseZ * (u412[3] or 1), 0.001);
                u401.Size = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
                u401.CFrame = u407.CFrame * CFrame.new(0, 0, -u408) * CFrame.new(u413[1] or 0, u413[2] or 0, u413[3] or 0) * CFrame.fromOrientation(math.rad(u414[1] or 0), math.rad(u414[2] or 0), (math.rad(u414[3] or 0)));
            end);
        end;

        return;
    end;

    if not p406 then
        return;
    end;

    local rest = u400.rest;

    if not rest then
        local success, result = pcall(function() -- Line: 1265
            -- upvalues: u401 (copy)
            return u401:GetPivot();
        end);

        if not success then
            return;
        end;

        rest = p406:Inverse() * result;
        u400.rest = rest;
        u400.restS = p405;
    end;

    if u400.restS and (u400.restS ~= 0 and p405 ~= u400.restS) then
        rest = CFrame.new(rest.Position * (p405 / u400.restS)) * rest.Rotation;
    end;

    local v415 = p403 - p402.t0;
    local u416;

    if v415 < 0 or p402.t1 and (p402.t1 <= p403 and p402.rs ~= false) then
        u416 = p406 * rest;
    else
        local v417 = u229.warp(p402.w, (math.min(v415, p402.t1 and (p402.t1 - p402.t0 or (1 / 0)) or (1 / 0))));
        local v418 = tonumber(p402.sd) or (1 / 0);
        local v419 = math.min(v417, v418) * 3.141592653589793 / 180;
        local v420 = p402.rot or { 0, 0, 0 };
        u416 = p406 * rest * CFrame.fromOrientation((v420[1] or 0) * v419, (v420[2] or 0) * v419, (v420[3] or 0) * v419);
    end;

    if u400.lastSp ~= u416 then
        u400.lastSp = u416;
        pcall(function() -- Line: 1289
            -- upvalues: u401 (copy), u416 (ref)
            u401:PivotTo(u416);
        end);
    end;
end;

function u229.applyScr(p421, p422, p423) -- Line: 1312
    -- upvalues: scanRoot (copy), applySpecial (copy)
    if typeof(p421) ~= "Instance" then
        return;
    end;

    local v424 = scanRoot(p421);

    if not v424.hasScr then
        return;
    end;

    for _, v in ipairs(v424.items) do
        local v425 = v.inst or p421;

        if v425.Parent then
            local sp = v.sp;
            local v426;

            if sp.d0 == nil then
                v426 = 0;
            else
                local v427 = tonumber(v425:GetAttribute("EmitDelay"));
                v426 = v427 == nil and 0 or v427 - sp.d0;
            end;

            local v428 = p422 - v426;
            local v429 = v;

            for _, v2 in ipairs(v.sp.special) do
                if v2.k == "scr" then
                    applySpecial(v429, v425, v2, v428, p423, 1, nil);
                end;
            end;
        end;
    end;
end;

function u229.apply(u430, p431, p432) -- Line: 1327
    -- upvalues: scanRoot (copy), applySpecial (copy), pickTrack (copy), u229 (copy), scaleSeq (copy), u375 (copy), evalTrack (copy), blendSeq (copy)
    if typeof(u430) ~= "Instance" then
        return;
    end;

    local v433 = scanRoot(u430);

    if #v433.items == 0 then
        return;
    end;

    local v434 = p432 and (tonumber(p432.s) or 1) or 1;
    local v435 = p432 and (tonumber(p432.g) or 0) or 0;
    local v436 = p432 and (tonumber(p432.m) or 1) or 1;
    local v437 = p432 and (tonumber(p432.tg) or 0) or 0;
    local v438;

    if p432 then
        v438 = p432.force == true;
    else
        v438 = p432;
    end;

    local v439;

    if p432 then
        v439 = p432.rootCF;
    else
        v439 = p432;
    end;

    local v440;

    if v439 or not v433.needRoot then
        v440 = v439;
    else
        local v441;
        v441, v440 = pcall(function() -- Line: 1338
            -- upvalues: u430 (copy)
            return u430:GetPivot();
        end);

        if not v441 then
            v440 = v439;
        end;
    end;

    for _, v in ipairs(v433.items) do
        local u442 = v.inst or u430;

        if u442.Parent then
            local sp = v.sp;
            local v443;

            if sp.d0 == nil then
                v443 = 0;
            else
                local v444 = tonumber(u442:GetAttribute("EmitDelay"));
                v443 = v444 == nil and 0 or v444 - sp.d0;
            end;

            local v445 = p431 - v443;
            local v446 = v;

            for _, v2 in ipairs(sp.special) do
                applySpecial(v446, u442, v2, v445, p432, v434, v440);
            end;

            local beam = v446.beam;
            local trail = v446.trail;

            if (beam or trail) and (v446.lg ~= v435 or (v446.lm ~= v436 or v446.ltg ~= v437)) then
                v446.lg = v435;
                v446.lm = v436;
                v446.ltg = v437;
                table.clear(v446.last);
            end;

            for _, v2 in ipairs(sp.order) do
                local v447 = sp.props[v2];
                local v448 = v446.base[v2];
                local u449 = nil;
                local v450 = false;
                local u451;

                if v447.en then
                    u451 = v2;
                    u449 = false;

                    for i = 1, #v447 do
                        local v452 = v447[i];

                        if v452.k == "en" and (v452.t0 <= v445 and (v452.t1 == nil or v445 < v452.t1)) then
                            u449 = true;
                            break;
                        end;

                        local _ = i;
                    end;
                else
                    local v453 = pickTrack(v447, v445);

                    if v453 == nil then
                        v446.tsS[v2] = nil;
                        u451 = v2;
                        u449 = v448;
                    elseif v453.k == "ts" then
                        local v454 = tonumber(v453.a) or 1;
                        local v455 = (tonumber(v453.b) or v454) - v454;
                        local curve = u229.curve;
                        local c = v453.c;
                        local v456 = u229.warp(v453.w, v445 - v453.t0);
                        local d = v453.d;
                        local v457 = v454 + v455 * curve(c, d > 0 and v456 / d or 1);
                        local v458 = v446.tsS[v2];

                        if v458 == nil or (math.abs(v458 - v457) >= 0.001 or (v446.last[v2] == nil or v438)) then
                            if typeof(v448) == "NumberSequence" then
                                v446.tsS[v2] = v457;
                                u449 = scaleSeq(v448, v457);
                                u451 = v2;
                            else
                                u451 = v2;
                            end;
                        else
                            u451 = v2;
                            v450 = true;
                        end;
                    else
                        v446.tsS[v2] = nil;
                        u449 = evalTrack(v453, v445, v448, (v453.sc == 1 or v453.sc == nil and u375[v2]) and v434 and v434 or 1);
                        u451 = v2;
                    end;
                end;

                if not v450 and u449 ~= nil then
                    if beam then
                        if u451 == "Transparency" and (v435 > 0 and typeof(u449) == "NumberSequence") then
                            u449 = blendSeq(u449, v435);
                        elseif u451 == "TextureSpeed" and type(u449) == "number" then
                            u449 = u449 * v436;
                        elseif u451 == "Enabled" and v435 >= 1 then
                            u449 = false;
                        end;
                    elseif trail and (u451 == "Transparency" and (v437 > 0 and typeof(u449) == "NumberSequence")) then
                        u449 = blendSeq(u449, v437);
                    end;

                    if v438 or v446.last[u451] ~= u449 then
                        v446.last[u451] = u449;
                        pcall(function() -- Line: 1401
                            -- upvalues: u442 (copy), u451 (copy), u449 (ref)
                            u442[u451] = u449;
                        end);
                    end;
                end;
            end;
        end;
    end;
end;

local u459 = {
    _kdCache = {},
    _fbCache = {},
    _jCache = {},
    _jN = 0
};

function u459.json(u460) -- Line: 1418
    -- upvalues: u459 (copy), HttpService (copy)
    if type(u460) ~= "string" or u460 == "" then
        return nil;
    end;

    local v461 = u459._jCache[u460];

    if v461 == nil then
        if u459._jN > 512 then
            u459._jCache = {};
            u459._jN = 0;
        end;

        local v462;
        v462, v461 = pcall(function() -- Line: 1426
            -- upvalues: HttpService (ref), u460 (copy)
            return HttpService:JSONDecode(u460);
        end);

        if not (v462 and (v461 ~= nil and v461)) then
            v461 = false;
        end;

        if type(v461) == "table" and (type(v461[1]) == "table" and v461[1].t ~= nil) then
            table.sort(v461, function(p463, p464) -- Line: 1429
                return (p463.t or 0) < (p464.t or 0);
            end);
        end;

        u459._jCache[u460] = v461;
        local v465 = u459;
        v465._jN = v465._jN + 1;
    end;

    return v461 or nil;
end;

local u466 = setmetatable({}, {
    __mode = "k"
});

local function keysSorted(p467) -- Line: 1439
    -- upvalues: u466 (copy)
    local v468 = u466[p467];

    if v468 == nil then
        v468 = true;
        local v469 = nil;

        for i = 1, #p467 do
            local v470 = p467[i];
            local v471 = type(v470) == "table" and (v470.t or 0) or nil;

            if type(v471) ~= "number" or (v471 ~= v471 or v469 ~= nil and v471 < v469) then
                v468 = false;
                break;
            end;

            v469 = v471;
            local _ = i;
        end;

        u466[p467] = v468;
    end;

    return v468;
end;

local function keySeg(p472, p473, p474, p475) -- Line: 1458
    if p474 < 1 then
        p474 = 1;
    elseif p475 - 1 < p474 then
        p474 = p475 - 1;
    end;

    if p473 <= (p472[p474 + 1].t or 0) then
        while p474 > 1 and p473 <= (p472[p474].t or 0) do
            p474 = p474 - 1;
        end;
    else
        repeat
            p474 = p474 + 1;
        until p473 <= (p472[p474 + 1].t or 0);
    end;

    return p474;
end;

local function keyEnd(p476) -- Line: 1468
    -- upvalues: u229 (copy), ease (copy)
    local _e1 = p476._e1;

    if _e1 == nil then
        if p476.c == nil then
            _e1 = ease(1, p476.ease, p476.easeDir);
        else
            _e1 = u229.curve(p476.c, 1);
        end;

        p476._e1 = _e1;
    end;

    return _e1;
end;

function u459.seg(p477, p478, p479, p480) -- Line: 1477
    -- upvalues: keysSorted (copy), keySeg (copy), u229 (copy), ease (copy)
    local v481 = #p477;
    local v482 = p477[v481];
    local v483 = p477[v481];

    if p478 <= (p477[1].t or 0) then
        v482 = p477[1];
        v483 = p477[1];
    elseif p479 and (p478 == p478 and (v481 > 1 and (p478 <= (p477[v481].t or 0) and keysSorted(p477)))) then
        local v484 = keySeg(p477, p478, p479[p480] or 1, v481);
        p479[p480] = v484;
        v482 = p477[v484];
        v483 = p477[v484 + 1];
    elseif not (p479 and (p478 == p478 and (keysSorted(p477) and (p477[v481].t or 0) < p478))) then
        for i = 1, v481 - 1 do
            if p478 <= (p477[i + 1].t or 0) then
                v482 = p477[i];
                v483 = p477[i + 1];
                break;
            end;

            local _ = i;
        end;
    end;

    local v485 = (v483.t or 0) - (v482.t or 0);
    local v486 = v485 > 1e-6 and (math.clamp((p478 - (v482.t or 0)) / v485, 0, 1) or 1) or 1;

    if v486 ~= 1 then
        if v482.c == nil then
            return v482, v483, ease(v486, v482.ease, v482.easeDir);
        end;

        return v482, v483, u229.curve(v482.c, v486);
    end;

    local _e1 = v482._e1;

    if _e1 == nil then
        if v482.c == nil then
            _e1 = ease(1, v482.ease, v482.easeDir);
        else
            _e1 = u229.curve(v482.c, 1);
        end;

        v482._e1 = _e1;
    end;

    return v482, v483, _e1;
end;

function u459.chanNum(p487, p488, p489, p490, p491) -- Line: 1501
    -- upvalues: u459 (copy)
    if type(p487) ~= "table" or #p487 == 0 then
        return p489;
    end;

    local v492, v493, v494 = u459.seg(p487, p488, p490, p491);
    local v495 = tonumber(v492.v) or 0;
    local v496 = tonumber(v493.v);

    if v496 == nil then
        v496 = v495;
    end;

    return v495 + (v496 - v495) * v494;
end;

local u497 = { 0, 0, 0 };

function u459.chanVec(p498, p499, p500, p501) -- Line: 1512
    -- upvalues: u459 (copy), u497 (copy)
    if type(p498) ~= "table" or #p498 == 0 then
        return nil;
    end;

    local v502, v503, v504 = u459.seg(p498, p499, p500, p501);
    local v505 = type(v502.v) == "table" and v502.v or u497;
    local v506;

    if type(v503.v) == "table" then
        v506 = v503.v or v505;
    else
        v506 = v505;
    end;

    return (v505[1] or 0) + ((v506[1] or 0) - (v505[1] or 0)) * v504, (v505[2] or 0) + ((v506[2] or 0) - (v505[2] or 0)) * v504, (v505[3] or 0) + ((v506[3] or 0) - (v505[3] or 0)) * v504;
end;

function u459.extraLife(p507) -- Line: 1520
    -- upvalues: u459 (copy)
    local Attribute = p507:GetAttribute("MMDelay");
    local v508 = tonumber(Attribute);
    local math_max_ret = math.max((v508 == nil or not v508) and 0 or v508, 0);

    if p507:GetAttribute("MMEmit") == "List" then
        local v509 = u459.json(p507:GetAttribute("MMList"));
        local v510 = 0;

        if type(v509) == "table" then
            for _, v in ipairs(v509) do
                if type(v) == "table" then
                    local v511 = tonumber(v[1]);

                    if v510 < ((v511 == nil or not v511) and 0 or v511) then
                        v510 = tonumber(v[1]);

                        if v510 == nil or not v510 then
                            v510 = 0;
                        end;
                    end;
                end;
            end;
        end;

        math_max_ret = math_max_ret + v510;
    end;

    return math_max_ret;
end;

function u459.spinCF(p512, p513, p514, p515) -- Line: 1535
    -- upvalues: u229 (copy)
    if not (p512.axis and (p512.w0 ~= 0 or p512.w1 ~= 0)) then
        return p512.cf0;
    end;

    local v516;

    if p513 <= 1 then
        v516 = p514 * (p512.w0 * p513 + (p512.w1 - p512.w0) * u229.area(p512.c, p513));
    else
        local v517 = p512.w0 + (p512.w1 - p512.w0) * u229.curve(p512.c, 1);
        v516 = p514 * (p512.w0 + (p512.w1 - p512.w0) * u229.area(p512.c, 1)) + v517 * math.max(p515 - p514, 0);
    end;

    return p512.cf0 * CFrame.fromAxisAngle(p512.axis, p512.mag * v516);
end;

function u459.onBirth(p518) -- Line: 1547
    for _, descendant in ipairs(p518:GetDescendants()) do
        if descendant:GetAttribute("MMOn") == true then
            if descendant:IsA("Trail") then
                pcall(function() -- Line: 1551
                    -- upvalues: descendant (copy)
                    descendant.Enabled = true;
                    descendant:Clear();
                end);
            else
                pcall(function() -- Line: 1556
                    -- upvalues: descendant (copy)
                    descendant.Enabled = true;
                end);
            end;
        end;
    end;
end;

function u459.fbIndex(p519, p520, p521) -- Line: 1562
    -- upvalues: u229 (copy)
    local v522 = #p519.frames;
    local math_max_ret = math.max(0, p520 - (p519.delay or 0));

    if not p519.dur then
        if not p519.fit then
            return math.floor(math_max_ret * p519.fps) % v522;
        end;

        local v523 = math_max_ret / math.max(p521 - (p519.delay or 0), 0.01) * v522;
        local math_floor_ret = math.floor(v523);

        return math.clamp(math_floor_ret, 0, v522 - 1);
    end;

    local v524 = u229.curve(p519.c, p519.dur > 0 and (math_max_ret / p519.dur or 1) or 1);

    if not p519.rnd then
        local math_floor_ret = math.floor(v524 * v522);

        return math.clamp(math_floor_ret, 0, v522 - 1);
    end;

    local math_floor_ret = math.floor(v522 * v524 + 0.5);
    local math_max_ret2 = math.max(math_floor_ret, 1);

    return math.clamp(math_max_ret2, 1, v522) - 1;
end;

local function meshChannels(p525) -- Line: 1576
    -- upvalues: u459 (copy), HttpService (copy)
    local Attribute = p525:GetAttribute("MMKeys");
    local v526;

    if type(Attribute) == "string" and #Attribute > 0 then
        local v527 = u459._kdCache[Attribute];

        if v527 == nil then
            local v528;
            v528, v527 = pcall(function() -- Line: 1582
                -- upvalues: HttpService (ref), Attribute (copy)
                return HttpService:JSONDecode(Attribute);
            end);

            if not (v528 and (type(v527) == "table" and v527)) then
                v527 = false;
            end;

            u459._kdCache[Attribute] = v527;
        end;

        v526 = v527 or nil;
    else
        v526 = nil;
    end;

    return v526;
end;

function u459.flipbook(u529) -- Line: 1591
    -- upvalues: u459 (copy), HttpService (copy)
    local v530 = u459._fbCache[u529];

    if not v530 then
        local success, result = pcall(function() -- Line: 1594
            -- upvalues: HttpService (ref), u529 (copy)
            return HttpService:JSONDecode(u529);
        end);

        if success and (type(result) == "table" and (type(result.frames) == "table" and #result.frames > 0)) then
            v530 = {
                src = u529,
                frames = result.frames
            };
            local v531 = tonumber(result.fps);
            v530.fps = (v531 == nil or not v531) and 24 or v531;
            v530.fit = result.fit ~= false;
            local v532 = tonumber(result.delay);
            v530.delay = math.max((v532 == nil or not v532) and 0 or v532, 0);
            v530.dur = tonumber(result.dur);
            v530.c = result.c;
            v530.rnd = result.rnd == true;
        else
            v530 = {
                src = u529
            };
        end;

        u459._fbCache[u529] = v530;
    end;

    return v530;
end;

function u459.warm(p533) -- Line: 1606
    -- upvalues: meshChannels (copy), u459 (copy)
    meshChannels(p533);
    local Attribute = p533:GetAttribute("MMFb");

    if type(Attribute) == "string" and #Attribute > 0 then
        u459.flipbook(Attribute);
    end;

    for _, child in ipairs(p533:GetChildren()) do
        if child:IsA("Decal") then
            local Attribute2 = child:GetAttribute("MMFb");

            if type(Attribute2) == "string" and #Attribute2 > 0 then
                u459.flipbook(Attribute2);
            end;
        end;
    end;
end;

local function evCh(p534, p535, p536, p537, p538, p539, p540) -- Line: 1618
    -- upvalues: keysSorted (copy), keySeg (copy), u229 (copy), ease (copy)
    if type(p534) ~= "table" then
        return p536, p537, p538;
    end;

    local v541 = #p534;

    if v541 == 0 then
        return p536, p537, p538;
    end;

    local v542;

    if v541 == 1 or p535 <= (p534[1].t or 0) then
        v542 = p534[1];
    elseif (p534[v541].t or 0) <= p535 then
        v542 = p534[v541];
    else
        if p539 and (p535 == p535 and keysSorted(p534)) then
            local v543 = keySeg(p534, p535, p539[p540] or 1, v541);
            p539[p540] = v543;
            local v544 = p534[v543];
            local v545 = p534[v543 + 1];
            local v546 = (v545.t or 0) - (v544.t or 0);
            local v547 = v546 > 0 and ((p535 - (v544.t or 0)) / v546 or 0) or 0;
            local v548 = v544.c ~= nil and u229.curve(v544.c, v547) or ease(v547, v544.ease, v544.easeDir);
            local v = v544.v;
            local v2 = v545.v;
            local v549, v550, v551;

            if type(v) == "table" then
                v549 = v[1] or 0;
                v550 = v[2] or 0;
                v551 = v[3] or 0;
            else
                v549 = tonumber(v) or 0;
                v550 = 0;
                v551 = 0;
            end;

            local v552, v553, v554;

            if type(v2) == "table" then
                v552 = v2[1] or 0;
                v553 = v2[2] or 0;
                v554 = v2[3] or 0;
            else
                v552 = tonumber(v2) or 0;
                v553 = 0;
                v554 = 0;
            end;

            return v549 + (v552 - v549) * v548, v550 + (v553 - v550) * v548, v551 + (v554 - v551) * v548;
        end;

        for i = 1, v541 - 1 do
            local v555 = p534[i];
            local v556 = p534[i + 1];

            if (v555.t or 0) <= p535 and p535 <= (v556.t or 0) then
                local v557 = (v556.t or 0) - (v555.t or 0);
                local v558 = v557 > 0 and ((p535 - (v555.t or 0)) / v557 or 0) or 0;
                local v559 = v555.c ~= nil and u229.curve(v555.c, v558) or ease(v558, v555.ease, v555.easeDir);
                local v = v555.v;
                local v2 = v556.v;
                local v560, v561, v562;

                if type(v) == "table" then
                    v560 = v[1] or 0;
                    v561 = v[2] or 0;
                    v562 = v[3] or 0;
                else
                    v560 = tonumber(v) or 0;
                    v561 = 0;
                    v562 = 0;
                end;

                local v563, v564, v565;

                if type(v2) == "table" then
                    v563 = v2[1] or 0;
                    v564 = v2[2] or 0;
                    v565 = v2[3] or 0;
                else
                    v563 = tonumber(v2) or 0;
                    v564 = 0;
                    v565 = 0;
                end;

                return v560 + (v563 - v560) * v559, v561 + (v564 - v561) * v559, v562 + (v565 - v562) * v559;
            end;

            local _ = i;
        end;

        v542 = p534[v541];
    end;

    local v = v542.v;

    if type(v) == "table" then
        return v[1] or 0, v[2] or 0, v[3] or 0;
    end;

    return tonumber(v) or 0, 0, 0;
end;

local function keyRotCF(p566) -- Line: 1661
    local _rcf = p566._rcf;

    if _rcf == nil then
        local v = p566.v;
        local v567 = type(v) == "table" and (v[1] or 0) or 0;
        local v568 = type(v) == "table" and (v[2] or 0) or 0;
        local v569 = type(v) == "table" and (v[3] or 0) or 0;
        _rcf = CFrame.fromEulerAnglesXYZ(math.rad(v567), math.rad(v568), (math.rad(v569)));
        p566._rcf = _rcf;
    end;

    return _rcf;
end;

local CFrame_new_ret = CFrame.new();

local function evChRot(p570, p571, p572, p573) -- Line: 1677
    -- upvalues: CFrame_new_ret (copy), keyRotCF (copy), keysSorted (copy), keySeg (copy), u229 (copy), ease (copy)
    if type(p570) ~= "table" then
        return CFrame_new_ret;
    end;

    local v574 = #p570;

    if v574 == 0 then
        return CFrame_new_ret;
    end;

    if v574 == 1 or p571 <= (p570[1].t or 0) then
        return keyRotCF(p570[1]);
    end;

    if (p570[v574].t or 0) <= p571 then
        return keyRotCF(p570[v574]);
    end;

    if not (p572 and (p571 == p571 and keysSorted(p570))) then
        for i = 1, v574 - 1 do
            local v575 = p570[i];
            local v576 = p570[i + 1];

            if (v575.t or 0) <= p571 and p571 <= (v576.t or 0) then
                local v577 = (v576.t or 0) - (v575.t or 0);
                local v578 = v577 > 0 and ((p571 - (v575.t or 0)) / v577 or 0) or 0;
                local v579 = v575.c ~= nil and u229.curve(v575.c, v578) or ease(v578, v575.ease, v575.easeDir);

                return keyRotCF(v575):Lerp(keyRotCF(v576), v579);
            end;

            local _ = i;
        end;

        return keyRotCF(p570[v574]);
    end;

    local v580 = keySeg(p570, p571, p572[p573] or 1, v574);
    p572[p573] = v580;
    local v581 = p570[v580];
    local v582 = p570[v580 + 1];
    local v583 = (v582.t or 0) - (v581.t or 0);
    local v584 = v583 > 0 and ((p571 - (v581.t or 0)) / v583 or 0) or 0;
    local v585 = v581.c ~= nil and u229.curve(v581.c, v584) or ease(v584, v581.ease, v581.easeDir);

    return keyRotCF(v581):Lerp(keyRotCF(v582), v585);
end;

local function spinTokens(p586) -- Line: 1704
    local v587 = {};

    if type(p586) == "string" then
        for i in p586:gmatch("(-?[%d%.eE+-]+)") do
            v587[#v587 + 1] = tonumber(i) or 0;
        end;
    end;

    return v587;
end;

local function fbTexOf(p588, p589) -- Line: 1712
    local _tex = p588._tex;

    if not _tex then
        _tex = {};
        p588._tex = _tex;
    end;

    local v590 = _tex[p589];

    if not v590 then
        v590 = "rbxassetid://" .. tostring(p588.frames[p589]);
        _tex[p589] = v590;
    end;

    return v590;
end;

local function meshSpec(p591, u592) -- Line: 1726
    -- upvalues: u459 (copy), spinTokens (copy), parseCF12 (copy), u229 (copy)
    local _spec = p591._spec;

    if not _spec then
        _spec = {};
        p591._spec = _spec;
        p591._specConn = {};
    end;

    local v593 = _spec[u592];

    if v593 and not v593.dirty then
        return v593;
    end;

    if not p591._specConn[u592] then
        p591._specConn[u592] = u592.AttributeChanged:Connect(function() -- Line: 1736
            -- upvalues: _spec (ref), u592 (copy)
            local v594 = _spec[u592];

            if v594 then
                v594.dirty = true;
            end;
        end);
    end;

    local Attributes = u592:GetAttributes();
    local v595 = tonumber(Attributes.MMLife);
    local v596 = (v595 == nil or not v595) and 1 or v595;
    local v597 = tonumber(Attributes.MMRate);
    local v598 = (v597 == nil or not v597) and 0 or v597;
    local MMEmit = Attributes.MMEmit;
    local v599 = MMEmit ~= "Burst" and (MMEmit ~= "Rate" and (MMEmit ~= "Iterate" and MMEmit ~= "List")) and (v598 > 0 and "Rate" or "Burst") or MMEmit;
    local v600, v601 = tostring(Attributes.MMLifeRnd or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v602 = tonumber(v600);
    local v603 = tonumber(v601);

    if v602 and v603 then
        if v603 >= v602 then
            local v604 = v602;
            v602 = v603;
            v603 = v604;
        end;
    else
        v603 = nil;
        v602 = nil;
    end;

    local v605, v606 = tostring(Attributes.MMRotX or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v607 = tonumber(v605);
    local v608 = tonumber(v606);

    if v607 and v608 then
        if v608 >= v607 then
            local v609 = v607;
            v607 = v608;
            v608 = v609;
        end;
    else
        v608 = nil;
        v607 = nil;
    end;

    local v610, v611 = tostring(Attributes.MMRotY or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v612 = tonumber(v610);
    local v613 = tonumber(v611);

    if v612 and v613 then
        if v613 >= v612 then
            local v614 = v612;
            v612 = v613;
            v613 = v614;
        end;
    else
        v613 = nil;
        v612 = nil;
    end;

    local v615, v616 = tostring(Attributes.MMRotZ or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v617 = tonumber(v615);
    local v618 = tonumber(v616);

    if v617 and v618 then
        if v618 >= v617 then
            local v619 = v617;
            v617 = v618;
            v618 = v619;
        end;
    else
        v618 = nil;
        v617 = nil;
    end;

    local v620, v621 = tostring(Attributes.MMScaleRnd or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v622 = tonumber(v620);
    local v623 = tonumber(v621);

    if v622 and v623 then
        if v623 >= v622 then
            local v624 = v622;
            v622 = v623;
            v623 = v624;
        end;
    else
        v623 = nil;
        v622 = nil;
    end;

    local v625, v626, v627 = tostring(Attributes.MMRotOff or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v628;

    if v625 then
        local v629 = tonumber(v625) or 0;
        local v630 = tonumber(v626) or 0;
        local v631 = tonumber(v627) or 0;
        v628 = Vector3.new(v629, v630, v631);
    else
        v628 = Vector3.new(0, 0, 0);
    end;

    local v632, v633, v634 = tostring(Attributes.MMStartScale or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v635;

    if v632 then
        local v636 = tonumber(v632) or 0;
        local v637 = tonumber(v633) or 0;
        local v638 = tonumber(v634) or 0;
        v635 = Vector3.new(v636, v637, v638);
    else
        v635 = Vector3.new(1, 1, 1);
    end;

    local v639, v640, v641 = tostring(Attributes.MMNativeSize or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v642;

    if v639 then
        local v643 = tonumber(v639) or 0;
        local v644 = tonumber(v640) or 0;
        local v645 = tonumber(v641) or 0;
        v642 = Vector3.new(v643, v644, v645);
    else
        v642 = Vector3.new(0, 0, 0);
    end;

    local MMRotSpeed = Attributes.MMRotSpeed;
    local v646, v647;

    if type(MMRotSpeed) == "number" then
        v646 = 0;
        v647 = 0;
    else
        local v648, v649, v650 = tostring(MMRotSpeed or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
        local v651;

        if v648 then
            local v652 = tonumber(v648) or 0;
            local v653 = tonumber(v649) or 0;
            local v654 = tonumber(v650) or 0;
            v651 = Vector3.new(v652, v653, v654);
        else
            v651 = Vector3.new(0, 0, 0);
        end;

        v647 = v651.X;
        MMRotSpeed = v651.Y;
        v646 = v651.Z;
    end;

    local MMSpinInit = Attributes.MMSpinInit;
    local v655;

    if type(MMSpinInit) == "string" then
        local MMSpinC = Attributes.MMSpinC;
        local v656 = "OC";

        if MMSpinC == "L" then
            v655 = nil;
        else
            v655 = type(MMSpinC) == "string" and (u459.json(MMSpinC) or "OC") or v656;
        end;
    else
        v655 = nil;
    end;

    local MMFb = Attributes.MMFb;
    local v657 = {
        life = v596,
        rate = v598,
        emitMode = v599,
        lifeMin = v603,
        lifeMax = v602
    };
    local v658;

    if v603 then
        v658 = math.max(v603, v602, 0.05) or v596;
    else
        v658 = v596;
    end;

    v657.lifeBound = v658;
    local v659 = tonumber(Attributes.MMDelay);
    v657.mmDelay = math.max((v659 == nil or not v659) and 0 or v659, 0);
    local v660 = tonumber(Attributes.MMBurstCount);
    local math_floor_ret = math.floor((v660 == nil or not v660) and 1 or v660);
    v657.bc = math.clamp(math_floor_ret, 1, 50);
    local v661 = tonumber(Attributes.MMIterInterval);
    v657.iterInterval = math.max((v661 == nil or not v661) and 0.5 or v661, 0.005);
    local v662 = tonumber(Attributes.MMIterCount);
    local math_floor_ret2 = math.floor((v662 == nil or not v662) and 3 or v662);
    v657.iterCount = math.clamp(math_floor_ret2, 1, 50);
    local v663;

    if v599 == "List" then
        v663 = u459.json(Attributes.MMList) or nil;
    else
        v663 = nil;
    end;

    v657.list = v663;
    v657.rx0 = v608;
    v657.rx1 = v607;
    v657.ry0 = v613;
    v657.ry1 = v612;
    v657.rz0 = v618;
    v657.rz1 = v617;
    v657.rotOffCF = CFrame.fromEulerAnglesXYZ(math.rad(v628.X), math.rad(v628.Y), (math.rad(v628.Z)));
    v657.yxz = Attributes.MMRotOrder == "YXZ";
    local v664, v665, v666 = tostring(Attributes.MMOffset or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v667;

    if v664 then
        local v668 = tonumber(v664) or 0;
        local v669 = tonumber(v665) or 0;
        local v670 = tonumber(v666) or 0;
        v667 = Vector3.new(v668, v669, v670);
    else
        v667 = Vector3.new(0, 0, 0);
    end;

    v657.posOff = v667;
    local v671;

    if type(MMSpinInit) == "string" then
        v671 = spinTokens(MMSpinInit) or nil;
    else
        v671 = nil;
    end;

    v657.siV = v671;
    v657.swV = spinTokens(Attributes.MMSpinW);
    v657.spinC = v655;
    v657.rmr = Attributes.MMSpinMode == "RMR";
    v657.smn = v623;
    v657.smx = v622;
    v657.sDef = v635;
    local X = v635.X;
    local Y = v635.Y;
    local Z = v635.Z;
    local v672, v673, v674 = tostring(Attributes.MMEndScale or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v675;

    if v672 then
        local v676 = tonumber(v672) or 0;
        local v677 = tonumber(v673) or 0;
        local v678 = tonumber(v674) or 0;
        v675 = Vector3.new(v676, v677, v678);
    else
        v675 = Vector3.new(X or 0, Y or 0, Z or 0);
    end;

    v657.eDef = v675;
    v657.ease = Attributes.MMEase;
    v657.easeDir = Attributes.MMEaseDir;
    v657.nat = v642;
    local v679;

    if v642.X == 0 or v642.Y == 0 then
        v679 = false;
    else
        v679 = v642.Z ~= 0;
    end;

    v657.natOn = v679;
    v657.endRel = parseCF12(Attributes.MMEndRel);
    v657.sxV = v647;
    v657.syV = MMRotSpeed;
    v657.szV = v646;
    v657.spinOn = (v647 ~= 0 or MMRotSpeed ~= 0) and true or v646 ~= 0;
    v657.lockFree = Attributes.MMLockToBlock ~= true;
    local v680 = tonumber(Attributes.MMDur);

    if v680 == nil or not v680 then
        v680 = v596;
    end;

    v657.dK = v680;
    local v681 = tonumber(Attributes.MMStartT);
    v657.t0 = (v681 == nil or not v681) and 0 or v681;
    local v682 = tonumber(Attributes.MMEndT);
    v657.t1 = (v682 == nil or not v682) and 1 or v682;
    v657.tEase = Attributes.MMTEase;
    v657.tEaseDir = Attributes.MMTEaseDir;
    v657.xfer = Attributes.MMXferT == true;
    v657.freezeBirth = Attributes.MMFreezeBirth == true;
    v657.ground = Attributes.TakeGroundColor == true;
    local v683 = tonumber(Attributes.GroundColorPercent);
    v657.groundPct = math.clamp((v683 == nil or not v683) and 100 or v683, 0, 100) / 100;
    v657.groundOnly = Attributes.GroundEmitOnly ~= false;
    local v684;

    if type(MMFb) == "string" and #MMFb > 0 then
        v684 = u459.flipbook(MMFb) or nil;
    else
        v684 = nil;
    end;

    v657.fbD = v684;
    v657.fxt = u229.has(u592);
    _spec[u592] = v657;

    return v657;
end;

function u459.newRuntime(p685) -- Line: 1825
    local v686 = {};

    for _, descendant in ipairs(p685:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant:GetAttribute("VFXCoreMeshSpec") == true then
            descendant.Transparency = 1;

            for _, child in ipairs(descendant:GetChildren()) do
                if child:IsA("Decal") then
                    child.Transparency = 1;
                end;
            end;

            v686[#v686 + 1] = descendant;
        end;
    end;

    return {
        templates = v686,
        slots = {},
        rolls = {},
        rng = Random.new()
    };
end;

local function poolableTemplate(p687) -- Line: 1839
    -- upvalues: u229 (copy)
    if u229.has(p687) then
        return false;
    end;

    for _, descendant in ipairs(p687:GetDescendants()) do
        if not (descendant:IsA("SpecialMesh") or (descendant:IsA("Decal") or descendant:IsA("Texture"))) then
            return false;
        end;
    end;

    return true;
end;

function u459.fillPool(p688, p689) -- Line: 1847
    -- upvalues: poolableTemplate (copy), u459 (copy)
    local v690 = p689 or 64;
    local v691 = 0;

    for _, v in ipairs(p688.templates) do
        if v690 <= v691 then
            break;
        end;

        if poolableTemplate(v) then
            local Attribute = v:GetAttribute("MMEmit");
            local Attribute2 = v:GetAttribute("MMRate");
            local v692 = tonumber(Attribute2);
            local v693 = Attribute ~= "Burst" and (Attribute ~= "Rate" and (Attribute ~= "Iterate" and Attribute ~= "List")) and (((v692 == nil or not v692) and 0 or v692) > 0 and "Rate" or "Burst") or Attribute;
            local v694 = 0;

            if v693 == "Burst" then
                local Attribute3 = v:GetAttribute("MMBurstCount");
                local v695 = tonumber(Attribute3);
                local math_floor_ret = math.floor((v695 == nil or not v695) and 1 or v695);
                local math_clamp_ret = math.clamp(math_floor_ret, 1, 50);
                v694 = math_clamp_ret <= 1 and 1 or math_clamp_ret;
            elseif v693 == "Iterate" then
                local Attribute3 = v:GetAttribute("MMIterCount");
                local v696 = tonumber(Attribute3);
                local math_floor_ret = math.floor((v696 == nil or not v696) and 3 or v696);
                v694 = math.clamp(math_floor_ret, 1, 50);
            elseif v693 == "List" then
                local v697 = u459.json(v:GetAttribute("MMList"));
                v694 = type(v697) == "table" and #v697 or 0;
            end;

            local math_min_ret = math.min(v694, 50, v690 - v691);

            if math_min_ret > 0 then
                local Archivable = v.Archivable;
                v.Archivable = true;
                local u698 = v;
                local v699 = {};

                for i = 1, math_min_ret do
                    local success, result = pcall(function() -- Line: 1874
                        -- upvalues: u698 (copy)
                        return u698:Clone();
                    end);
                    local v700;

                    if success and result then
                        result:SetAttribute("VFXCoreMeshSpec", nil);
                        result.Name = "VFXCoreMeshLive";
                        v699[#v699 + 1] = result;
                        v700 = i;
                    else
                        v700 = i;
                    end;
                end;

                u698.Archivable = Archivable;
                p688.pool = p688.pool or {};
                p688.pool[u698] = v699;
                v691 = v691 + #v699;
            end;
        end;
    end;

    return v691;
end;

function u459.dropPool(p701) -- Line: 1891
    local v702;

    if p701 then
        v702 = p701.pool;
    else
        v702 = p701;
    end;

    if not v702 then
        return;
    end;

    p701.pool = nil;

    for _, v in pairs(v702) do
        for _, v2 in ipairs(v) do
            pcall(function() -- Line: 1897
                -- upvalues: v2 (copy)
                v2:Destroy();
            end);
        end;
    end;
end;

local function rollFor(p703, p704, p705, p706, p707, p708) -- Line: 1902
    local v709 = p703.rolls[p704];

    if not v709 then
        v709 = {};
        p703.rolls[p704] = v709;
    end;

    local v710 = v709[p706];

    if not v710 then
        v710 = {};
        v709[p706] = v710;
    end;

    local v711 = v710[p705];

    if v711 == nil then
        v711 = p703.rng:NextNumber(p707, p708);
        v710[p705] = v711;
    end;

    return v711;
end;

local function cloneState(u712, u713, p714, p715, p716) -- Line: 1922
    -- upvalues: rollFor (copy), u459 (copy)
    local u717 = p716.rk or p716.n;
    local v718 = p714.rx0 and (rollFor(u712, u713, u717, "rx", p714.rx0, p714.rx1) or 0) or 0;
    local v719 = p714.ry0 and (rollFor(u712, u713, u717, "ry", p714.ry0, p714.ry1) or 0) or 0;
    local v720 = p714.rz0 and (rollFor(u712, u713, u717, "rz", p714.rz0, p714.rz1) or 0) or 0;
    local v721;

    if p714.siV then
        u712.spinC = u712.spinC or setmetatable({}, {
            __mode = "k"
        });
        v721 = u712.spinC[p715];

        if v721 == nil then
            local siV = p714.siV;

            local function pick(p722, p723, p724) -- Line: 1933
                -- upvalues: rollFor (ref), u712 (copy), u713 (copy), u717 (copy)
                if p722 == p723 then
                    return p722;
                end;

                return rollFor(u712, u713, u717, p724, math.min(p722, p723), (math.max(p722, p723)));
            end;

            if #siV >= 6 then
                local v725 = {};
                local v726 = siV[1];
                local v727 = siV[2];

                if v726 ~= v727 then
                    v726 = rollFor(u712, u713, u717, "sx", math.min(v726, v727), (math.max(v726, v727)));
                end;

                local v728 = siV[3];
                local v729 = siV[4];

                if v728 ~= v729 then
                    v728 = rollFor(u712, u713, u717, "sy", math.min(v728, v729), (math.max(v728, v729)));
                end;

                local v730 = siV[5];
                local v731 = siV[6];

                if v730 ~= v731 then
                    v730 = rollFor(u712, u713, u717, "sz", math.min(v730, v731), (math.max(v730, v731)));
                end;

                v725[1], v725[2], v725[3] = v726, v728, v730;
                local swV = p714.swV;
                local v732;

                if #swV >= 2 then
                    local v733 = swV[1];
                    local v734 = swV[2];

                    if v733 ~= v734 then
                        v733 = rollFor(u712, u713, u717, "w0", math.min(v733, v734), (math.max(v733, v734)));
                    end;

                    v732 = v733 or 0;
                else
                    v732 = 0;
                end;

                local v735;

                if #swV >= 4 then
                    local v736 = swV[3];
                    local v737 = swV[4];

                    if v736 ~= v737 then
                        v736 = rollFor(u712, u713, u717, "w1", math.min(v736, v737), (math.max(v736, v737)));
                    end;

                    v735 = v736 or v732;
                else
                    v735 = v732;
                end;

                local math_sign_ret = math.sign(v725[1]);
                local math_sign_ret2 = math.sign(v725[2]);
                local math_sign_ret3 = math.sign(v725[3]);
                local Vector3_new_ret = Vector3.new(math_sign_ret, math_sign_ret2, math_sign_ret3);
                v721 = {
                    cf0 = CFrame.fromOrientation(math.rad(v725[1]), math.rad(v725[2]), (math.rad(v725[3])))
                };
                local v738;

                if Vector3_new_ret.Magnitude > 0 then
                    v738 = Vector3_new_ret.Unit or nil;
                else
                    v738 = nil;
                end;

                v721.axis = v738;
                v721.mag = Vector3_new_ret.Magnitude;
                v721.w0 = v732;
                v721.w1 = v735;
                v721.c = p714.spinC;
                v721.rmr = p714.rmr;
            else
                v721 = false;
            end;

            u712.spinC[p715] = v721;
        end;
    else
        v721 = nil;
    end;

    local v739;

    if p714.smn and not p716.single then
        local v740 = rollFor(u712, u713, u717, "scl", p714.smn, p714.smx);
        v739 = math.max(v740, 0.01);
    else
        v739 = 1;
    end;

    local posOff = p714.posOff;

    if p716.lo then
        local v741 = tonumber(p716.lo[2]);
        local v742 = tonumber(p716.lo[3]);
        local v743 = tonumber(p716.lo[4]);
        posOff = posOff + Vector3.new((v741 == nil or not v741) and 0 or v741, (v742 == nil or not v742) and 0 or v742, (v743 == nil or not v743) and 0 or v743);
    end;

    local v744 = {};

    for _, child in ipairs(p715:GetChildren()) do
        if child:IsA("Decal") then
            local Attribute = child:GetAttribute("MMFb");
            local v745 = {
                inst = child,
                dt = u459.json(child:GetAttribute("MMDT")),
                dc = u459.json(child:GetAttribute("MMDC"))
            };
            local v746;

            if type(Attribute) == "string" and #Attribute > 0 then
                v746 = u459.flipbook(Attribute) or nil;
            else
                v746 = nil;
            end;

            v745.fb = v746;
            v744[#v744 + 1] = v745;
        end;
    end;

    return {
        clone = p715,
        instRot = p714.rotOffCF * (p714.yxz and CFrame.fromOrientation(math.rad(v718), math.rad(v719), (math.rad(v720))) or CFrame.fromEulerAnglesXYZ(math.rad(v718), math.rad(v719), (math.rad(v720)))),
        spR = v721,
        scl = v739,
        posOff = posOff,
        sm = p715:FindFirstChildOfClass("SpecialMesh"),
        decals = v744
    };
end;

local function meshSetSize(p747, p748) -- Line: 1986
    p747.Size = p748;
end;

local function meshSetColor(p749, p750) -- Line: 1987
    p749.Color = p750;
end;

local function meshRid(p751, p752, p753) -- Line: 1989
    if p752 == 0 then
        return p753;
    end;

    local _rid = p751._rid;

    if not _rid then
        _rid = {};
        p751._rid = _rid;
    end;

    local v754 = _rid[p752];

    if not v754 then
        v754 = {};
        _rid[p752] = v754;
    end;

    local v755 = v754[p753];

    if not v755 then
        v755 = p752 .. ":" .. p753;
        v754[p753] = v755;
    end;

    return v755;
end;

local function meshRollLife(p756, p757, p758, p759, p760) -- Line: 2009
    -- upvalues: rollFor (copy), meshRid (copy)
    if not p758.lifeMin then
        return p758.life;
    end;

    local v761 = rollFor(p756, p757, meshRid(p756, p759, p760), "life", p758.lifeMin, p758.lifeMax);

    return math.max(v761, 0.05);
end;

local function meshEnt(p762, p763, p764, p765, p766, p767, p768, p769) -- Line: 2014
    local v770 = p762._eN + 1;
    p762._eN = v770;
    local v771 = p762._eP[v770];

    if not v771 then
        v771 = {};
        p762._eP[v770] = v771;
    end;

    v771.key = p763;
    v771.tl = p764;
    v771.n = p765;
    v771.rk = p766;
    v771.lifeI = p767;
    v771.single = p768;
    v771.lo = p769;
    v771.fr = p762._fRot;
end;

local function meshEmit(p772, p773, p774, p775, p776, p777, p778, p779) -- Line: 2026
    -- upvalues: meshRid (copy), meshEnt (copy), rollFor (copy)
    local v780 = p778 or (1 / 0);
    local emitMode = p774.emitMode;

    if emitMode ~= "Burst" then
        if emitMode ~= "Iterate" then
            if emitMode == "List" then
                local list = p774.list;

                if type(list) == "table" then
                    for i, v in ipairs(list) do
                        if type(v) == "table" then
                            local v781 = tonumber(v[1]);
                            local v782 = (v781 == nil or not v781) and 0 or v781;
                            local v783 = p775 - v782;
                            local v784 = i - 1;
                            local v785;

                            if p774.lifeMin then
                                local v786 = rollFor(p772, p773, meshRid(p772, p776, v784), "life", p774.lifeMin, p774.lifeMax);
                                v785 = math.max(v786, 0.05);
                            else
                                v785 = p774.life;
                            end;

                            if v783 >= 0 and (v783 <= v785 and v782 <= v780 + 1e-6) then
                                meshEnt(p772, meshRid(p772, p776, i + 1), v783, i - 1, meshRid(p772, p776, i - 1), v785, nil, v);
                            end;
                        end;
                    end;

                    return;
                end;
            else
                local v787 = 1 / math.max(p774.rate, 0.05);
                local v788 = math.min(p775, p777 or (p779 or p775), v780) / v787;
                local math_floor_ret = math.floor(v788);

                if p774.lifeMin then
                    p772._rolled = p772._rolled or {};
                    local v789 = p772._rolled[p773];

                    if not v789 then
                        v789 = {};
                        p772._rolled[p773] = v789;
                    end;

                    local v790 = v789[p776] or -1;

                    for i = v790 + 1, math_floor_ret do
                        local v791;

                        if p774.lifeMin then
                            local v792 = rollFor(p772, p773, meshRid(p772, p776, i), "life", p774.lifeMin, p774.lifeMax);
                            math.max(v792, 0.05);
                            v791 = i;
                        else
                            local _ = p774.life;
                            v791 = i;
                        end;
                    end;

                    if v790 < math_floor_ret then
                        v789[p776] = math_floor_ret;
                    end;
                end;

                local v793 = math.floor((p775 - p774.lifeBound) / v787) - 1;

                for i = math.max(v793, 0), math_floor_ret do
                    local v794 = p775 - i * v787;
                    local v795;

                    if p774.lifeMin then
                        local v796 = rollFor(p772, p773, meshRid(p772, p776, i), "life", p774.lifeMin, p774.lifeMax);
                        v795 = math.max(v796, 0.05);
                    else
                        v795 = p774.life;
                    end;

                    local v797;

                    if v794 >= 0 and v794 <= v795 then
                        meshEnt(p772, meshRid(p772, p776, i + 2), v794, i, meshRid(p772, p776, i), v795, nil, nil);
                        v797 = i;
                    else
                        v797 = i;
                    end;
                end;
            end;

            return;
        end;

        local iterInterval = p774.iterInterval;

        for i = 0, p774.iterCount - 1 do
            local v798 = i * iterInterval;
            local v799 = p775 - v798;
            local v800;

            if p774.lifeMin then
                local v801 = rollFor(p772, p773, meshRid(p772, p776, i), "life", p774.lifeMin, p774.lifeMax);
                v800 = math.max(v801, 0.05);
            else
                v800 = p774.life;
            end;

            local v802;

            if v799 >= 0 and (v799 <= v800 and v798 <= v780 + 1e-6) then
                meshEnt(p772, meshRid(p772, p776, i + 2), v799, i, meshRid(p772, p776, i), v800, nil, nil);
                v802 = i;
            else
                v802 = i;
            end;
        end;

        return;
    end;

    local bc = p774.bc;

    if bc > 1 then
        for i = 0, bc - 1 do
            local v803;

            if p774.lifeMin then
                local v804 = rollFor(p772, p773, meshRid(p772, p776, i), "life", p774.lifeMin, p774.lifeMax);
                v803 = math.max(v804, 0.05);
            else
                v803 = p774.life;
            end;

            local v805;

            if p775 >= 0 and p775 <= v803 then
                meshEnt(p772, meshRid(p772, p776, i + 2), p775, i, meshRid(p772, p776, i), v803, nil, nil);
                v805 = i;
            else
                v805 = i;
            end;
        end;

        return;
    end;

    local v806 = meshRid(p772, p776, 1);
    local v807 = meshRid(p772, p776, 0);
    local v808;

    if p774.lifeMin then
        local v809 = rollFor(p772, p773, meshRid(p772, p776, 0), "life", p774.lifeMin, p774.lifeMax);
        v808 = math.max(v809, 0.05);
    else
        v808 = p774.life;
    end;

    meshEnt(p772, v806, p775, 0, v807, v808, true, nil);
end;

function u459.frame(p810, p811, p812, p813, p814, p815, p816) -- Line: 2099
    -- upvalues: u459 (copy), meshSpec (copy), meshChannels (copy), meshEmit (copy), cloneState (copy), evCh (copy), ease (copy), meshSetSize (copy), evChRot (copy), CFrame_new_ret (copy), meshSetColor (copy), u229 (copy)
    local v817 = p810.fxS or 1;
    p810._pc = p810._pc or setmetatable({}, {
        __mode = "k"
    });
    local _pc = p810._pc;

    if p810._bmP then
        if p810._bmN ~= 0 then
            table.clear(p810._bmP);
            table.clear(p810._bmC);
        end;
    else
        p810._bmP = {};
        p810._bmC = {};
    end;

    p810._bmN = 0;
    local v818;

    if u459._bulk == false or typeof(p811) ~= "Instance" then
        v818 = false;
    else
        v818 = p811:IsDescendantOf(workspace) or false;
    end;

    p810._bmOn = v818;

    for _, v in ipairs(p810.templates) do
        if v.Parent then
            local v819 = meshSpec(p810, v);
            local life = v819.life;
            local v820 = p810._kd and p810._kd[v];

            if v820 == nil then
                p810._kd = p810._kd or {};
                v820 = meshChannels(v) or false;
                p810._kd[v] = v820;
            end;

            if v820 == false then
                v820 = nil;
            end;

            if v820 then
                v820 = v820.ch;
            end;

            local mmDelay = v819.mmDelay;
            p810._eP = p810._eP or {};
            p810._eN = 0;
            local u821;

            if p815 then
                u821 = v;

                for _, v2 in ipairs(p815) do
                    p810._fRot = v2.rot;
                    meshEmit(p810, u821, v819, v2.t - mmDelay, v2.idx, v2.durF and v2.durF - mmDelay, v2.cap and v2.cap - mmDelay, p814);
                end;

                p810._fRot = nil;
            else
                local v822;

                if p816 then
                    v822 = p816 - mmDelay;
                else
                    v822 = p816;
                end;

                meshEmit(p810, v, v819, p813 - mmDelay, 0, nil, v822, p814);
                u821 = v;
            end;

            local _eP = p810._eP;
            local _eN = p810._eN;
            p810.slots[u821] = p810.slots[u821] or {};
            local v823 = p810.slots[u821];
            local _vis = p810._vis;

            if _vis then
                table.clear(_vis);
            else
                _vis = {};
                p810._vis = _vis;
            end;

            local fbD = v819.fbD;

            for i = 1, _eN do
                local v824 = _eP[i];
                _vis[v824.key] = true;
                local v825 = v824.lifeI or life;
                local tl = v824.tl;

                if v825 ~= life and life > 0 then
                    tl = v824.tl * (life / v825);
                end;

                local v826;

                if tl < 0 or life < tl then
                    local v827 = v823[v824.key];

                    if v827 then
                        v827:Destroy();
                        v823[v824.key] = nil;
                        v826 = i;
                    else
                        v826 = i;
                    end;
                else
                    local u828, v829;
                    local u828, v829, v826;
                    local v830 = 0;

                    while true do
                        if v830 == 0 then
                            v830 = -1;
                            u828 = v823[v824.key];

                            if u828 and u828.Parent then
                                v830 = 4;
                                continue;
                            end;

                            v829 = p810.pool and p810.pool[u821];

                            if v829 and #v829 > 0 then
                                v830 = 1;
                                continue;
                            end;

                            v830 = 3;
                            continue;
                        elseif v830 == 1 then
                            v830 = -1;
                            u828 = table.remove(v829);
                            v830 = 2;
                            continue;
                        elseif v830 == 2 then
                            v830 = -1;
                            u828.Parent = p811;
                            v823[v824.key] = u828;
                            p810.born = p810.born or setmetatable({}, {
                                __mode = "k"
                            });
                            p810.born[u828] = true;
                            v830 = 4;
                            continue;
                        elseif v830 == 3 then
                            v830 = -1;
                            local v831;
                            v831, u828 = pcall(function() -- Line: 2173
                                -- upvalues: u821 (copy)
                                local Archivable = u821.Archivable;
                                u821.Archivable = true;
                                local v832 = u821:Clone();
                                u821.Archivable = Archivable;

                                return v832;
                            end);

                            if v831 and u828 then
                                u828:SetAttribute("VFXCoreMeshSpec", nil);
                                u828.Name = "VFXCoreMeshLive";
                                v830 = 2;
                                continue;
                            end;

                            v826 = i;
                            v830 = 5;
                            continue;
                        elseif v830 == 4 then
                            v830 = -1;
                            local v833 = _pc[u828];

                            if not v833 then
                                v833 = cloneState(p810, u821, v819, u828, v824);
                                _pc[u828] = v833;
                            end;

                            local spR = v833.spR;
                            local scl = v833.scl;
                            local posOff = v833.posOff;
                            local v834 = life > 0 and (math.clamp(tl / life, 0, 1) or 1) or 1;
                            local sDef = v819.sDef;
                            local v835 = nil;
                            local v836, v837, v838;

                            if v820 and v820.scale then
                                v836, v837, v838 = evCh(v820.scale, tl, sDef.X, sDef.Y, sDef.Z, v833, "_kS");
                            else
                                local eDef = v819.eDef;
                                v835 = ease(v834, v819.ease, v819.easeDir);
                                v836 = sDef.X + (eDef.X - sDef.X) * v835;
                                v837 = sDef.Y + (eDef.Y - sDef.Y) * v835;
                                v838 = sDef.Z + (eDef.Z - sDef.Z) * v835;
                            end;

                            local v839 = v836 * scl * v817;
                            local v840 = v837 * scl * v817;
                            local v841 = v838 * scl * v817;
                            local sm = v833.sm;

                            if sm then
                                local nat = v819.nat;
                                local Vector3_new_ret = Vector3.new(v839, v840, v841);

                                if v819.natOn then
                                    Vector3_new_ret = Vector3.new(Vector3_new_ret.X / nat.X, Vector3_new_ret.Y / nat.Y, Vector3_new_ret.Z / nat.Z);
                                end;

                                sm.Scale = Vector3_new_ret;
                            else
                                local Vector3_new_ret = Vector3.new(v839, v840, v841);
                                pcall(meshSetSize, u828, Vector3_new_ret);
                            end;

                            local v842 = 0;
                            local v843 = 0;
                            local v844 = 0;
                            local v845;

                            if v820 then
                                v842, v843, v844 = evCh(v820.pos, tl, 0, 0, 0, v833, "_kP");
                                v845 = evChRot(v820.rot, tl, v833, "_kR");
                            else
                                local endRel = v819.endRel;

                                if endRel then
                                    local v846 = CFrame_new_ret:Lerp(endRel, v835 or ease(v834, v819.ease, v819.easeDir));
                                    v842 = v846.X;
                                    v843 = v846.Y;
                                    v844 = v846.Z;
                                    v845 = v846 - v846.Position;
                                else
                                    v845 = CFrame_new_ret;
                                end;
                            end;

                            local v847 = CFrame_new_ret;

                            if v819.spinOn then
                                v847 = CFrame.fromEulerAnglesXYZ(math.rad(v819.sxV * tl), math.rad(v819.syV * tl), (math.rad(v819.szV * tl)));
                            end;

                            local instRot = v833.instRot;
                            local v848;

                            if v824.fr then
                                v848 = p812 * v824.fr or p812;
                            else
                                v848 = p812;
                            end;

                            local lockFree = v819.lockFree;
                            local v849;

                            if lockFree then
                                p810.lockBase = p810.lockBase or setmetatable({}, {
                                    __mode = "k"
                                });
                                v849 = p810.lockBase[u828] or v848;
                            else
                                v849 = v848;
                            end;

                            local v850;

                            if spR then
                                local dK = v819.dK;
                                local v851 = u459.spinCF(spR, dK > 0 and (tl / dK or 1) or 1, dK * (life > 0 and (v825 / life or 1) or 1), v824.tl);

                                if spR.rmr then
                                    v850 = v849 * CFrame.new(posOff * v817) * instRot * v851 * CFrame.new(v842 * v817, v843 * v817, v844 * v817) * (v845 or CFrame_new_ret) * v851 * v847;
                                else
                                    v850 = v849 * CFrame.new(posOff * v817) * instRot * CFrame.new(v842 * v817, v843 * v817, v844 * v817) * (v845 or CFrame_new_ret) * v851 * v851 * v847;
                                end;
                            else
                                v850 = v849 * CFrame.new(posOff * v817) * instRot * CFrame.new(v842 * v817, v843 * v817, v844 * v817) * (v845 or CFrame_new_ret) * v847;
                            end;

                            if not p810._bmOn or (v819.fxt or p810.born and p810.born[u828]) or v819.ground and (p810.groundSampler and not (p810.groundC and p810.groundC[u828])) then
                                u828.CFrame = v850;
                            else
                                local v852 = p810._bmN + 1;
                                p810._bmN = v852;
                                p810._bmP[v852] = u828;
                                p810._bmC[v852] = v850;
                            end;

                            local v853;

                            if v820 and v820.tr then
                                local v854 = evCh(v820.tr, tl, 0, 0, 0, v833, "_kT");
                                v853 = math.clamp(v854, 0, 1);
                            else
                                local t0 = v819.t0;
                                v853 = t0 + (v819.t1 - t0) * ease(v834, v819.tEase, v819.tEaseDir);
                            end;

                            local xfer = v819.xfer;

                            if lockFree and not (p810.lockBase[u828] or v853 >= 0.999 and not v819.freezeBirth) then
                                p810.lockBase[u828] = v848;
                            end;

                            local v855;

                            if v819.ground and p810.groundSampler then
                                p810.groundC = p810.groundC or setmetatable({}, {
                                    __mode = "k"
                                });
                                v855 = p810.groundC[u828];

                                if v855 == nil and v853 < 0.999 then
                                    local v856, u857 = p810.groundSampler(CFrame.new(u828.Position) * v849.Rotation);
                                    v855 = {
                                        found = v856,
                                        gc = u857,
                                        pct = v819.groundPct
                                    };
                                    p810.groundC[u828] = v855;

                                    if u857 then
                                        local pct = v855.pct;
                                        pcall(function() -- Line: 855
                                            -- upvalues: u828 (copy), u857 (copy), pct (copy)
                                            if u828:IsA("BasePart") then
                                                u828.Color = u828.Color:Lerp(u857, pct);
                                                local v858 = u828:FindFirstChildOfClass("SpecialMesh");

                                                if v858 and v858.TextureId ~= "" then
                                                    v858.VertexColor = v858.VertexColor:Lerp(Vector3.new(u857.R, u857.G, u857.B), pct);
                                                end;
                                            elseif u828:IsA("Decal") or u828:IsA("Texture") then
                                                u828.Color3 = u828.Color3:Lerp(u857, pct);
                                            end;
                                        end);
                                        v826 = i;

                                        for _, child in ipairs(u828:GetChildren()) do
                                            if child:IsA("Decal") or child:IsA("Texture") then
                                                local pct2 = v855.pct;
                                                pcall(function() -- Line: 855
                                                    -- upvalues: child (copy), u857 (copy), pct2 (copy)
                                                    if child:IsA("BasePart") then
                                                        child.Color = child.Color:Lerp(u857, pct2);
                                                        local v859 = child:FindFirstChildOfClass("SpecialMesh");

                                                        if v859 and v859.TextureId ~= "" then
                                                            v859.VertexColor = v859.VertexColor:Lerp(Vector3.new(u857.R, u857.G, u857.B), pct2);
                                                        end;
                                                    elseif child:IsA("Decal") or child:IsA("Texture") then
                                                        child.Color3 = child.Color3:Lerp(u857, pct2);
                                                    end;
                                                end);
                                            end;
                                        end;
                                    else
                                        v826 = i;
                                    end;
                                else
                                    v826 = i;
                                end;

                                if v855 and (not v855.found and v819.groundOnly) then
                                    v853 = 1;
                                end;
                            else
                                v826 = i;
                                v855 = nil;
                            end;

                            u828.Transparency = xfer and 1 or v853;
                            local v860 = nil;

                            if v820 and v820.color then
                                local v861, v862, v863 = evCh(v820.color, tl, -1, -1, -1, v833, "_kC");

                                if v861 >= 0 then
                                    v860 = Color3.new(math.max(0, v861) / 255, math.max(0, v862) / 255, math.max(0, v863) / 255);
                                end;
                            end;

                            if v860 and (v855 and v855.gc) then
                                v860 = v860:Lerp(v855.gc, v855.pct);
                            end;

                            if v860 and not xfer then
                                pcall(meshSetColor, u828, v860);
                            end;

                            local v864;

                            if fbD and fbD.frames then
                                local math_max_ret = math.max(0, tl - (fbD.delay or 0));
                                local v865;

                                if fbD.fit then
                                    local v866 = math_max_ret / math.max(life - (fbD.delay or 0), 0.01) * #fbD.frames;
                                    local math_floor_ret = math.floor(v866);
                                    v865 = math.clamp(math_floor_ret, 0, #fbD.frames - 1);
                                else
                                    v865 = math.floor(math_max_ret * fbD.fps) % #fbD.frames;
                                end;

                                local v867 = v865 + 1;
                                local _tex = fbD._tex;

                                if not _tex then
                                    _tex = {};
                                    fbD._tex = _tex;
                                end;

                                v864 = _tex[v867];

                                if not v864 then
                                    v864 = "rbxassetid://" .. tostring(fbD.frames[v867]);
                                    _tex[v867] = v864;
                                end;
                            else
                                v864 = nil;
                            end;

                            for _, v2 in ipairs(v833.decals) do
                                local inst = v2.inst;
                                local dt = v2.dt;

                                if dt then
                                    local v868 = u459.chanNum(dt, tl, v853, v2, "_kD");
                                    inst.Transparency = math.clamp(v868, 0, 1);
                                else
                                    inst.Transparency = v853;
                                end;

                                local dc = v2.dc;

                                if dc then
                                    local v869, v870, v871 = u459.chanVec(dc, tl, v2, "_kV");

                                    if v869 then
                                        inst.Color3 = Color3.new(math.max(v869, 0) / 255, math.max(v870, 0) / 255, math.max(v871, 0) / 255);
                                    end;
                                elseif v860 and xfer then
                                    inst.Color3 = v860;
                                end;

                                local fb = v2.fb;
                                local v872;

                                if fb and fb.frames then
                                    local v873 = u459.fbIndex(fb, tl, life) + 1;
                                    local _tex = fb._tex;

                                    if not _tex then
                                        _tex = {};
                                        fb._tex = _tex;
                                    end;

                                    v872 = _tex[v873];

                                    if not v872 then
                                        v872 = "rbxassetid://" .. tostring(fb.frames[v873]);
                                        _tex[v873] = v872;
                                    end;
                                else
                                    v872 = v864;
                                end;

                                if v872 and inst.Texture ~= v872 then
                                    inst.Texture = v872;
                                end;
                            end;

                            if p810.born and p810.born[u828] then
                                p810.born[u828] = nil;
                                u459.onBirth(u828);
                            end;

                            if v819.fxt then
                                local _fxtO = p810._fxtO;

                                if not _fxtO then
                                    _fxtO = {
                                        force = true
                                    };
                                    p810._fxtO = _fxtO;
                                end;

                                _fxtO.s = v817;
                                u229.apply(u828, v824.tl, _fxtO);
                            end;

                            v830 = 5;
                            continue;
                        elseif v830 == 5 then
                            v830 = -1;
                            break;
                        else
                            break;
                        end;
                    end;
                end;
            end;

            for i, v2 in pairs(v823) do
                if not _vis[i] then
                    v2:Destroy();
                    v823[i] = nil;
                end;
            end;
        end;
    end;

    local _bmN = p810._bmN;

    if _bmN > 0 then
        local _bmP = p810._bmP;
        local _bmC = p810._bmC;

        if not pcall(workspace.BulkMoveTo, workspace, _bmP, _bmC, Enum.BulkMoveMode.FireCFrameChanged) then
            for i = 1, _bmN do
                local u874 = _bmP[i];
                pcall(function() -- Line: 2410
                    -- upvalues: u874 (copy), _bmC (copy), i (copy)
                    u874.CFrame = _bmC[i];
                end);
                local _ = i;
            end;
        end;

        table.clear(_bmP);
        table.clear(_bmC);
        p810._bmN = 0;
    end;
end;

function u459.maxLife(p875) -- Line: 2419
    -- upvalues: u459 (copy)
    local v876 = 0;

    for _, v in ipairs(p875.templates) do
        local Attribute = v:GetAttribute("MMLife");
        local v877 = tonumber(Attribute);
        local v878 = (v877 == nil or not v877) and 1 or v877;
        local v879 = v:GetAttribute("MMLifeRnd") or "";
        local v880, v881 = tostring(v879):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
        local v882 = tonumber(v880);
        local v883 = tonumber(v881);

        if v882 and v883 then
            if v883 >= v882 then
                local v884 = v882;
                v882 = v883;
                v883 = v884;
            end;
        else
            v882 = nil;
        end;

        if v882 then
            if v878 >= v882 then
                v882 = v878;
            end;
        else
            v882 = v878;
        end;

        if v:GetAttribute("MMEmit") == "Iterate" then
            local Attribute2 = v:GetAttribute("MMIterInterval");
            local v885 = tonumber(Attribute2);
            local math_max_ret = math.max((v885 == nil or not v885) and 0.5 or v885, 0.005);
            local Attribute3 = v:GetAttribute("MMIterCount");
            local v886 = tonumber(Attribute3);
            local math_floor_ret = math.floor((v886 == nil or not v886) and 3 or v886);
            v882 = v882 + (math.clamp(math_floor_ret, 1, 50) - 1) * math_max_ret;
        end;

        local v887 = v882 + u459.extraLife(v);

        if v876 < v887 then
            v876 = v887;
        end;
    end;

    return v876;
end;

local u888 = {
    preloaded = {}
};

function u888.collect(p889) -- Line: 2443
    -- upvalues: HttpService (copy), u888 (copy)
    local v890 = nil;

    for _, descendant in ipairs(p889:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local Attribute = descendant:GetAttribute("SAFb");

            if type(Attribute) == "string" and Attribute ~= "" then
                local v891 = descendant;

                for _, child in ipairs(descendant:GetChildren()) do
                    if child.Name == "SAFbActive" then
                        child:Destroy();
                    end;
                end;

                local success, result = pcall(HttpService.JSONDecode, HttpService, Attribute);

                if success and type(result) == "table" then
                    local v892 = p889:FindFirstChild(tostring(result.src or "Frames"), true);

                    if v892 then
                        local u893 = {};

                        for _, child in ipairs(v892:GetChildren()) do
                            if child:IsA("SurfaceAppearance") then
                                u893[#u893 + 1] = child;
                            end;
                        end;

                        table.sort(u893, function(p894, p895) -- Line: 2460
                            return (tonumber(p894.Name) or 0) < (tonumber(p895.Name) or 0);
                        end);

                        if #u893 > 0 then
                            v890 = v890 or {};
                            local v896 = {
                                part = v891,
                                frames = u893
                            };
                            local v897 = tonumber(result.fps);
                            v896.fps = math.max((v897 == nil or not v897) and 24 or v897, 0.01);
                            v896.mode = result.mode;
                            v890[#v890 + 1] = v896;
                            local v898 = tostring(u893[1]:GetFullName()) .. "#" .. #u893;
                            local success2, result2 = pcall(function() -- Line: 2465
                                -- upvalues: u893 (copy)
                                return u893[1].ColorMapContent.Uri;
                            end);

                            if success2 and result2 then
                                v898 = result2 .. "#" .. #u893;
                            end;

                            if not u888.preloaded[v898] then
                                u888.preloaded[v898] = true;
                                task.spawn(function() -- Line: 2469
                                    -- upvalues: u893 (copy)
                                    pcall(function() -- Line: 2470
                                        -- upvalues: u893 (ref)
                                        game:GetService("ContentProvider"):PreloadAsync(u893);
                                    end);
                                end);
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    return v890;
end;

function u888.update(p899, p900, p901) -- Line: 2482
    for _, v in ipairs(p899) do
        local v902 = #v.frames;
        local v903;

        if v.mode == "fit" then
            local math_max_ret = math.max(p901, 0.001);
            local math_floor_ret = math.floor(math_max_ret * v.fps / v902 + 0.5);
            local math_max_ret2 = math.max(1, math_floor_ret);
            local v904 = math.clamp(p900 / math_max_ret, 0, 1) * math_max_ret2 * v902;
            v903 = math.floor(v904) % v902 + 1;
        else
            local v905 = math.max(p900, 0) * v.fps;
            v903 = math.floor(v905) % v902 + 1;
        end;

        if v903 ~= v.cur and v.part.Parent then
            v.cur = v903;

            if v.active then
                v.active:Destroy();
            end;

            local v906 = v.frames[v903]:Clone();
            v906.Name = "SAFbActive";
            v906.Parent = v.part;
            v.active = v906;
        end;
    end;
end;

local u907 = {};

local function emitCount(p908, p909) -- Line: 2506
    -- upvalues: u3 (copy)
    local v910 = tonumber(u3.EmitScale);

    if p909 then
        p909 = p909.emitScale;
    end;

    if p909 ~= nil then
        v910 = (v910 or 1) * p909;
    end;

    if not (v910 and (v910 ~= 1 and (v910 == v910 and (v910 >= 0 and (v910 ~= (1 / 0) and (type(p908) == "number" and p908 > 0)))))) then
        return p908;
    end;

    if v910 == 0 then
        return 0;
    end;

    local math_floor_ret = math.floor(p908 * v910 + 0.5);

    return math.max(1, math_floor_ret);
end;

local function sanitizeParts(p911) -- Line: 2519
    local u912 = {};

    for _, descendant in ipairs(p911:GetDescendants()) do
        if descendant:IsA("WeldConstraint") or (descendant:IsA("Weld") or (descendant:IsA("Motor6D") or (descendant:IsA("Motor") or descendant:IsA("Snap")))) then
            if descendant.Part0 then
                u912[descendant.Part0] = true;
            end;

            if descendant.Part1 then
                u912[descendant.Part1] = true;
            end;
        elseif descendant:IsA("RigidConstraint") then
            local Attachment0 = descendant.Attachment0;
            local Attachment1 = descendant.Attachment1;

            if Attachment0 and Attachment0.Parent then
                u912[Attachment0.Parent] = true;
            end;

            if Attachment1 and Attachment1.Parent then
                u912[Attachment1.Parent] = true;
            end;
        end;
    end;

    local function fix(p913) -- Line: 2531
        -- upvalues: u912 (copy)
        if not p913:IsA("BasePart") then
            return;
        end;

        p913.CanCollide = false;
        p913.CanQuery = false;
        p913.CanTouch = false;
        p913.Massless = true;

        if p913:GetAttribute("VFXCoreCastShadow") ~= true then
            p913.CastShadow = false;
        end;

        if not u912[p913] then
            p913.Anchored = true;
        end;
    end;

    if p911:IsA("BasePart") and p911:IsA("BasePart") then
        p911.CanCollide = false;
        p911.CanQuery = false;
        p911.CanTouch = false;
        p911.Massless = true;

        if p911:GetAttribute("VFXCoreCastShadow") ~= true then
            p911.CastShadow = false;
        end;

        if not u912[p911] then
            p911.Anchored = true;
        end;
    end;

    for _, descendant in ipairs(p911:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.Massless = true;

            if descendant:GetAttribute("VFXCoreCastShadow") ~= true then
                descendant.CastShadow = false;
            end;

            if not u912[descendant] then
                descendant.Anchored = true;
            end;
        end;
    end;
end;

local function collectEmitters(p914) -- Line: 2546
    local v915 = 0;
    local v916 = {};
    local v917 = {};
    local v918 = 0;

    for _, descendant in ipairs(p914:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            if v915 < descendant.Lifetime.Max then
                v915 = descendant.Lifetime.Max;
            end;

            local Attribute = descendant:GetAttribute("EmitDuration");
            local v919 = tonumber(Attribute);
            local math_max_ret = math.max((v919 == nil or not v919) and 0 or v919, 0);

            if descendant.Enabled and math_max_ret <= 0 then
                v916[#v916 + 1] = descendant;
                descendant.Enabled = false;
            else
                descendant.Enabled = false;
                local v920 = {
                    em = descendant
                };
                local Attribute2 = descendant:GetAttribute("EmitCount");
                local v921 = tonumber(Attribute2);
                v920.count = math.floor((v921 == nil or not v921) and 15 or v921);
                local Attribute3 = descendant:GetAttribute("EmitDelay");
                local v922 = tonumber(Attribute3);
                v920.delay = (v922 == nil or not v922) and 0 or v922;
                v920.dur = math_max_ret;
                v917[#v917 + 1] = v920;

                if math_max_ret > 0 then
                    local v923 = math.max(v920.delay, 0) + math_max_ret + descendant.Lifetime.Max;

                    if v918 < v923 then
                        v918 = v923;
                    end;
                end;
            end;
        elseif descendant:IsA("Trail") and v915 < descendant.Lifetime then
            v915 = descendant.Lifetime;
        end;
    end;

    return v917, v916, v915, v918;
end;

local function applyFxScale(u924, p925) -- Line: 2585
    -- upvalues: u459 (copy)
    local model = u924.model;
    local u926 = tonumber(p925);

    if u926 and u926 > 0 then
        local v927 = model:IsA("Model");

        if v927 then
            local success, result = pcall(function() -- Line: 2591
                -- upvalues: model (copy)
                return model:GetScale();
            end);

            if not success or math.abs(result - u926) <= 0.001 then
                return;
            end;
        elseif not model:IsA("BasePart") or math.abs((u924.appliedScale or 1) - u926) <= 0.001 then
            return;
        end;

        if u924.meshRT then
            u459.dropPool(u924.meshRT);
        end;

        if u924.tsComp then
            for i, v in pairs(u924.tsComp) do
                if v.f then
                    pcall(function() -- Line: 2603
                        -- upvalues: i (copy), v (copy)
                        local drag = v.drag;
                        local life = v.life;
                        i.Speed = v.speed;
                        i.Drag = drag;
                        i.Lifetime = life;
                        local rate = v.rate;
                        local rotSpeed = v.rotSpeed;
                        i.Acceleration = v.accel;
                        i.Rate = rate;
                        i.RotSpeed = rotSpeed;
                    end);
                end;
            end;

            u924.tsComp = {};
        end;

        if v927 then
            pcall(function() -- Line: 2612
                -- upvalues: model (copy), u926 (ref)
                model:ScaleTo(u926);
            end);

            return true;
        end;

        local u928 = u926 / (u924.appliedScale or 1);
        u924.baseSize = u924.baseSize or model.Size;
        pcall(function() -- Line: 2617
            -- upvalues: model (copy), u924 (copy), u926 (ref)
            model.Size = u924.baseSize * u926;
        end);

        for _, descendant in ipairs(model:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                pcall(function() -- Line: 2620
                    -- upvalues: descendant (copy), u928 (copy)
                    local v929 = {};

                    for _, v in ipairs(descendant.Size.Keypoints) do
                        v929[#v929 + 1] = NumberSequenceKeypoint.new(v.Time, v.Value * u928, v.Envelope * u928);
                    end;

                    descendant.Size = NumberSequence.new(v929);
                    descendant.Speed = NumberRange.new(descendant.Speed.Min * u928, descendant.Speed.Max * u928);
                    descendant.Acceleration = descendant.Acceleration * u928;
                end);
            elseif descendant:IsA("Attachment") then
                pcall(function() -- Line: 2630
                    -- upvalues: descendant (copy), u928 (copy)
                    descendant.Position = descendant.Position * u928;
                end);
            elseif descendant:IsA("Beam") then
                pcall(function() -- Line: 2633
                    -- upvalues: descendant (copy), u928 (copy)
                    descendant.Width0 = descendant.Width0 * u928;
                    descendant.Width1 = descendant.Width1 * u928;
                    descendant.CurveSize0 = descendant.CurveSize0 * u928;
                    descendant.CurveSize1 = descendant.CurveSize1 * u928;
                end);
            elseif descendant:IsA("SpecialMesh") then
                pcall(function() -- Line: 2640
                    -- upvalues: descendant (copy), u928 (copy)
                    if descendant.MeshType == Enum.MeshType.FileMesh then
                        descendant.Scale = descendant.Scale * u928;
                    end;

                    descendant.Offset = descendant.Offset * u928;
                end);
            elseif descendant:IsA("BasePart") then
                pcall(function() -- Line: 2645
                    -- upvalues: descendant (copy), u928 (copy)
                    descendant.Size = descendant.Size * u928;
                end);
            end;
        end;

        u924.appliedScale = u926;

        return true;
    end;
end;

local function liveFxScale(u930) -- Line: 2653
    if not u930.model:IsA("Model") then
        return u930.appliedScale or 1;
    end;

    local success, result = pcall(function() -- Line: 2655
        -- upvalues: u930 (copy)
        return u930.model:GetScale();
    end);

    return success and result and result or 1;
end;

local function attachIntoRef(p931, p932) -- Line: 2662
    local v933 = {};

    for _, child in ipairs(p931:GetChildren()) do
        local v934 = child;

        for _, v in ipairs(child:IsA("BasePart") and ({ child } or {}) or {}) do
            for _, child2 in ipairs(v:GetChildren()) do
                if child2:IsA("ParticleEmitter") or child2:IsA("Attachment") then
                    child2.Parent = p932;
                    v933[#v933 + 1] = child2;
                end;
            end;
        end;

        if v934:IsA("ParticleEmitter") or v934:IsA("Attachment") then
            v934.Parent = p932;
            v933[#v933 + 1] = v934;
        end;
    end;

    return v933;
end;

local function groundParamsKey(p935, p936, p937) -- Line: 2701
    -- upvalues: u3 (copy)
    if p937 then
        p937 = p937.groundWhitelist;
    end;

    if type(p937) == "table" and #p937 > 0 then
        return nil;
    end;

    local v938;

    if p935 then
        v938 = p935.whitelist;
    else
        v938 = p935;
    end;

    if type(v938) ~= "table" or #v938 <= 0 then
        v938 = u3.DefaultWhitelist;

        if type(v938) ~= "table" or #v938 <= 0 then
            v938 = nil;
        end;
    end;

    local v939 = {};
    local v940 = p936 and p936.container or false;
    local v941 = p935.character or false;
    local v942;

    if typeof(p935.parent) == "Instance" and p935.parent ~= workspace then
        v942 = p935.parent or false;
    else
        v942 = false;
    end;

    v939[1], v939[2], v939[3], v939[4], v939[5], v939[6] = v938 or false, v940, v941, v942, workspace:FindFirstChild("Effects") or false, workspace:FindFirstChild("Thrown") or false;

    if v938 then
        for i = 1, #v938 do
            v939[#v939 + 1] = v938[i];
            local _ = i;
        end;
    end;

    return v939;
end;

local function sameKey(p943, p944) -- Line: 2714
    if not (p943 and (p944 and #p943 == #p944)) then
        return false;
    end;

    for i = 1, #p943 do
        if p943[i] ~= p944[i] then
            return false;
        end;

        local _ = i;
    end;

    return true;
end;

local function groundSample(p945, p946, p947, p948) -- Line: 2722
    -- upvalues: groundParamsKey (copy), u119 (ref)
    local v949;

    if p947 then
        v949 = groundParamsKey(p946, p947, p948);
    else
        v949 = p947;
    end;

    local v950 = v949 and p947._gsParams and p947._gsParams[p948 or false];
    local v951, v952, v953, v954, v955, v956;

    if v950 then
        local key = v950.key;
        local v957;

        if key and (v949 and #key == #v949) then
            v957 = true;

            for i = 1, #key do
                if key[i] ~= v949[i] then
                    v957 = false;
                    break;
                end;

                local _ = i;
            end;
        else
            v957 = false;
        end;

        if v957 then
            v951 = v950.params;
        else
            v951 = RaycastParams.new();
            v951.IgnoreWater = true;
            v952 = u119;

            if p948 then
                v953 = p948.groundWhitelist;
            else
                v953 = p948;
            end;

            v954 = v952(v953, p946, p947);

            if v954 then
                v951.FilterType = Enum.RaycastFilterType.Include;
                v951.FilterDescendantsInstances = v954;
            else
                v951.FilterType = Enum.RaycastFilterType.Exclude;
                v955 = {};

                if p947 and p947.container then
                    v955[#v955 + 1] = p947.container;
                end;

                if p946.character then
                    v955[#v955 + 1] = p946.character;
                end;

                if typeof(p946.parent) == "Instance" and p946.parent ~= workspace then
                    v955[#v955 + 1] = p946.parent;
                end;

                for _, v in ipairs({ "Effects", "Thrown", "Live" }) do
                    v956 = workspace:FindFirstChild(v);

                    if v956 then
                        v955[#v955 + 1] = v956;
                    end;
                end;

                v951.FilterDescendantsInstances = v955;
            end;

            if v949 then
                p947._gsParams = p947._gsParams or {};
                p947._gsParams[p948 or false] = {
                    key = v949,
                    params = v951
                };
            end;
        end;
    else
        v951 = RaycastParams.new();
        v951.IgnoreWater = true;
        v952 = u119;

        if p948 then
            v953 = p948.groundWhitelist;
        else
            v953 = p948;
        end;

        v954 = v952(v953, p946, p947);

        if v954 then
            v951.FilterType = Enum.RaycastFilterType.Include;
            v951.FilterDescendantsInstances = v954;
        else
            v951.FilterType = Enum.RaycastFilterType.Exclude;
            v955 = {};

            if p947 and p947.container then
                v955[#v955 + 1] = p947.container;
            end;

            if p946.character then
                v955[#v955 + 1] = p946.character;
            end;

            if typeof(p946.parent) == "Instance" and p946.parent ~= workspace then
                v955[#v955 + 1] = p946.parent;
            end;

            for _, v in ipairs({ "Effects", "Thrown", "Live" }) do
                v956 = workspace:FindFirstChild(v);

                if v956 then
                    v955[#v955 + 1] = v956;
                end;
            end;

            v951.FilterDescendantsInstances = v955;
        end;

        if v949 then
            p947._gsParams = p947._gsParams or {};
            p947._gsParams[p948 or false] = {
                key = v949,
                params = v951
            };
        end;
    end;

    local v958 = tonumber(p946.groundProbeLift);
    local math_max_ret = math.max((v958 == nil or not v958) and 1 or v958, 0);
    local v959 = tonumber(p946.groundProbeRadius);
    local math_max_ret2 = math.max(v959 == nil and 0 or (v959 or 0), 0);
    local Position = (p945 * CFrame.new(0, math_max_ret, 0)).Position;
    local v960 = p945.UpVector * (-(math_max_ret + 15) * math.max(p947 and p947.scale or 1, 1));
    local u961;

    if math_max_ret2 > 0 then
        u961 = workspace:Spherecast(Position, math_max_ret2, v960, v951);
    else
        u961 = workspace:Raycast(Position, v960, v951);
    end;

    if not (u961 and u961.Instance) then
        return false, nil;
    end;

    local v962 = nil;

    if u961.Instance:IsA("Terrain") then
        local success, result = pcall(function() -- Line: 2771
            -- upvalues: u961 (ref)
            return workspace.Terrain:GetMaterialColor(u961.Material);
        end);
        v962 = success and result and result or nil;
    elseif u961.Instance:IsA("BasePart") then
        v962 = u961.Instance.Color;
    end;

    return true, v962;
end;

local function groundPct(p963) -- Line: 2779
    local Attribute = p963:GetAttribute("GroundColorPercent");
    local v964 = tonumber(Attribute);

    return math.clamp((v964 == nil or not v964) and 100 or v964, 0, 100) / 100;
end;

local function groundProbe(p965, p966, p967, p968, p969) -- Line: 2784
    -- upvalues: groundSample (copy)
    local Parent = p965.Parent;
    local v970 = nil;

    if Parent and Parent:IsA("Attachment") then
        v970 = Parent.WorldCFrame;
    elseif Parent and Parent:IsA("BasePart") then
        v970 = Parent.CFrame;
    end;

    if not v970 then
        return false, nil;
    end;

    local v971, v972 = groundSample(v970, p966, p967, p968);

    if not v972 then
        return v971, nil;
    end;

    local Attribute = p965:GetAttribute("GroundColorPercent");
    local v973 = tonumber(Attribute);
    local v974 = math.clamp((v973 == nil or not v973) and 100 or v973, 0, 100) / 100;
    local v975 = {};

    for _, v in ipairs((p969 or p965.Color).Keypoints) do
        v975[#v975 + 1] = ColorSequenceKeypoint.new(v.Time, v.Value:Lerp(v972, v974));
    end;

    return true, ColorSequence.new(v975);
end;

local function applyGroundFX(p976, p977, p978, p979) -- Line: 2808
    -- upvalues: groundProbe (copy), groundSample (copy)
    local v980 = nil;

    for _, descendant in ipairs(p976:GetDescendants()) do
        if descendant:GetAttribute("TakeGroundColor") == true then
            if descendant:IsA("ParticleEmitter") then
                p978.groundBase = p978.groundBase or setmetatable({}, {
                    __mode = "k"
                });
                local v981 = p978.groundBase[descendant] or descendant.Color;
                p978.groundBase[descendant] = v981;
                local v982, u983 = groundProbe(descendant, p977, p978, p979, v981);

                if u983 then
                    pcall(function() -- Line: 2817
                        -- upvalues: descendant (copy), u983 (copy)
                        descendant.Color = u983;
                    end);
                end;

                if not v982 and descendant:GetAttribute("GroundEmitOnly") ~= false then
                    descendant:SetAttribute("GroundBlocked", true);
                    pcall(function() -- Line: 2820
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end);
                    v980 = v980 or {};
                    v980[descendant] = true;
                end;
            elseif descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                local v984 = descendant:IsA("BasePart") and descendant and descendant or descendant.Parent;

                if v984 and (v984:IsA("BasePart") and v984:GetAttribute("VFXCoreMeshSpec") ~= true) then
                    local v985, u986 = groundSample(v984.CFrame, p977, p978, p979);

                    if u986 then
                        local Attribute = descendant:GetAttribute("GroundColorPercent");
                        local v987 = tonumber(Attribute);
                        local u988 = math.clamp((v987 == nil or not v987) and 100 or v987, 0, 100) / 100;
                        pcall(function() -- Line: 855
                            -- upvalues: descendant (copy), u986 (copy), u988 (copy)
                            if descendant:IsA("BasePart") then
                                descendant.Color = descendant.Color:Lerp(u986, u988);
                                local v989 = descendant:FindFirstChildOfClass("SpecialMesh");

                                if v989 and v989.TextureId ~= "" then
                                    v989.VertexColor = v989.VertexColor:Lerp(Vector3.new(u986.R, u986.G, u986.B), u988);
                                end;
                            elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                                descendant.Color3 = descendant.Color3:Lerp(u986, u988);
                            end;
                        end);
                    end;

                    if not v985 and descendant:GetAttribute("GroundEmitOnly") ~= false then
                        descendant:SetAttribute("GroundBlocked", true);
                        pcall(function() -- Line: 2831
                            -- upvalues: descendant (copy)
                            descendant.Transparency = 1;

                            if descendant:IsA("BasePart") then
                                for _, child in ipairs(descendant:GetChildren()) do
                                    if child:IsA("Decal") or child:IsA("Texture") then
                                        child.Transparency = 1;
                                    end;
                                end;
                            end;
                        end);
                    end;
                end;
            end;
        end;
    end;

    return v980;
end;

local function colorSeqDelta(p990, p991) -- Line: 2849
    local Keypoints = p990.Keypoints;
    local Keypoints2 = p991.Keypoints;

    if #Keypoints ~= #Keypoints2 then
        return (1 / 0);
    end;

    local v992 = 0;

    for i = 1, #Keypoints do
        local Value = Keypoints[i].Value;
        local Value2 = Keypoints2[i].Value;
        local math_abs_ret = math.abs(Value.R - Value2.R);
        local math_abs_ret2 = math.abs(Value.G - Value2.G);
        local math_abs_ret3 = math.abs(Value.B - Value2.B);
        v992 = math.max(v992, math_abs_ret, math_abs_ret2, math_abs_ret3);
        local _ = i;
    end;

    return v992;
end;

local function retintGroundEmitters(p993, p994, p995, p996) -- Line: 2860
    -- upvalues: groundProbe (copy), colorSeqDelta (copy)
    local groundBase = p995.groundBase;

    if not groundBase then
        return;
    end;

    local v997 = nil;

    for _, descendant in ipairs(p993.model:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and (groundBase[descendant] and (descendant:GetAttribute("GroundBlocked") ~= true and descendant:GetAttribute("GroundRetired") ~= true)) then
            local _, v998 = groundProbe(descendant, p994, p995, p996, groundBase[descendant]);

            if v998 and colorSeqDelta(v998, descendant.Color) > 0.03 then
                v997 = v997 or {};
                v997[descendant] = v998;
            end;
        end;
    end;

    if not v997 then
        return;
    end;

    local v999 = {};

    for i, v in pairs(v997) do
        local success, result = pcall(function() -- Line: 2876
            -- upvalues: i (copy)
            return i:Clone();
        end);

        if success and result then
            result.Color = v;
            groundBase[result] = groundBase[i];

            if p993.tsComp and p993.tsComp[i] then
                p993.tsComp[result] = table.clone(p993.tsComp[i]);
            end;

            result.Parent = i.Parent;
            i.Enabled = false;
            i:SetAttribute("GroundRetired", true);
            v999[i] = result;

            if not p993.tsOn and p993.nowLocal then
                local Attribute = i:GetAttribute("VFXCoreBaseTS");
                local TimeScale = i.TimeScale;
                local v1000 = tonumber(Attribute);

                if v1000 ~= nil and v1000 then
                    TimeScale = v1000;
                end;

                if TimeScale > 0.001 then
                    p993.retired = p993.retired or {};
                    p993.retired[#p993.retired + 1] = {
                        em = i,
                        at = p993.nowLocal + i.Lifetime.Max / math.min(TimeScale, 1) * 1.05 + 0.5
                    };
                end;
            end;
        end;
    end;

    for _, v in ipairs(p993.burst or {}) do
        if v999[v.em] then
            v.em = v999[v.em];
        end;
    end;

    for i, v in ipairs(p993.continuous or {}) do
        if v999[v] then
            p993.continuous[i] = v999[v];
        end;
    end;
end;

local function tsTrack(p1001) -- Line: 2908
    local fxTimeScaleTrack = p1001.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) == "table" and (fxTimeScaleTrack.animated == true and (type(fxTimeScaleTrack.keyframes) == "table" and #fxTimeScaleTrack.keyframes > 0)) then
        return fxTimeScaleTrack;
    end;

    return nil;
end;

local function tsOn(p1002) -- Line: 2916
    local fxTimeScaleTrack = p1002.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
        fxTimeScaleTrack = nil;
    end;

    if fxTimeScaleTrack then
        return true;
    end;

    local v1003 = tonumber(p1002.fxTimeScale);
    local v1004;

    if v1003 == nil then
        v1004 = false;
    else
        v1004 = math.abs(v1003 - 1) > 0.0001;
    end;

    return v1004;
end;

local function tsAt(p1005, p1006) -- Line: 2922
    -- upvalues: u57 (copy)
    local fxTimeScaleTrack = p1005.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
        fxTimeScaleTrack = nil;
    end;

    if fxTimeScaleTrack then
        local v1007 = tonumber(u57.eval(fxTimeScaleTrack, p1006)) or 1;

        return math.max(v1007, 0);
    end;

    local v1008 = tonumber(p1005.fxTimeScale) or 1;

    return math.max(v1008, 0);
end;

local function tsTable(p1009, p1010) -- Line: 2928
    -- upvalues: u57 (copy)
    if p1009.tsTab ~= nil then
        return p1009.tsTab or nil;
    end;

    local fxTimeScaleTrack = p1010.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
        fxTimeScaleTrack = nil;
    end;

    if not fxTimeScaleTrack then
        p1009.tsTab = false;

        return nil;
    end;

    local v1011 = tonumber(p1010.duration);
    local math_max_ret = math.max((v1011 == nil or not v1011) and 1 or v1011, 0.01);
    local __tsTab = p1010.__tsTab;

    if __tsTab and __tsTab.dur == math_max_ret then
        p1009.tsTab = __tsTab.tab;

        return __tsTab.tab;
    end;

    local math_max_ret2 = math.max(math_max_ret / 4000, 0.0005);
    local math_min_ret = math.min(math_max_ret2, 0.004166666666666667);
    local v1012 = { 0 };
    local v1013 = { 0 };
    local v1014 = 0;
    local fxTimeScaleTrack2 = p1010.fxTimeScaleTrack;

    if type(fxTimeScaleTrack2) ~= "table" or (fxTimeScaleTrack2.animated ~= true or (type(fxTimeScaleTrack2.keyframes) ~= "table" or #fxTimeScaleTrack2.keyframes <= 0)) then
        fxTimeScaleTrack2 = nil;
    end;

    local v1015;

    if fxTimeScaleTrack2 then
        local v1016 = tonumber(u57.eval(fxTimeScaleTrack2, 0)) or 1;
        v1015 = math.max(v1016, 0);
    else
        local v1017 = tonumber(p1010.fxTimeScale) or 1;
        v1015 = math.max(v1017, 0);
    end;

    local v1018 = 0;

    while v1014 < math_max_ret - 1e-9 and #v1012 < 20000 do
        local math_min_ret2 = math.min(v1014 + math_min_ret, math_max_ret);
        local fxTimeScaleTrack3 = p1010.fxTimeScaleTrack;

        if type(fxTimeScaleTrack3) ~= "table" or (fxTimeScaleTrack3.animated ~= true or (type(fxTimeScaleTrack3.keyframes) ~= "table" or #fxTimeScaleTrack3.keyframes <= 0)) then
            fxTimeScaleTrack3 = nil;
        end;

        local v1019;

        if fxTimeScaleTrack3 then
            local v1020 = tonumber(u57.eval(fxTimeScaleTrack3, math_min_ret2)) or 1;
            v1019 = math.max(v1020, 0);
        else
            local v1021 = tonumber(p1010.fxTimeScale) or 1;
            v1019 = math.max(v1021, 0);
        end;

        v1018 = v1018 + (v1015 + v1019) * 0.5 * (math_min_ret2 - v1014);
        v1012[#v1012 + 1] = math_min_ret2;
        v1013[#v1013 + 1] = v1018;
        v1015 = v1019;
        v1014 = math_min_ret2;
    end;

    p1009.tsTab = {
        t = v1012,
        w = v1013,
        h = math_min_ret,
        dur = v1014,
        endS = v1015
    };
    p1010.__tsTab = {
        dur = math_max_ret,
        tab = p1009.tsTab
    };

    return p1009.tsTab;
end;

local function tsWarp(p1022, p1023, p1024) -- Line: 2956
    -- upvalues: tsTable (copy), u57 (copy)
    local v1025 = tsTable(p1022, p1023);

    if not v1025 then
        local v1026 = tonumber(p1023.fxTimeScale) or 1;

        return p1024 * math.max(v1026, 0);
    end;

    if p1024 <= 0 then
        local fxTimeScaleTrack = p1023.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1027;

        if fxTimeScaleTrack then
            local v1028 = tonumber(u57.eval(fxTimeScaleTrack, 0)) or 1;
            v1027 = math.max(v1028, 0);
        else
            local v1029 = tonumber(p1023.fxTimeScale) or 1;
            v1027 = math.max(v1029, 0);
        end;

        return p1024 * v1027;
    end;

    if v1025.dur <= p1024 then
        return v1025.w[#v1025.w] + (p1024 - v1025.dur) * v1025.endS;
    end;

    local v1030 = math.floor(p1024 / v1025.h) + 1;
    local math_clamp_ret = math.clamp(v1030, 1, #v1025.t - 1);

    while math_clamp_ret > 1 and p1024 < v1025.t[math_clamp_ret] do
        math_clamp_ret = math_clamp_ret - 1;
    end;

    while math_clamp_ret < #v1025.t - 1 and v1025.t[math_clamp_ret + 1] < p1024 do
        math_clamp_ret = math_clamp_ret + 1;
    end;

    local v1031 = v1025.t[math_clamp_ret];
    local v1032 = v1025.t[math_clamp_ret + 1];

    return v1025.w[math_clamp_ret] + (v1025.w[math_clamp_ret + 1] - v1025.w[math_clamp_ret]) * (v1031 < v1032 and (p1024 - v1031) / (v1032 - v1031) or 0);
end;

local function tsUnwarp(p1033, p1034, p1035) -- Line: 2970
    -- upvalues: tsTable (copy)
    local v1036 = tsTable(p1033, p1034);

    if not v1036 then
        local v1037 = tonumber(p1034.fxTimeScale) or 1;
        local math_max_ret = math.max(v1037, 0);

        if math_max_ret > 1e-6 then
            return p1035 / math_max_ret;
        end;

        local v1038;

        if p1035 > 0 then
            local v1039 = tonumber(p1034.duration);
            v1038 = (v1039 == nil or not v1039) and 0 or v1039 or 0;
        else
            v1038 = 0;
        end;

        return v1038;
    end;

    if p1035 <= 0 then
        return 0;
    end;

    local v1040 = v1036.w[#v1036.w];

    if v1040 <= p1035 then
        if v1036.endS > 1e-6 then
            return v1036.dur + (p1035 - v1040) / v1036.endS;
        end;

        return v1036.dur;
    end;

    local v1041 = #v1036.w;
    local v1042 = 1;

    while v1042 < v1041 - 1 do
        local v1043 = (v1042 + v1041) // 2;

        if v1036.w[v1043] < p1035 then
            v1042 = v1043;
            v1043 = v1041;
        end;

        v1041 = v1043;
    end;

    local v1044 = v1036.w[v1042];
    local v1045 = v1036.w[v1041];

    return v1036.t[v1042] + (v1036.t[v1041] - v1036.t[v1042]) * (v1044 < v1045 and (p1035 - v1044) / (v1045 - v1044) or 0);
end;

local function tsGovernParticles(p1046, p1047, p1048) -- Line: 2998
    if not p1046.tsEms then
        local u1049 = {};

        local function add(p1050) -- Line: 3001
            -- upvalues: u1049 (copy)
            if p1050:IsA("ParticleEmitter") then
                u1049[#u1049 + 1] = p1050;
            end;
        end;

        for _, descendant in ipairs(p1046.model:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                u1049[#u1049 + 1] = descendant;
            end;
        end;

        for _, v in ipairs(p1046.attached or {}) do
            if v:IsA("ParticleEmitter") then
                u1049[#u1049 + 1] = v;
            end;

            for _, descendant in ipairs(v:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    u1049[#u1049 + 1] = descendant;
                end;
            end;
        end;

        p1046.tsEms = u1049;
        p1046.tsComp = {};
        p1046.model.DescendantAdded:Connect(add);
    end;

    p1047.tsGoverned = p1047.tsGoverned or setmetatable({}, {
        __mode = "k"
    });
    local v1051 = (p1047.paused and 0 or (p1047.speed or 1) * (p1047.freeze or 1)) * p1048;
    local math_clamp_ret = math.clamp(v1051, 0, 1);
    local math_max_ret = math.max(1, v1051);
    p1046.tsBase = p1046.tsBase or {};
    local tsBase = p1046.tsBase;

    for _, v in ipairs(p1046.tsEms) do
        if v.Parent then
            p1047.tsGoverned[v] = true;
            local v1052 = tsBase[v];

            if v1052 == nil then
                v1052 = v:GetAttribute("VFXCoreBaseTS");

                if v1052 == nil then
                    v1052 = v.TimeScale;
                    v:SetAttribute("VFXCoreBaseTS", v1052);
                end;

                tsBase[v] = v1052;
            end;

            local v1053 = v1052 * math_clamp_ret;

            if v.TimeScale ~= v1053 then
                v.TimeScale = v1053;
            end;

            local u1054 = p1046.tsComp[v];

            if math_max_ret > 1.001 then
                if not u1054 then
                    u1054 = {
                        speed = v.Speed,
                        drag = v.Drag,
                        life = v.Lifetime,
                        accel = v.Acceleration,
                        rate = v.Rate,
                        rotSpeed = v.RotSpeed
                    };
                    p1046.tsComp[v] = u1054;
                end;

                if u1054.f ~= math_max_ret then
                    u1054.f = math_max_ret;
                    pcall(function() -- Line: 3044
                        -- upvalues: v (copy), u1054 (ref), math_max_ret (copy)
                        v.Speed = NumberRange.new(u1054.speed.Min * math_max_ret, u1054.speed.Max * math_max_ret);
                        v.Drag = u1054.drag * math_max_ret;
                        v.Lifetime = NumberRange.new(u1054.life.Min / math_max_ret, u1054.life.Max / math_max_ret);
                        v.Acceleration = u1054.accel * (math_max_ret * math_max_ret);
                        v.Rate = u1054.rate * math_max_ret;
                        v.RotSpeed = NumberRange.new(u1054.rotSpeed.Min * math_max_ret, u1054.rotSpeed.Max * math_max_ret);
                    end);
                end;
            elseif u1054 and u1054.f then
                u1054.f = nil;
                pcall(function() -- Line: 3055
                    -- upvalues: v (copy), u1054 (ref)
                    v.Speed = u1054.speed;
                    v.Drag = u1054.drag;
                    v.Lifetime = u1054.life;
                    v.Acceleration = u1054.accel;
                    v.Rate = u1054.rate;
                    v.RotSpeed = u1054.rotSpeed;
                end);
            end;
        end;
    end;
end;

local function beamFXAuthored(p1055) -- Line: 3074
    if p1055.fxBeamTransparency ~= nil or p1055.fxBeamTexSpeed ~= nil then
        return true;
    end;

    for _, v in ipairs({ "fxBeamTransparencyTrack", "fxBeamTexSpeedTrack" }) do
        local v1056 = p1055[v];

        if type(v1056) == "table" and (v1056.animated and (type(v1056.keyframes) == "table" and #v1056.keyframes > 0)) then
            return true;
        end;
    end;

    return false;
end;

local function trailFXAuthored(p1057) -- Line: 3085
    if p1057.fxTrailTransparency ~= nil then
        return true;
    end;

    local fxTrailTransparencyTrack = p1057.fxTrailTransparencyTrack;
    local v1058;

    if type(fxTrailTransparencyTrack) == "table" then
        v1058 = fxTrailTransparencyTrack.animated;

        if v1058 then
            if type(fxTrailTransparencyTrack.keyframes) == "table" then
                v1058 = #fxTrailTransparencyTrack.keyframes > 0;
            else
                v1058 = false;
            end;
        end;
    else
        v1058 = false;
    end;

    return v1058;
end;

local function relBlendSeq(p1059, p1060) -- Line: 3098
    local v1061 = {};

    for _, v in ipairs(p1059.Keypoints) do
        v1061[#v1061 + 1] = NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * p1060, v.Envelope);
    end;

    return NumberSequence.new(v1061);
end;

local function relFadeContent(p1062, p1063, u1064, p1065) -- Line: 3106
    -- upvalues: relBlendSeq (copy)
    if not p1062.relFadeList then
        local v1066 = {};

        for _, v in ipairs(p1063) do
            if typeof(v) == "Instance" then
                for _, descendant in ipairs(v:GetDescendants()) do
                    if not descendant:FindFirstAncestor("VFXCoreMeshLive") then
                        if descendant:IsA("Trail") or descendant:IsA("Beam") then
                            if not p1065 then
                                v1066[#v1066 + 1] = {
                                    inst = descendant,
                                    seq = descendant.Transparency
                                };
                            end;
                        elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                            v1066[#v1066 + 1] = {
                                inst = descendant,
                                tr = descendant.Transparency
                            };
                        elseif descendant:IsA("Light") then
                            v1066[#v1066 + 1] = {
                                inst = descendant,
                                br = descendant.Brightness
                            };
                        end;
                    end;
                end;
            end;
        end;

        p1062.relFadeList = v1066;
    end;

    if p1062.relFadeK == u1064 then
        return;
    end;

    p1062.relFadeK = u1064;

    for _, v in ipairs(p1062.relFadeList) do
        local inst = v.inst;

        if inst.Parent then
            pcall(function() -- Line: 3131
                -- upvalues: v (copy), inst (copy), relBlendSeq (ref), u1064 (copy)
                if v.seq then
                    inst.Transparency = relBlendSeq(v.seq, u1064);

                    return;
                end;

                if v.tr then
                    inst.Transparency = 1 - (1 - v.tr) * u1064;

                    return;
                end;

                inst.Brightness = v.br * u1064;
            end);
        end;
    end;
end;

local function inMeshTemplate(p1067, p1068) -- Line: 3147
    local Parent = p1067.Parent;

    while Parent do
        if Parent.Name == "VFXCoreMeshLive" then
            return false;
        end;

        if Parent:IsA("BasePart") and Parent:GetAttribute("VFXCoreMeshSpec") == true then
            return true;
        end;

        if Parent == p1068 then
            return false;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function writeBeam(p1069, p1070) -- Line: 3159
    -- upvalues: relBlendSeq (copy)
    p1069.inst.Transparency = p1070.g > 0 and relBlendSeq(p1069.t, 1 - p1070.g) or p1069.t;
    p1069.inst.TextureSpeed = p1069.s * p1070.m;
end;

local function writeTrail(p1071, p1072) -- Line: 3164
    -- upvalues: relBlendSeq (copy)
    p1071.inst.Transparency = p1072.g > 0 and relBlendSeq(p1071.t, 1 - p1072.g) or p1071.t;
end;

local function collectCard(u1073, u1074, u1075, u1076) -- Line: 3170
    -- upvalues: inMeshTemplate (copy)
    local u1077 = {};

    local function v1082(p1078) -- Line: 3172
        -- upvalues: u1074 (copy), inMeshTemplate (ref), u1073 (copy), u1077 (copy), u1075 (copy), u1076 (copy)
        if not p1078:IsA(u1074) or inMeshTemplate(p1078, u1073) then
            return;
        end;

        local v1079 = 0;

        for i = 1, #u1077 do
            local v1080;

            if u1077[i].inst.Parent then
                v1079 = v1079 + 1;
                u1077[v1079] = u1077[i];
                v1080 = i;
            else
                v1080 = i;
            end;
        end;

        for i = #u1077, v1079 + 1, -1 do
            u1077[i] = nil;
            local _ = i;
        end;

        local v1081 = u1075(p1078);
        u1077[#u1077 + 1] = v1081;

        if u1077.g ~= nil then
            pcall(u1076, v1081, u1077);
        end;
    end;

    for _, descendant in ipairs(u1073:GetDescendants()) do
        v1082(descendant);
    end;

    u1073.DescendantAdded:Connect(v1082);

    return u1077;
end;

local function collectBeams(p1083) -- Line: 3191
    -- upvalues: collectCard (copy), writeBeam (copy)
    return collectCard(p1083, "Beam", function(p1084) -- Line: 3192
        return {
            inst = p1084,
            t = p1084.Transparency,
            s = p1084.TextureSpeed
        };
    end, writeBeam);
end;

local function collectTrails(p1085) -- Line: 3197
    -- upvalues: collectCard (copy), writeTrail (copy)
    return collectCard(p1085, "Trail", function(p1086) -- Line: 3198
        return {
            inst = p1086,
            t = p1086.Transparency
        };
    end, writeTrail);
end;

local function applyBeamFX(p1087, p1088) -- Line: 3203
    -- upvalues: u57 (copy), writeBeam (copy)
    local block = p1087.block;
    local beams = p1087.beams;
    local fxBeamTransparencyTrack = block.fxBeamTransparencyTrack;
    local v1089;

    if fxBeamTransparencyTrack and fxBeamTransparencyTrack.animated then
        v1089 = u57.eval(fxBeamTransparencyTrack, p1088);

        if v1089 == nil then
            v1089 = block.fxBeamTransparency;
        end;
    else
        v1089 = block.fxBeamTransparency;
    end;

    local v1090 = tonumber(v1089);
    local math_clamp_ret = math.clamp((v1090 == nil or not v1090) and 0 or v1090, 0, 1);

    if p1087.relK then
        math_clamp_ret = 1 - (1 - math_clamp_ret) * p1087.relK;
    end;

    local fxBeamTexSpeedTrack = block.fxBeamTexSpeedTrack;
    local v1091;

    if fxBeamTexSpeedTrack and fxBeamTexSpeedTrack.animated then
        v1091 = u57.eval(fxBeamTexSpeedTrack, p1088);

        if v1091 == nil then
            v1091 = block.fxBeamTexSpeed;
        end;
    else
        v1091 = block.fxBeamTexSpeed;
    end;

    local v1092 = tonumber(v1091);
    local v1093 = (v1092 == nil or not v1092) and 1 or v1092;

    if p1087.tsOn then
        local fxTimeScaleTrack = block.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1094;

        if fxTimeScaleTrack then
            local v1095 = tonumber(u57.eval(fxTimeScaleTrack, p1088)) or 1;
            v1094 = math.max(v1095, 0);
        else
            local v1096 = tonumber(block.fxTimeScale) or 1;
            v1094 = math.max(v1096, 0);
        end;

        v1093 = v1093 * v1094;
    end;

    if beams.g == math_clamp_ret and beams.m == v1093 then
        return;
    end;

    beams.g = math_clamp_ret;
    beams.m = v1093;

    for _, v in ipairs(beams) do
        pcall(writeBeam, v, beams);
    end;
end;

local function applyTrailFX(p1097, p1098) -- Line: 3217
    -- upvalues: u57 (copy), writeTrail (copy)
    local trails = p1097.trails;
    local block = p1097.block;
    local fxTrailTransparencyTrack = block.fxTrailTransparencyTrack;
    local v1099;

    if fxTrailTransparencyTrack and fxTrailTransparencyTrack.animated then
        v1099 = u57.eval(fxTrailTransparencyTrack, p1098);

        if v1099 == nil then
            v1099 = block.fxTrailTransparency;
        end;
    else
        v1099 = block.fxTrailTransparency;
    end;

    local v1100 = tonumber(v1099);
    local math_clamp_ret = math.clamp((v1100 == nil or not v1100) and 0 or v1100, 0, 1);

    if p1097.relK then
        math_clamp_ret = 1 - (1 - math_clamp_ret) * p1097.relK;
    end;

    if trails.g == math_clamp_ret then
        return;
    end;

    trails.g = math_clamp_ret;

    for _, v in ipairs(trails) do
        pcall(writeTrail, v, trails);
    end;
end;

local function burstsDue(p1101, p1102, p1103, p1104) -- Line: 3235
    local v1105;

    if p1102.seekT == nil then
        v1105 = false;
    else
        v1105 = p1103 < p1102.seekT - 0.001;
    end;

    local v1106 = {};

    for _, v in ipairs(p1101.burst) do
        if v1105 then
            local v1107 = v.delay - p1104;

            if v1107 >= -0.001 then
                v1106[#v1106 + 1] = {
                    e = v,
                    delay = math.max(v1107, 0)
                };
            elseif v.dur > 0 and v1107 + v.dur > 0.001 then
                v1106[#v1106 + 1] = {
                    delay = 0,
                    noBurst = true,
                    e = v
                };
            end;
        else
            v1106[#v1106 + 1] = {
                e = v,
                delay = v.delay
            };
        end;
    end;

    return v1106;
end;

local function fbcStamp(p1108, p1109) -- Line: 3253
    local v1110 = tonumber(p1109.fxBurstCount);
    local math_floor_ret = math.floor((v1110 == nil or not v1110) and 1 or v1110);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 50);

    if math_clamp_ret > 1 then
        for _, descendant in ipairs(p1108:GetDescendants()) do
            if descendant:GetAttribute("VFXCoreMeshSpec") == true then
                local Attribute = descendant:GetAttribute("MMEmit");

                if Attribute ~= "Rate" and Attribute ~= "Iterate" then
                    local Attribute2 = descendant:GetAttribute("MMRate");
                    local v1111 = tonumber(Attribute2);

                    if ((v1111 == nil or not v1111) and 0 or v1111) <= 0 then
                        local Attribute3 = descendant:GetAttribute("MMBurstCount");
                        local v1112 = tonumber(Attribute3);
                        local math_floor_ret2 = math.floor((v1112 == nil or not v1112) and 1 or v1112);
                        descendant:SetAttribute("MMBurstCount", (math.max(math_clamp_ret, math_floor_ret2)));
                    end;
                end;
            end;
        end;
    end;
end;

local function staticScaleOf(p1113, p1114) -- Line: 3268
    if p1113.fxScaleRandom == true then
        return nil;
    end;

    local fxScaleTrack = p1113.fxScaleTrack;

    if type(fxScaleTrack) == "table" and (fxScaleTrack.animated and (type(fxScaleTrack.keyframes) == "table" and #fxScaleTrack.keyframes > 0)) then
        return nil;
    end;

    local v1115 = tonumber(p1113.fxScale);

    return ((v1115 == nil or not v1115) and 1 or v1115) * (p1114.scale or 1);
end;

local function contactScaleOf(p1116, p1117, p1118) -- Line: 3275
    -- upvalues: u159 (ref)
    local __evOwner = p1116.__evOwner;

    if p1116.__evSlot ~= "contact" or (type(__evOwner) ~= "table" or __evOwner.name ~= "Bullet") then
        return 1;
    end;

    local v1119 = tonumber(__evOwner.buCsGrow);
    local v1120 = (v1119 == nil or not v1119) and 1 or v1119;

    if v1120 == 1 or not u159 then
        return 1;
    end;

    local success, result = pcall(u159, __evOwner, p1117, p1118);

    if success then
        if type(result) == "table" then
            success = result.paths;
        else
            success = false;
        end;
    end;

    if not success or #success <= 0 then
        return 1;
    end;

    local v1121 = tonumber(p1116.__evAnchorIndex);
    local math_floor_ret = math.floor((v1121 == nil or not v1121) and 1 or v1121);
    local v1122 = success[(math.max(math_floor_ret, 1) - 1) % #success + 1];

    if v1122 then
        v1122 = tonumber(v1122.contactDist);
    end;

    if not v1122 then
        return 1;
    end;

    local v1123 = tonumber(__evOwner.buCsDist);
    local v1124 = math.max((v1123 == nil or not v1123) and 600 or v1123, 0.01) * (p1118.scale or 1);
    local v1125 = 1 + (v1120 - 1) * math.clamp(v1122 / v1124, 0, 1);

    return math.max(v1125, 0.01);
end;

function u907.prep(p1126, p1127, p1128, p1129) -- Line: 3290
    -- upvalues: sanitizeParts (copy), fbcStamp (copy), applyFxScale (copy), collectEmitters (copy), u459 (copy), u229 (copy)
    local v1130 = p1126:Clone();

    if not v1130 then
        return nil;
    end;

    sanitizeParts(v1130);
    local v1131 = {
        tpl = p1126,
        model = v1130
    };
    local v1132 = true;

    if p1127 then
        fbcStamp(v1130, p1127);
        v1131.stamped = true;
        local v1133;

        if p1127.fxScaleRandom == true then
            v1133 = nil;
        else
            local fxScaleTrack = p1127.fxScaleTrack;

            if type(fxScaleTrack) == "table" and (fxScaleTrack.animated and (type(fxScaleTrack.keyframes) == "table" and #fxScaleTrack.keyframes > 0)) then
                v1133 = nil;
            else
                local v1134 = tonumber(p1127.fxScale);
                v1133 = ((v1134 == nil or not v1134) and 1 or v1134) * (p1128.scale or 1);
            end;
        end;

        if v1133 then
            local v1135 = {
                model = v1130
            };
            applyFxScale(v1135, v1133);
            v1131.scaleS = v1133;
            v1131.appliedScale = v1135.appliedScale;
            v1131.baseSize = v1135.baseSize;
        else
            v1132 = false;
        end;
    end;

    local v1136, v1137, v1138, v1139 = collectEmitters(v1130);
    v1131.burst = v1136;
    v1131.continuous = v1137;
    v1131.partLife = v1138;
    v1131.durTail = v1139;
    v1131.meshRT = u459.newRuntime(v1130);
    v1131.meshLife = u459.maxLife(v1131.meshRT);
    local v1140 = false;

    for _, v in ipairs(v1131.meshRT.templates) do
        local Attribute = v:GetAttribute("MMEmit");

        if Attribute == "Rate" then
            v1140 = true;
            break;
        end;

        if Attribute ~= "Burst" and Attribute ~= "Iterate" then
            local Attribute2 = v:GetAttribute("MMRate");
            local v1141 = tonumber(Attribute2);

            if ((v1141 == nil or not v1141) and 0 or v1141) > 0 then
                v1140 = true;
                break;
            end;
        end;
    end;

    v1131.rateT = v1140;

    if v1132 then
        v1131.fxtEnd = u229.has(v1130) and u229.maxEnd(v1130) or nil;
        v1131.fxtDone = true;

        if not p1129 then
            u459.fillPool(v1131.meshRT);
        end;
    end;

    return v1131;
end;

function u907.dropPrep(u1142) -- Line: 3330
    -- upvalues: u459 (copy)
    if not u1142 then
        return;
    end;

    u459.dropPool(u1142.meshRT);
    pcall(function() -- Line: 3333
        -- upvalues: u1142 (copy)
        u1142.model:Destroy();
    end);
end;

local u1143 = {};
local u1144 = 0;
local u1145 = {};
local u1146 = {};
local u1147 = 0;
u3.ReadyMax = 64;

local function queueReady(p1148) -- Line: 3340
    -- upvalues: u1143 (copy), u1146 (copy), u1144 (ref), u3 (copy), u1145 (copy), u1147 (ref), u907 (copy)
    if u1143[p1148] or (u1146[p1148] or u1144 >= (tonumber(u3.ReadyMax) or 0)) then
        return;
    end;

    u1146[p1148] = true;
    u1145[#u1145 + 1] = p1148;

    if os.clock() - u1147 <= 0.5 then
        return;
    end;

    u1147 = os.clock();
    task.spawn(function() -- Line: 3346
        -- upvalues: u1145 (ref), u1147 (ref), u1146 (ref), u1143 (ref), u1144 (ref), u3 (ref), u907 (ref)
        task.wait();
        local os_clock_ret = os.clock();

        while #u1145 > 0 do
            u1147 = os.clock();
            local table_remove_ret = table.remove(u1145, 1);
            u1146[table_remove_ret] = nil;

            if table_remove_ret.Parent and (not u1143[table_remove_ret] and u1144 < (tonumber(u3.ReadyMax) or 0)) then
                local success, result = pcall(u907.prep, table_remove_ret);

                if success and result then
                    u1143[table_remove_ret] = result;
                    u1144 = u1144 + 1;
                end;
            end;

            if os.clock() - os_clock_ret > 0.002 then
                task.wait();
                os_clock_ret = os.clock();
            end;
        end;

        u1147 = 0;
    end);
end;

local function takeReady(p1149) -- Line: 3369
    -- upvalues: u1143 (copy), u1144 (ref), queueReady (copy)
    local v1150 = u1143[p1149];

    if v1150 then
        u1143[p1149] = nil;
        u1144 = u1144 - 1;
    end;

    queueReady(p1149);

    return v1150;
end;

local u1151 = {
    Attachment = true,
    Folder = true,
    Model = true,
    WeldConstraint = true,
    Weld = true,
    Motor6D = true,
    Snap = true,
    RigidConstraint = true
};
local u1152 = setmetatable({}, {
    __mode = "k"
});

local function seekScan(p1153) -- Line: 3382
    -- upvalues: u1152 (copy), u1151 (copy)
    local v1154 = u1152[p1153];

    if v1154 ~= nil then
        return v1154 or nil;
    end;

    local Descendants = p1153:GetDescendants();
    table.insert(Descendants, 1, p1153);
    local v1155 = {
        partLife = 0,
        durTail = 0,
        lifeEnd = 0,
        ems = {}
    };

    for _, v in ipairs(Descendants) do
        local Attribute = v:GetAttribute("MFX");

        if type(Attribute) == "string" and #Attribute > 0 then
            v1155 = false;
            break;
        end;

        if v:IsA("ParticleEmitter") then
            if v.Lifetime.Max > v1155.partLife then
                v1155.partLife = v.Lifetime.Max;
            end;

            local Attribute2 = v:GetAttribute("EmitDuration");
            local v1156 = tonumber(Attribute2);
            local math_max_ret = math.max((v1156 == nil or not v1156) and 0 or v1156, 0);

            if v.Enabled and math_max_ret <= 0 then
                v1155 = false;
                break;
            end;

            local Attribute3 = v:GetAttribute("EmitDelay");
            local v1157 = tonumber(Attribute3);
            local v1158 = (v1157 == nil or not v1157) and 0 or v1157;
            v1155.ems[#v1155.ems + 1] = { v1158, math_max_ret };

            if math_max_ret > 0 then
                local v1159 = math.max(v1158, 0) + math_max_ret + v.Lifetime.Max;

                if v1155.durTail < v1159 then
                    v1155.durTail = v1159;
                end;
            end;

            local TimeScale = v.TimeScale;
            local v1160 = TimeScale > 0.001 and math.max(v1158, 0) + math_max_ret + v.Lifetime.Max / math.min(TimeScale, 1) or (1 / 0);

            if v1155.lifeEnd < v1160 then
                v1155.lifeEnd = v1160;
            end;
        elseif v:IsA("BasePart") then
            if v:GetAttribute("VFXCoreMeshSpec") == true or v.Transparency < 1 then
                v1155 = false;
                break;
            end;
        elseif v:IsA("Decal") or v:IsA("Texture") then
            if v.Transparency < 1 then
                v1155 = false;
                break;
            end;
        elseif not u1151[v.ClassName] then
            v1155 = false;
            break;
        end;
    end;

    u1152[p1153] = v1155;

    return v1155 or nil;
end;

local function seekIdleInfo(p1161, p1162, p1163) -- Line: 3417
    -- upvalues: seekScan (copy)
    local seekT = p1162.seekT;

    if seekT == nil or (p1161.time or 0) >= seekT - 0.001 then
        return nil;
    end;

    if p1161.fxEmit ~= "Rate" and p1161.fxEmit ~= "Iterate" then
        local fxTimeScaleTrack = p1161.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1164;

        if fxTimeScaleTrack then
            v1164 = true;
        else
            local v1165 = tonumber(p1161.fxTimeScale);

            if v1165 == nil then
                v1164 = false;
            else
                v1164 = math.abs(v1165 - 1) > 0.0001;
            end;
        end;

        if not v1164 then
            local v1166 = p1162.localOf and p1162.localOf(p1161);

            if type(v1166) ~= "number" or v1166 <= 0 then
                return nil;
            end;

            local v1167 = seekScan(p1163);

            if not v1167 then
                return nil;
            end;

            for _, v in ipairs(v1167.ems) do
                local v1168 = v[1] - v1166;

                if v1168 >= -0.001 or v[2] > 0 and v1168 + v[2] > 0.001 then
                    return nil;
                end;
            end;

            return v1167;
        end;
    end;

    return nil;
end;

function u907.start(u1169, u1170, u1171) -- Line: 3432
    -- upvalues: warnOnce (copy), u907 (copy), seekIdleInfo (copy), blockWorldCF (copy), u57 (copy), contactScaleOf (copy), u1143 (copy), u1144 (ref), queueReady (copy), fbcStamp (copy), applyFxScale (copy), groundSample (copy), u229 (copy), RunService (copy), HttpService (copy), seekScan (copy), tsWarp (copy), beamFXAuthored (copy), collectCard (copy), writeBeam (copy), applyBeamFX (copy), writeTrail (copy), applyTrailFX (copy), applyGroundFX (copy), u90 (copy), attachIntoRef (copy)
    local assets = u1171.assets;
    local u1172 = u1169.assetKey or u1169.itemId and "item_" .. u1169.itemId;

    if u1172 then
        if assets then
            assets = assets:FindFirstChild(u1172);
        end;
    else
        assets = u1172;
    end;

    if not assets then
        warnOnce(u1171, "asset:" .. tostring(u1172), function() -- Line: 3437
            -- upvalues: u1172 (copy), u1169 (copy)
            return ("no asset \'%s\' for block \'%s\'"):format(tostring(u1172), (tostring(u1169.customName or u1169.name)));
        end);

        return nil;
    end;

    local v1173 = nil;
    local v1174 = u1171.preClone and u1171.preClone[u1169];

    if v1174 then
        u1171.preClone[u1169] = nil;

        if v1174.tpl == assets then
            v1173 = v1174;
        else
            u907.dropPrep(v1174);
        end;
    end;

    local v1175 = seekIdleInfo(u1169, u1171, assets);

    if v1175 then
        if v1173 then
            u907.dropPrep(v1173);
        end;

        if u1169.fxScaleRandom == true then
            local v1176 = tonumber(u1169.fxScaleMin);
            local v1177 = (v1176 == nil or not v1176) and 0.8 or v1176;
            local v1178 = tonumber(u1169.fxScaleMax);
            local v1179 = (v1178 == nil or not v1178) and 1.2 or v1178;
            u1171.rng:NextNumber(math.min(v1177, v1179), (math.max(v1177, v1179)));
        end;

        pcall(blockWorldCF, u1169, u1170, u1171, 0);
        local v1180 = {
            ghost = true,
            block = u1169
        };
        local v1181 = tonumber(u1169.duration);
        v1180.dur = math.max((v1181 == nil or not v1181) and 1 or v1181, 0.05);
        v1180.linger = math.max(v1175.partLife, v1175.durTail);
        v1180.lingerR = v1175.partLife;

        return v1180;
    end;

    local v1182 = tonumber(u1169.fxScale);
    local v1183 = (v1182 == nil or not v1182) and 1 or v1182;
    local v1184 = nil;

    if u1169.fxScaleRandom == true then
        local v1185 = tonumber(u1169.fxScaleMin);
        local v1186 = (v1185 == nil or not v1185) and 0.8 or v1185;
        local v1187 = tonumber(u1169.fxScaleMax);
        local v1188 = (v1187 == nil or not v1187) and 1.2 or v1187;
        v1183 = u1171.rng:NextNumber(math.min(v1186, v1188), (math.max(v1186, v1188)));
    else
        local fxScaleTrack = u1169.fxScaleTrack;

        if type(fxScaleTrack) == "table" and (fxScaleTrack.animated and (type(fxScaleTrack.keyframes) == "table" and #fxScaleTrack.keyframes > 0)) then
            local v1189 = u57.eval(fxScaleTrack, 0);
            local v1190 = tonumber(v1189);

            if v1190 == nil or not v1190 then
                v1184 = fxScaleTrack;
            else
                v1184 = fxScaleTrack;
                v1183 = v1190;
            end;
        end;
    end;

    local v1191 = contactScaleOf(u1169, u1170, u1171);
    local v1192 = (u1171.scale or 1) * v1191;

    if v1173 and (v1173.scaleS ~= nil and v1173.scaleS ~= v1183 * v1192) then
        u907.dropPrep(v1173);
        v1173 = nil;
    end;

    if not v1173 then
        v1173 = u1143[assets];

        if v1173 then
            u1143[assets] = nil;
            u1144 = u1144 - 1;
        end;

        queueReady(assets);
    end;

    local v1193 = v1173 or u907.prep(assets, u1169, u1171, true);
    local model = v1193.model;
    model.Name = tostring(u1169.customName or u1169.name);

    if not v1193.stamped then
        fbcStamp(model, u1169);
    end;

    local u1194 = {
        burst = nil,
        continuous = nil,
        partLife = 0,
        attached = nil,
        block = u1169,
        model = model,
        meshRT = v1193.meshRT,
        fired = {},
        startT = u1169.time or 0
    };
    local v1195 = tonumber(u1169.duration);
    u1194.dur = math.max((v1195 == nil or not v1195) and 1 or v1195, 0.05);
    u1194.scaleTrack = v1184;
    u1194.fxBase = v1183;
    u1194.castS = v1192;
    u1194.ctS = v1191;
    u1194.appliedScale = v1193.appliedScale;
    u1194.baseSize = v1193.baseSize;
    local v1196 = applyFxScale(u1194, v1183 * u1194.castS);
    local continuous = v1193.continuous;
    local partLife = v1193.partLife;
    local durTail = v1193.durTail;
    u1194.burst = v1193.burst;
    u1194.continuous = continuous;
    u1194.partLife = partLife;
    u1194.durTail = durTail;

    function u1194.meshRT.groundSampler(p1197) -- Line: 3516
        -- upvalues: groundSample (ref), u1170 (copy), u1171 (copy), u1169 (copy)
        return groundSample(p1197, u1170, u1171, u1169);
    end;

    u1194.meshLife = v1193.meshLife;

    if v1193.fxtDone and not v1196 then
        u1194.fxtEnd = v1193.fxtEnd;
    else
        if v1193.fxtDone then
            u229.forget(model);
        end;

        local v1198;

        if u229.has(model) then
            v1198 = u229.maxEnd(model) or nil;
        else
            v1198 = nil;
        end;

        u1194.fxtEnd = v1198;
    end;

    if u1194.fxtEnd and (u229.hasScr(model) and RunService:IsClient()) then
        u1194.scrBind = "VFXCoreScr_" .. HttpService:GenerateGUID(false);
        pcall(function() -- Line: 3526
            -- upvalues: RunService (ref), u1194 (copy), u229 (ref)
            RunService:BindToRenderStep(u1194.scrBind, Enum.RenderPriority.Last.Value + 2, function() -- Line: 3527
                -- upvalues: u1194 (ref), u229 (ref), RunService (ref)
                if u1194.model and u1194.model.Parent then
                    u229.applyScr(u1194.model, u1194.lastWT or 0);

                    return;
                end;

                if u1194.scrBind then
                    local scrBind = u1194.scrBind;
                    u1194.scrBind = nil;
                    pcall(function() -- Line: 3533
                        -- upvalues: RunService (ref), scrBind (copy)
                        RunService:UnbindFromRenderStep(scrBind);
                    end);
                end;
            end);
        end);
    end;

    if not v1193.rateT then
        u1194.meshEnd = math.max(u1194.meshLife, 0.05) + 0.1;
    end;

    local fxTimeScaleTrack = u1169.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
        fxTimeScaleTrack = nil;
    end;

    local v1199;

    if fxTimeScaleTrack then
        v1199 = true;
    else
        local v1200 = tonumber(u1169.fxTimeScale);

        if v1200 == nil then
            v1199 = false;
        else
            v1199 = math.abs(v1200 - 1) > 0.0001;
        end;
    end;

    u1194.tsOn = v1199;

    if u1169.fxEmit ~= "Rate" and u1169.fxEmit ~= "Iterate" then
        local fxTimeScaleTrack2 = u1169.fxTimeScaleTrack;

        if type(fxTimeScaleTrack2) ~= "table" or (fxTimeScaleTrack2.animated ~= true or (type(fxTimeScaleTrack2.keyframes) ~= "table" or #fxTimeScaleTrack2.keyframes <= 0)) then
            fxTimeScaleTrack2 = nil;
        end;

        if not fxTimeScaleTrack2 then
            local v1201 = seekScan(assets);

            if v1201 and v1201.lifeEnd < (1 / 0) then
                local v1202;

                if u1194.tsOn then
                    local v1203 = tonumber(u1169.fxTimeScale) or 1;
                    v1202 = math.max(v1203, 0) or 1;
                else
                    v1202 = 1;
                end;

                if v1202 > 0.001 then
                    u1194.lifeEndRel = v1201.lifeEnd / v1202;
                    u1194.lifeTs = u1194.tsOn or nil;
                end;
            end;
        end;
    end;

    u1194.cDur = u1194.tsOn and tsWarp(u1194, u1169, u1194.dur) or u1194.dur;

    if beamFXAuthored(u1169) or u1194.tsOn then
        u1194.beams = collectCard(model, "Beam", function(p1204) -- Line: 3192
            return {
                inst = p1204,
                t = p1204.Transparency,
                s = p1204.TextureSpeed
            };
        end, writeBeam);
        applyBeamFX(u1194, 0);
    end;

    local v1205;

    if u1169.fxTrailTransparency == nil then
        local fxTrailTransparencyTrack = u1169.fxTrailTransparencyTrack;

        if type(fxTrailTransparencyTrack) == "table" then
            v1205 = fxTrailTransparencyTrack.animated;

            if v1205 then
                if type(fxTrailTransparencyTrack.keyframes) == "table" then
                    v1205 = #fxTrailTransparencyTrack.keyframes > 0;
                else
                    v1205 = false;
                end;
            end;
        else
            v1205 = false;
        end;
    else
        v1205 = true;
    end;

    if v1205 then
        u1194.trails = collectCard(model, "Trail", function(p1206) -- Line: 3198
            return {
                inst = p1206,
                t = p1206.Transparency
            };
        end, writeTrail);
        applyTrailFX(u1194, 0);
    end;

    local v1207 = blockWorldCF(u1169, u1170, u1171, 0);
    model:PivotTo(v1207);

    if u1169.fxSurfAccel == true then
        local UpVector = v1207.UpVector;
        local v1208 = (Vector3.new(0, 1, 0)):Dot(UpVector);

        if v1208 < 0.9999 then
            local v1209 = v1208 < -0.9999 and CFrame.fromAxisAngle(Vector3.new(1, 0, 0), 3.141592653589793);

            if not v1209 then
                local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
                local Unit = (Vector3.new(0, 1, 0)):Cross(UpVector).Unit;
                local math_clamp_ret = math.clamp(v1208, -1, 1);
                v1209 = CFrame_fromAxisAngle(Unit, (math.acos(math_clamp_ret)));
            end;

            for _, descendant in ipairs(model:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Acceleration = v1209:VectorToWorldSpace(descendant.Acceleration);
                end;
            end;
        end;
    end;

    model.Parent = u1171.container;
    local v1210 = applyGroundFX(model, u1170, u1171, u1169);

    for _, descendant in ipairs(model:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and (descendant:GetAttribute("TakeGroundColor") == true and descendant:GetAttribute("GroundBlocked") ~= true) then
            u1194.groundLive = true;
            break;
        end;
    end;

    if v1210 then
        local v1211 = {};

        for _, v in ipairs(u1194.burst) do
            if not v1210[v.em] then
                v1211[#v1211 + 1] = v;
            end;
        end;

        u1194.burst = v1211;
        local v1212 = {};

        for _, v in ipairs(u1194.continuous) do
            if not v1210[v] then
                v1212[#v1212 + 1] = v;
            end;
        end;

        u1194.continuous = v1212;
    end;

    for _, v in ipairs(u1194.burst) do
        if v.dur > 0 then
            u1194.timed = u1194.timed or {};
            u1194.timed[#u1194.timed + 1] = v;
        end;
    end;

    if u1169.fxAttach == true then
        local v1213 = u90.resolve(u1169, u1170, u1171);

        if v1213 and v1213:IsA("BasePart") then
            u1194.attached = attachIntoRef(model, v1213);
        end;
    end;

    if u1171.applyParticleTimeScale and (u1171.paused or math.abs(u1171.speed - 1) > 0.001) then
        u1171.applyParticleTimeScale();
    end;

    return u1194;
end;

local function rateFireTimes(u1214, u1215) -- Line: 3624
    -- upvalues: u57 (copy), tsWarp (copy)
    if u1214.fireTimes ~= nil then
        return u1214.fireTimes or nil;
    end;

    local fxRateTrack = u1215.fxRateTrack;

    if not (fxRateTrack and (fxRateTrack.animated and (type(fxRateTrack.keyframes) == "table" and #fxRateTrack.keyframes > 0))) then
        u1214.fireTimes = false;

        return nil;
    end;

    local math_max_ret = math.max(u1214.dur or 1, 0);
    local v1216 = u1214.tsOn and true or false;
    local __fireT = u1215.__fireT;

    if __fireT and (__fireT.dur == math_max_ret and __fireT.ts == v1216) then
        u1214.fireTimes = __fireT.times;

        return __fireT.times;
    end;

    local function rateAt(p1217) -- Line: 3640
        -- upvalues: u57 (ref), fxRateTrack (copy), u1214 (copy), u1215 (copy)
        local v1218 = tonumber(u57.eval(fxRateTrack, p1217)) or 0;
        local math_max_ret2 = math.max(v1218, 0);
        local v1219;

        if u1214.tsOn then
            local v1220 = u1215;
            local fxTimeScaleTrack = v1220.fxTimeScaleTrack;

            if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
                fxTimeScaleTrack = nil;
            end;

            local v1221;

            if fxTimeScaleTrack then
                local v1222 = tonumber(u57.eval(fxTimeScaleTrack, p1217)) or 1;
                v1221 = math.max(v1222, 0);
            else
                local v1223 = tonumber(v1220.fxTimeScale) or 1;
                v1221 = math.max(v1223, 0);
            end;

            v1219 = v1221 or 1;
        else
            v1219 = 1;
        end;

        return math_max_ret2 * v1219;
    end;

    local v1224 = { 0 };
    local math_max_ret2 = math.max(math_max_ret / 4000, 0.0005);
    local math_min_ret = math.min(math_max_ret2, 0.0020833333333333333);
    local v1225 = 0;
    local v1226 = 0;
    local v1227 = tonumber(u57.eval(fxRateTrack, 0)) or 0;
    local math_max_ret3 = math.max(v1227, 0);
    local v1228;

    if u1214.tsOn then
        local fxTimeScaleTrack = u1215.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1229;

        if fxTimeScaleTrack then
            local v1230 = tonumber(u57.eval(fxTimeScaleTrack, 0)) or 1;
            v1229 = math.max(v1230, 0);
        else
            local v1231 = tonumber(u1215.fxTimeScale) or 1;
            v1229 = math.max(v1231, 0);
        end;

        v1228 = v1229 or 1;
    else
        v1228 = 1;
    end;

    local v1232 = math_max_ret3 * v1228;
    local v1233 = 1;

    while v1226 < math_max_ret - 1e-9 and #v1224 < 2000 do
        local math_min_ret2 = math.min(v1226 + math_min_ret, math_max_ret);
        local v1234 = tonumber(u57.eval(fxRateTrack, math_min_ret2)) or 0;
        local math_max_ret4 = math.max(v1234, 0);
        local v1235;

        if u1214.tsOn then
            local fxTimeScaleTrack = u1215.fxTimeScaleTrack;

            if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
                fxTimeScaleTrack = nil;
            end;

            local v1236;

            if fxTimeScaleTrack then
                local v1237 = tonumber(u57.eval(fxTimeScaleTrack, math_min_ret2)) or 1;
                v1236 = math.max(v1237, 0);
            else
                local v1238 = tonumber(u1215.fxTimeScale) or 1;
                v1236 = math.max(v1238, 0);
            end;

            v1235 = v1236 or 1;
        else
            v1235 = 1;
        end;

        local v1239 = math_max_ret4 * v1235;
        local v1240 = (v1232 + v1239) * 0.5 * (math_min_ret2 - v1226);

        while v1240 > 1e-12 and (v1225 + v1240 >= v1233 - 1e-9 and #v1224 < 2000) do
            v1224[#v1224 + 1] = v1226 + (math_min_ret2 - v1226) * math.clamp((v1233 - v1225) / v1240, 0, 1);
            v1233 = v1233 + 1;
        end;

        v1225 = v1225 + v1240;
        v1232 = v1239;
        v1226 = math_min_ret2;
    end;

    if u1214.tsOn then
        for i = 1, #v1224 do
            v1224[i] = tsWarp(u1214, u1215, v1224[i]);
            local _ = i;
        end;
    end;

    u1214.fireTimes = v1224;
    u1215.__fireT = {
        dur = math_max_ret,
        ts = v1216,
        times = v1224
    };

    return v1224;
end;

function u907.rescaleAttached(p1241, u1242) -- Line: 3665
    if not (p1241.attached and (u1242 ~= 1 and (u1242 == u1242 and u1242 > 0))) then
        return;
    end;

    local tsComp = p1241.tsComp;

    for _, v in ipairs(p1241.attached) do
        local Descendants = v:GetDescendants();
        table.insert(Descendants, 1, v);

        for _, v2 in ipairs(Descendants) do
            if v2:IsA("ParticleEmitter") then
                pcall(function() -- Line: 3673
                    -- upvalues: v2 (copy), u1242 (copy), tsComp (copy)
                    local v1243 = {};

                    for _, v3 in ipairs(v2.Size.Keypoints) do
                        v1243[#v1243 + 1] = NumberSequenceKeypoint.new(v3.Time, v3.Value * u1242, v3.Envelope * u1242);
                    end;

                    v2.Size = NumberSequence.new(v1243);
                    v2.Speed = NumberRange.new(v2.Speed.Min * u1242, v2.Speed.Max * u1242);
                    v2.Acceleration = v2.Acceleration * u1242;
                    local v1244 = tsComp and tsComp[v2];

                    if v1244 then
                        v1244.speed = NumberRange.new(v1244.speed.Min * u1242, v1244.speed.Max * u1242);
                        v1244.accel = v1244.accel * u1242;
                    end;
                end);
            elseif v2:IsA("Attachment") then
                pcall(function() -- Line: 3688
                    -- upvalues: v2 (copy), u1242 (copy)
                    v2.Position = v2.Position * u1242;
                end);
            end;
        end;
    end;
end;

function u907.fireRot(p1245, p1246, p1247, p1248) -- Line: 3694
    -- upvalues: rndRotCF (copy)
    if p1248 < 1 or (p1246.fxRotPerFire == false or (p1246.rndRotOn ~= true or type(p1246.rndRot) ~= "table")) then
        return nil;
    end;

    p1245.fireRotC = p1245.fireRotC or {};
    local v1249 = p1245.fireRotC[p1248];

    if v1249 == nil then
        local rndRot = p1246.rndRot;
        local v1250 = tonumber(rndRot.x);
        local v1251 = (v1250 == nil or not v1250) and 0 or v1250;
        local v1252 = tonumber(rndRot.y);
        local v1253 = (v1252 == nil or not v1252) and 0 or v1252;
        local v1254 = tonumber(rndRot.z);
        local v1255 = (v1254 == nil or not v1254) and 0 or v1254;

        if v1251 == 0 and (v1253 == 0 and v1255 == 0) then
            v1249 = false;
        else
            local v1256 = (rndRotCF(p1246) or CFrame.identity):Inverse();
            local CFrame_fromEulerAnglesXYZ = CFrame.fromEulerAnglesXYZ;
            local v1257 = p1247.rng:NextNumber(-v1251, v1251);
            local math_rad_ret = math.rad(v1257);
            local v1258 = p1247.rng:NextNumber(-v1253, v1253);
            local math_rad_ret2 = math.rad(v1258);
            local v1259 = p1247.rng:NextNumber(-v1255, v1255);
            v1249 = v1256 * CFrame_fromEulerAnglesXYZ(math_rad_ret, math_rad_ret2, (math.rad(v1259)));
        end;

        p1245.fireRotC[p1248] = v1249;
    end;

    return v1249 or nil;
end;

function u907.fireVar(p1260, p1261, p1262, p1263) -- Line: 3711
    -- upvalues: u907 (copy)
    if p1263 < 1 then
        return nil;
    end;

    local v1264 = nil;
    local v1265;

    if p1261.fxScaleRandom == true and (p1260.fxBase or 0) > 0 then
        local v1266 = tonumber(p1261.fxScaleMin);
        local v1267 = (v1266 == nil or not v1266) and 0.8 or v1266;
        local v1268 = tonumber(p1261.fxScaleMax);
        local v1269 = (v1268 == nil or not v1268) and 1.2 or v1268;
        v1265 = p1262.rng:NextNumber(math.min(v1267, v1269), (math.max(v1267, v1269))) / p1260.fxBase;
    else
        v1265 = 1;
    end;

    if not p1260.attached then
        v1264 = u907.fireRot(p1260, p1261, p1262, p1263);
    end;

    return (math.abs(v1265 - 1) >= 0.0001 or v1264) and {
        r = v1265,
        rot = v1264
    } or nil;
end;

function u907.emitVar(p1270, p1271, p1272, p1273, p1274) -- Line: 3724
    local em = p1271.em;
    local Parent = em.Parent;

    if not Parent then
        return;
    end;

    local v1275 = Parent:IsA("Attachment") and Parent.WorldCFrame;

    if not v1275 then
        if Parent:IsA("BasePart") then
            v1275 = Parent.CFrame or nil;
        else
            v1275 = nil;
        end;
    end;

    local v1276, u1277;

    if p1270.attached or v1275 then
        v1276, u1277 = pcall(function() -- Line: 3730
            -- upvalues: em (copy)
            return em:Clone();
        end);
    else
        v1276 = false;
        u1277 = nil;
    end;

    if not (v1276 and u1277) then
        em:Emit(p1273);

        return;
    end;

    local r = p1272.r;
    u1277.Enabled = false;

    if math.abs(r - 1) > 0.0001 then
        pcall(function() -- Line: 3738
            -- upvalues: u1277 (ref), r (copy)
            local v1278 = {};

            for _, v in ipairs(u1277.Size.Keypoints) do
                v1278[#v1278 + 1] = NumberSequenceKeypoint.new(v.Time, v.Value * r, v.Envelope * r);
            end;

            u1277.Size = NumberSequence.new(v1278);
            u1277.Speed = NumberRange.new(u1277.Speed.Min * r, u1277.Speed.Max * r);
            u1277.Acceleration = u1277.Acceleration * r;
        end);
    end;

    local v1279 = p1270.tsComp and p1270.tsComp[em];

    if v1279 then
        local table_clone_ret = table.clone(v1279);
        table_clone_ret.speed = NumberRange.new(v1279.speed.Min * r, v1279.speed.Max * r);
        table_clone_ret.accel = v1279.accel * r;
        p1270.tsComp[u1277] = table_clone_ret;
    end;

    local v1280 = u1277;
    local v1281 = nil;

    if p1270.attached then
        u1277.Parent = Parent;
        p1270.attached[#p1270.attached + 1] = u1277;

        if p1270.tsEms then
            p1270.tsEms[#p1270.tsEms + 1] = u1277;
        end;
    else
        local Pivot = p1270.model:GetPivot();
        local v1282 = Pivot:ToObjectSpace(v1275);
        v1281 = (p1272.rot or CFrame.identity) * (CFrame.new(v1282.Position * r) * v1282.Rotation);
        v1280 = Instance.new("Part");
        v1280.Name = "VFXCoreFireVar";
        v1280.Anchored = true;
        v1280.CanCollide = false;
        v1280.CanQuery = false;
        v1280.CanTouch = false;
        v1280.CastShadow = false;
        v1280.Massless = true;
        v1280.Transparency = 1;
        v1280.Size = Parent:IsA("BasePart") and (Parent.Size * r or Vector3.new(0.05, 0.05, 0.05)) or Vector3.new(0.05, 0.05, 0.05);
        v1280.CFrame = Pivot * v1281;

        if Parent:IsA("Attachment") then
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = v1280;
            u1277.Parent = Attachment;
        else
            u1277.Parent = v1280;
        end;

        v1280.Parent = p1270.model;
    end;

    u1277:Emit(p1273);
    local Max = (v1279 and v1279.life or em.Lifetime).Max;
    local Attribute = em:GetAttribute("VFXCoreBaseTS");
    local TimeScale = em.TimeScale;
    local v1283 = tonumber(Attribute);

    if v1283 == nil or not v1283 then
        v1283 = TimeScale;
    end;

    p1270.varHolds = p1270.varHolds or {};
    local varHolds = p1270.varHolds;
    local v1284 = #p1270.varHolds + 1;
    local v1285 = {
        inst = v1280,
        rel = v1281
    };
    local math_min_ret = math.min(v1283, 1);
    v1285.atW = p1274 + Max / math.max(math_min_ret, 0.05) * 1.05 + 0.25;
    varHolds[v1284] = v1285;
end;

function u907.frame(u1286, p1287, p1288, p1289) -- Line: 3792
    -- upvalues: u57 (copy), blockWorldCF (copy), retintGroundEmitters (copy), applyFxScale (copy), u888 (copy), u907 (copy), tsWarp (copy), tsGovernParticles (copy), rateFireTimes (copy), collectCard (copy), writeBeam (copy), writeTrail (copy), relFadeContent (copy), tsUnwarp (copy), burstsDue (copy), emitCount (copy), applyBeamFX (copy), applyTrailFX (copy), u459 (copy), u229 (copy)
    if u1286.ghost then
        local release = p1288.release;

        if release and not u1286.relLocal then
            u1286.relLocal = p1289;
        end;

        if u1286.dur + u1286.linger + 0.1 < p1289 then
            return false;
        end;

        return not (release and (u1286.relLocal and (p1289 - u1286.relLocal > u1286.lingerR + 0.1 and release.k <= 0)));
    end;

    local block = u1286.block;
    local v1290;

    if p1289 >= 0 then
        v1290 = p1289 <= u1286.dur;
    else
        v1290 = false;
    end;

    u1286.nowLocal = p1289;

    if u1286.retired then
        local v1291 = {};

        for _, v in ipairs(u1286.retired) do
            if v.at < p1289 then
                pcall(function() -- Line: 3807
                    -- upvalues: v (copy)
                    v.em:Destroy();
                end);
            else
                v1291[#v1291 + 1] = v;
            end;
        end;

        u1286.retired = #v1291 > 0 and v1291 and v1291 or nil;
    end;

    local v1292 = true;
    local fxEnabledTrack = block.fxEnabledTrack;
    local v1293;

    if fxEnabledTrack and fxEnabledTrack.animated then
        v1293 = tonumber(u57.step(fxEnabledTrack, p1289));
    else
        v1293 = nil;
    end;

    if v1293 == nil then
        v1293 = tonumber(block.fxEnabled);
    end;

    if v1293 ~= nil then
        v1292 = v1293 >= 0.5;
    end;

    if v1290 and not u1286.attachedOnly then
        local u1294 = blockWorldCF(block, p1287, p1288, p1289);

        if u1294 ~= u1286.lastCF then
            u1286.lastCF = u1294;
            pcall(function() -- Line: 3833
                -- upvalues: u1286 (copy), u1294 (copy)
                u1286.model:PivotTo(u1294);
            end);

            if u1286.varHolds and not u1286.model:IsA("Model") then
                for _, v in ipairs(u1286.varHolds) do
                    if v.rel and v.inst.Parent then
                        pcall(function() -- Line: 3836
                            -- upvalues: v (copy), u1294 (copy)
                            v.inst.CFrame = u1294 * v.rel;
                        end);
                    end;
                end;
            end;

            if u1286.groundLive and os.clock() - (u1286.lastGroundT or 0) >= 0.1 then
                u1286.lastGroundT = os.clock();
                pcall(retintGroundEmitters, u1286, p1287, p1288, block);
            end;
        end;
    end;

    local v1295 = (p1288.scale or 1) * (u1286.ctS or 1);

    if u1286.scaleTrack then
        if v1295 == 1 then
            applyFxScale(u1286, u57.eval(u1286.scaleTrack, p1289));
        else
            local v1296 = tonumber(u57.eval(u1286.scaleTrack, p1289));

            if v1296 then
                applyFxScale(u1286, v1296 * v1295);
            end;
        end;
    elseif u1286.castS ~= v1295 then
        applyFxScale(u1286, u1286.fxBase * v1295);
    end;

    if u1286.saFb == nil then
        u1286.saFb = u888.collect(u1286.model) or false;
    end;

    if u1286.saFb and v1290 then
        u888.update(u1286.saFb, p1289, u1286.dur);
    end;

    if u1286.castS ~= v1295 then
        u907.rescaleAttached(u1286, v1295 / u1286.castS);
        u1286.castS = v1295;
    end;

    local v1297;

    if u1286.tsOn then
        v1297 = tsWarp(u1286, block, p1289) or p1289;
    else
        v1297 = p1289;
    end;

    local v1298 = u1286.cDur or u1286.dur;

    if u1286.tsOn then
        local fxTimeScaleTrack = block.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1299;

        if fxTimeScaleTrack then
            local v1300 = tonumber(u57.eval(fxTimeScaleTrack, p1289)) or 1;
            v1299 = math.max(v1300, 0);
        else
            local v1301 = tonumber(block.fxTimeScale) or 1;
            v1299 = math.max(v1301, 0);
        end;

        tsGovernParticles(u1286, p1288, v1299);
    end;

    local u1302 = 0;
    local v1303 = 0;
    local u1304 = nil;
    local u1305 = nil;
    local fxEmit = block.fxEmit;

    if fxEmit == "Rate" then
        u1305 = rateFireTimes(u1286, block);

        if u1305 then
            local math_max_ret = math.max(v1297, 0);
            local v1306 = #u1305;
            local v1307 = 1;

            while v1307 < v1306 do
                local v1308 = (v1307 + v1306 + 1) // 2;

                if u1305[v1308] <= math_max_ret + 1e-9 then
                    v1307 = v1308;
                else
                    v1306 = v1308 - 1;
                end;
            end;

            v1303 = v1307 - 1;
            u1302 = u1305[v1307];
        else
            local v1309 = tonumber(block.fxRate);
            local math_max_ret = math.max((v1309 == nil or not v1309) and 2 or v1309, 0.05);
            u1304 = 1 / math_max_ret;
            local v1310 = math.max(v1297, 0) / u1304;
            local math_floor_ret = math.floor(v1310);
            local math_floor_ret2 = math.floor(v1298 * math_max_ret + 1e-6);
            v1303 = math.clamp(math_floor_ret, 0, math_floor_ret2);
            u1302 = v1303 * u1304;
        end;
    elseif fxEmit == "Iterate" then
        local v1311 = tonumber(block.fxIterInterval);
        u1304 = math.max((v1311 == nil or not v1311) and 0.5 or v1311, 0.05);
        local v1312 = tonumber(block.fxIterCount);
        local math_floor_ret = math.floor((v1312 == nil or not v1312) and 3 or v1312);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, 50);
        local v1313 = math.max(v1297, 0) / u1304;
        local math_floor_ret2 = math.floor(v1313);
        v1303 = math.clamp(math_floor_ret2, 0, math_clamp_ret - 1);
        u1302 = v1303 * u1304;
    end;

    local v1314 = v1297 - u1302;

    local function fireStart(p1315) -- Line: 3905
        -- upvalues: u1305 (ref), u1302 (ref), u1304 (ref)
        if u1305 then
            return u1305[p1315 + 1] or u1302;
        end;

        return p1315 * (u1304 or 0);
    end;

    local release = p1288.release;

    if release and not u1286.relW then
        u1286.relW = v1297;
        u1286.relLocal = p1289;
        u1286.pendEmit = nil;

        if not u1286.beams then
            u1286.beams = collectCard(u1286.model, "Beam", function(p1316) -- Line: 3192
                return {
                    inst = p1316,
                    t = p1316.Transparency,
                    s = p1316.TextureSpeed
                };
            end, writeBeam);
        end;

        if not u1286.trails then
            u1286.trails = collectCard(u1286.model, "Trail", function(p1317) -- Line: 3198
                return {
                    inst = p1317,
                    t = p1317.Transparency
                };
            end, writeTrail);
        end;
    end;

    if release then
        u1286.relK = release.k;
        relFadeContent(u1286, { u1286.model, table.unpack(u1286.attached or {}) }, release.k, true);
    end;

    local v1318;

    if v1290 and (v1292 and (v1314 >= 0 and not release)) then
        local lastFrameT = u1286.lastFrameT;
        local lastFrameW = u1286.lastFrameW;

        if lastFrameT == nil or (lastFrameW == nil or (lastFrameT > p1289 or p1289 - lastFrameT >= 0.25)) then
            v1318 = v1303;
        else
            v1318 = v1303;

            while v1303 > 0 and v1318 - v1303 < 60 do
                local v1319 = v1303 - 1;
                local v1320;

                if u1305 then
                    v1320 = u1305[v1319 + 1] or u1302;
                else
                    v1320 = v1319 * (u1304 or 0);
                end;

                if lastFrameW >= v1320 then
                    break;
                end;

                v1303 = v1303 - 1;
            end;
        end;

        for i = v1303, v1318 do
            local v1321;

            if u1286.fired[i] then
                v1321 = i;
            else
                u1286.fired[i] = true;

                if not u1286.fireLocal then
                    u1286.fireLocal = p1289;
                    u1286.fireSF = (p1288.speed or 1) * (p1288.freeze or 1);
                end;

                local v1322;

                if u1305 then
                    v1322 = u1305[i + 1] or u1302;
                else
                    v1322 = i * (u1304 or 0);
                end;

                local v1323;

                if i >= 1 and (block.fxScaleRandom == true or block.fxRotPerFire ~= false and block.rndRotOn == true) then
                    v1323 = u907.fireVar(u1286, block, p1288, i) or nil;
                else
                    v1323 = nil;
                end;

                local v1324 = block.time or 0;
                local v1325;

                if u1286.tsOn then
                    v1325 = tsUnwarp(u1286, block, v1322) or v1322;
                else
                    v1325 = v1322;
                end;

                v1321 = i;

                for _, v in ipairs((burstsDue(u1286, p1288, v1324 + v1325, v1297 - v1322))) do
                    local e = v.e;

                    if v.delay > 0 then
                        local v1326 = v1322 + e.delay;
                        u1286.pendEmit = u1286.pendEmit or {};
                        local pendEmit = u1286.pendEmit;
                        local v1327 = #u1286.pendEmit + 1;
                        local v1328 = {
                            e = e,
                            at = v1326,
                            var = v1323
                        };
                        local v1329 = block.time or 0;

                        if u1286.tsOn then
                            v1326 = tsUnwarp(u1286, block, v1326) or v1326;
                        end;

                        v1328.abs = v1329 + v1326;
                        pendEmit[v1327] = v1328;
                    else
                        if not v.noBurst then
                            if v1323 and e.dur <= 0 then
                                u907.emitVar(u1286, e, v1323, emitCount(e.count, p1288), v1297);
                            else
                                e.em:Emit((emitCount(e.count, p1288)));
                            end;
                        end;

                        if e.dur > 0 then
                            e.winEnd = math.max(e.winEnd or (-1 / 0), v1322 + e.delay + e.dur);
                        end;
                    end;
                end;
            end;
        end;
    else
        v1318 = v1303;
    end;

    u1286.lastFrameT = p1289;
    u1286.lastFrameW = v1297;

    if u1286.pendEmit and #u1286.pendEmit > 0 then
        local v1330 = {};

        for _, v in ipairs(u1286.pendEmit) do
            if p1288.seekT == nil or v.abs >= p1288.seekT - 0.002 then
                if v.at - 0.0001 <= v1297 then
                    if v.e.em.Parent then
                        if v.var and v.e.dur <= 0 then
                            u907.emitVar(u1286, v.e, v.var, emitCount(v.e.count, p1288), v1297);
                        else
                            v.e.em:Emit((emitCount(v.e.count, p1288)));
                        end;
                    end;

                    if v.e.dur > 0 then
                        v.e.winEnd = math.max(v.e.winEnd or (-1 / 0), v.at + v.e.dur);
                    end;
                else
                    v1330[#v1330 + 1] = v;
                end;
            elseif v.e.dur > 0 then
                v.e.winEnd = math.max(v.e.winEnd or (-1 / 0), v.at + v.e.dur);
            end;
        end;

        u1286.pendEmit = v1330;
    end;

    if u1286.varHolds then
        local v1331 = {};

        for _, v in ipairs(u1286.varHolds) do
            if v.atW < v1297 or not v.inst.Parent then
                pcall(function() -- Line: 3982
                    -- upvalues: v (copy)
                    v.inst:Destroy();
                end);
            else
                v1331[#v1331 + 1] = v;
            end;
        end;

        u1286.varHolds = #v1331 > 0 and v1331 and v1331 or nil;
    end;

    if v1290 then
        if v1292 then
            v1290 = not release;
        else
            v1290 = v1292;
        end;
    end;

    if u1286.contOn ~= v1290 then
        u1286.contOn = v1290;

        for _, v in ipairs(u1286.continuous) do
            v.Enabled = v1290;
        end;
    end;

    if u1286.timed then
        for _, v in ipairs(u1286.timed) do
            local v1332 = v1292 and not release;

            if v1332 then
                if v.winEnd == nil then
                    v1332 = false;
                else
                    v1332 = v1297 < v.winEnd - 0.0001;
                end;
            end;

            if v.on ~= v1332 then
                v.on = v1332;

                if v.em.Parent then
                    v.em.Enabled = v1332;
                end;
            end;
        end;
    end;

    if u1286.beams then
        applyBeamFX(u1286, p1289);
    end;

    if u1286.trails then
        applyTrailFX(u1286, p1289);
    end;

    if u1286.meshRT and (#u1286.meshRT.templates > 0 and (not u1286.meshDone or (u1304 or (u1305 or math.max(v1314, 0) <= u1286.meshEnd)))) then
        local meshRT = u1286.meshRT;
        local v1333;

        if u1286.model:IsA("Model") then
            local success, result = pcall(function() -- Line: 2655
                -- upvalues: u1286 (copy)
                return u1286.model:GetScale();
            end);
            v1333 = success and result and result or 1;
        else
            v1333 = u1286.appliedScale or 1;
        end;

        meshRT.fxS = v1333;
        local v1334 = u1286.lastCF or u1286.model:GetPivot();
        local v1335;

        if u1304 or u1305 then
            local v1336 = (u1286.meshLife or 1) + 0.05;
            v1335 = {};

            for i = math.max(0, v1318 - 60), v1318 do
                local v1337;

                if u1305 then
                    v1337 = u1305[i + 1] or u1302;
                else
                    v1337 = i * (u1304 or 0);
                end;

                local v1338;

                if u1305 then
                    v1338 = u1305[i + 2];
                else
                    v1338 = v1337 + u1304;
                end;

                local math_min_ret = math.min((v1338 or v1298) - v1337, v1298 - v1337);
                local math_max_ret = math.max(math_min_ret, 0);
                local v1339 = v1297 - v1337;
                local v1340;

                if v1339 >= 0 and (v1339 <= v1336 + math_max_ret and (not u1286.relW or u1286.relW + 1e-6 >= v1337)) then
                    local v1341 = {
                        idx = i,
                        t = v1339,
                        durF = math_max_ret
                    };
                    local v1342;

                    if u1286.relW then
                        v1342 = u1286.relW - v1337 or nil;
                    else
                        v1342 = nil;
                    end;

                    v1341.cap = v1342;
                    v1341.rot = u907.fireRot(u1286, block, p1288, i);
                    v1335[#v1335 + 1] = v1341;
                    v1340 = i;
                else
                    v1340 = i;
                end;
            end;
        else
            v1335 = nil;
        end;

        u459.frame(u1286.meshRT, u1286.model, v1334, math.max(v1314, 0), v1298, v1335, u1286.relW);
        local v1343 = not v1335;

        if v1343 then
            if u1286.meshEnd == nil then
                v1343 = false;
            else
                v1343 = math.max(v1314, 0) > u1286.meshEnd;
            end;
        end;

        if v1343 then
            for _, v in pairs(u1286.meshRT.slots) do
                if next(v) then
                    v1343 = false;
                    break;
                end;
            end;
        end;

        u1286.meshDone = v1343;
    end;

    if u1286.fxtEnd then
        u1286.lastWT = v1297;
        local apply = u229.apply;
        local model = u1286.model;
        local v1344 = {};
        local v1345;

        if u1286.model:IsA("Model") then
            local success, result = pcall(function() -- Line: 2655
                -- upvalues: u1286 (copy)
                return u1286.model:GetScale();
            end);
            v1345 = success and result and result or 1;
        else
            v1345 = u1286.appliedScale or 1;
        end;

        v1344.s = v1345;
        local v1346;

        if u1286.beams then
            v1346 = u1286.beams.g or nil;
        else
            v1346 = nil;
        end;

        v1344.g = v1346;
        local v1347;

        if u1286.beams then
            v1347 = u1286.beams.m or nil;
        else
            v1347 = nil;
        end;

        v1344.m = v1347;
        local v1348;

        if u1286.trails then
            v1348 = u1286.trails.g or nil;
        else
            v1348 = nil;
        end;

        v1344.tg = v1348;
        apply(model, v1297, v1344);
    end;

    if u1286.lifeEndRel and u1286.fireLocal then
        if u1286.lifeTs and math.abs((p1288.speed or 1) * (p1288.freeze or 1) - u1286.fireSF) > 1e-6 then
            u1286.lifeEndRel = nil;
        elseif u1286.fireLocal + u1286.lifeEndRel * 1.02 + 0.25 < p1289 then
            return false;
        end;
    end;

    local v1349 = tonumber(block.fxFadeOut);
    local u1350 = (v1349 == nil or not v1349) and 0 or v1349;

    if u1350 > 0 and (u1286.dur < p1289 and not u1286.fadeStarted) then
        u1286.fadeStarted = true;
        local TweenService2 = game:GetService("TweenService");

        for _, descendant in ipairs(u1286.model:GetDescendants()) do
            if descendant:IsA("BasePart") then
                if descendant.Transparency < 1 and descendant:GetAttribute("VFXCoreMeshSpec") ~= true then
                    pcall(function() -- Line: 4072
                        -- upvalues: TweenService2 (copy), descendant (copy), u1350 (copy)
                        TweenService2:Create(descendant, TweenInfo.new(u1350, Enum.EasingStyle.Linear), {
                            Transparency = 1
                        }):Play();
                    end);
                end;
            elseif descendant:IsA("Trail") or descendant:IsA("Beam") then
                pcall(function() -- Line: 4075
                    -- upvalues: descendant (copy)
                    descendant.Enabled = false;
                end);
            end;
        end;
    end;

    local math_max_ret = math.max(u1286.partLife or 0, u1286.meshLife or 0, u1286.durTail or 0, u1350);

    if u1286.tsOn then
        local dur = u1286.dur;
        local fxTimeScaleTrack = block.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1351;

        if fxTimeScaleTrack then
            local v1352 = tonumber(u57.eval(fxTimeScaleTrack, dur)) or 1;
            v1351 = math.max(v1352, 0);
        else
            local v1353 = tonumber(block.fxTimeScale) or 1;
            v1351 = math.max(v1353, 0);
        end;

        math_max_ret = math_max_ret / math.max(v1351, 0.1);
    end;

    if u1286.dur + math_max_ret + 0.1 < p1289 and (not u1286.fxtEnd or v1297 > u1286.fxtEnd + 0.1) then
        return false;
    end;

    if release and u1286.relLocal then
        local math_max_ret2 = math.max(u1286.partLife or 0, u1286.meshLife or 0);

        if u1286.tsOn then
            local fxTimeScaleTrack = block.fxTimeScaleTrack;

            if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
                fxTimeScaleTrack = nil;
            end;

            local v1354;

            if fxTimeScaleTrack then
                local v1355 = tonumber(u57.eval(fxTimeScaleTrack, p1289)) or 1;
                v1354 = math.max(v1355, 0);
            else
                local v1356 = tonumber(block.fxTimeScale) or 1;
                v1354 = math.max(v1356, 0);
            end;

            math_max_ret2 = math_max_ret2 / math.max(v1354, 0.1);
        end;

        if p1289 - u1286.relLocal > math_max_ret2 + 0.1 and release.k <= 0 then
            return false;
        end;
    end;

    return true;
end;

function u907.persistOut(p1357, p1358) -- Line: 4096
    local attached = p1357.attached;

    if not attached or #attached == 0 then
        return;
    end;

    local v1359 = 0;

    for _, v in ipairs(attached) do
        local Descendants = v:GetDescendants();
        table.insert(Descendants, 1, v);

        for _, v2 in ipairs(Descendants) do
            if v2:IsA("ParticleEmitter") then
                local TimeScale = v2.TimeScale;

                if v2.Enabled or TimeScale <= 0.001 then
                    return;
                end;

                local v1360 = v2.Lifetime.Max / TimeScale;

                if v1359 < v1360 then
                    v1359 = v1360;
                end;
            end;
        end;
    end;

    local task_delay = task.delay;
    local v1361 = tonumber(p1358);
    task_delay(math.max(v1359 * 1.05 + 0.5, ((v1361 == nil or not v1361) and 0 or v1361) + 1.5), function() -- Line: 4112
        -- upvalues: attached (copy)
        for _, v in ipairs(attached) do
            pcall(function() -- Line: 4114
                -- upvalues: v (copy)
                v:Destroy();
            end);
        end;
    end);
end;

function u907.destroy(u1362) -- Line: 4119
    -- upvalues: RunService (copy), u459 (copy)
    if u1362.ghost then
        return;
    end;

    if u1362.scrBind then
        pcall(function() -- Line: 4122
            -- upvalues: RunService (ref), u1362 (copy)
            RunService:UnbindFromRenderStep(u1362.scrBind);
        end);
        u1362.scrBind = nil;
    end;

    u459.dropPool(u1362.meshRT);

    if u1362.attached then
        for _, v in ipairs(u1362.attached) do
            pcall(function() -- Line: 4128
                -- upvalues: v (copy)
                v:Destroy();
            end);
        end;
    end;

    pcall(function() -- Line: 4131
        -- upvalues: u1362 (copy)
        u1362.model:Destroy();
    end);
end;

local u1363 = {
    Spark = true,
    Ember = true,
    Shape = true,
    Bullet = true,
    Suction = true,
    Interval = true
};
local u1364 = {
    Spark = true,
    Bullet = true,
    Interval = true,
    Ember = true,
    Shape = true,
    Suction = true
};

local function mbBirths(p1365) -- Line: 4146
    -- upvalues: u57 (copy)
    if p1365.name == "Interval" then
        local v1366 = tonumber(p1365.ivLength);
        local math_max_ret = math.max((v1366 == nil or not v1366) and 100 or v1366, 0);
        local v1367 = tonumber(p1365.ivSpacing);
        local math_max_ret2 = math.max((v1367 == nil or not v1367) and 10 or v1367, 0.5);
        local v1368 = tonumber(p1365.ivSpeed);
        local math_max_ret3 = math.max((v1368 == nil or not v1368) and 0 or v1368, 0);
        local v1369 = math.floor(math_max_ret / math_max_ret2 + 1e-6) + 1;
        local v1370 = {};

        for i = 1, math.clamp(v1369, 1, 100) do
            v1370[i] = math_max_ret3 > 0 and ((i - 1) * math_max_ret2 / math_max_ret3 or 0) or 0;
            local _ = i;
        end;

        return v1370;
    end;

    if p1365.mbEmit ~= "Rate" then
        return nil;
    end;

    local v1371 = tonumber(p1365.duration);
    local math_max_ret = math.max((v1371 == nil or not v1371) and 1 or v1371, 0.05);
    local v1372 = {};
    local mbRateTrack = p1365.mbRateTrack;

    if mbRateTrack and mbRateTrack.animated then
        local v1373 = {};

        for i = 0, 24 do
            local v1374 = math_max_ret * i / 24;
            local mbRateTrack2 = p1365.mbRateTrack;
            local v1375;

            if mbRateTrack2 and mbRateTrack2.animated then
                v1375 = u57.eval(mbRateTrack2, v1374);

                if v1375 == nil then
                    v1375 = p1365.mbRate;
                end;
            else
                v1375 = p1365.mbRate;
            end;

            local v1376 = tonumber(v1375);
            v1373[i + 1] = math.clamp((v1376 == nil or not v1376) and 10 or v1376, 0, 60);
            local _ = i;
        end;

        local v1377 = math_max_ret / 240;
        local v1378 = 0;
        local v1379 = 0;

        while v1378 < math_max_ret and #v1372 < 60 do
            local v1380 = v1378 / math_max_ret * 24;
            local v1381 = math.floor(v1380) + 1;
            local math_clamp_ret = math.clamp(v1381, 1, 25);
            local math_min_ret = math.min(math_clamp_ret + 1, 25);
            v1379 = v1379 + (v1373[math_clamp_ret] + (v1373[math_min_ret] - v1373[math_clamp_ret]) * math.clamp(v1380 - (math_clamp_ret - 1), 0, 1)) * v1377;

            while v1379 >= 1 and #v1372 < 60 do
                v1372[#v1372 + 1] = v1378;
                v1379 = v1379 - 1;
            end;

            v1378 = v1378 + v1377;
        end;

        if #v1372 == 0 then
            v1372[1] = 0;

            return v1372;
        end;
    else
        local v1382 = tonumber(p1365.mbRate);
        local math_clamp_ret = math.clamp((v1382 == nil or not v1382) and 10 or v1382, 0.1, 60);
        local math_floor_ret = math.floor(math_max_ret * math_clamp_ret + 0.0001);

        for i = 1, math.clamp(math_floor_ret, 1, 60) do
            v1372[i] = (i - 1) / math_clamp_ret;
            local _ = i;
        end;
    end;

    return v1372;
end;

local function multiCount(p1383) -- Line: 4192
    -- upvalues: u1363 (copy), mbBirths (copy)
    if not u1363[p1383.name] then
        return nil, nil;
    end;

    local v1384 = mbBirths(p1383);

    if v1384 then
        return #v1384, v1384;
    end;

    if p1383.name == "Spark" then
        local v1385 = tonumber(p1383.mpCount);
        local math_floor_ret = math.floor((v1385 == nil or not v1385) and 5 or v1385);

        return math.clamp(math_floor_ret, 1, 20), nil;
    end;

    if p1383.name == "Bullet" then
        local v1386 = tonumber(p1383.buCount);
        local math_floor_ret = math.floor((v1386 == nil or not v1386) and 1 or v1386);

        return math.clamp(math_floor_ret, 1, 30), nil;
    end;

    if p1383.name == "Ember" then
        local v1387 = tonumber(p1383.emCount);
        local math_floor_ret = math.floor((v1387 == nil or not v1387) and 10 or v1387);

        return math.clamp(math_floor_ret, 1, 30), nil;
    end;

    if p1383.name == "Shape" then
        local v1388 = tonumber(p1383.shCount);
        local math_floor_ret = math.floor((v1388 == nil or not v1388) and 10 or v1388);

        return math.clamp(math_floor_ret, 1, 30), nil;
    end;

    if p1383.name ~= "Suction" then
        return nil, nil;
    end;

    local v1389 = tonumber(p1383.suCount);
    local math_floor_ret = math.floor((v1389 == nil or not v1389) and 12 or v1389);

    return math.clamp(math_floor_ret, 1, 30), nil;
end;

local function spiralBake(p1390, p1391) -- Line: 4216
    -- upvalues: u57 (copy)
    p1391.anchorCache = p1391.anchorCache or {};
    local v1392 = p1391.anchorCache[p1390];

    if v1392 then
        return v1392;
    end;

    local v1393 = tonumber(p1390.duration);
    local math_max_ret = math.max((v1393 == nil or not v1393) and 1 or v1393, 0.001);
    local v1394 = tonumber(p1390.moRevolutions);
    local v1395 = (v1394 == nil or not v1394) and 2 or v1394;
    local v1396 = p1390.moClockwise == false and 1 or -1;
    local v1397;

    if (p1390.moMode or "speed") == "revolutions" then
        v1397 = {
            mode = "revolutions",
            revs = v1395,
            dur = math_max_ret,
            sign = v1396
        };
    else
        local math_ceil_ret = math.ceil(math_max_ret * 60);
        local math_max_ret2 = math.max(math_ceil_ret, 1);
        local v1398 = math_max_ret / math_max_ret2;
        local v1399 = 0;
        local v1400 = { 0 };

        for i = 1, math_max_ret2 do
            local v1401 = (i - 0.5) * v1398;
            local moSpeedTrack = p1390.moSpeedTrack;
            local v1402;

            if moSpeedTrack and moSpeedTrack.animated then
                v1402 = u57.eval(moSpeedTrack, v1401);

                if v1402 == nil then
                    v1402 = p1390.moSpeed;
                end;
            else
                v1402 = p1390.moSpeed;
            end;

            local v1403 = tonumber(v1402);
            local moRadiusTrack = p1390.moRadiusTrack;
            local v1404;

            if moRadiusTrack and moRadiusTrack.animated then
                v1404 = u57.eval(moRadiusTrack, v1401);

                if v1404 == nil then
                    v1404 = p1390.moRadius;
                end;
            else
                v1404 = p1390.moRadius;
            end;

            local v1405 = tonumber(p1390.moRadiusStart);
            local v1406 = (v1405 == nil or not v1405) and 4 or v1405;
            local v1407 = tonumber(v1404);

            if v1407 == nil or not v1407 then
                v1407 = v1406;
            end;

            v1399 = v1399 + ((v1403 == nil or not v1403) and 10 or v1403) / math.max(v1407, 0.05) * v1398;
            v1400[i] = v1399;
            local _ = i;
        end;

        v1397 = {
            mode = "speed",
            angles = v1400,
            steps = math_max_ret2,
            h = v1398,
            dur = math_max_ret,
            sign = v1396
        };
    end;

    p1391.anchorCache[p1390] = v1397;

    return v1397;
end;

local function spiralAngleAt(p1408, p1409) -- Line: 4245
    if p1408.mode == "revolutions" then
        return p1409 * p1408.revs * 3.141592653589793 * 2 * p1408.sign;
    end;

    local v1410 = math.clamp(p1409, 0, 1) * p1408.dur / p1408.h;
    local math_floor_ret = math.floor(v1410);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, p1408.steps);
    local math_clamp_ret2 = math.clamp(math_clamp_ret + 1, 0, p1408.steps);

    return ((p1408.angles[math_clamp_ret] or 0) + ((p1408.angles[math_clamp_ret2] or (p1408.angles[math_clamp_ret] or 0)) - (p1408.angles[math_clamp_ret] or 0)) * (v1410 - math_clamp_ret)) * p1408.sign;
end;

u158 = function(u1411, p1412, u1413, p1414, p1415) -- Line: 4260
    -- upvalues: blockWorldCF (copy), u1364 (copy), u159 (ref), spiralBake (copy), u57 (copy), spiralAngleAt (copy)
    local v1416 = tonumber(u1411.duration);
    local math_max_ret = math.max((v1416 == nil or not v1416) and 1 or v1416, 0.001);
    local v1417 = p1414 - (u1411.time or 0);
    local u1418 = blockWorldCF(u1411, p1412, u1413, (math.clamp(v1417, 0, math_max_ret)));
    local math_clamp_ret = math.clamp(v1417 / math_max_ret, 0, 1);

    if u1364[u1411.name] then
        local v1419 = u159 and u159(u1411, p1412, u1413);

        if v1419 then
            v1419 = v1419.paths;
        end;

        if v1419 and #v1419 > 0 then
            local v1420 = tonumber(p1415);
            local math_floor_ret = math.floor((v1420 == nil or not v1420) and 1 or v1420);
            local v1421 = v1419[(math.max(math_floor_ret, 1) - 1) % #v1419 + 1];

            if v1421 and v1421.live then
                return v1421.liveCF or v1421.pv;
            end;

            local v1422;

            if v1421 then
                v1422 = v1421.snaps;
            else
                v1422 = v1421;
            end;

            if v1422 and #v1422 > 0 then
                local v1423 = v1421.birth or 0;

                if v1421.relPv and (not v1421.birthFix and v1423 - 0.001 <= v1417) then
                    local math_clamp_ret2 = math.clamp(v1423, 0, math_max_ret);
                    local success, result = pcall(blockWorldCF, u1411, p1412, u1413, math_clamp_ret2);

                    if success and typeof(result) == "CFrame" then
                        v1421.birthFix = result * v1421.pv:Inverse();
                    end;
                end;

                local v1424 = math.clamp(v1417 - v1423, 0, (#v1422 - 1) / 60) * 60 + 1;
                local math_floor_ret2 = math.floor(v1424);
                local math_clamp_ret2 = math.clamp(math_floor_ret2, 1, #v1422);
                local math_min_ret = math.min(math_clamp_ret2 + 1, #v1422);
                local v1425 = v1422[math_clamp_ret2]:Lerp(v1422[math_min_ret], (math.clamp(v1424 - math_clamp_ret2, 0, 1)));

                if v1421.birthFix then
                    return v1421.birthFix * v1425;
                end;

                if v1421.relPv then
                    return u1418 * v1421.pv:Inverse() * v1425;
                end;

                return v1425;
            end;
        end;

        return u1418;
    end;

    if u1411.name ~= "Spiral" then
        return u1418;
    end;

    local u1426 = spiralBake(u1411, u1413);
    local v1427 = tonumber(u1411.moHeightGain);
    local u1428 = (v1427 == nil or not v1427) and 0 or v1427;

    local function posAt(p1429) -- Line: 4300
        -- upvalues: u1411 (copy), math_max_ret (copy), u57 (ref), u1413 (copy), u1428 (copy), spiralAngleAt (ref), u1426 (copy), u1418 (copy)
        local v1430 = u1411;
        local v1431 = p1429 * math_max_ret;
        local moRadiusTrack = v1430.moRadiusTrack;
        local v1432;

        if moRadiusTrack and moRadiusTrack.animated then
            v1432 = u57.eval(moRadiusTrack, v1431);

            if v1432 == nil then
                v1432 = v1430.moRadius;
            end;
        else
            v1432 = v1430.moRadius;
        end;

        local v1433 = tonumber(u1411.moRadiusStart);
        local v1434 = (v1433 == nil or not v1433) and 4 or v1433;
        local v1435 = tonumber(v1432);

        if v1435 == nil or not v1435 then
            v1435 = v1434;
        end;

        local v1436 = v1435 * (u1413.scale or 1);
        local v1437 = u1411;
        local v1438 = p1429 * math_max_ret;
        local moHeightGainTrack = v1437.moHeightGainTrack;
        local v1439;

        if moHeightGainTrack and moHeightGainTrack.animated then
            v1439 = u57.eval(moHeightGainTrack, v1438);

            if v1439 == nil then
                v1439 = v1437.moHeightGain;
            end;
        else
            v1439 = v1437.moHeightGain;
        end;

        local v1440 = u1428;
        local v1441 = tonumber(v1439);

        if v1441 ~= nil and v1441 then
            v1440 = v1441;
        end;

        local v1442 = v1440 * (u1413.scale or 1);
        local v1443 = spiralAngleAt(u1426, p1429);

        return (u1418 * CFrame.new(math.cos(v1443) * v1436, v1442 * p1429, math.sin(v1443) * v1436)).Position;
    end;

    local math_min_ret = math.min(math_clamp_ret + 0.01, 1);
    local v1444 = posAt(math_clamp_ret);
    local v1445 = posAt(math_min_ret) - v1444;

    if v1445.Magnitude > 0.001 then
        return CFrame.lookAt(v1444, v1444 + v1445.Unit);
    end;

    return CFrame.new(v1444) * (u1418 - u1418.Position);
end;

local function srMuted(p1446, p1447) -- Line: 4325
    local v1448;

    if type(p1446) == "table" then
        v1448 = p1446.hiddenSubRows;
    else
        v1448 = false;
    end;

    if type(v1448) ~= "table" then
        return false;
    end;

    local v1449 = tonumber(p1447.subRow) or 0;

    return v1448[v1449] == true and true or v1448[tostring(v1449)] == true;
end;

local function expandEvents(p1450, u1451, u1452) -- Line: 4332
    -- upvalues: u1363 (copy), u1364 (copy), warnOnce (copy), multiCount (copy), deepCopy (copy)
    local u1453 = nil;

    local function u1459(p1454, p1455) -- Line: 4334
        -- upvalues: u1363 (ref), u1364 (ref), warnOnce (ref), u1451 (copy), multiCount (ref), u1453 (ref)
        if p1455 > 3 then
            return;
        end;

        if type(p1454.events) ~= "table" then
            return;
        end;

        if p1454.name == "FlyingRocks" or p1454.name == "RockTrail" then
            return;
        end;

        if not u1363[p1454.name] then
            u1453(p1454, p1455, nil, nil, nil);

            return;
        end;

        if not u1364[p1454.name] then
            warnOnce(u1451, "multi:" .. tostring(p1454.name), ("\'%s\' multi-anchor motion events not supported yet - skipped"):format((tostring(p1454.name))));

            return;
        end;

        local v1456, v1457 = multiCount(p1454);
        local v1458 = tonumber(v1456);
        local math_floor_ret = math.floor((v1458 == nil or not v1458) and 1 or v1458);
        local math_max_ret = math.max(math_floor_ret, 1);

        for i = 1, math_max_ret do
            u1453(p1454, p1455, i, v1457, math_max_ret);
            local _ = i;
        end;
    end;

    u1453 = function(p1460, p1461, p1462, p1463, p1464) -- Line: 4356
        -- upvalues: u1451 (copy), deepCopy (ref), u1452 (copy), u1459 (ref)
        local v1465 = p1460.category == "Motion";
        local v1466 = p1460.name == "Random";
        local v1467 = p1462 and ("~" .. tostring(p1462) or "") or "";
        local v1468 = p1463 and (p1463[p1462] or 0) or 0;
        local v1469 = (p1460.mbPre or "Hidden") == "Hidden";

        for i, v in pairs(p1460.events) do
            if type(v) == "table" and (type(v.layers) == "table" and (i ~= "contact" or p1462 ~= nil and p1460.mbDetect == true)) then
                local v1470 = (p1460.time or 0) + ((v1469 or i == "contact") and v1468 and v1468 or 0);
                local v1471 = (p1460.time or 0) + (p1460.duration or 0);
                local v1472 = i == "end" and v1471 and v1471 or v1470;
                local layers = v.layers;
                local v1473;

                if v1466 or v.randomMode == true then
                    v1473 = i;
                    local v1474 = v;
                    local u1475 = {};

                    for _, v2 in ipairs(v.layers) do
                        if v2.visible ~= false and (#(v2.blocks or {}) > 0 or v1474.randomMode == true) then
                            u1475[#u1475 + 1] = v2;
                        end;
                    end;

                    local v1476 = tonumber(v1466 and p1460.rnCount or v1474.rnCount);
                    local math_floor_ret = math.floor((v1476 == nil or not v1476) and 1 or v1476);
                    local math_max_ret = math.max(#u1475, 1);
                    local math_clamp_ret = math.clamp(math_floor_ret, 1, math_max_ret);
                    layers = (function() -- Line: 4383
                        -- upvalues: u1475 (copy), math_clamp_ret (copy), u1451 (ref)
                        local v1477 = {};

                        if #u1475 == 0 then
                            return v1477;
                        end;

                        local v1478 = {};

                        for _, v2 in ipairs(u1475) do
                            v1478[#v1478 + 1] = v2;
                        end;

                        for i2 = 1, math.min(math_clamp_ret, #v1478) do
                            local _ = i2;
                            local v1479 = 0;

                            for _, v2 in ipairs(v1478) do
                                local v1480 = tonumber(v2.weight);
                                v1479 = v1479 + math.max((v1480 == nil or not v1480) and 1 or v1480, 0);
                            end;

                            local v1481;

                            if v1479 <= 0 then
                                v1481 = u1451.rng:NextInteger(1, #v1478);
                            else
                                local v1482 = u1451.rng:NextNumber() * v1479;
                                v1481 = #v1478;
                                local v1483 = 0;

                                for i3 = 1, #v1478 do
                                    local v1484 = tonumber(v1478[i3].weight);
                                    v1483 = v1483 + math.max((v1484 == nil or not v1484) and 1 or v1484, 0);

                                    if v1482 <= v1483 then
                                        v1481 = i3;
                                        break;
                                    end;

                                    local _ = i3;
                                end;
                            end;

                            v1477[#v1477 + 1] = v1478[v1481];
                            table.remove(v1478, v1481);
                        end;

                        return v1477;
                    end)();
                else
                    v1473 = i;
                end;

                if p1462 and (p1463 and p1460.mbPersist ~= false) then
                    local v1485 = p1460.time or 0;
                    local v1486 = tonumber(p1460.duration);
                    v1471 = v1485 + math.max((v1486 == nil or not v1486) and 1 or v1486, 0.05) + 30;
                end;

                local v1487;

                if p1462 then
                    local v1488 = 600 / math.max(p1464 or 1, 1);
                    local math_floor_ret = math.floor(v1488);
                    local math_max_ret = math.max(1, math_floor_ret);
                    v1487 = math.min(100, math_max_ret) or 100;
                else
                    v1487 = 100;
                end;

                local v1489 = 0;
                local v1490 = 1;

                if v1473 == "active" then
                    for _, v2 in ipairs(layers) do
                        if v2.visible ~= false then
                            for _, v3 in ipairs(v2.blocks or {}) do
                                local v1491 = (v3.time or 0) + (v3.duration or 0);

                                if v1489 < v1491 then
                                    v1489 = v1491;
                                end;
                            end;
                        end;
                    end;

                    if v1489 > 0.016 then
                        local math_ceil_ret = math.ceil((v1471 - v1470) / v1489);
                        v1490 = math.clamp(math_ceil_ret, 1, v1487);
                    end;
                end;

                for i2 = 0, v1490 - 1 do
                    local v1492 = i2;

                    for _, v2 in ipairs(layers) do
                        if v2.visible ~= false then
                            for _, v3 in ipairs(v2.blocks or {}) do
                                if not (v3.name == "Wait" or v3.category == "Sound" and v1492 > 0 or v3.category == "Sound" and (p1462 and p1462 > 1)) then
                                    local v1493 = v1472 + v1492 * v1489 + (v3.time or 0);
                                    local v1494;

                                    if v1473 == "active" and (v3.time or 0) <= 0.001 then
                                        v1494 = (v3.time or 0) + (v3.duration or 0) >= v1489 - 0.001;
                                    else
                                        v1494 = false;
                                    end;

                                    local v1495;

                                    if v1494 then
                                        v1495 = v1492 == 0;
                                    elseif v1473 == "active" then
                                        v1495 = v1493 < v1471;
                                    else
                                        v1495 = v1492 == 0;
                                    end;

                                    if v1495 then
                                        local v1496 = deepCopy(v3);
                                        v1496.time = v1493;

                                        if v1473 == "active" then
                                            local v1497 = v1471 - v1493;

                                            if v1494 then
                                                v1496.duration = math.max(v1497, 0.01);
                                            elseif v1497 < (v1496.duration or 0) then
                                                v1496.duration = v1497;
                                            end;
                                        end;

                                        if v1492 > 0 then
                                            v1496.id = tostring(v3.id) .. "#" .. v1492;
                                        end;

                                        v1496.id = tostring(v1496.id) .. "&" .. tostring(p1460.id) .. v1467;

                                        if v1465 then
                                            v1496.__evOwner = p1460;
                                            v1496.__evAnchorIndex = p1462;
                                        else
                                            if type(v1496.referenceTarget) == "table" and v1496.referenceTarget.path == "__anchor__" then
                                                local v1498;

                                                if p1460.referenceTarget then
                                                    v1498 = deepCopy(p1460.referenceTarget) or nil;
                                                else
                                                    v1498 = nil;
                                                end;

                                                v1496.referenceTarget = v1498;
                                            end;

                                            v1496.__evOwner = p1460.__evOwner;
                                            v1496.__evAnchorIndex = p1460.__evAnchorIndex;
                                        end;

                                        v1496.__evSlot = v1473;
                                        u1452(v1496);
                                        u1451.evKids = u1451.evKids or {};
                                        local v1499 = u1451.evKids[p1460];

                                        if not v1499 then
                                            v1499 = {};
                                            u1451.evKids[p1460] = v1499;
                                        end;

                                        v1499[#v1499 + 1] = v1496;

                                        if p1462 then
                                            u1451.retime = u1451.retime or {};
                                            local v1500 = u1451.retime[p1460];

                                            if not v1500 then
                                                v1500 = {};
                                                u1451.retime[p1460] = v1500;
                                            end;

                                            v1500[#v1500 + 1] = {
                                                block = v1496,
                                                slot = v1473,
                                                inst = p1462,
                                                off = v1493 - v1472,
                                                fullSpan = v1494,
                                                sound = v3.category == "Sound"
                                            };
                                        end;

                                        if type(v1496.events) == "table" then
                                            u1459(v1496, p1461 + 1);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    for _, v in ipairs(p1450) do
        if v.visible ~= false then
            local v1501 = v;

            for _, v2 in ipairs(v.blocks or {}) do
                local v1502;

                if type(v1501) == "table" then
                    v1502 = v1501.hiddenSubRows;
                else
                    v1502 = false;
                end;

                local v1503;

                if type(v1502) == "table" then
                    local v1504 = tonumber(v2.subRow) or 0;
                    v1503 = v1502[v1504] == true and true or v1502[tostring(v1504)] == true;
                else
                    v1503 = false;
                end;

                if not v1503 then
                    u1459(v2, 0);
                end;
            end;
        end;
    end;
end;

local u1505 = {};

local function bcNum(p1506, p1507, p1508, p1509) -- Line: 4522
    -- upvalues: u57 (copy)
    local v1510 = p1506[p1507 .. "Track"];
    local v1511;

    if v1510 and v1510.animated then
        v1511 = u57.eval(v1510, p1508);

        if v1511 == nil then
            v1511 = p1506[p1507];
        end;
    else
        v1511 = p1506[p1507];
    end;

    local v1512 = tonumber(v1511);

    if v1512 ~= nil and v1512 then
        p1509 = v1512;
    end;

    return p1509;
end;

local function bcLineAtts(u1513, p1514, p1515, p1516, p1517, p1518, p1519, u1520) -- Line: 4526
    local v1521 = tonumber(p1514) or 10;
    local math_max_ret = math.max(0, v1521);
    local v1522 = tonumber(p1515) or 0;
    local LookVector = CFrame.Angles(0, -p1517, 0).LookVector;
    local u1523 = LookVector:Cross(Vector3.new(0, 1, 0));
    local v1524 = p1516 == "Center" and (LookVector * (-math_max_ret / 2) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local v1525 = LookVector * (math_max_ret / 3) + Vector3.new(0, 1, 0) * (4 * v1522 / 3);
    local v1526 = LookVector * (math_max_ret / 3) - Vector3.new(0, 1, 0) * (4 * v1522 / 3);

    local function put(p1527, p1528, p1529, p1530) -- Line: 4535
        -- upvalues: LookVector (copy), u1523 (copy), u1513 (copy), u1520 (copy)
        local v1531 = p1529.Magnitude > 1e-6 and p1529.Unit or LookVector;
        local v1532 = u1523:Cross(v1531);
        u1513[p1527].CFrame = CFrame.fromMatrix(p1528 + (u1520 and Vector3.new(0, 1, 0) * p1530 or Vector3.new(0, 0, 0)), v1531, v1532, u1523);
    end;

    local v1533;

    if v1525.Magnitude > 1e-6 then
        v1533 = v1525.Unit or LookVector;
    else
        v1533 = LookVector;
    end;

    local v1534 = u1523:Cross(v1533);
    u1513[1].CFrame = CFrame.fromMatrix(v1524 + (u1520 and Vector3.new(0, 1, 0) * (p1518 / 2) or Vector3.new(0, 0, 0)), v1533, v1534, u1523);
    local v1535 = v1524 + LookVector * math_max_ret;

    if v1526.Magnitude > 1e-6 then
        LookVector = v1526.Unit or LookVector;
    end;

    local v1536 = u1523:Cross(LookVector);
    u1513[2].CFrame = CFrame.fromMatrix(v1535 + (u1520 and Vector3.new(0, 1, 0) * (p1519 / 2) or Vector3.new(0, 0, 0)), LookVector, v1536, u1523);

    return v1525.Magnitude, math_max_ret > 0.01;
end;

local function bcMakeRing(p1537, p1538) -- Line: 4545
    local Part = Instance.new("Part");
    Part.Name = "VFXCoreBeamCircle";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 1);
    local v1539 = p1537.name == "Beam Line" and 2 or 3;
    local v1540 = {};

    for i = 1, v1539 do
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "BC" .. i;
        Attachment.Parent = Part;
        v1540[i] = Attachment;
        local _ = i;
    end;

    local v1541 = {};

    for i = 1, v1539 - 1 do
        local Beam = Instance.new("Beam");
        Beam.Name = "BCBeam" .. i;
        Beam.Attachment0 = v1540[i];
        Beam.Attachment1 = v1540[i + 1];
        local v1542 = tonumber(p1537.bcSegments);
        local math_floor_ret = math.floor((v1542 == nil or not v1542) and 20 or v1542);
        Beam.Segments = math.clamp(math_floor_ret, 2, 60);
        Beam.FaceCamera = p1537.bcFaceCamera == true;
        Beam.Parent = Part;
        v1541[i] = Beam;
        local _ = i;
    end;

    Part.Parent = p1538;

    return {
        part = Part,
        atts = v1540,
        beams = v1541
    };
end;

local function bcApplyRing(p1543, p1544, p1545, u1546, p1547, p1548) -- Line: 4578
    -- upvalues: u57 (copy), blockWorldCF (copy), bcLineAtts (copy)
    local bcArcTrack = p1543.bcArcTrack;
    local v1549;

    if bcArcTrack and bcArcTrack.animated then
        v1549 = u57.eval(bcArcTrack, p1547);

        if v1549 == nil then
            v1549 = p1543.bcArc;
        end;
    else
        v1549 = p1543.bcArc;
    end;

    local v1550 = tonumber(v1549);
    local math_clamp_ret = math.clamp((v1550 == nil or not v1550) and 360 or v1550, 0, 360);
    local v1551 = p1545.scale or 1;
    local bcRadiusTrack = p1543.bcRadiusTrack;
    local v1552;

    if bcRadiusTrack and bcRadiusTrack.animated then
        v1552 = u57.eval(bcRadiusTrack, p1547);

        if v1552 == nil then
            v1552 = p1543.bcRadius;
        end;
    else
        v1552 = p1543.bcRadius;
    end;

    local v1553 = tonumber(v1552);
    local u1554 = math.max(0.05, (v1553 == nil or not v1553) and 10 or v1553) * v1551;
    local v1555 = tonumber(p1543.bcWidth);
    local v1556 = (v1555 == nil or not v1555) and 3 or v1555;
    local bcWidth0Track = p1543.bcWidth0Track;
    local v1557;

    if bcWidth0Track and bcWidth0Track.animated then
        v1557 = u57.eval(bcWidth0Track, p1547);

        if v1557 == nil then
            v1557 = p1543.bcWidth0;
        end;
    else
        v1557 = p1543.bcWidth0;
    end;

    local v1558 = tonumber(v1557);
    local v1559;

    if v1558 == nil then
        v1559 = v1556;
    else
        v1559 = v1558 or v1556;
    end;

    local v1560 = math.max(0.01, v1559) * v1551;
    local bcWidth1Track = p1543.bcWidth1Track;
    local v1561;

    if bcWidth1Track and bcWidth1Track.animated then
        v1561 = u57.eval(bcWidth1Track, p1547);

        if v1561 == nil then
            v1561 = p1543.bcWidth1;
        end;
    else
        v1561 = p1543.bcWidth1;
    end;

    local v1562 = tonumber(v1561);

    if v1562 ~= nil then
        v1556 = v1562 or v1556;
    end;

    local v1563 = math.max(0.01, v1556) * v1551;
    local v1564 = blockWorldCF(p1543, p1544, p1545, p1547);

    if p1543.positionType == "Ground" then
        v1564 = v1564 * CFrame.new(0, 0.05, 0);
    end;

    u1546.part.CFrame = v1564;
    local bcRotSpeedTrack = p1543.bcRotSpeedTrack;
    local v1565;

    if bcRotSpeedTrack and bcRotSpeedTrack.animated then
        v1565 = u57.eval(bcRotSpeedTrack, p1547);

        if v1565 == nil then
            v1565 = p1543.bcRotSpeed;
        end;
    else
        v1565 = p1543.bcRotSpeed;
    end;

    local v1566 = tonumber(v1565);
    local v1567 = math.rad((v1566 == nil and 0 or (v1566 or 0)) * p1547) + p1548;
    local v1568 = math.rad(math_clamp_ret) / 2;
    local v1569 = math.tan(v1568 / 4) * 1.3333333333333333 * u1554;
    local v1570 = math_clamp_ret > 0.5;
    local u1571 = p1543.positionType == "Ground";

    if p1543.name == "Beam Line" then
        local atts = u1546.atts;
        local blLengthTrack = p1543.blLengthTrack;
        local v1572;

        if blLengthTrack and blLengthTrack.animated then
            v1572 = u57.eval(blLengthTrack, p1547);

            if v1572 == nil then
                v1572 = p1543.blLength;
            end;
        else
            v1572 = p1543.blLength;
        end;

        local v1573 = tonumber(v1572);
        local blBendTrack = p1543.blBendTrack;
        local v1574;

        if blBendTrack and blBendTrack.animated then
            v1574 = u57.eval(blBendTrack, p1547);

            if v1574 == nil then
                v1574 = p1543.blBend;
            end;
        else
            v1574 = p1543.blBend;
        end;

        local v1575 = tonumber(v1574);
        v1569, v1570 = bcLineAtts(atts, ((v1573 == nil or not v1573) and 10 or v1573) * v1551, (v1575 == nil and 0 or (v1575 or 0)) * v1551, p1543.blGrow, v1567, v1560, v1563, u1571);
    else
        local u1576 = (not u1571 or v1569 <= 0.0001) and 0 or (v1563 - v1560) / (12 * v1569);

        local function att(p1577, p1578, p1579) -- Line: 4603
            -- upvalues: u1571 (copy), u1554 (copy), u1576 (ref), u1546 (copy)
            local v1580 = math.cos(p1578) * u1554;
            local v1581 = math.sin(p1578) * u1554;
            local Vector3_new_ret = Vector3.new(v1580, u1571 and p1579 and p1579 or 0, v1581);
            local v1582 = -math.sin(p1578);
            local math_cos_ret = math.cos(p1578);
            local Unit = Vector3.new(v1582, u1576, math_cos_ret).Unit;
            local v1583 = Unit:Cross(Vector3.new(0, 1, 0));
            local Unit2 = (v1583.Magnitude < 0.0001 and Vector3.new(1, 0, 0) or v1583).Unit;
            local v1584 = Unit2:Cross(Unit);
            u1546.atts[p1577].CFrame = CFrame.fromMatrix(Vector3_new_ret, Unit, v1584, Unit2);
        end;

        att(1, v1567, v1560 / 2);
        att(2, v1567 + v1568, (v1560 + v1563) / 4);
        att(3, v1567 + v1568 * 2, v1563 / 2);
    end;

    local v1585 = p1543.name == "Beam Line" and p1543.bcFaceCamera ~= false and true or p1543.bcFaceCamera == true;
    local bcColorTrack = p1543.bcColorTrack;
    local v1586;

    if bcColorTrack and bcColorTrack.animated then
        v1586 = u57.eval(bcColorTrack, p1547);

        if v1586 == nil then
            v1586 = p1543.bcColor;
        end;
    else
        v1586 = p1543.bcColor;
    end;

    local v1587 = type(v1586) == "table" and (v1586 or {}) or {};
    local Color3_new = Color3.new;
    local v1588 = tonumber(v1587.x);
    local math_max_ret = math.max(0, (v1588 == nil and 255 or (v1588 or 255)) / 255);
    local v1589 = tonumber(v1587.y);
    local math_max_ret2 = math.max(0, (v1589 == nil and 255 or (v1589 or 255)) / 255);
    local v1590 = tonumber(v1587.z);
    local v1591 = Color3_new(math_max_ret, math_max_ret2, (math.max(0, (v1590 == nil and 255 or (v1590 or 255)) / 255)));
    local bcTransparencyTrack = p1543.bcTransparencyTrack;
    local v1592;

    if bcTransparencyTrack and bcTransparencyTrack.animated then
        v1592 = u57.eval(bcTransparencyTrack, p1547);

        if v1592 == nil then
            v1592 = p1543.bcTransparency;
        end;
    else
        v1592 = p1543.bcTransparency;
    end;

    local v1593 = tonumber(v1592);
    local math_clamp_ret2 = math.clamp((v1593 == nil or not v1593) and 0 or v1593, 0, 1);

    if u1546.relK then
        math_clamp_ret2 = 1 - (1 - math_clamp_ret2) * u1546.relK;
    end;

    local v1594, v1595;

    if u1546.seqTr == math_clamp_ret2 and u1546.seqN == #u1546.beams then
        v1594 = u1546.seq1;
        v1595 = u1546.seq2;
    elseif type(p1543.bcTranspSeq) == "table" and #p1543.bcTranspSeq >= 2 then
        local u1596 = {};

        for _, v in ipairs(p1543.bcTranspSeq) do
            local v1597 = {};
            local v1598 = tonumber(v.t);
            v1597.t = math.clamp((v1598 == nil or not v1598) and 0 or v1598, 0, 1);
            local v1599 = tonumber(v.v);
            v1597.v = math.clamp((v1599 == nil or not v1599) and 0 or v1599, 0, 1);
            u1596[#u1596 + 1] = v1597;
        end;

        table.sort(u1596, function(p1600, p1601) -- Line: 4639
            return p1600.t < p1601.t;
        end);

        local function sampleAt(p1602) -- Line: 4640
            -- upvalues: u1596 (copy)
            if p1602 <= u1596[1].t then
                return u1596[1].v;
            end;

            for i = 1, #u1596 - 1 do
                local v1603 = u1596[i];
                local v1604 = u1596[i + 1];

                if p1602 <= v1604.t then
                    local v1605 = v1604.t - v1603.t;

                    return v1603.v + (v1604.v - v1603.v) * (v1605 > 1e-6 and ((p1602 - v1603.t) / v1605 or 0) or 0);
                end;

                local _ = i;
            end;

            return u1596[#u1596].v;
        end;

        local function half(p1606, p1607) -- Line: 4652
            -- upvalues: sampleAt (copy), u1596 (copy), math_clamp_ret2 (ref)
            local v1608 = {
                {
                    t = 0,
                    v = sampleAt(p1606)
                }
            };

            for _, v in ipairs(u1596) do
                if v.t > p1606 + 0.002 and v.t < p1607 - 0.002 then
                    v1608[#v1608 + 1] = {
                        t = (v.t - p1606) / (p1607 - p1606),
                        v = v.v
                    };
                end;
            end;

            v1608[#v1608 + 1] = {
                t = 1,
                v = sampleAt(p1607)
            };
            local v1609 = {};
            local v1610 = -1;

            for _, v in ipairs(v1608) do
                if #v1609 == 0 or v.t > v1610 + 0.001 then
                    v1609[#v1609 + 1] = NumberSequenceKeypoint.new(v.t, math.clamp(v.v + (1 - v.v) * math_clamp_ret2, 0, 1), 0);
                    v1610 = v.t;
                end;
            end;

            return NumberSequence.new(v1609);
        end;

        if #u1546.beams == 1 then
            v1595 = half(0, 1);
            v1594 = v1595;
        else
            v1594 = half(0, 0.5);
            v1595 = half(0.5, 1);
        end;
    else
        v1595 = NumberSequence.new(math_clamp_ret2);
        v1594 = v1595;
    end;

    local v1611 = #u1546.beams;
    u1546.seqTr = math_clamp_ret2;
    u1546.seqN = v1611;
    u1546.seq1 = v1594;
    u1546.seq2 = v1595;
    local v1612 = tostring(p1543.bcTexture or "14277090047"):match("(%d+)");
    local v1613 = v1612 and "rbxassetid://" .. v1612 or "";
    local v1614 = (v1560 + v1563) / 2;
    local u1615 = nil;

    if p1543.bcGroundOn == true then
        local u1616 = nil;
        pcall(function() -- Line: 4690
            -- upvalues: u1616 (ref), u1546 (copy)
            u1616 = u1546.beams[1].Attachment0.WorldPosition;
        end);

        if u1616 then
            local rp = u1546.rp;

            if not (rp and (u1546.rpC == p1545.container and u1546.rpCh == p1544.character)) then
                rp = RaycastParams.new();
                rp.FilterType = Enum.RaycastFilterType.Exclude;
                local v1617 = { p1545.container };

                if p1544.character then
                    v1617[#v1617 + 1] = p1544.character;
                end;

                rp.FilterDescendantsInstances = v1617;
                local container = p1545.container;
                local character = p1544.character;
                u1546.rp = rp;
                u1546.rpC = container;
                u1546.rpCh = character;
            end;

            local l_workspace = workspace;
            local v1618 = math.max(v1551, 1) * -60;
            local u1619 = l_workspace:Raycast(u1616 + Vector3.new(0, 2, 0), Vector3.new(0, v1618, 0), rp);

            if u1619 then
                if u1619.Instance == workspace.Terrain then
                    pcall(function() -- Line: 4704
                        -- upvalues: u1615 (ref), u1619 (copy)
                        u1615 = workspace.Terrain:GetMaterialColor(u1619.Material);
                    end);
                else
                    u1615 = u1619.Instance.Color;
                end;
            end;
        end;
    end;

    local v1620 = tonumber(p1543.bcGroundPct);
    local math_clamp_ret3 = math.clamp(((v1620 == nil or not v1620) and 50 or v1620) / 100, 0, 1);

    if u1615 and math_clamp_ret3 > 0.001 then
        v1591 = v1591:Lerp(u1615, math_clamp_ret3);
    end;

    local colSeq = u1546.colSeq;

    if u1546.colC3 ~= v1591 or not colSeq then
        colSeq = ColorSequence.new(v1591);
        u1546.colC3 = v1591;
        u1546.colSeq = colSeq;
    end;

    local bcTexSpeedTrack = p1543.bcTexSpeedTrack;
    local v1621;

    if bcTexSpeedTrack and bcTexSpeedTrack.animated then
        v1621 = u57.eval(bcTexSpeedTrack, p1547);

        if v1621 == nil then
            v1621 = p1543.bcTexSpeed;
        end;
    else
        v1621 = p1543.bcTexSpeed;
    end;

    local v1622 = tonumber(v1621);
    local v1623 = ((v1622 == nil or not v1622) and 1 or v1622) * (p1545.paused and 0 or p1545.speed * (p1545.freeze or 1));
    local bcTexLengthTrack = p1543.bcTexLengthTrack;
    local v1624;

    if bcTexLengthTrack and bcTexLengthTrack.animated then
        v1624 = u57.eval(bcTexLengthTrack, p1547);

        if v1624 == nil then
            v1624 = p1543.bcTexLength;
        end;
    else
        v1624 = p1543.bcTexLength;
    end;

    local v1625 = tonumber(v1624);
    local math_max_ret3 = math.max(0.01, (v1625 == nil or not v1625) and 1 or v1625);
    u1546.bw = u1546.bw or {};

    for i, v in ipairs(u1546.beams) do
        local v1626 = u1546.bw[i];

        if not v1626 then
            v1626 = {};
            u1546.bw[i] = v1626;
        end;

        if v1626.en ~= v1570 then
            v1626.en = v1570;
            v.Enabled = v1570;
        end;

        if v.FaceCamera ~= v1585 then
            v.FaceCamera = v1585;
        end;

        if v1626.k ~= v1569 then
            v1626.k = v1569;
            v.CurveSize0 = v1569;
            v.CurveSize1 = v1569;
        end;

        local v1627 = i == 1 and v1560 and v1560 or v1614;

        if v1626.w0 ~= v1627 then
            v1626.w0 = v1627;
            v.Width0 = v1627;
        end;

        local v1628;

        if i == 1 and (#u1546.beams > 1 and v1614) then
            v1628 = v1614;
        else
            v1628 = v1563;
        end;

        if v1626.w1 ~= v1628 then
            v1626.w1 = v1628;
            v.Width1 = v1628;
        end;

        if v1626.col ~= colSeq then
            v1626.col = colSeq;
            v.Color = colSeq;
        end;

        local v1629 = i == 1 and v1594 and v1594 or v1595;

        if v1629 and v1626.sq ~= v1629 then
            v1626.sq = v1629;
            v.Transparency = v1629;
        end;

        if v1626.ts ~= v1623 then
            v1626.ts = v1623;
            v.TextureSpeed = v1623;
        end;

        if v1626.tl ~= math_max_ret3 then
            v1626.tl = math_max_ret3;
            v.TextureLength = math_max_ret3;
        end;

        if v.Texture ~= v1613 then
            v.Texture = v1613;
        end;
    end;
end;

local function bcIsMulti(p1630) -- Line: 4755
    local v1631;

    if p1630.bcEmit == "Rate" then
        local v1632 = tonumber(p1630.bcRate);
        v1631 = math.clamp((v1632 == nil or not v1632) and 0 or v1632, 0, 60) > 0;
    else
        v1631 = false;
    end;

    return v1631;
end;

function u1505.windowEnd(p1633) -- Line: 4759
    local v1634 = tonumber(p1633.duration);
    local math_max_ret = math.max((v1634 == nil or not v1634) and 1 or v1634, 0.05);
    local v1635;

    if p1633.bcEmit == "Rate" then
        local v1636 = tonumber(p1633.bcRate);
        v1635 = math.clamp((v1636 == nil or not v1636) and 0 or v1636, 0, 60) > 0;
    else
        v1635 = false;
    end;

    if not v1635 or p1633.bcPersist == false then
        return math_max_ret;
    end;

    local v1637 = tonumber(p1633.bcLife);

    return math_max_ret + math.max(0.05, (v1637 == nil or not v1637) and 1 or v1637);
end;

function u1505.start(p1638, p1639, p1640) -- Line: 4767
    local v1641 = {
        entry = nil,
        block = p1638
    };
    local v1642;

    if p1638.bcEmit == "Rate" then
        local v1643 = tonumber(p1638.bcRate);
        v1642 = math.clamp((v1643 == nil or not v1643) and 0 or v1643, 0, 60) > 0;
    else
        v1642 = false;
    end;

    v1641.multi = v1642;
    v1641.rings = {};
    local v1644 = tonumber(p1638.duration);
    v1641.dur = math.max((v1644 == nil or not v1644) and 1 or v1644, 0.05);

    return v1641;
end;

function u1505.frame(p1645, p1646, p1647, p1648) -- Line: 4777
    -- upvalues: u1505 (copy), bcMakeRing (copy), bcApplyRing (copy)
    local block = p1645.block;

    if u1505.windowEnd(block) < p1648 then
        return false;
    end;

    local release = p1647.release;

    if release then
        if release.k <= 0 then
            return false;
        end;

        p1645.relLocal = p1645.relLocal or p1648;
    end;

    if not p1645.multi then
        if not p1645.entry then
            p1645.entry = bcMakeRing(block, p1647.container);
        end;

        p1645.entry.relK = release and release.k or nil;
        bcApplyRing(block, p1646, p1647, p1645.entry, p1648, 0);

        return true;
    end;

    local v1649 = tonumber(block.bcRate);
    local math_clamp_ret = math.clamp((v1649 == nil or not v1649) and 0 or v1649, 0.05, 60);
    local v1650 = tonumber(block.bcLife);
    local math_max_ret = math.max(0.05, (v1650 == nil or not v1650) and 1 or v1650);
    local v1651 = 1 / math_clamp_ret;
    local v1652 = p1645.relLocal and math.min(p1645.dur, p1645.relLocal) or p1645.dur;
    local v1653 = math.min(p1648, v1652) / v1651 + 1e-6;
    local math_floor_ret = math.floor(v1653);
    local math_ceil_ret = math.ceil((p1648 - math_max_ret) / v1651 - 1e-6);
    local v1654 = {};
    local v1655 = 0;

    for i = math_floor_ret, math.max(0, math_ceil_ret), -1 do
        local v1656 = p1648 - i * v1651;
        local v1657;

        if v1656 >= 0 and v1656 < math_max_ret then
            v1655 = v1655 + 1;

            if v1655 > 24 then
                break;
            end;

            v1654[i] = true;
            local v1658 = p1645.rings[i];

            if not v1658 then
                v1658 = bcMakeRing(block, p1647.container);
                p1645.rings[i] = v1658;
            end;

            local v1659;

            if release then
                v1659 = release.k or nil;
            else
                v1659 = nil;
            end;

            v1658.relK = v1659;
            bcApplyRing(block, p1646, p1647, v1658, v1656, i * 2.399963);
            v1657 = i;
        else
            v1657 = i;
        end;
    end;

    for i, v in pairs(p1645.rings) do
        if not v1654[i] then
            v.part:Destroy();
            p1645.rings[i] = nil;
        end;
    end;

    return true;
end;

function u1505.destroy(u1660) -- Line: 4826
    if u1660.entry then
        pcall(function() -- Line: 4827
            -- upvalues: u1660 (copy)
            u1660.entry.part:Destroy();
        end);
    end;

    for _, v in pairs(u1660.rings) do
        pcall(function() -- Line: 4829
            -- upvalues: v (copy)
            v.part:Destroy();
        end);
    end;

    u1660.rings = {};
end;

local u1661 = {};
local u1662 = {
    Lighting = true,
    ColorCorrection = true,
    Blur = true,
    DepthOfField = true,
    Bloom = true
};

local function lgSpatialW(p1663, p1664, p1665, p1666) -- Line: 4845
    -- upvalues: blockWorldCF (copy)
    if p1663.lgSpatial ~= true then
        return 1;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return 1;
    end;

    local v1667 = blockWorldCF(p1663, p1664, p1665, p1666).Position - workspace_CurrentCamera.CFrame.Position;
    local Magnitude = v1667.Magnitude;
    local v1668 = tonumber(p1663.lgMaxDist);
    local v1669 = Magnitude / (math.max((v1668 == nil or not v1668) and 100 or v1668, 1) * (p1665 and p1665.scale or 1));
    local math_clamp_ret = math.clamp(1 - v1669, 0, 1);

    if math_clamp_ret <= 0 then
        return 0;
    end;

    if p1663.lgUseLook == true and (v1669 > 0.15 and Magnitude > 0.001) then
        local v1670 = workspace_CurrentCamera.CFrame.LookVector:Dot(v1667.Unit);

        if v1670 < 0 then
            return 0;
        end;

        local v1671 = tonumber(p1663.lgLookSens);
        local math_clamp_ret2 = math.clamp((v1671 == nil or not v1671) and 0.5 or v1671, 0.05, 1);
        math_clamp_ret = math_clamp_ret * math.clamp((v1670 - (1 - math_clamp_ret2)) / math_clamp_ret2, 0, 1);
    end;

    return math_clamp_ret;
end;

local function lgViewerOk(p1672, p1673, p1674) -- Line: 4865
    -- upvalues: warnOnce (copy)
    local lgVisibleTo = p1672.lgVisibleTo;

    if type(lgVisibleTo) ~= "string" or not lgVisibleTo:find("%S") then
        return true;
    end;

    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if not LocalPlayer then
        return false;
    end;

    local Character = LocalPlayer.Character;
    local v1675 = false;

    for i in lgVisibleTo:gmatch("[^,]+") do
        local v1676 = i:match("^%s*(.-)%s*$");
        local v1677;

        if type(p1673.refs) == "table" then
            v1677 = p1673.refs[v1676] or nil;
        else
            v1677 = nil;
        end;

        if v1677 == nil and (v1676 == "caster" or v1676 == "self") then
            v1677 = p1673.character;
        end;

        if typeof(v1677) == "Instance" then
            v1675 = true;

            if v1677:IsA("Player") then
                if v1677 == LocalPlayer then
                    return true;
                end;
            else
                local v1678 = v1677:IsA("Model") and v1677 and v1677 or v1677:FindFirstAncestorOfClass("Model");

                if v1678 and v1678 == Character then
                    return true;
                end;
            end;
        end;
    end;

    if v1675 then
        return false;
    end;

    warnOnce(p1674, "lgvis:" .. tostring(p1672.id), ("%s block \'%s\': Visible To names no bound role, so it shows for everyone"):format(tostring(p1672.name), (tostring(p1672.customName or p1672.name))));

    return true;
end;

function u1661.start(p1679, p1680, p1681) -- Line: 4894
    -- upvalues: lgViewerOk (copy)
    local v1682 = {
        block = p1679
    };
    local v1683 = tonumber(p1679.duration);
    v1682.dur = math.max((v1683 == nil or not v1683) and 1 or v1683, 0.05);
    v1682.hidden = not lgViewerOk(p1679, p1680, p1681);

    return v1682;
end;

function u1661.frame(p1684, p1685, p1686, u1687) -- Line: 4898
    -- upvalues: u57 (copy), lgSpatialW (copy)
    local block = p1684.block;
    local Lighting = game:GetService("Lighting");

    if p1684.dur < u1687 then
        return false;
    end;

    if p1684.hidden then
        return true;
    end;

    local release = p1686.release;

    if release and release.k <= 0 then
        return false;
    end;

    local lgIntensityTrack = block.lgIntensityTrack;
    local v1688;

    if lgIntensityTrack and lgIntensityTrack.animated then
        v1688 = u57.eval(lgIntensityTrack, u1687);

        if v1688 == nil then
            v1688 = block.lgIntensity;
        end;
    else
        v1688 = block.lgIntensity;
    end;

    local v1689 = tonumber(v1688);
    local u1690 = math.clamp((v1689 == nil or not v1689) and 1 or v1689, 0, 1) * lgSpatialW(block, p1685, p1686, u1687) * (release and release.k or 1);
    local name = block.name;

    local function v3c(p1691, p1692) -- Line: 4909
        local v1693 = type(p1691) == "table" and p1691 and p1691 or {};
        local Color3_fromRGB = Color3.fromRGB;
        local v1694 = tonumber(v1693.x);

        if v1694 == nil or not v1694 then
            v1694 = p1692;
        end;

        local math_clamp_ret = math.clamp(v1694, 0, 255);
        local v1695 = tonumber(v1693.y);

        if v1695 == nil or not v1695 then
            v1695 = p1692;
        end;

        local math_clamp_ret2 = math.clamp(v1695, 0, 255);
        local v1696 = tonumber(v1693.z);

        if v1696 ~= nil and v1696 then
            p1692 = v1696;
        end;

        return Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp(p1692, 0, 255)));
    end;

    if name == "Lighting" then
        if not p1684.orig then
            p1684.orig = {
                amb = Lighting.Ambient,
                oamb = Lighting.OutdoorAmbient,
                bri = Lighting.Brightness,
                exp = Lighting.ExposureCompensation
            };
        end;

        local orig = p1684.orig;
        pcall(function() -- Line: 4924
            -- upvalues: Lighting (copy), orig (copy), v3c (copy), block (copy), u1687 (copy), u57 (ref), u1690 (copy)
            local amb = orig.amb;
            local v1697 = block;
            local v1698 = u1687;
            local lgAmbientTrack = v1697.lgAmbientTrack;
            local v1699;

            if lgAmbientTrack and lgAmbientTrack.animated then
                v1699 = u57.eval(lgAmbientTrack, v1698);

                if v1699 == nil then
                    v1699 = v1697.lgAmbient;
                end;
            else
                v1699 = v1697.lgAmbient;
            end;

            Lighting.Ambient = amb:Lerp(v3c(v1699, 70), u1690);
            local oamb = orig.oamb;
            local v1700 = block;
            local v1701 = u1687;
            local lgOutAmbientTrack = v1700.lgOutAmbientTrack;
            local v1702;

            if lgOutAmbientTrack and lgOutAmbientTrack.animated then
                v1702 = u57.eval(lgOutAmbientTrack, v1701);

                if v1702 == nil then
                    v1702 = v1700.lgOutAmbient;
                end;
            else
                v1702 = v1700.lgOutAmbient;
            end;

            Lighting.OutdoorAmbient = oamb:Lerp(v3c(v1702, 70), u1690);
            local bri = orig.bri;
            local v1703 = block;
            local v1704 = u1687;
            local lgLBrightnessTrack = v1703.lgLBrightnessTrack;
            local v1705;

            if lgLBrightnessTrack and lgLBrightnessTrack.animated then
                v1705 = u57.eval(lgLBrightnessTrack, v1704);

                if v1705 == nil then
                    v1705 = v1703.lgLBrightness;
                end;
            else
                v1705 = v1703.lgLBrightness;
            end;

            local bri2 = orig.bri;
            local v1706 = tonumber(v1705);

            if v1706 ~= nil and v1706 then
                bri2 = v1706;
            end;

            Lighting.Brightness = bri + (bri2 - orig.bri) * u1690;
            local exp = orig.exp;
            local v1707 = block;
            local v1708 = u1687;
            local lgExposureTrack = v1707.lgExposureTrack;
            local v1709;

            if lgExposureTrack and lgExposureTrack.animated then
                v1709 = u57.eval(lgExposureTrack, v1708);

                if v1709 == nil then
                    v1709 = v1707.lgExposure;
                end;
            else
                v1709 = v1707.lgExposure;
            end;

            local v1710 = tonumber(v1709);
            Lighting.ExposureCompensation = exp + (((v1710 == nil or not v1710) and 0 or v1710) - orig.exp) * u1690;
        end);

        return true;
    end;

    local v1711 = name == "ColorCorrection" and "ColorCorrectionEffect" or (name == "Blur" and "BlurEffect" or (name == "DepthOfField" and "DepthOfFieldEffect" or (name == "Bloom" and "BloomEffect" or false)));

    if not v1711 then
        return false;
    end;

    if not (p1684.inst and p1684.inst.Parent) then
        local Instance_new_ret = Instance.new(v1711);
        Instance_new_ret.Name = "VFXCoreLg_" .. tostring(block.id or ""):sub(1, 6);
        Instance_new_ret.Parent = Lighting;
        p1684.inst = Instance_new_ret;
        p1684.lv = {};
    end;

    local inst = p1684.inst;
    local lv = p1684.lv;

    local function set(p1712, p1713) -- Line: 4946
        -- upvalues: lv (copy), inst (copy)
        if lv[p1712] ~= p1713 then
            inst[p1712] = p1713;
            lv[p1712] = p1713;
        end;
    end;

    pcall(function() -- Line: 4952
        -- upvalues: name (copy), block (copy), u1687 (copy), u57 (ref), u1690 (copy), lv (copy), inst (copy), v3c (copy)
        if name == "ColorCorrection" then
            local v1714 = block;
            local v1715 = u1687;
            local lgBrightnessTrack = v1714.lgBrightnessTrack;
            local v1716;

            if lgBrightnessTrack and lgBrightnessTrack.animated then
                v1716 = u57.eval(lgBrightnessTrack, v1715);

                if v1716 == nil then
                    v1716 = v1714.lgBrightness;
                end;
            else
                v1716 = v1714.lgBrightness;
            end;

            local v1717 = tonumber(v1716);
            local v1718 = ((v1717 == nil or not v1717) and 0 or v1717) * u1690;

            if lv.Brightness ~= v1718 then
                inst.Brightness = v1718;
                lv.Brightness = v1718;
            end;

            local v1719 = block;
            local v1720 = u1687;
            local lgContrastTrack = v1719.lgContrastTrack;
            local v1721;

            if lgContrastTrack and lgContrastTrack.animated then
                v1721 = u57.eval(lgContrastTrack, v1720);

                if v1721 == nil then
                    v1721 = v1719.lgContrast;
                end;
            else
                v1721 = v1719.lgContrast;
            end;

            local v1722 = tonumber(v1721);
            local v1723 = ((v1722 == nil or not v1722) and 0 or v1722) * u1690;

            if lv.Contrast ~= v1723 then
                inst.Contrast = v1723;
                lv.Contrast = v1723;
            end;

            local v1724 = block;
            local v1725 = u1687;
            local lgSaturationTrack = v1724.lgSaturationTrack;
            local v1726;

            if lgSaturationTrack and lgSaturationTrack.animated then
                v1726 = u57.eval(lgSaturationTrack, v1725);

                if v1726 == nil then
                    v1726 = v1724.lgSaturation;
                end;
            else
                v1726 = v1724.lgSaturation;
            end;

            local v1727 = tonumber(v1726);
            local v1728 = ((v1727 == nil or not v1727) and 0 or v1727) * u1690;

            if lv.Saturation ~= v1728 then
                inst.Saturation = v1728;
                lv.Saturation = v1728;
            end;

            local Color3_new_ret = Color3.new(1, 1, 1);
            local v1729 = block;
            local v1730 = u1687;
            local lgTintTrack = v1729.lgTintTrack;
            local v1731;

            if lgTintTrack and lgTintTrack.animated then
                v1731 = u57.eval(lgTintTrack, v1730);

                if v1731 == nil then
                    v1731 = v1729.lgTint;
                end;
            else
                v1731 = v1729.lgTint;
            end;

            local v1732 = Color3_new_ret:Lerp(v3c(v1731, 255), u1690);

            if lv.TintColor ~= v1732 then
                inst.TintColor = v1732;
                lv.TintColor = v1732;
            end;
        elseif name == "Blur" then
            local v1733 = block;
            local v1734 = u1687;
            local lgBlurSizeTrack = v1733.lgBlurSizeTrack;
            local v1735;

            if lgBlurSizeTrack and lgBlurSizeTrack.animated then
                v1735 = u57.eval(lgBlurSizeTrack, v1734);

                if v1735 == nil then
                    v1735 = v1733.lgBlurSize;
                end;
            else
                v1735 = v1733.lgBlurSize;
            end;

            local v1736 = tonumber(v1735);
            local v1737 = ((v1736 == nil or not v1736) and 12 or v1736) * u1690;

            if lv.Size ~= v1737 then
                inst.Size = v1737;
                lv.Size = v1737;
            end;
        elseif name == "DepthOfField" then
            local v1738 = block;
            local v1739 = u1687;
            local lgFarIntTrack = v1738.lgFarIntTrack;
            local v1740;

            if lgFarIntTrack and lgFarIntTrack.animated then
                v1740 = u57.eval(lgFarIntTrack, v1739);

                if v1740 == nil then
                    v1740 = v1738.lgFarInt;
                end;
            else
                v1740 = v1738.lgFarInt;
            end;

            local v1741 = tonumber(v1740);
            local v1742 = ((v1741 == nil or not v1741) and 0.75 or v1741) * u1690;

            if lv.FarIntensity ~= v1742 then
                inst.FarIntensity = v1742;
                lv.FarIntensity = v1742;
            end;

            local v1743 = block;
            local v1744 = u1687;
            local lgNearIntTrack = v1743.lgNearIntTrack;
            local v1745;

            if lgNearIntTrack and lgNearIntTrack.animated then
                v1745 = u57.eval(lgNearIntTrack, v1744);

                if v1745 == nil then
                    v1745 = v1743.lgNearInt;
                end;
            else
                v1745 = v1743.lgNearInt;
            end;

            local v1746 = tonumber(v1745);
            local v1747 = ((v1746 == nil or not v1746) and 0.3 or v1746) * u1690;

            if lv.NearIntensity ~= v1747 then
                inst.NearIntensity = v1747;
                lv.NearIntensity = v1747;
            end;

            local v1748 = block;
            local v1749 = u1687;
            local lgFocusDistTrack = v1748.lgFocusDistTrack;
            local v1750;

            if lgFocusDistTrack and lgFocusDistTrack.animated then
                v1750 = u57.eval(lgFocusDistTrack, v1749);

                if v1750 == nil then
                    v1750 = v1748.lgFocusDist;
                end;
            else
                v1750 = v1748.lgFocusDist;
            end;

            local v1751 = tonumber(v1750);
            local v1752 = (v1751 == nil or not v1751) and 20 or v1751;

            if lv.FocusDistance ~= v1752 then
                inst.FocusDistance = v1752;
                lv.FocusDistance = v1752;
            end;

            local v1753 = block;
            local v1754 = u1687;
            local lgInFocusTrack = v1753.lgInFocusTrack;
            local v1755;

            if lgInFocusTrack and lgInFocusTrack.animated then
                v1755 = u57.eval(lgInFocusTrack, v1754);

                if v1755 == nil then
                    v1755 = v1753.lgInFocus;
                end;
            else
                v1755 = v1753.lgInFocus;
            end;

            local v1756 = tonumber(v1755);
            local v1757 = (v1756 == nil or not v1756) and 10 or v1756;

            if lv.InFocusRadius ~= v1757 then
                inst.InFocusRadius = v1757;
                lv.InFocusRadius = v1757;
            end;
        elseif name == "Bloom" then
            local v1758 = block;
            local v1759 = u1687;
            local lgBloomIntTrack = v1758.lgBloomIntTrack;
            local v1760;

            if lgBloomIntTrack and lgBloomIntTrack.animated then
                v1760 = u57.eval(lgBloomIntTrack, v1759);

                if v1760 == nil then
                    v1760 = v1758.lgBloomInt;
                end;
            else
                v1760 = v1758.lgBloomInt;
            end;

            local v1761 = tonumber(v1760);
            local v1762 = ((v1761 == nil or not v1761) and 1 or v1761) * u1690;

            if lv.Intensity ~= v1762 then
                inst.Intensity = v1762;
                lv.Intensity = v1762;
            end;

            local v1763 = block;
            local v1764 = u1687;
            local lgBloomSizeTrack = v1763.lgBloomSizeTrack;
            local v1765;

            if lgBloomSizeTrack and lgBloomSizeTrack.animated then
                v1765 = u57.eval(lgBloomSizeTrack, v1764);

                if v1765 == nil then
                    v1765 = v1763.lgBloomSize;
                end;
            else
                v1765 = v1763.lgBloomSize;
            end;

            local v1766 = tonumber(v1765);
            local v1767 = ((v1766 == nil or not v1766) and 24 or v1766) * u1690;

            if lv.Size ~= v1767 then
                inst.Size = v1767;
                lv.Size = v1767;
            end;

            local v1768 = block;
            local v1769 = u1687;
            local lgBloomThreshTrack = v1768.lgBloomThreshTrack;
            local v1770;

            if lgBloomThreshTrack and lgBloomThreshTrack.animated then
                v1770 = u57.eval(lgBloomThreshTrack, v1769);

                if v1770 == nil then
                    v1770 = v1768.lgBloomThresh;
                end;
            else
                v1770 = v1768.lgBloomThresh;
            end;

            local v1771 = tonumber(v1770);
            local v1772 = 1 + (((v1771 == nil or not v1771) and 0.85 or v1771) - 1) * u1690;

            if lv.Threshold ~= v1772 then
                inst.Threshold = v1772;
                lv.Threshold = v1772;
            end;
        end;
    end);

    return true;
end;

function u1661.destroy(u1773) -- Line: 4974
    if u1773.inst then
        pcall(function() -- Line: 4975
            -- upvalues: u1773 (copy)
            u1773.inst:Destroy();
        end);
    end;

    if u1773.orig then
        local Lighting = game:GetService("Lighting");
        pcall(function() -- Line: 4978
            -- upvalues: Lighting (copy), u1773 (copy)
            Lighting.Ambient = u1773.orig.amb;
            Lighting.OutdoorAmbient = u1773.orig.oamb;
            Lighting.Brightness = u1773.orig.bri;
            Lighting.ExposureCompensation = u1773.orig.exp;
        end);
    end;
end;

local u1774 = {};

local function debrisParent(p1775) -- Line: 5010
    return workspace:FindFirstChild("Effects") or (workspace:FindFirstChild("Thrown") or p1775 and p1775.container or workspace);
end;

local function moduleFor(p1776, p1777) -- Line: 5017
    p1776.mods = p1776.mods or {};
    local v1778 = p1776.mods[p1777];

    if v1778 ~= nil then
        return v1778 or nil;
    end;

    local v1779 = p1776.data and p1776.data.modules and p1776.data.modules[p1777];
    local v1780 = nil;

    if type(v1779) ~= "table" then
        if type(v1779) == "string" and (#v1779 > 0 and type(loadstring) == "function") then
            local v1781 = loadstring(v1779, "=VFXCoreMod:" .. tostring(p1777));

            if v1781 then
                local v1782;
                v1782, v1779 = pcall(v1781);

                if v1782 then
                    if type(v1779) ~= "table" then
                        v1779 = v1780;
                    end;
                else
                    v1779 = v1780;
                end;
            else
                v1779 = v1780;
            end;
        else
            v1779 = v1780;
        end;
    end;

    p1776.mods[p1777] = v1779 or false;

    return v1779;
end;

local function blockSeedRT(p1783) -- Line: 5039
    return Random.new():NextInteger(1, 2000000000);
end;

local function blockSeedAuthored(p1784) -- Line: 5049
    local v1785 = tostring(p1784.id or (p1784.name or "x"));
    local v1786 = 0;

    for i = 1, #v1785 do
        v1786 = (v1786 * 31 + string.byte(v1785, i)) % 2147483647;
        local _ = i;
    end;

    local v1787 = tonumber(p1784.simSalt);

    return (v1786 + 1 + ((v1787 == nil or not v1787) and 0 or v1787)) % 2147483647 + 1;
end;

u119 = function(p1788, p1789, p1790) -- Line: 5066, Name: resolveWhitelist
    -- upvalues: u3 (copy), warnOnce (copy)
    if (type(p1788) ~= "table" or #p1788 == 0) and (p1790 and p1790.fileWhitelist) then
        p1788 = p1790.fileWhitelist;
    end;

    local u1791;

    if p1789 then
        u1791 = p1789.whitelist;
    else
        u1791 = p1789;
    end;

    if type(u1791) ~= "table" or #u1791 <= 0 then
        u1791 = u3.DefaultWhitelist;

        if type(u1791) ~= "table" or #u1791 <= 0 then
            u1791 = nil;
        end;
    end;

    if u1791 then
        local v1792;

        if p1789 and p1789.whitelistOverride ~= nil then
            v1792 = p1789.whitelistOverride == true;
        else
            v1792 = u3.WhitelistOverride == true;
        end;

        if v1792 then
            local v1793 = {};

            for _, v in ipairs(u1791) do
                if typeof(v) == "Instance" then
                    v1793[#v1793 + 1] = v;
                end;
            end;

            if #v1793 > 0 then
                return v1793;
            end;
        end;
    end;

    local u1794 = {};
    local u1795 = nil;

    if type(p1788) == "table" then
        for _, v in ipairs(p1788) do
            if type(v) == "table" and (type(v.path) == "string" and v.path ~= "") then
                local l_game = game;
                local v1796 = v;
                local v1797 = true;

                for i in string.gmatch(v.path, "[^%.]+") do
                    if l_game == game and i == "Workspace" then
                        l_game = workspace;
                    else
                        local v1798 = l_game:FindFirstChild(i);

                        if not v1798 then
                            v1797 = false;
                            break;
                        end;

                        l_game = v1798;
                    end;
                end;

                if v1797 and (l_game and l_game ~= game) then
                    table.insert(u1794, l_game);
                else
                    u1795 = u1795 or {};
                    u1795[#u1795 + 1] = v1796.path;
                end;
            end;
        end;
    end;

    if u1795 and p1790 then
        warnOnce(p1790, "wl:" .. table.concat(u1795, ","), function() -- Line: 5106
            -- upvalues: u1795 (ref), u1794 (copy), u1791 (copy)
            return ("whitelist path(s) %s not found in this place - %s"):format(table.concat(u1795, ", "), #u1794 > 0 and "using only the ones that resolved" or (u1791 and "falling back to the runtime whitelist" or "no whitelist, raycasting against everything"));
        end);
    end;

    if #u1794 == 0 and u1791 then
        for _, v in ipairs(u1791) do
            if typeof(v) == "Instance" then
                table.insert(u1794, v);
            end;
        end;
    end;

    if #u1794 == 0 then
        return nil;
    end;

    return u1794;
end;

local function bulletContactFrame(p1799, p1800, p1801, p1802, p1803) -- Line: 5141
    local v1804;

    if p1801.Magnitude > 1e-6 then
        v1804 = p1801.Unit or p1802;
    else
        v1804 = p1802;
    end;

    local v1805;

    if p1803 == "Up" then
        v1805 = Vector3.new(0, 1, 0) - p1800 * p1800.Y;

        if v1805.Magnitude < 0.2 then
            v1805 = v1804:Cross(p1800);
        end;
    else
        v1805 = v1804 - p1800 * v1804:Dot(p1800);

        if v1805.Magnitude < 0.001 then
            v1805 = Vector3.new(0, 1, 0) - p1800 * p1800.Y;
        end;
    end;

    if v1805.Magnitude < 0.001 then
        v1805 = p1802 - p1800 * p1802:Dot(p1800);
    end;

    if v1805.Magnitude < 0.001 then
        return CFrame.new(p1799);
    end;

    return CFrame.lookAt(p1799, p1799 + v1805.Unit, p1800);
end;

local function bulletPassSet(p1806) -- Line: 5156
    local buPassNames = p1806.buPassNames;

    if type(buPassNames) ~= "string" or buPassNames == "" then
        return nil;
    end;

    local v1807 = {};

    for i in buPassNames:gmatch("[^,]+") do
        local v1808 = i:match("^%s*(.-)%s*$");

        if v1808 ~= "" then
            v1807[#v1807 + 1] = v1808;
        end;
    end;

    return #v1807 > 0 and v1807 and v1807 or nil;
end;

local function bulletRaycast(p1809, p1810, p1811, p1812) -- Line: 5167
    local v1813 = workspace:Raycast(p1809, p1810, p1811);

    if not (v1813 and p1812) then
        return v1813;
    end;

    local Magnitude = p1810.Magnitude;

    if Magnitude < 1e-6 then
        return v1813;
    end;

    local v1814 = p1810 / Magnitude;

    for i = 1, 12 do
        local _ = i;
        local v1815 = false;

        for _, v in ipairs(p1812) do
            if v1813.Instance.Name == v or v1813.Instance:FindFirstAncestor(v) then
                v1815 = true;
                break;
            end;
        end;

        if not v1815 then
            return v1813;
        end;

        local v1816 = (v1813.Position - p1809):Dot(v1814) + 0.05;
        Magnitude = Magnitude - v1816;

        if Magnitude <= 0 then
            return nil;
        end;

        p1809 = p1809 + v1814 * v1816;
        v1813 = workspace:Raycast(p1809, v1814 * Magnitude, p1811);

        if not v1813 then
            return nil;
        end;
    end;

    return nil;
end;

u159 = function(u1817, u1818, u1819) -- Line: 5190
    -- upvalues: multiCount (copy), u119 (ref), blockWorldCF (copy), blockSeedAuthored (copy), bulletPassSet (copy), bulletContactFrame (copy), bulletRaycast (copy)
    u1819.sparkCache = u1819.sparkCache or {};
    local v1820 = u1819.sparkCache[u1817];

    if v1820 then
        return v1820;
    end;

    if u1819._sparkBaking == u1817 then
        return nil;
    end;

    u1819._sparkBaking = u1817;

    local function crawlPath(p1821, p1822, p1823, p1824, p1825, p1826, p1827, u1828) -- Line: 5199
        local v1829 = 0.5 * u1828;
        local v1830 = 2 * u1828;

        local function flat(p1831, p1832) -- Line: 5203
            local v1833 = p1831 - p1832 * p1831:Dot(p1832);

            if v1833.Magnitude < 0.0001 then
                return nil;
            end;

            return v1833.Unit;
        end;

        local function fold(p1834, p1835, p1836) -- Line: 5208
            local v1837 = p1835:Cross(p1836);

            if v1837.Magnitude < 0.0001 then
                local v1838 = p1834 - p1836 * p1834:Dot(p1836);

                if v1838.Magnitude < 0.0001 then
                    return nil;
                end;

                return v1838.Unit;
            end;

            local Unit = v1837.Unit;
            local v1839 = Unit * p1834:Dot(Unit) + Unit:Cross(p1836) * p1834:Dot(Unit:Cross(p1835));

            if v1839.Magnitude >= 0.0001 then
                return v1839.Unit;
            end;

            local v1840 = p1834 - p1836 * p1834:Dot(p1836);

            if v1840.Magnitude < 0.0001 then
                return nil;
            end;

            return v1840.Unit;
        end;

        local Position = p1821.Position;
        local v1841 = workspace:Raycast(p1821.Position + Vector3.new(0, 1, 0) * v1829, Vector3.new(-0, -1, -0) * (v1829 + 50 * u1828), p1827);
        local u1842;

        if v1841 then
            Position = v1841.Position;
            u1842 = v1841.Normal;
        else
            u1842 = Vector3.new(0, 1, 0);
        end;

        local v1843 = u1842;
        local v1844 = p1822 - v1843 * p1822:Dot(v1843);
        local u1845;

        if v1844.Magnitude < 0.0001 then
            u1845 = nil;
        else
            u1845 = v1844.Unit;
        end;

        if not u1845 then
            local LookVector = p1821.LookVector;
            local v1846 = u1842;
            local v1847 = LookVector - v1846 * LookVector:Dot(v1846);

            if v1847.Magnitude < 0.0001 then
                u1845 = nil;
            else
                u1845 = v1847.Unit;
            end;

            if not u1845 then
                local v1848 = u1842;
                local v1849 = Vector3.new(1, 0, 0) - v1848 * (Vector3.new(1, 0, 0)):Dot(v1848);
                local v1850;

                if v1849.Magnitude < 0.0001 then
                    v1850 = nil;
                else
                    v1850 = v1849.Unit;
                end;

                u1845 = v1850 or Vector3.new(0, 0, 1);
            end;
        end;

        local v1852 = { (function() -- Line: 5220, Name: snap
                -- upvalues: Position (ref), u1842 (ref), u1828 (copy), u1845 (ref)
                local v1851 = Position + u1842 * (0.05 * u1828);

                return CFrame.lookAt(v1851, v1851 + u1845, u1842);
            end)() };
        local v1853 = 2 * u1828;
        local v1854 = 0;
        local v1855 = nil;
        local v1856 = false;
        local v1857 = 0;

        while true do
            if v1854 >= p1825 then
                v1854 = v1855;
                break;
            end;

            local v1858 = p1823 * p1826;
            local math_ceil_ret = math.ceil(v1858 / v1853);
            local math_max_ret = math.max(1, math_ceil_ret);
            local v1859 = v1858 / math_max_ret;

            for i = 1, math_max_ret do
                local v1860 = Position;
                local v1861 = u1842;
                local v1862 = u1845;
                local v1863 = workspace:Raycast(Position + u1842 * v1829, u1845 * (v1859 + v1829), p1827);

                if v1863 and v1863.Normal:Dot(u1842) < 0.7 then
                    local v1864 = fold(u1845, u1842, v1863.Normal);

                    if not v1864 then
                        local v1865 = u1842;
                        local Normal = v1863.Normal;
                        local v1866 = v1865 - Normal * v1865:Dot(Normal);

                        if v1866.Magnitude < 0.0001 then
                            v1864 = nil;
                        else
                            v1864 = v1866.Unit;
                        end;
                    end;

                    v1857 = v1857 + (v1863.Position - (Position + u1842 * v1829)).Magnitude;
                    Position = v1863.Position;
                    u1842 = v1863.Normal;

                    if v1864 then
                        u1845 = v1864;
                    end;
                else
                    local v1867 = Position + u1845 * v1859;
                    local v1868 = v1829 + v1859;
                    local v1869 = workspace:Raycast(v1867 + u1842 * v1868, -u1842 * (v1868 + v1830), p1827);

                    if v1869 and v1869.Normal:Dot(u1842) > 0.2 then
                        Position = v1869.Position;
                        u1845 = fold(u1845, u1842, v1869.Normal) or u1845;
                        u1842 = v1869.Normal;
                    else
                        local v1870 = workspace:Raycast(v1867 - u1842 * v1829, -u1845 * (v1859 + v1829 * 2), p1827);

                        if v1870 then
                            local v1871 = fold(u1845, u1842, v1870.Normal);

                            if not v1871 then
                                local v1872 = -u1842;
                                local Normal = v1870.Normal;
                                local v1873 = v1872 - Normal * v1872:Dot(Normal);

                                if v1873.Magnitude < 0.0001 then
                                    v1871 = nil;
                                else
                                    v1871 = v1873.Unit;
                                end;
                            end;

                            Position = v1870.Position;
                            u1842 = v1870.Normal;

                            if v1871 then
                                u1845 = v1871;
                            end;
                        else
                            Position = v1867;
                        end;
                    end;

                    v1857 = v1857 + v1859;
                end;

                if u1842.Y < -0.5 then
                    Position = v1860;
                    u1842 = v1861;
                    u1845 = v1862;
                    v1856 = true;
                    break;
                end;

                if p1824 <= v1857 then
                    break;
                end;

                local _ = i;
            end;

            v1854 = v1854 + p1826;
            local v1874 = Position + u1842 * (0.05 * u1828);
            v1852[#v1852 + 1] = CFrame.lookAt(v1874, v1874 + u1845, u1842);

            if p1824 <= v1857 or v1856 then
                break;
            end;
        end;

        return v1852, v1854, v1856;
    end;

    if u1817.name == "Interval" then
        local v1875 = u1819.scale or 1;
        local v1876, v1877 = multiCount(u1817);
        local v1878 = tonumber(v1876);
        local math_floor_ret = math.floor(v1878 == nil and 1 or (v1878 or 1));
        local math_max_ret = math.max(math_floor_ret, 1);
        local v1879 = tonumber(u1817.ivLength);
        local v1880 = math.max(v1879 == nil and 100 or (v1879 or 100), 0) * v1875;
        local v1881 = tonumber(u1817.ivSpacing);
        local v1882 = math.max((v1881 == nil or not v1881) and 10 or v1881, 0.5) * v1875;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.IgnoreWater = true;
        local v1883 = u119(u1817.mbWhitelist, u1818, u1819);

        if v1883 then
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = v1883;
        else
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            local v1884 = {};

            if u1819.container then
                v1884[#v1884 + 1] = u1819.container;
            end;

            if u1818.character then
                v1884[#v1884 + 1] = u1818.character;
            end;

            local Effects = workspace:FindFirstChild("Effects");

            if Effects then
                v1884[#v1884 + 1] = Effects;
            end;

            local Thrown = workspace:FindFirstChild("Thrown");

            if Thrown then
                v1884[#v1884 + 1] = Thrown;
            end;

            if workspace.CurrentCamera then
                v1884[#v1884 + 1] = workspace.CurrentCamera;
            end;

            RaycastParams_new_ret.FilterDescendantsInstances = v1884;
        end;

        local v1885 = nil;
        local v1886 = nil;
        local v1887 = false;
        local __ivPath = u1817.__ivPath;
        local u1888;

        if type(__ivPath) == "table" and #__ivPath >= 2 then
            u1888 = {};

            for i = 1, #__ivPath - 1 do
                local v1889 = __ivPath[i];
                local v1890 = __ivPath[i + 1];
                local Vector3_new_ret = Vector3.new(v1890.X - v1889.X, 0, v1890.Z - v1889.Z);
                local v1891;

                if Vector3_new_ret.Magnitude > 0.001 then
                    local Unit = Vector3_new_ret.Unit;
                    u1888[#u1888 + 1] = CFrame.lookAt(v1889, v1889 + Unit);
                    u1888[#u1888 + 1] = CFrame.lookAt(v1890, v1890 + Unit);
                    v1891 = i;
                else
                    v1891 = i;
                end;
            end;

            if #u1888 > 0 then
                v1886 = u1888[1];
                v1885 = true;
                v1887 = true;
            else
                u1888 = nil;
            end;
        else
            u1888 = nil;
        end;

        if not u1888 then
            local v1892;
            v1892, v1886 = pcall(blockWorldCF, u1817, u1818, u1819, 0);

            if not (v1892 and v1886) then
                u1819._sparkBaking = nil;

                return nil;
            end;

            local v1893 = 60 * v1875;
            local v1894 = (math_max_ret - 1) * v1882;
            local math_min_ret = math.min(v1880, v1894 + 2 * v1882);
            local math_max_ret2 = math.max(math_min_ret, 0.01);
            local v1895, v1896;
            v1895, v1896, v1885 = crawlPath(v1886, v1886.LookVector, v1893, math_max_ret2, math.min(math_max_ret2 / v1893 + 2, 300), 0.016666666666666666, RaycastParams_new_ret, v1875);
            u1888 = v1895;
            local v1897 = 0;

            for i = 2, #u1888 do
                v1897 = v1897 + (u1888[i].Position - u1888[i - 1].Position).Magnitude;
                local _ = i;
            end;

            if not (v1885 or (math_max_ret2 >= v1880 or v1897 >= v1894)) then
                local v1898;
                u1888, v1898, v1885 = crawlPath(v1886, v1886.LookVector, v1893, math.max(v1880, 0.01), math.min(v1880 / v1893 + 2, 300), 0.016666666666666666, RaycastParams_new_ret, v1875);
            end;
        end;

        local u1899 = { 0 };

        for i = 2, #u1888 do
            u1899[i] = u1899[i - 1] + (u1888[i].Position - u1888[i - 1].Position).Magnitude;
            local _ = i;
        end;

        local function frameAt(p1900) -- Line: 5349
            -- upvalues: u1888 (ref), u1899 (copy)
            local v1901 = #u1888;

            if p1900 <= 0 or v1901 == 1 then
                return u1888[1];
            end;

            if u1899[v1901] <= p1900 then
                return u1888[v1901];
            end;

            local v1902 = 1;

            while v1901 - v1902 > 1 do
                local v1903 = (v1902 + v1901) // 2;

                if u1899[v1903] <= p1900 then
                    v1902 = v1903;
                    v1903 = v1901;
                end;

                v1901 = v1903;
            end;

            local v1904 = u1899[v1901] - u1899[v1902];

            return u1888[v1902]:Lerp(u1888[v1901], v1904 > 0 and (p1900 - u1899[v1902]) / v1904 or 0);
        end;

        local v1905;

        if v1887 then
            v1905 = RaycastParams.new();
            v1905.IgnoreWater = true;
            v1905.RespectCanCollide = true;
            v1905.FilterType = RaycastParams_new_ret.FilterType;
            v1905.FilterDescendantsInstances = RaycastParams_new_ret.FilterDescendantsInstances;
        else
            v1905 = nil;
        end;

        local v1906 = {};

        for i = 1, math_max_ret do
            local v1907 = frameAt((i - 1) * v1882);

            if v1887 then
                local v1908 = workspace:Spherecast(v1907.Position + Vector3.new(0, 6 * v1875, 0), v1875, Vector3.new(0, -40 * v1875, 0), v1905);

                if v1908 then
                    v1907 = v1907.Rotation + Vector3.new(v1907.X, v1908.Position.Y, v1907.Z);
                end;
            end;

            v1906[i] = {
                snaps = { v1907 },
                birth = v1877 and (v1877[i] or 0) or 0,
                pv = v1886,
                dead = v1885 and (i - 1) * v1882 > u1899[#u1899] + 0.5 and true or nil
            };
            local _ = i;
        end;

        local v1909 = {
            paths = v1906,
            count = math_max_ret,
            births = v1877
        };
        u1819.sparkCache[u1817] = v1909;
        u1819._sparkBaking = nil;

        return v1909;
    end;

    if u1817.name == "Bullet" then
        if u1817.__live then
            local success, result = pcall(blockWorldCF, u1817, u1818, u1819, 0);
            local v1910 = u1819.liveBulletCF or (success and result and result or CFrame.new());
            local v1911 = {
                birth = 0,
                live = true,
                snaps = { v1910 },
                pv = v1910,
                liveCF = v1910
            };
            u1819.liveRecs = u1819.liveRecs or {};
            u1819.liveRecs[u1817] = v1911;
            local v1912 = {
                count = 1,
                paths = { v1911 }
            };
            u1819.sparkCache[u1817] = v1912;
            u1819._sparkBaking = nil;

            return v1912;
        end;

        local v1913 = u1819.scale or 1;
        local v1914 = tonumber(u1817.duration);
        local math_max_ret = math.max(v1914 == nil and 1 or (v1914 or 1), 0.05);
        local v1915, v1916 = multiCount(u1817);
        local v1917 = tonumber(v1915);
        local math_floor_ret = math.floor((v1917 == nil or not v1917) and 1 or v1917);
        local math_max_ret2 = math.max(math_floor_ret, 1);
        local v1918 = tonumber(u1817.buSpeedMin);
        local v1919 = (v1918 == nil and 80 or (v1918 or 80)) * v1913;
        local v1920 = tonumber(u1817.buSpeedMax);
        local v1921 = ((v1920 == nil or not v1920) and 80 or v1920) * v1913;
        local v1922 = tonumber(u1817.buSpread);
        local v1923 = (v1922 == nil or not v1922) and 0 or v1922;
        local v1924 = tonumber(u1817.buGravity);
        local v1925 = ((v1924 == nil or not v1924) and 15 or v1924) * v1913;
        local v1926 = tonumber(u1817.buMaxDist);
        local v1927 = math.max((v1926 == nil or not v1926) and 100 or v1926, 1) * v1913;
        local v1928 = u1817.mbDetect == true;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.IgnoreWater = true;
        local v1929 = u119(u1817.mbWhitelist, u1818, u1819);

        if v1929 then
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = v1929;
        else
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            local v1930 = {};

            if u1819.container then
                v1930[#v1930 + 1] = u1819.container;
            end;

            if u1818.character then
                v1930[#v1930 + 1] = u1818.character;
            end;

            local Effects = workspace:FindFirstChild("Effects");

            if Effects then
                v1930[#v1930 + 1] = Effects;
            end;

            if workspace.CurrentCamera then
                v1930[#v1930 + 1] = workspace.CurrentCamera;
            end;

            RaycastParams_new_ret.FilterDescendantsInstances = v1930;
        end;

        local success, result = pcall(blockWorldCF, u1817, u1818, u1819, 0);
        local v1931 = success and result and result or nil;

        if not v1931 then
            u1819._sparkBaking = nil;

            return nil;
        end;

        local Random_new_ret = Random.new((blockSeedAuthored(u1817)));
        local v1932 = {};
        local bulletPath = u1818.bulletPath;

        if type(bulletPath) == "table" and bulletPath.to == nil then
            bulletPath = bulletPath[u1817.customName or u1817.name];
        end;

        local v1933;

        if type(bulletPath) == "table" and typeof(bulletPath.to) == "Vector3" then
            v1933 = bulletPath.to or nil;
        else
            v1933 = nil;
        end;

        local v1934;

        if v1933 and (typeof(bulletPath.normal) == "Vector3" and bulletPath.normal.Magnitude > 1e-6) then
            v1934 = bulletPath.normal.Unit or nil;
        else
            v1934 = nil;
        end;

        local v1935 = v1933 and bulletPath.from or nil;

        if typeof(v1935) == "CFrame" then
            v1935 = v1935.Position;
        elseif typeof(v1935) ~= "Vector3" then
            v1935 = nil;
        end;

        local v1936 = bulletPassSet(u1817);

        for i = 1, math_max_ret2 do
            local v1937 = v1916 and (v1916[i] or 0) or 0;
            local v1938;

            if v1916 then
                local math_clamp_ret = math.clamp(v1937, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1817, u1818, u1819, math_clamp_ret);

                if success2 then
                    v1938 = result2 or v1931;
                else
                    v1938 = v1931;
                end;
            else
                v1938 = v1931;
            end;

            local v1939 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v1940 = Random_new_ret:NextNumber(0, (math.max(v1923, 0)));
            local math_rad_ret = math.rad(v1940);
            local v1941 = CFrame.new(Vector3.new(0, 0, 0), v1938.LookVector) * CFrame.Angles(math_rad_ret * math.sin(v1939), math_rad_ret * math.cos(v1939), 0);
            local v1942 = Random_new_ret:NextNumber(math.min(v1919, v1921), (math.max(v1919, v1921)));
            local v1943;

            if v1933 then
                local v1944 = v1935 or v1938.Position;
                local v1945 = v1933 - v1944;
                local Magnitude = v1945.Magnitude;
                local v1946 = Magnitude > 1e-6 and v1945 / Magnitude or v1938.LookVector;
                local math_max_ret3 = math.max(v1942, 1);
                local v1947 = Magnitude / math_max_ret3;
                local math_ceil_ret = math.ceil(v1947 / 0.016666666666666666);
                local math_max_ret4 = math.max(math_ceil_ret, 1);
                local table_create_ret = table.create(math_max_ret4 + 1);
                v1943 = i;

                for i2 = 0, math_max_ret4 do
                    local v1948 = v1944 + v1946 * math.min(math_max_ret3 * i2 * 0.016666666666666666, Magnitude);
                    table_create_ret[i2 + 1] = CFrame.lookAt(v1948, v1948 + v1946);
                    local _ = i2;
                end;

                local v1949 = {
                    snaps = table_create_ret,
                    settleT = v1947,
                    birth = v1937,
                    pv = v1938,
                    contactT = v1934 and v1947 and v1947 or nil
                };
                local v1950;

                if v1934 then
                    v1950 = bulletContactFrame(v1933, v1934, v1946, v1938.LookVector, u1817.buContactAlign) or nil;
                else
                    v1950 = nil;
                end;

                v1949.contactCF = v1950;
                v1949.contactDist = v1934 and Magnitude and Magnitude or nil;
                v1932[v1943] = v1949;
            else
                local v1951 = v1941.LookVector * v1942;
                local Position = v1938.Position;
                local v1952 = { CFrame.new(Position, Position + v1941.LookVector) };
                local v1953 = 0;
                local v1954 = 0;
                local v1955 = nil;
                local v1956 = nil;
                local v1957 = nil;
                local v1958 = nil;
                local v1959 = v1927 / math.max(v1942, 1);
                local v1960 = math.max(v1959, math_max_ret) + 2;
                local math_min_ret = math.min(v1960, 60);

                if v1916 and u1817.mbPersist == false then
                    math_min_ret = math.max(math_max_ret - v1937, 0.05);
                end;

                local v1961;

                if u1817.buCrawl == true then
                    v1952, v1955 = crawlPath(v1938, v1941.LookVector, v1942, v1927, math_min_ret, 0.016666666666666666, RaycastParams_new_ret, v1913);
                    v1961 = math_min_ret;
                    v1943 = i;
                else
                    v1961 = math_min_ret;
                    math_min_ret = v1953;
                    v1943 = i;
                end;

                while math_min_ret < v1961 do
                    v1951 = v1951 - Vector3.new(0, v1925 * 0.016666666666666666, 0);
                    local v1962 = v1951 * 0.016666666666666666;
                    local v1963;

                    if v1928 then
                        v1963 = bulletRaycast(Position, v1962, RaycastParams_new_ret, v1936) or nil;
                    else
                        v1963 = nil;
                    end;

                    if v1963 then
                        v1958 = v1954 + (v1963.Position - Position).Magnitude;
                        Position = v1963.Position + v1963.Normal * 0.05;
                        v1957 = bulletContactFrame(v1963.Position, v1963.Normal, v1951, v1938.LookVector, u1817.buContactAlign);
                        v1956 = math_min_ret;
                        v1955 = v1956;
                        local v1964 = v1956;
                        v1956 = v1955;
                        v1964 = v1955;
                    else
                        Position = Position + v1962;
                        v1954 = v1954 + v1962.Magnitude;

                        if v1927 <= v1954 then
                            v1955 = math_min_ret;
                        end;
                    end;

                    math_min_ret = math_min_ret + 0.016666666666666666;
                    v1952[#v1952 + 1] = CFrame.lookAt(Position, Position + (v1951.Magnitude > 0.05 and v1951.Unit or (v1952[#v1952] and v1952[#v1952].LookVector or v1938.LookVector)));

                    if v1955 then
                        break;
                    end;
                end;

                v1932[v1943] = {
                    snaps = v1952,
                    settleT = v1955,
                    birth = v1937,
                    pv = v1938,
                    contactT = v1956,
                    contactCF = v1957,
                    contactDist = v1958
                };
            end;
        end;

        local v1965 = {
            paths = v1932,
            count = math_max_ret2,
            births = v1916
        };
        u1819.sparkCache[u1817] = v1965;
        u1819._sparkBaking = nil;

        return v1965;
    end;

    if u1817.name ~= "Ember" and (u1817.name ~= "Shape" and u1817.name ~= "Suction") then
        local v1966 = tonumber(u1817.duration);
        local math_max_ret = math.max((v1966 == nil or not v1966) and 1 or v1966, 0.05);
        local v1967, v1968 = multiCount(u1817);
        local v1969 = tonumber(v1967);
        local math_floor_ret = math.floor(v1969 == nil and 5 or (v1969 or 5));
        local math_max_ret2 = math.max(math_floor_ret, 1);
        local v1970 = tonumber(u1817.mpSpeedMin);
        local v1971 = (v1970 == nil and 20 or (v1970 or 20)) * (u1819.scale or 1);
        local v1972 = tonumber(u1817.mpSpeedMax);
        local v1973 = (v1972 == nil and 40 or (v1972 or 40)) * (u1819.scale or 1);
        local v1974 = tonumber(u1817.mpSpread);
        local v1975 = v1974 == nil and 30 or (v1974 or 30);
        local v1976 = tonumber(u1817.mpBounce);
        local math_clamp_ret = math.clamp(v1976 == nil and 0.4 or (v1976 or 0.4), 0, 1);
        local v1977 = tonumber(u1817.mpMaxBounces);
        local math_floor_ret2 = math.floor((v1977 == nil or not v1977) and 5 or v1977);
        local math_max_ret3 = math.max(0, math_floor_ret2);
        local v1978 = u1817.mpPersist == true;
        local v1979;

        if v1968 == nil then
            v1979 = false;
        else
            v1979 = u1817.mbPersist ~= false;
        end;

        local v1980;

        if v1978 then
            v1980 = math.min(math_max_ret + 30, 120) or math_max_ret;
        else
            v1980 = math_max_ret;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.IgnoreWater = true;
        local v1981 = u119(u1817.mpWhitelist, u1818, u1819);

        if v1981 then
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = v1981;
        else
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            local v1982 = {};

            if u1819.container then
                v1982[#v1982 + 1] = u1819.container;
            end;

            if u1818.character then
                v1982[#v1982 + 1] = u1818.character;
            end;

            local Effects = workspace:FindFirstChild("Effects");

            if Effects then
                v1982[#v1982 + 1] = Effects;
            end;

            RaycastParams_new_ret.FilterDescendantsInstances = v1982;
        end;

        local success, result = pcall(blockWorldCF, u1817, u1818, u1819, 0);
        local v1983 = success and result and result or nil;

        if not v1983 then
            u1819._sparkBaking = nil;

            return nil;
        end;

        local Random_new_ret = Random.new((blockSeedAuthored(u1817)));
        local v1984 = workspace.Gravity * (u1819.scale or 1);
        local v1985 = {};

        for i = 1, math_max_ret2 do
            local v1986 = v1968 and (v1968[i] or 0) or 0;
            local v1987;

            if v1968 then
                local math_clamp_ret2 = math.clamp(v1986, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1817, u1818, u1819, math_clamp_ret2);

                if success2 then
                    v1987 = result2 or v1983;
                else
                    v1987 = v1983;
                end;
            else
                v1987 = v1983;
            end;

            local v1988;

            if v1968 then
                v1988 = (v1978 or v1979) and 30 or math.max(math_max_ret - v1986, 0.05);
            else
                v1988 = v1980;
            end;

            local v1989 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v1990 = Random_new_ret:NextNumber(0, (math.max(v1975, 0)));
            local math_rad_ret = math.rad(v1990);
            local v1991 = CFrame.new(Vector3.new(0, 0, 0), v1987.LookVector) * CFrame.Angles(math_rad_ret * math.sin(v1989), math_rad_ret * math.cos(v1989), 0);
            local v1992 = v1991.LookVector * Random_new_ret:NextNumber(math.min(v1971, v1973), (math.max(v1971, v1973)));
            local Position = v1987.Position;
            local v1993 = { CFrame.new(Position, Position + v1991.LookVector) };
            local v1994 = nil;
            local v1995 = nil;
            local v1996 = 0;
            local v1997 = nil;
            local v1998 = 0;

            while v1996 < v1988 do
                v1992 = v1992 - Vector3.new(0, v1984 * 0.016666666666666666, 0);
                local v1999 = v1992 * 0.016666666666666666;
                local v2000 = workspace:Raycast(Position, v1999, RaycastParams_new_ret);

                if v2000 then
                    if not v1997 then
                        local Normal = v2000.Normal;
                        local v2001 = v1992 - Normal * v1992:Dot(Normal);

                        if v2001.Magnitude < 0.0001 then
                            v2001 = v1987.LookVector - Normal * v1987.LookVector:Dot(Normal);
                        end;

                        v1995 = v2001.Magnitude > 0.0001 and CFrame.lookAt(v2000.Position, v2000.Position + v2001.Unit, Normal) or CFrame.new(v2000.Position);
                        v1997 = v1996;
                    end;

                    Position = v2000.Position + v2000.Normal * 0.05;
                    v1998 = v1998 + 1;

                    if math_max_ret3 < v1998 then
                        v1992 = Vector3.new(0, 0, 0);

                        if not v1994 then
                            v1994 = v1996;
                        end;
                    else
                        v1992 = (v1992 - 2 * v1992:Dot(v2000.Normal) * v2000.Normal) * math_clamp_ret;
                    end;
                else
                    Position = Position + v1999;
                end;

                v1996 = v1996 + 0.016666666666666666;
                v1993[#v1993 + 1] = CFrame.lookAt(Position, Position + (v1992.Magnitude > 0.05 and v1992.Unit or (v1993[#v1993] and v1993[#v1993].LookVector or v1987.LookVector)));

                if v1994 then
                    break;
                end;
            end;

            v1985[i] = {
                snaps = v1993,
                settleT = v1994,
                birth = v1986,
                pv = v1987,
                contactT = v1997,
                contactCF = v1995
            };
        end;

        local v2002 = {
            paths = v1985,
            count = math_max_ret2,
            births = v1968
        };
        u1819.sparkCache[u1817] = v2002;
        u1819._sparkBaking = nil;

        return v2002;
    end;

    local v2003 = u1819.scale or 1;
    local v2004 = tonumber(u1817.duration);
    local math_max_ret = math.max((v2004 == nil or not v2004) and 1 or v2004, 0.05);
    local v2005, v2006 = multiCount(u1817);
    local v2007 = tonumber(v2005);
    local math_floor_ret = math.floor(v2007 == nil and 1 or (v2007 or 1));
    local math_max_ret2 = math.max(math_floor_ret, 1);
    local v2008 = u1817.mbPersist ~= false;
    local success, result = pcall(blockWorldCF, u1817, u1818, u1819, 0);
    local u2009 = success and result or nil;

    if not u2009 then
        u1819._sparkBaking = nil;

        return nil;
    end;

    local function pivotAtM(p2010) -- Line: 5537
        -- upvalues: blockWorldCF (ref), u1817 (copy), u1818 (copy), u1819 (copy), math_max_ret (copy), u2009 (ref)
        local math_clamp_ret = math.clamp(p2010, 0, math_max_ret);
        local success2, result2 = pcall(blockWorldCF, u1817, u1818, u1819, math_clamp_ret);

        return success2 and result2 and result2 or u2009;
    end;

    local v2011;

    if u1817.mbDetect == true and u1817.name ~= "Suction" then
        v2011 = RaycastParams.new();
        v2011.IgnoreWater = true;
        local v2012 = u119(u1817.mbWhitelist, u1818, u1819);

        if v2012 then
            v2011.FilterType = Enum.RaycastFilterType.Include;
            v2011.FilterDescendantsInstances = v2012;
        else
            v2011.FilterType = Enum.RaycastFilterType.Exclude;
            local v2013 = {};

            if u1819.container then
                v2013[#v2013 + 1] = u1819.container;
            end;

            if u1818.character then
                v2013[#v2013 + 1] = u1818.character;
            end;

            local Effects = workspace:FindFirstChild("Effects");

            if Effects then
                v2013[#v2013 + 1] = Effects;
            end;

            if workspace.CurrentCamera then
                v2013[#v2013 + 1] = workspace.CurrentCamera;
            end;

            v2011.FilterDescendantsInstances = v2013;
        end;
    else
        v2011 = nil;
    end;

    local function contactAt(p2014, p2015) -- Line: 5560
        local Normal = p2014.Normal;
        local v2016 = p2015 - Normal * p2015:Dot(Normal);

        return v2016.Magnitude > 0.0001 and CFrame.lookAt(p2014.Position, p2014.Position + v2016.Unit, Normal) or CFrame.new(p2014.Position);
    end;

    local Random_new_ret = Random.new((blockSeedAuthored(u1817)));
    local v2017 = {};

    if u1817.name == "Ember" then
        local v2018 = tonumber(u1817.emSpeedMin);
        local v2019 = ((v2018 == nil or not v2018) and 180 or v2018) * v2003;
        local v2020 = tonumber(u1817.emSpeedMax);
        local v2021 = ((v2020 == nil or not v2020) and 180 or v2020) * v2003;
        local v2022 = tonumber(u1817.emSpread);
        local v2023 = (v2022 == nil or not v2022) and 45 or v2022;
        local v2024 = tonumber(u1817.emDrag);
        local math_max_ret3 = math.max((v2024 == nil or not v2024) and 2 or v2024, 0);
        local v2025 = tonumber(u1817.emTurb);
        local v2026 = ((v2025 == nil or not v2025) and 450 or v2025) * v2003;
        local v2027 = tonumber(u1817.emTurbSpeed);
        local v2028 = (v2027 == nil or not v2027) and 3 or v2027;
        local v2029 = u1817.emLinkTurb ~= false;
        local v2030 = tonumber(u1817.emSpin);
        local v2031 = (v2030 == nil or not v2030) and 0 or v2030;
        local v2032 = tonumber(u1817.emGravityY);
        local v2033 = ((v2032 == nil or not v2032) and -5 or v2032) * v2003;
        local v2034 = tonumber(u1817.emStop);
        local v2035 = math.max((v2034 == nil or not v2034) and 0.5 or v2034, 0) * v2003;
        local v2036 = tonumber(u1817.emLifeMin);
        local math_max_ret4 = math.max((v2036 == nil or not v2036) and 0.5 or v2036, 0.05);
        local v2037 = tonumber(u1817.emLifeMax);
        local math_max_ret5 = math.max((v2037 == nil or not v2037) and 1.5 or v2037, math_max_ret4);
        local v2038 = (u1817.emLifeMode or "Dynamic") ~= "Manual";

        for i = 1, math_max_ret2 do
            local v2039 = v2006 and (v2006[i] or 0) or 0;
            local v2040;

            if v2006 then
                local math_clamp_ret = math.clamp(v2039, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1817, u1818, u1819, math_clamp_ret);
                v2040 = success2 and result2 and result2 or u2009 or u2009;
            else
                v2040 = u2009;
            end;

            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v2040.UpVector);
            local v2041 = (Random_new_ret:NextNumber() - 0.5) * v2023;
            local math_rad_ret = math.rad(v2041);
            local v2042 = (Random_new_ret:NextNumber() - 0.5) * v2023;
            local math_rad_ret2 = math.rad(v2042);
            local LookVector = (CFrame_lookAt_ret * CFrame.Angles(math_rad_ret, math_rad_ret2, 0)).LookVector;
            local v2043 = Random_new_ret:NextNumber(math.min(v2019, v2021), (math.max(v2019, v2021)));
            local v2044 = LookVector * v2043;
            local Position = v2040.Position;
            local v2045 = Random_new_ret:NextNumber() * 10000;
            local v2046 = Random_new_ret:NextNumber() * 10000;
            local v2047 = Random_new_ret:NextNumber() * 10000;
            local v2048 = Random_new_ret:NextNumber() * 10000;
            local Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), LookVector).Rotation;
            local v2049 = { CFrame.new(Position) * Rotation };
            local v2050;

            if v2038 then
                local math_min_ret = math.min(v2019, v2021);
                local math_max_ret6 = math.max(v2019, v2021);

                if math_max_ret6 - math_min_ret > 0.001 * v2003 then
                    v2050 = math_max_ret4 + (math_max_ret5 - math_max_ret4) * ((v2043 - math_min_ret) / (math_max_ret6 - math_min_ret));
                else
                    v2050 = Random_new_ret:NextNumber(math_max_ret4, math_max_ret5);
                end;
            else
                v2050 = Random_new_ret:NextNumber(math_max_ret4, math_max_ret5);
            end;

            if v2006 then
                if not (v2008 and v2050) then
                    local math_max_ret6 = math.max(math_max_ret - v2039, 0.05);
                    v2050 = math.min(v2050, math_max_ret6);
                end;
            else
                v2050 = math.min(v2050, math_max_ret);
            end;

            local v2051 = 0;
            local v2052 = nil;
            local v2053 = nil;

            while v2051 < v2050 do
                local v2054 = (v2044 + Vector3.new(0, v2033 * 0.016666666666666666, 0)) * math.clamp(1 - math_max_ret3 * 0.016666666666666666, 0, 1);
                v2044 = v2054.Magnitude < v2035 and Vector3.new(0, 0, 0) or v2054;
                local v2055 = v2044.Magnitude / math.max(v2043, 0.001);
                local math_clamp_ret = math.clamp(v2055, 0, 1);
                local v2056;

                if v2029 then
                    v2056 = v2026 * math_clamp_ret or v2026;
                else
                    v2056 = v2026;
                end;

                local v2057 = v2051 * v2028;
                local math_noise_ret = math.noise(v2057, v2045);
                local math_noise_ret2 = math.noise(v2057, v2046);
                local Vector3_new_ret = Vector3.new(math_noise_ret, math_noise_ret2, math.noise(v2057, v2047));
                local v2058 = Position + v2044 * 0.016666666666666666 + Vector3_new_ret * v2056 * 0.016666666666666666;

                if v2011 and (not v2052 and (v2058 - Position).Magnitude > 0.0001) then
                    local v2059 = workspace:Raycast(Position, v2058 - Position, v2011);

                    if v2059 then
                        v2053 = contactAt(v2059, v2044);
                        v2052 = v2051;
                    end;
                end;

                local v2060;

                if v2029 then
                    v2060 = v2031 * math_clamp_ret or v2031;
                else
                    v2060 = v2031;
                end;

                if v2060 > 0.01 then
                    local CFrame_Angles = CFrame.Angles;
                    local v2061 = math.noise(v2051, v2048) * v2060 * 10;
                    local math_rad_ret3 = math.rad(v2061);
                    local v2062 = math.noise(v2051, v2048 + 10) * v2060 * 10;
                    local math_rad_ret4 = math.rad(v2062);
                    local v2063 = math.noise(v2051, v2048 + 20) * v2060 * 10;
                    Rotation = Rotation * CFrame_Angles(math_rad_ret3, math_rad_ret4, (math.rad(v2063)));
                elseif v2044.Magnitude > 0.05 then
                    Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), v2044.Unit).Rotation;
                end;

                v2051 = v2051 + 0.016666666666666666;
                v2049[#v2049 + 1] = CFrame.new(v2058) * Rotation;
                Position = v2058;
            end;

            v2017[i] = {
                snaps = v2049,
                settleT = v2050,
                birth = v2039,
                pv = v2040,
                contactT = v2052,
                contactCF = v2053
            };
        end;
    elseif u1817.name == "Shape" then
        local v2064 = u1817.shKind or "Block";
        local v2065 = u1817.shFill or "Volume";
        local v2066 = tonumber(u1817.shArc);
        local math_clamp_ret = math.clamp((v2066 == nil or not v2066) and 360 or v2066, 1, 360);
        local v2067 = tonumber(u1817.shSizeX);
        local v2068 = math.max((v2067 == nil or not v2067) and 8 or v2067, 0) * v2003;
        local v2069 = tonumber(u1817.shSizeY);
        local v2070 = math.max((v2069 == nil or not v2069) and 2 or v2069, 0) * v2003;
        local v2071 = tonumber(u1817.shSizeZ);
        local v2072 = math.max((v2071 == nil or not v2071) and 8 or v2071, 0) * v2003;
        local v2073 = tonumber(u1817.shSpeedMin);
        local v2074 = ((v2073 == nil or not v2073) and 10 or v2073) * v2003;
        local v2075 = tonumber(u1817.shSpeedMax);
        local v2076 = ((v2075 == nil or not v2075) and 20 or v2075) * v2003;
        local v2077 = tonumber(u1817.shSpread);
        local v2078 = (v2077 == nil or not v2077) and 0 or v2077;
        local v2079 = tonumber(u1817.shLifeMin);
        local math_max_ret3 = math.max((v2079 == nil or not v2079) and 0.5 or v2079, 0.05);
        local v2080 = tonumber(u1817.shLifeMax);
        local math_max_ret4 = math.max((v2080 == nil or not v2080) and 1.5 or v2080, math_max_ret3);
        local v2081 = u1817.shLifeMode or "Block";
        local v2082 = tonumber(u1817.shOffX);
        local v2083 = tonumber(u1817.shOffY);
        local v2084 = tonumber(u1817.shOffZ);
        local v2085 = Vector3.new((v2082 == nil or not v2082) and 0 or v2082, (v2083 == nil or not v2083) and 0 or v2083, (v2084 == nil or not v2084) and 0 or v2084) * v2003;

        for i = 1, math_max_ret2 do
            local v2086;

            if v2065 == "Outline" then
                if v2064 == "Cylinder" then
                    local v2087 = Random_new_ret:NextNumber() * math.rad(math_clamp_ret);
                    local v2088 = math.cos(v2087) * v2068;
                    local v2089 = (Random_new_ret:NextNumber() - 0.5) * v2070;
                    local v2090 = math.sin(v2087) * v2068;
                    v2086 = Vector3.new(v2088, v2089, v2090);
                elseif v2064 == "Triangle" then
                    local v2091 = v2068 * 0.5;
                    local math_sqrt_ret = math.sqrt(v2091 * v2091 + v2072 * v2072);
                    local v2092 = Random_new_ret:NextNumber() * (math_sqrt_ret * 2 + v2068) * (math_clamp_ret / 360);
                    local v2093, v2094;

                    if v2092 < math_sqrt_ret then
                        local v2095 = v2092 / math.max(math_sqrt_ret, 1e-6);
                        v2093 = -v2091 * v2095;
                        v2094 = -v2072 * v2095;
                    elseif v2092 < math_sqrt_ret * 2 then
                        local v2096 = (v2092 - math_sqrt_ret) / math.max(math_sqrt_ret, 1e-6);
                        v2093 = v2091 * v2096;
                        v2094 = -v2072 * v2096;
                    else
                        local v2097 = (v2092 - math_sqrt_ret * 2) / math.max(v2068, 1e-6);
                        v2093 = -v2091 + v2068 * v2097;
                        v2094 = -v2072;
                    end;

                    local v2098 = (Random_new_ret:NextNumber() - 0.5) * v2070;
                    v2086 = Vector3.new(v2093, v2098, v2094);
                else
                    local math_max_ret5 = math.max((v2068 + v2072) * 2, 1e-6);
                    local v2099 = Random_new_ret:NextNumber() * math_max_ret5 * (math_clamp_ret / 360);
                    local v2100, v2101;

                    if v2099 < v2068 then
                        v2100 = v2099 - v2068 * 0.5;
                        v2101 = -v2072 * 0.5;
                    elseif v2099 < v2068 * 2 then
                        v2100 = v2099 - v2068 - v2068 * 0.5;
                        v2101 = v2072 * 0.5;
                    elseif v2099 < v2068 * 2 + v2072 then
                        v2100 = -v2068 * 0.5;
                        v2101 = v2099 - v2068 * 2 - v2072 * 0.5;
                    else
                        v2100 = v2068 * 0.5;
                        v2101 = v2099 - v2068 * 2 - v2072 - v2072 * 0.5;
                    end;

                    local v2102 = (Random_new_ret:NextNumber() - 0.5) * v2070;
                    v2086 = Vector3.new(v2100, v2102, v2101);
                end;
            elseif v2064 == "Cylinder" then
                local v2103 = Random_new_ret:NextNumber();
                local v2104 = v2068 * math.sqrt(v2103);
                local v2105 = Random_new_ret:NextNumber() * 3.141592653589793 * 2;
                local v2106 = math.cos(v2105) * v2104;
                local v2107 = (Random_new_ret:NextNumber() - 0.5) * v2070;
                local v2108 = math.sin(v2105) * v2104;
                v2086 = Vector3.new(v2106, v2107, v2108);
            elseif v2064 == "Triangle" then
                local v2109 = Random_new_ret:NextNumber();
                local math_sqrt_ret = math.sqrt(v2109);
                local v2110 = (Random_new_ret:NextNumber() * 2 - 1) * (0.5 * v2068 * math_sqrt_ret);
                local v2111 = (Random_new_ret:NextNumber() - 0.5) * v2070;
                v2086 = Vector3.new(v2110, v2111, -math_sqrt_ret * v2072);
            else
                local v2112 = (Random_new_ret:NextNumber() - 0.5) * v2068;
                local v2113 = (Random_new_ret:NextNumber() - 0.5) * v2070;
                local v2114 = (Random_new_ret:NextNumber() - 0.5) * v2072;
                v2086 = Vector3.new(v2112, v2113, v2114);
            end;

            local v2115 = v2006 and (v2006[i] or 0) or 0;
            local v2116;

            if v2006 then
                local math_clamp_ret2 = math.clamp(v2115, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1817, u1818, u1819, math_clamp_ret2);
                v2116 = success2 and result2 and result2 or u2009 or u2009;
            else
                v2116 = u2009;
            end;

            local Position = (v2116 * CFrame.new(v2086 + v2085)).Position;
            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v2116.UpVector);
            local v2117 = (Random_new_ret:NextNumber() - 0.5) * v2078;
            local math_rad_ret = math.rad(v2117);
            local v2118 = (Random_new_ret:NextNumber() - 0.5) * v2078;
            local math_rad_ret2 = math.rad(v2118);
            local LookVector = (CFrame_lookAt_ret * CFrame.Angles(math_rad_ret, math_rad_ret2, 0)).LookVector;
            local v2119 = Random_new_ret:NextNumber(math.min(v2074, v2076), (math.max(v2074, v2076)));
            local v2120;

            if v2081 == "Random" then
                v2120 = Random_new_ret:NextNumber(math_max_ret3, math_max_ret4);
            elseif v2081 == "Dynamic" then
                local math_min_ret = math.min(v2074, v2076);
                local math_max_ret5 = math.max(v2074, v2076);

                if math_max_ret5 - math_min_ret > 0.001 * v2003 then
                    v2120 = math_max_ret3 + (math_max_ret4 - math_max_ret3) * ((v2119 - math_min_ret) / (math_max_ret5 - math_min_ret));
                else
                    v2120 = Random_new_ret:NextNumber(math_max_ret3, math_max_ret4);
                end;
            else
                v2120 = math_max_ret;
            end;

            if v2006 then
                if v2081 == "Block" then
                    v2120 = math.max(math_max_ret - v2115, 0.05);
                elseif not v2008 then
                    local math_max_ret5 = math.max(math_max_ret - v2115, 0.05);
                    v2120 = math.min(v2120, math_max_ret5);
                end;
            else
                v2120 = math.min(v2120, math_max_ret);
            end;

            local v2121 = nil;
            local v2122 = nil;

            if v2011 then
                local v2123 = workspace:Raycast(Position, LookVector * v2119 * v2120, v2011);

                if v2123 then
                    v2121 = (v2123.Position - Position).Magnitude / math.max(v2119, 0.001);
                    v2122 = contactAt(v2123, LookVector);
                end;
            end;

            local Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), LookVector).Rotation;
            local v2124 = math.ceil(v2120 * 60) + 1;
            local v2125 = {};

            for i2 = 1, math.max(2, v2124) do
                v2125[i2] = CFrame.new(Position + LookVector * v2119 * ((i2 - 1) / 60)) * Rotation;
                local _ = i2;
            end;

            v2017[i] = {
                snaps = v2125,
                settleT = v2120,
                birth = v2115,
                pv = v2116,
                contactT = v2121,
                contactCF = v2122
            };
        end;
    else
        local v2126 = tonumber(u1817.suInnerR);
        local v2127 = math.max((v2126 == nil or not v2126) and 6 or v2126, 0) * v2003;
        local v2128 = tonumber(u1817.suOuterR);
        local math_max_ret3 = math.max(((v2128 == nil or not v2128) and 20 or v2128) * v2003, v2127 + 0.05 * v2003);
        local v2129 = tonumber(u1817.suPull);
        local v2130 = math.max((v2129 == nil or not v2129) and 60 or v2129, 0) * v2003;
        local v2131 = tonumber(u1817.suSwirl);
        local v2132 = (v2131 == nil or not v2131) and 90 or v2131;
        local v2133 = tonumber(u1817.suDrag);
        local math_max_ret4 = math.max((v2133 == nil or not v2133) and 0.5 or v2133, 0);
        local v2134 = tonumber(u1817.suHeight);
        local v2135 = math.max((v2134 == nil or not v2134) and 0 or v2134, 0) * v2003;
        local v2136 = tonumber(u1817.suKillR);
        local v2137 = math.max((v2136 == nil or not v2136) and 1.5 or v2136, 0.1) * v2003;

        for i = 1, math_max_ret2 do
            local v2138 = v2006 and (v2006[i] or 0) or 0;
            local v2139;

            if v2006 then
                local math_clamp_ret = math.clamp(v2138, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1817, u1818, u1819, math_clamp_ret);
                v2139 = success2 and result2 and result2 or u2009 or u2009;
            else
                v2139 = u2009;
            end;

            local Position = v2139.Position;
            local v2140 = Random_new_ret:NextNumber() * 3.141592653589793 * 2;
            local v2141 = Random_new_ret:NextNumber(v2127 * v2127, math_max_ret3 * math_max_ret3);
            local math_sqrt_ret = math.sqrt(v2141);
            local v2142 = v2139.RightVector * math.cos(v2140) + v2139.LookVector * math.sin(v2140);
            local v2143 = Position + v2142 * math_sqrt_ret + v2139.UpVector * (Random_new_ret:NextNumber() * v2135);
            local v2144 = v2139.UpVector:Cross(v2142) * (math.rad(v2132) * math_sqrt_ret);
            local Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), v2144.Magnitude > 0.0001 and v2144.Unit or -v2142).Rotation;
            local v2145 = { CFrame.new(v2143) * Rotation };
            local v2146;

            if v2006 and not (v2008 and math_max_ret) then
                v2146 = math.max(math_max_ret - v2138, 0.05) or math_max_ret;
            else
                v2146 = math_max_ret;
            end;

            local v2147 = v2146;
            local v2148 = 0;

            while true do
                if v2148 >= v2146 then
                    v2148 = v2147;
                    break;
                end;

                local v2149 = Position - v2143;

                if v2149.Magnitude <= v2137 then
                    break;
                end;

                v2144 = (v2144 + v2149.Unit * v2130 * 0.016666666666666666) * math.clamp(1 - math_max_ret4 * 0.016666666666666666, 0, 1);
                v2143 = v2143 + v2144 * 0.016666666666666666;

                if v2144.Magnitude > 0.05 then
                    Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), v2144.Unit).Rotation;
                end;

                v2148 = v2148 + 0.016666666666666666;
                v2145[#v2145 + 1] = CFrame.new(v2143) * Rotation;
            end;

            v2017[i] = {
                snaps = v2145,
                settleT = v2148,
                birth = v2138,
                pv = v2139
            };
        end;
    end;

    for _, v in pairs(v2017) do
        v.relPv = true;
    end;

    local v2150 = {
        paths = v2017,
        count = math_max_ret2,
        births = v2006
    };
    u1819.sparkCache[u1817] = v2150;
    u1819._sparkBaking = nil;

    return v2150;
end;

local function castIgnore(p2151, p2152) -- Line: 5923
    local v2153 = {};

    if p2152 and p2152.container then
        v2153[#v2153 + 1] = p2152.container;
    end;

    if p2151 and p2151.character then
        v2153[#v2153 + 1] = p2151.character;
    end;

    if workspace.CurrentCamera then
        v2153[#v2153 + 1] = workspace.CurrentCamera;
    end;

    for _, v in ipairs({ "Live", "Thrown" }) do
        local v2154 = workspace:FindFirstChild(v);

        if v2154 then
            v2153[#v2153 + 1] = v2154;
        end;
    end;

    return v2153;
end;

local function bakeOriginPath(p2155, p2156, p2157, p2158, p2159) -- Line: 5938
    -- upvalues: blockWorldCF (copy)
    local math_max_ret = math.max(0.08, p2158 / (p2159 or 40));
    local v2160 = 0;
    local v2161 = {};

    while v2160 <= p2158 + 0.001 do
        local success, result = pcall(blockWorldCF, p2155, p2156, p2157, v2160);

        if success and result then
            v2161[#v2161 + 1] = {
                t = v2160,
                pos = result.Position,
                look = result.LookVector,
                up = result.UpVector
            };
        end;

        v2160 = v2160 + math_max_ret;
    end;

    return v2161;
end;

local function glowColorOf(p2162, p2163) -- Line: 5952
    if p2162[p2163 .. "GlowStart"] ~= true and p2162.glowStart ~= true then
        return nil;
    end;

    local v2164 = p2162[p2163 .. "GlowColorG"] or (p2162.glowColorG or 64);
    local v2165 = p2162[p2163 .. "GlowColorB"] or (p2162.glowColorB or 32);
    local Color3_fromRGB = Color3.fromRGB;
    local v2166 = tonumber(p2162[p2163 .. "GlowColorR"] or (p2162.glowColorR or 255));
    local math_clamp_ret = math.clamp((v2166 == nil or not v2166) and 255 or v2166, 0, 255);
    local v2167 = tonumber(v2164);
    local math_clamp_ret2 = math.clamp((v2167 == nil or not v2167) and 64 or v2167, 0, 255);
    local v2168 = tonumber(v2165);

    return Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2168 == nil or not v2168) and 32 or v2168, 0, 255)));
end;

local u2169 = { "rtPattern", "rtSpacing", "rtSpacingRnd", "rtSideAngle", "rtSideOffset", "rtSideJitter", "rtAlongJitter", "rtWiden", "rtWidenDist", "rtAxisRnd", "rtEmbedMin", "rtEmbedMax", "rtPopTime", "rtMidChance", "rtMidEvery", "rtMidSizeMin", "rtMidSizeMax", "rtEndMode", "rtChunkSizeMin", "rtChunkSizeMax", "rtChunkSideMin", "rtChunkSideMax", "rtChunkUpMin", "rtChunkUpMax", "rtChunkLife", "rtSmokeLifeMin", "rtSmokeLifeMax", "rtSmokeSpeed", "rtSmokeSizeMin", "rtSmokeSizeMax", "rtSmokeEmit", "rtSmokeTemplate", "rtPuffEvery", "rtPuffEmit", "rtCullDist", "rtMaxRows" };

local function buildModuleConfig(u2170, p2171, u2172, u2173, p2174) -- Line: 5963
    -- upvalues: blockWorldCF (copy), contactScaleOf (copy), u119 (ref), castIgnore (copy), bakeOriginPath (copy), u57 (copy), emitCount (copy), glowColorOf (copy), u2169 (copy), u90 (copy), warnOnce (copy)
    local v2175 = p2171 and (p2171.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local name = u2170.name;
    local v2176 = u2173.scale or 1;
    local __evOwner = u2170.__evOwner;
    local referenceTarget = u2170.referenceTarget;
    local v2177 = type(__evOwner) == "table" and (__evOwner.name == "Bullet" and __evOwner.buCrawl == true or __evOwner.name == "Interval") and (referenceTarget == nil or type(referenceTarget) == "table" and referenceTarget.path == "__anchor__") and true or nil;

    local function probeLift(p2178, p2179) -- Line: 5973
        -- upvalues: u2173 (copy), blockWorldCF (ref), u2170 (copy), u2172 (copy)
        local v2180 = u2173.scale or 1;

        if v2180 <= 1 or (typeof(p2178) ~= "CFrame" or p2179 == nil) then
            return p2178;
        end;

        u2173.scale = 1;
        local success, result = pcall(blockWorldCF, u2170, u2172, u2173, p2179);
        u2173.scale = v2180;

        if success and (typeof(result) == "CFrame" and result.Position.Y > p2178.Position.Y) then
            return p2178 + Vector3.new(0, result.Position.Y - p2178.Position.Y, 0);
        end;

        return p2178;
    end;

    if name == "Surface Strip" then
        local v2181 = {
            Forward = true,
            Fields = u2170,
            Origin = p2171 or CFrame.new(v2175),
            Scale = contactScaleOf(u2170, u2172, u2173),
            castScale = v2176,
            Whitelist = u119(u2170.ssWhitelist, u2172, u2173),
            Ignore = castIgnore(u2172, u2173),
            CastShadow = u2170.mdShadows == true,
            Parent = workspace:FindFirstChild("Effects") or workspace:FindFirstChild("Thrown") or (u2173 and u2173.container or workspace),
            Seed = Random.new():NextInteger(1, 2000000000)
        };

        if u2170.ssMode ~= "Arm" then
            local v2182 = tonumber(u2170.duration);
            v2181.OriginPath = bakeOriginPath(u2170, u2172, u2173, (math.max((v2182 == nil or not v2182) and 1 or v2182, 0.05)));
        end;

        return v2181;
    end;

    if name == "FlyingRocks" then
        local v2183;

        if u2170.frUseAmountRange == true then
            v2183 = nil;
        else
            local v2184 = tonumber(u2170.frAmount);
            v2183 = (v2184 == nil or not v2184) and 6 or v2184;
        end;

        local v2185 = {
            Origin = p2171 or CFrame.new(v2175),
            Direction = u2170.frDirection or "Up",
            Amount = v2183
        };
        local v2186;

        if u2170.frUseAmountRange == true then
            local v2187 = tonumber(u2170.frAmountMin);
            v2186 = v2187 == nil and 2 or (v2187 or 2) or nil;
        else
            v2186 = nil;
        end;

        v2185.AmountMin = v2186;
        local v2188;

        if u2170.frUseAmountRange == true then
            local v2189 = tonumber(u2170.frAmountMax);
            v2188 = v2189 == nil and 4 or (v2189 or 4) or nil;
        else
            v2188 = nil;
        end;

        v2185.AmountMax = v2188;
        local v2190 = tonumber(u2170.frMinSize);
        v2185.MinSize = v2190 == nil and 0.5 or (v2190 or 0.5);
        local v2191 = tonumber(u2170.frMaxSize);
        v2185.MaxSize = v2191 == nil and 1 or (v2191 or 1);
        v2185.ShapeMode = u2170.frShapeMode or "Random";
        local v2192 = tonumber(u2170.frSpeedMin);
        v2185.SpeedMin = v2192 == nil and 30 or (v2192 or 30);
        local v2193 = tonumber(u2170.frSpeedMax);
        v2185.SpeedMax = v2193 == nil and 60 or (v2193 or 60);
        local v2194 = tonumber(u2170.frVelYMin);
        v2185.VelocityYMin = v2194 == nil and 0 or (v2194 or 0);
        local frVelYMax = u2170.frVelYMax;
        local v2195 = tonumber(u2170.frVelYMin);
        local v2196 = v2195 == nil and 0 or (v2195 or 0);
        local v2197 = tonumber(frVelYMax);

        if v2197 ~= nil and v2197 then
            v2196 = v2197;
        end;

        v2185.VelocityYMax = v2196;
        local v2198 = tonumber(u2170.frSpreadAngle);
        v2185.SpreadAngle = v2198 == nil and 45 or (v2198 or 45);
        local v2199 = tonumber(u2170.frLifetime);
        v2185.Lifetime = v2199 == nil and 1 or (v2199 or 1);
        local v2200 = tonumber(u2170.frFadeTime);
        v2185.FadeTime = v2200 == nil and 0.35 or (v2200 or 0.35);
        local v2201 = tonumber(u2170.frGravity);
        v2185.Gravity = (v2201 == nil and 0 or (v2201 or 0)) > 0 and u2170.frGravity or workspace.Gravity;
        local v2202 = tonumber(u2170.frDrag);
        v2185.Drag = v2202 == nil and 0.2 or (v2202 or 0.2);
        local v2203 = tonumber(u2170.frBounciness);
        v2185.Bounciness = v2203 == nil and 0.25 or (v2203 or 0.25);
        local v2204 = tonumber(u2170.frFriction);
        v2185.Friction = v2204 == nil and 0.2 or (v2204 or 0.2);
        local v2205 = tonumber(u2170.frMaxBounces);
        v2185.MaxBounces = v2205 == nil and 5 or (v2205 or 5);
        local v2206 = tonumber(u2170.frMinSpeed);
        v2185.MinSpeed = v2206 == nil and 1.2 or (v2206 or 1.2);
        v2185.LandSide = u2170.frLandSide or "right";
        v2185.Whitelist = u119(u2170.frWhitelist, u2172, u2173);
        v2185.Ignore = castIgnore(u2172, u2173);
        v2185.GlowStart = u2170.frGlowStart == true;
        local v2207;

        if u2170.frGlowStart == true then
            local Color3_fromRGB = Color3.fromRGB;
            local v2208 = tonumber(u2170.frGlowColorR);
            local math_clamp_ret = math.clamp(v2208 == nil and 255 or (v2208 or 255), 0, 255);
            local v2209 = tonumber(u2170.frGlowColorG);
            local math_clamp_ret2 = math.clamp((v2209 == nil or not v2209) and 64 or v2209, 0, 255);
            local v2210 = tonumber(u2170.frGlowColorB);
            v2207 = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2210 == nil or not v2210) and 32 or v2210, 0, 255))) or nil;
        else
            v2207 = nil;
        end;

        v2185.GlowColor = v2207;
        local v2211 = tonumber(u2170.frGlowTweenMin);
        v2185.GlowTweenMin = v2211 == nil and 1.2 or (v2211 or 1.2);
        local v2212 = tonumber(u2170.frGlowTweenMax);
        v2185.GlowTweenMax = v2212 == nil and 1.5 or (v2212 or 1.5);
        v2185.Ash = u2170.frAsh == true;
        v2185.GlowOverlay = u2170.frGlowOverlay == true;
        v2185.Parent = u2173.container;
        v2185.DestroyOnLand = u2170.frDestroyOnLand == true;
        v2185.CastShadow = u2170.mdShadows == true;
        v2185.Seed = Random.new():NextInteger(1, 2000000000);
        v2185.SurfaceMode = v2177;
        local frGravityTrack = u2170.frGravityTrack;
        local v2213;

        if type(frGravityTrack) == "table" and frGravityTrack.animated == true then
            v2213 = u57.sorted(frGravityTrack) or nil;
        else
            v2213 = nil;
        end;

        if v2213 then
            local v2214 = tonumber(v2213[#v2213].t);
            local math_max_ret = math.max(0, (v2214 == nil or not v2214) and 0 or v2214);
            local math_max_ret2 = math.max(0.03333333333333333, math_max_ret / 600);
            local v2215 = 0;
            local v2216 = {};

            while true do
                local v2217 = tonumber(u57.eval(frGravityTrack, v2215));

                if v2217 then
                    v2216[#v2216 + 1] = {
                        t = v2215,
                        g = v2217
                    };
                end;

                if math_max_ret <= v2215 then
                    break;
                end;

                v2215 = math.min(v2215 + math_max_ret2, math_max_ret);
            end;

            if #v2216 > 0 then
                v2185.GravityPath = v2216;
            end;
        end;

        if u2170.frContinuous == true then
            v2185.Continuous = true;
            local v2218 = tonumber(u2170.duration);
            v2185.Duration = v2218 == nil and 1 or (v2218 or 1);
            local v2219 = tonumber(u2170.frRate);
            v2185.EmitRate = v2219 == nil and 10 or (v2219 or 10);
            local v2220 = tonumber(u2170.frPerTick);
            local math_floor_ret = math.floor((v2220 == nil or not v2220) and 2 or v2220);
            v2185.PerTick = math.max(1, math_floor_ret);
            v2185.OriginPath = bakeOriginPath(u2170, u2172, u2173, v2185.Duration);
        end;

        if v2176 ~= 1 then
            v2185.MinSize = v2185.MinSize * v2176;
            v2185.MaxSize = v2185.MaxSize * v2176;
            v2185.SpeedMin = v2185.SpeedMin * v2176;
            v2185.SpeedMax = v2185.SpeedMax * v2176;
            v2185.VelocityYMin = v2185.VelocityYMin * v2176;
            v2185.VelocityYMax = v2185.VelocityYMax * v2176;
            local workspace_Gravity = workspace.Gravity;
            local v2221 = tonumber(v2185.Gravity);

            if v2221 ~= nil then
                workspace_Gravity = v2221 or workspace_Gravity;
            end;

            v2185.Gravity = workspace_Gravity * v2176;

            if v2185.GravityPath then
                for _, v in ipairs(v2185.GravityPath) do
                    v.g = v.g * v2176;
                end;
            end;

            v2185.MinSpeed = v2185.MinSpeed * v2176;

            if v2176 > 1 and p2174 ~= nil then
                v2185.Origin = probeLift(v2185.Origin, p2174);

                if v2185.OriginPath then
                    u2173.scale = 1;
                    local success, result = pcall(bakeOriginPath, u2170, u2172, u2173, v2185.Duration);
                    u2173.scale = v2176;

                    if success and type(result) == "table" then
                        for i, v in ipairs(v2185.OriginPath) do
                            local v2222 = result[i];

                            if v2222 and (v2222.t == v.t and v2222.pos.Y > v.pos.Y) then
                                v.pos = Vector3.new(v.pos.X, v2222.pos.Y, v.pos.Z);
                            end;
                        end;
                    end;
                end;
            end;
        end;

        for _, v in ipairs({ "Amount", "AmountMin", "AmountMax", "PerTick" }) do
            if v2185[v] then
                v2185[v] = emitCount(v2185[v], u2173);
            end;
        end;

        return v2185;
    end;

    if name == "Crater" then
        local v2223 = {
            nosound = true,
            refPos = v2175,
            refUp = p2171 and (p2171.UpVector or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0)
        };
        local v2224 = tonumber(u2170.rayDistance);
        v2223.rayDistance = v2224 == nil and 14 or (v2224 or 14);
        v2223.refCF = p2171;
        v2223.arc = u2170.craterArc;
        v2223.arcRotation = u2170.craterArcRot;
        v2223.tiltMin = u2170.craterTiltMin;
        v2223.tiltMax = u2170.craterTiltMax;
        v2223.amount = u2170.amount;
        v2223.size = u2170.size;
        v2223.sizemult = u2170.sizemult;
        v2223.riseSpeed = u2170.riseSpeed;
        v2223.debrisLifetime = u2170.debrisLifetime;
        v2223.glowStart = u2170.glowStart == true;
        v2223.glowColor = glowColorOf(u2170, "");
        local v2225 = tonumber(u2170.glowTweenMin);
        v2223.glowTweenMin = v2225 == nil and 1.2 or (v2225 or 1.2);
        local v2226 = tonumber(u2170.glowTweenMax);
        v2223.glowTweenMax = v2226 == nil and 1.5 or (v2226 or 1.5);
        v2223.ash = u2170.ash == true;
        v2223.glowOverlay = u2170.glowOverlay == true;
        v2223.Whitelist = u119(u2170.craterWhitelist, u2172, u2173);
        v2223.Ignore = castIgnore(u2172, u2173);
        v2223.castShadow = u2170.mdShadows == true;
        v2223.Seed = Random.new():NextInteger(1, 2000000000);

        if v2176 ~= 1 then
            v2223.rayDistance = v2223.rayDistance * math.max(v2176, 1);
            local v2227 = tonumber(u2170.sizemult);
            v2223.sizemult = (v2227 == nil and 2.75 or (v2227 or 2.75)) * v2176;
            v2223.castScale = v2176;

            if v2176 > 1 and (p2174 ~= nil and p2171) then
                v2223.refPos = probeLift(p2171, p2174).Position;
            end;
        end;

        return v2223;
    end;

    if name == "Split Rocks" then
        local v2228 = {
            refCF = p2171,
            refPos = v2175
        };
        local v2229 = tonumber(u2170.rayDistance);
        v2228.rayDistance = v2229 == nil and 15 or (v2229 or 15);
        v2228.between = u2170.srBetween;
        v2228.distance = u2170.srDistance;
        v2228.sideInc = u2170.srSideInc;
        v2228.inc = u2170.srInc;
        v2228.angle = u2170.srAngle;
        v2228.angleRnd = u2170.srAngleRnd;
        v2228.iterInc = u2170.srIterInc;
        v2228.iterMax = u2170.srIterMax;
        v2228.maxScale = u2170.srMaxScale;
        v2228.wave = u2170.srWave ~= false;
        v2228.waveStep = u2170.srWaveStep;
        v2228.Crawl = u2170.srCrawl == true and true or nil;
        v2228.scale = u2170.size;
        local v2230 = tonumber(u2170.debrisLifetime);
        v2228.time = v2230 == nil and 4 or (v2230 or 4);
        v2228.riseSpeed = u2170.riseSpeed;
        v2228.glowStart = u2170.glowStart == true;
        v2228.glowColor = glowColorOf(u2170, "");
        local v2231 = tonumber(u2170.glowTweenMin);
        v2228.glowTweenMin = v2231 == nil and 1.2 or (v2231 or 1.2);
        local v2232 = tonumber(u2170.glowTweenMax);
        v2228.glowTweenMax = v2232 == nil and 1.5 or (v2232 or 1.5);
        v2228.ash = u2170.ash == true;
        v2228.glowOverlay = u2170.glowOverlay == true;
        v2228.Whitelist = u119(u2170.craterWhitelist, u2172, u2173);
        v2228.Ignore = castIgnore(u2172, u2173);
        v2228.Seed = Random.new():NextInteger(1, 2000000000);
        v2228.SurfaceMode = v2177;
        v2228.castShadow = u2170.mdShadows == true;

        if v2176 ~= 1 then
            v2228.rayDistance = v2228.rayDistance * math.max(v2176, 1);
            local v2233 = tonumber(u2170.srBetween);
            v2228.between = (v2233 == nil and 3 or (v2233 or 3)) * v2176;
            local v2234 = tonumber(u2170.srSideInc);
            v2228.sideInc = (v2234 == nil and 0.1 or (v2234 or 0.1)) * v2176;
            local v2235 = tonumber(u2170.size);
            v2228.scale = (v2235 == nil and 1 or (v2235 or 1)) * v2176;
            local v2236 = tonumber(u2170.srMaxScale);
            v2228.maxScale = (v2236 == nil and 4 or (v2236 or 4)) * v2176;
            local v2237 = tonumber(u2170.srAngleRnd);
            v2228.angleRnd = (v2237 == nil and 2.5 or (v2237 or 2.5)) / v2176;
            v2228.castScale = v2176;

            if v2176 > 1 and (p2174 ~= nil and p2171) then
                local v2238 = probeLift(p2171, p2174);
                v2228.refCF = v2238;
                v2228.refPos = v2238.Position;
            end;
        end;

        return v2228;
    end;

    if name == "RockTrail" then
        local v2239 = tonumber(u2170.duration);
        local u2240 = (v2239 == nil or not v2239) and 1 or v2239;
        local math_max_ret = math.max(0.08, u2240 / 40);
        local v2241 = 0;
        local u2242 = {};

        while true do
            if v2241 > u2240 + 0.001 then
                local u2243 = {};

                for i, v in ipairs(u2242) do
                    u2243[i] = {
                        rayDepth = v.rayDepth,
                        scatter = v.scatter,
                        sizeMin = v.sizeMin,
                        sizeMax = v.sizeMax,
                        smokeScale = v.smokeScale
                    };
                end;

                local u2244 = 1;
                local u2245 = nil;

                local function syncProps() -- Line: 6218
                    -- upvalues: u2173 (copy), u2244 (ref), u2242 (copy), u2243 (copy), u2245 (ref)
                    local v2246 = u2173.scale or 1;

                    if v2246 == u2244 then
                        return;
                    end;

                    u2244 = v2246;
                    local math_max_ret2 = math.max(v2246, 1);

                    for i, v in ipairs(u2242) do
                        local v2247 = u2243[i];
                        v.rayDepth = v2247.rayDepth * math_max_ret2;
                        v.scatter = v2247.scatter * v2246;
                        v.sizeMin = v2247.sizeMin * v2246;
                        v.sizeMax = v2247.sizeMax * v2246;
                        v.smokeScale = v2247.smokeScale * v2246;
                    end;

                    if u2245 then
                        if v2246 ~= 1 then
                            u2245.castScale = v2246;

                            return;
                        end;

                        u2245.castScale = nil;
                    end;
                end;

                syncProps();
                local v2257 = {
                    GetOrigin = function() -- Line: 6240, Name: GetOrigin
                        -- upvalues: u2170 (copy), u2173 (copy), u2240 (copy), probeLift (copy), blockWorldCF (ref), u2172 (copy)
                        local v2248 = u2170;
                        local v2249 = u2173;
                        local v2250;

                        if v2249.localOf then
                            v2250 = v2249.localOf(v2248);
                        else
                            v2250 = (v2249.clock or 0) - (v2248.time or 0);
                        end;

                        local math_clamp_ret = math.clamp(v2250, 0, u2240);

                        return probeLift(blockWorldCF(u2170, u2172, u2173, math_clamp_ret), math_clamp_ret);
                    end,

                    GetTime = function() -- Line: 6257, Name: GetTime
                        -- upvalues: syncProps (copy), u2173 (copy), u2170 (copy)
                        syncProps();

                        if u2173.stoppedAt then
                            local v2251 = u2170;
                            local v2252 = u2173;
                            local v2253;

                            if v2252.localOf then
                                v2253 = v2252.localOf(v2251);
                            else
                                v2253 = (v2252.clock or 0) - (v2251.time or 0);
                            end;

                            return math.max(v2253, 0) + (os.clock() - u2173.stoppedAt);
                        end;

                        local v2254 = u2170;
                        local v2255 = u2173;
                        local v2256;

                        if v2255.localOf then
                            v2256 = v2255.localOf(v2254);
                        else
                            v2256 = (v2255.clock or 0) - (v2254.time or 0);
                        end;

                        return math.max(v2256, 0);
                    end,

                    OriginPath = bakeOriginPath(u2170, u2172, u2173, u2240),
                    PropsPath = u2242,
                    Duration = u2240,
                    SurfaceMode = v2177
                };
                local v2258 = tonumber(u2170.rtRate);
                v2257.Rate = (v2258 == nil or not v2258) and 60 or v2258;
                local v2259 = tonumber(u2170.rtRayDepth);
                v2257.RayDepth = (v2259 == nil or not v2259) and 7 or v2259;
                local v2260 = tonumber(u2170.rtScatter);
                v2257.Scatter = (v2260 == nil or not v2260) and 3 or v2260;
                local v2261 = tonumber(u2170.rtSizeMin);
                v2257.SizeMin = (v2261 == nil or not v2261) and 0.6 or v2261;
                local v2262 = tonumber(u2170.rtSizeMax);
                v2257.SizeMax = (v2262 == nil or not v2262) and 2 or v2262;
                local v2263 = tonumber(u2170.rtPopChance);
                v2257.PopChance = (v2263 == nil or not v2263) and 0.5 or v2263;
                local v2264 = tonumber(u2170.rtSmokeChance);
                v2257.SmokeChance = (v2264 == nil or not v2264) and 0.33 or v2264;
                local v2265 = tonumber(u2170.rtSmokeScale);
                v2257.SmokeScale = (v2265 == nil or not v2265) and 1 or v2265;
                local v2266 = tonumber(u2170.rtLingerMin);
                v2257.LingerMin = (v2266 == nil or not v2266) and 5 or v2266;
                local v2267 = tonumber(u2170.rtLingerMax);
                v2257.LingerMax = (v2267 == nil or not v2267) and 8 or v2267;
                v2257.Whitelist = u119(u2170.rtWhitelist, u2172, u2173);
                v2257.Ignore = castIgnore(u2172, u2173);
                v2257.CastShadow = u2170.mdShadows == true;
                v2257.Parent = workspace:FindFirstChild("Effects") or workspace:FindFirstChild("Thrown") or (u2173 and u2173.container or workspace);
                v2257.Seed = Random.new():NextInteger(1, 2000000000);
                u2245 = v2257;

                if u2170.rtPattern == "Sides" then
                    for _, v in ipairs(u2169) do
                        local v2268 = u2170[v];

                        if v2268 ~= nil then
                            u2245[v:sub(3)] = v2268;
                        end;
                    end;
                end;

                if v2176 ~= 1 then
                    u2245.RayDepth = u2245.RayDepth * math.max(v2176, 1);
                    u2245.Scatter = u2245.Scatter * v2176;
                    u2245.SizeMin = u2245.SizeMin * v2176;
                    u2245.SizeMax = u2245.SizeMax * v2176;
                    u2245.SmokeScale = u2245.SmokeScale * v2176;
                    u2245.castScale = v2176;
                end;

                return u2245;
            end;

            local v2269 = {
                t = v2241
            };
            local rtRateTrack = u2170.rtRateTrack;
            local v2270;

            if rtRateTrack and rtRateTrack.animated then
                v2270 = u57.eval(rtRateTrack, v2241);

                if v2270 == nil then
                    v2270 = u2170.rtRate;
                end;
            else
                v2270 = u2170.rtRate;
            end;

            local v2271 = tonumber(v2270);
            v2269.rate = (v2271 == nil or not v2271) and 60 or v2271;
            local rtRayDepthTrack = u2170.rtRayDepthTrack;
            local v2272;

            if rtRayDepthTrack and rtRayDepthTrack.animated then
                v2272 = u57.eval(rtRayDepthTrack, v2241);

                if v2272 == nil then
                    v2272 = u2170.rtRayDepth;
                end;
            else
                v2272 = u2170.rtRayDepth;
            end;

            local v2273 = tonumber(v2272);
            v2269.rayDepth = (v2273 == nil or not v2273) and 7 or v2273;
            local rtScatterTrack = u2170.rtScatterTrack;
            local v2274;

            if rtScatterTrack and rtScatterTrack.animated then
                v2274 = u57.eval(rtScatterTrack, v2241);

                if v2274 == nil then
                    v2274 = u2170.rtScatter;
                end;
            else
                v2274 = u2170.rtScatter;
            end;

            local v2275 = tonumber(v2274);
            v2269.scatter = (v2275 == nil or not v2275) and 3 or v2275;
            local rtSizeMinTrack = u2170.rtSizeMinTrack;
            local v2276;

            if rtSizeMinTrack and rtSizeMinTrack.animated then
                v2276 = u57.eval(rtSizeMinTrack, v2241);

                if v2276 == nil then
                    v2276 = u2170.rtSizeMin;
                end;
            else
                v2276 = u2170.rtSizeMin;
            end;

            local v2277 = tonumber(v2276);
            v2269.sizeMin = (v2277 == nil or not v2277) and 0.6 or v2277;
            local rtSizeMaxTrack = u2170.rtSizeMaxTrack;
            local v2278;

            if rtSizeMaxTrack and rtSizeMaxTrack.animated then
                v2278 = u57.eval(rtSizeMaxTrack, v2241);

                if v2278 == nil then
                    v2278 = u2170.rtSizeMax;
                end;
            else
                v2278 = u2170.rtSizeMax;
            end;

            local v2279 = tonumber(v2278);
            v2269.sizeMax = (v2279 == nil or not v2279) and 2 or v2279;
            local rtPopChanceTrack = u2170.rtPopChanceTrack;
            local v2280;

            if rtPopChanceTrack and rtPopChanceTrack.animated then
                v2280 = u57.eval(rtPopChanceTrack, v2241);

                if v2280 == nil then
                    v2280 = u2170.rtPopChance;
                end;
            else
                v2280 = u2170.rtPopChance;
            end;

            local v2281 = tonumber(v2280);
            v2269.popChance = (v2281 == nil or not v2281) and 0.5 or v2281;
            local rtSmokeChanceTrack = u2170.rtSmokeChanceTrack;
            local v2282;

            if rtSmokeChanceTrack and rtSmokeChanceTrack.animated then
                v2282 = u57.eval(rtSmokeChanceTrack, v2241);

                if v2282 == nil then
                    v2282 = u2170.rtSmokeChance;
                end;
            else
                v2282 = u2170.rtSmokeChance;
            end;

            local v2283 = tonumber(v2282);
            v2269.smokeChance = (v2283 == nil or not v2283) and 0.33 or v2283;
            local rtSmokeScaleTrack = u2170.rtSmokeScaleTrack;
            local v2284;

            if rtSmokeScaleTrack and rtSmokeScaleTrack.animated then
                v2284 = u57.eval(rtSmokeScaleTrack, v2241);

                if v2284 == nil then
                    v2284 = u2170.rtSmokeScale;
                end;
            else
                v2284 = u2170.rtSmokeScale;
            end;

            local v2285 = tonumber(v2284);
            v2269.smokeScale = (v2285 == nil or not v2285) and 1 or v2285;
            local rtLingerMinTrack = u2170.rtLingerMinTrack;
            local v2286;

            if rtLingerMinTrack and rtLingerMinTrack.animated then
                v2286 = u57.eval(rtLingerMinTrack, v2241);

                if v2286 == nil then
                    v2286 = u2170.rtLingerMin;
                end;
            else
                v2286 = u2170.rtLingerMin;
            end;

            local v2287 = tonumber(v2286);
            v2269.lingerMin = (v2287 == nil or not v2287) and 5 or v2287;
            local rtLingerMaxTrack = u2170.rtLingerMaxTrack;
            local v2288;

            if rtLingerMaxTrack and rtLingerMaxTrack.animated then
                v2288 = u57.eval(rtLingerMaxTrack, v2241);

                if v2288 == nil then
                    v2288 = u2170.rtLingerMax;
                end;
            else
                v2288 = u2170.rtLingerMax;
            end;

            local v2289 = tonumber(v2288);
            v2269.lingerMax = (v2289 == nil or not v2289) and 8 or v2289;
            u2242[#u2242 + 1] = v2269;
            v2241 = v2241 + math_max_ret;
        end;
    end;

    if name ~= "CameraShake" then
        if name ~= "Sparks" then
            if name ~= "Slash Beams" then
                if name ~= "Afterimage Aura" then
                    local v2290 = {
                        refPos = v2175,
                        refUp = p2171 and p2171.UpVector or Vector3.new(0, 1, 0),
                        Seed = Random.new():NextInteger(1, 2000000000)
                    };

                    if v2176 ~= 1 then
                        v2290.castScale = v2176;
                    end;

                    return v2290;
                end;

                local v2291 = nil;
                local success, result = pcall(u90.resolve, u2170, u2172, u2173);

                if success then
                    if typeof(result) ~= "Instance" then
                        result = v2291;
                    end;
                else
                    result = v2291;
                end;

                while result and not (result:IsA("Model") and result:FindFirstChildOfClass("Humanoid")) do
                    result = result.Parent;
                end;

                local v2292 = {
                    Rig = result or u2172.character
                };
                local v2293 = tonumber(u2170.duration);
                v2292.Duration = math.max((v2293 == nil or not v2293) and 1 or v2293, 0.05);
                local v2294 = tonumber(u2170.aaCount);
                v2292.Count = v2294 == nil and 1 or (v2294 or 1);
                local v2295 = tonumber(u2170.aaTransparency);
                v2292.Transparency = v2295 == nil and 0.8 or (v2295 or 0.8);
                v2292.HideHead = u2170.aaHideHead == true;
                local v2296 = tonumber(u2170.aaJitterX);
                v2292.JitterX = ((v2296 == nil or not v2296) and 4 or v2296) * v2176;
                local v2297 = tonumber(u2170.aaJitterY);
                v2292.JitterY = ((v2297 == nil or not v2297) and 1 or v2297) * v2176;
                local v2298 = tonumber(u2170.aaJitterZ);
                v2292.JitterZ = ((v2298 == nil or not v2298) and 2 or v2298) * v2176;
                local v2299 = tonumber(u2170.aaRampIn);
                v2292.RampIn = v2299 == nil and 2 or (v2299 or 2);
                local v2300 = tonumber(u2170.aaFadeOut);
                v2292.FadeOut = v2300 == nil and 0 or (v2300 or 0);
                v2292.Aura = u2170.aaAura ~= false;
                v2292.AuraOnRig = u2170.aaAuraOnRig ~= false;
                v2292.Scale = v2176;
                local v2301;

                if u2170.aaUseTint == true then
                    local Color3_fromRGB = Color3.fromRGB;
                    local v2302 = tonumber(u2170.aaTintR);
                    local math_clamp_ret = math.clamp((v2302 == nil or not v2302) and 255 or v2302, 0, 255);
                    local v2303 = tonumber(u2170.aaTintG);
                    local math_clamp_ret2 = math.clamp((v2303 == nil or not v2303) and 255 or v2303, 0, 255);
                    local v2304 = tonumber(u2170.aaTintB);
                    v2301 = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2304 == nil or not v2304) and 255 or v2304, 0, 255))) or nil;
                else
                    v2301 = nil;
                end;

                v2292.Tint = v2301;
                v2292.Parent = workspace:FindFirstChild("Effects") or workspace:FindFirstChild("Thrown") or (u2173 and u2173.container or workspace);
                v2292.Seed = Random.new():NextInteger(1, 2000000000);

                return v2292;
            end;

            local v2305 = {
                Origin = p2171 or CFrame.new(v2175)
            };
            local v2306 = tonumber(u2170.sbRounds);
            v2305.Rounds = v2306 == nil and 5 or (v2306 or 5);
            local v2307 = tonumber(u2170.sbPerMin);
            v2305.PerMin = v2307 == nil and 1 or (v2307 or 1);
            local v2308 = tonumber(u2170.sbPerMax);
            v2305.PerMax = v2308 == nil and 3 or (v2308 or 3);
            local v2309 = tonumber(u2170.sbInterval);
            v2305.Interval = v2309 == nil and 0 or (v2309 or 0);
            local v2310 = tonumber(u2170.sbSpread);
            v2305.Spread = (v2310 == nil and 5 or (v2310 or 5)) * v2176;
            local v2311 = tonumber(u2170.sbLengthMin);
            v2305.LengthMin = (v2311 == nil and 37.5 or (v2311 or 37.5)) * v2176;
            local v2312 = tonumber(u2170.sbLengthMax);
            v2305.LengthMax = (v2312 == nil and 50 or (v2312 or 50)) * v2176;
            local v2313 = tonumber(u2170.sbWidthMin);
            v2305.WidthMin = (v2313 == nil and 0.1 or (v2313 or 0.1)) * v2176;
            local v2314 = tonumber(u2170.sbWidthMax);
            v2305.WidthMax = (v2314 == nil and 0.6 or (v2314 or 0.6)) * v2176;
            local v2315 = tonumber(u2170.sbLifetime);
            v2305.Lifetime = v2315 == nil and 0.1 or (v2315 or 0.1);
            local v2316 = tonumber(u2170.sbShrinkMin);
            v2305.ShrinkMin = v2316 == nil and 0.1 or (v2316 or 0.1);
            local v2317 = tonumber(u2170.sbShrinkMax);
            v2305.ShrinkMax = v2317 == nil and 0.15 or (v2317 or 0.15);
            local v2318 = tonumber(u2170.sbBrightness);
            v2305.Brightness = v2318 == nil and 2 or (v2318 or 2);
            v2305.Hold = u2170.sbHold == true;
            local v2319 = tonumber(u2170.sbHoldTime);
            v2305.HoldTime = v2319 == nil and 0.25 or (v2319 or 0.25);
            v2305.Final = u2170.sbFinal == true;
            local v2320 = tonumber(u2170.sbFinalLength);
            v2305.FinalLength = (v2320 == nil and 80 or (v2320 or 80)) * v2176;
            local v2321 = tonumber(u2170.sbFinalWidth);
            v2305.FinalWidth = (v2321 == nil and 2.5 or (v2321 or 2.5)) * v2176;
            local v2322 = tonumber(u2170.sbFinalTilt);
            v2305.FinalTilt = v2322 == nil and -75 or (v2322 or -75);
            local v2323 = tonumber(u2170.sbFinalLife);
            v2305.FinalLife = v2323 == nil and 0.2 or (v2323 or 0.2);
            local v2324;

            if u2170.sbUseCustomColor == true then
                local Color3_fromRGB = Color3.fromRGB;
                local v2325 = tonumber(u2170.sbColorR);
                local math_clamp_ret = math.clamp(v2325 == nil and 255 or (v2325 or 255), 0, 255);
                local v2326 = tonumber(u2170.sbColorG);
                local math_clamp_ret2 = math.clamp(v2326 == nil and 255 or (v2326 or 255), 0, 255);
                local v2327 = tonumber(u2170.sbColorB);
                v2324 = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2327 == nil or not v2327) and 255 or v2327, 0, 255))) or nil;
            else
                v2324 = nil;
            end;

            v2305.Color = v2324;
            v2305.Parent = workspace:FindFirstChild("Effects") or workspace:FindFirstChild("Thrown") or (u2173 and u2173.container or workspace);
            v2305.Seed = Random.new():NextInteger(1, 2000000000);

            return v2305;
        end;

        local v2328 = {};

        if type(u2170.spRaycastIgnore) == "table" then
            for _, v in ipairs(u2170.spRaycastIgnore) do
                if type(v) == "table" and (type(v.path) == "string" and v.path ~= "") then
                    local l_game = game;

                    for i in string.gmatch(v.path, "[^%.]+") do
                        if l_game == game and i == "Workspace" then
                            l_game = workspace;
                        elseif l_game then
                            l_game = l_game:FindFirstChild(i);
                        end;

                        if not l_game then
                            break;
                        end;
                    end;

                    if l_game and l_game ~= game then
                        v2328[#v2328 + 1] = l_game;
                    end;
                end;
            end;
        end;

        if #v2328 == 0 then
            v2328 = castIgnore(u2172, u2173);

            for _, v in ipairs({ "Effects", "Thrown" }) do
                local v2329 = workspace:FindFirstChild(v);

                if v2329 then
                    v2328[#v2328 + 1] = v2329;
                end;
            end;
        end;

        local v2330 = u2170.spUseAmountRange == true;
        local u2331 = {
            Direction = "Front",
            Origin = p2171 or CFrame.new(v2175),
            TemplateName = u2170.spTemplateName or "SparkTemplate"
        };
        local v2332;

        if v2330 then
            v2332 = nil;
        else
            local v2333 = tonumber(u2170.spAmount);
            v2332 = v2333 == nil and 30 or (v2333 or 30) or nil;
        end;

        u2331.Amount = v2332;
        local v2334;

        if v2330 then
            local v2335 = tonumber(u2170.spAmountMin);
            v2334 = v2335 == nil and 20 or (v2335 or 20) or nil;
        else
            v2334 = nil;
        end;

        u2331.AmountMin = v2334;
        local v2336;

        if v2330 then
            local v2337 = tonumber(u2170.spAmountMax);
            v2336 = v2337 == nil and 50 or (v2337 or 50) or nil;
        else
            v2336 = nil;
        end;

        u2331.AmountMax = v2336;
        local workspace_Gravity = workspace.Gravity;
        local v2338 = tonumber(u2170.spGravity);

        if v2338 ~= nil then
            workspace_Gravity = v2338 or workspace_Gravity;
        end;

        u2331.Gravity = workspace_Gravity;
        local v2339 = tonumber(u2170.spDrag);
        u2331.Drag = v2339 == nil and 0.2 or (v2339 or 0.2);
        local v2340 = tonumber(u2170.spBounciness);
        u2331.Bounciness = v2340 == nil and 1.3 or (v2340 or 1.3);
        local v2341 = tonumber(u2170.spFriction);
        u2331.Friction = v2341 == nil and 0.1 or (v2341 or 0.1);
        local v2342 = tonumber(u2170.spMaxBounces);
        u2331.MaxBounces = v2342 == nil and 5 or (v2342 or 5);
        local v2343 = tonumber(u2170.spLifetime);
        u2331.Lifetime = v2343 == nil and 1.5 or (v2343 or 1.5);
        local v2344 = tonumber(u2170.spFadeTime);
        u2331.FadeTime = v2344 == nil and 0.12 or (v2344 or 0.12);
        local v2345 = tonumber(u2170.spSpreadAngle);
        u2331.SpreadAngle = v2345 == nil and 25 or (v2345 or 25);
        local v2346 = tonumber(u2170.spSpeedMin);
        u2331.SpeedMin = v2346 == nil and 30 or (v2346 or 30);
        local v2347 = tonumber(u2170.spSpeedMax);
        u2331.SpeedMax = v2347 == nil and 100 or (v2347 or 100);
        local v2348 = tonumber(u2170.spScale);
        u2331.Scale = v2348 == nil and 1 or (v2348 or 1);
        local v2349;

        if u2170.spScaleRandom == true then
            local v2350 = tonumber(u2170.spScaleMin);
            v2349 = v2350 == nil and 0.5 or (v2350 or 0.5) or nil;
        else
            v2349 = nil;
        end;

        u2331.ScaleMin = v2349;
        local v2351;

        if u2170.spScaleRandom == true then
            local v2352 = tonumber(u2170.spScaleMax);
            v2351 = v2352 == nil and 1.5 or (v2352 or 1.5) or nil;
        else
            v2351 = nil;
        end;

        u2331.ScaleMax = v2351;
        u2331.RaycastIgnore = v2328;
        u2331.Whitelist = u119(u2170.spWhitelist, u2172, u2173);
        local v2353;

        if u2170.spUseCustomColor == true then
            local Color3_fromRGB = Color3.fromRGB;
            local v2354 = tonumber(u2170.spColorR);
            local math_clamp_ret = math.clamp((v2354 == nil or not v2354) and 255 or v2354, 0, 255);
            local v2355 = tonumber(u2170.spColorG);
            local math_clamp_ret2 = math.clamp((v2355 == nil or not v2355) and 220 or v2355, 0, 255);
            local v2356 = tonumber(u2170.spColorB);
            v2353 = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2356 == nil or not v2356) and 130 or v2356, 0, 255))) or nil;
        else
            v2353 = nil;
        end;

        u2331.Color = v2353;
        u2331.Parent = workspace:FindFirstChild("Effects") or workspace:FindFirstChild("Thrown") or (u2173 and u2173.container or workspace);
        u2331.Seed = Random.new():NextInteger(1, 2000000000);

        if v2176 ~= 1 then
            u2331.Gravity = u2331.Gravity * v2176;
            u2331.SpeedMin = u2331.SpeedMin * v2176;
            u2331.SpeedMax = u2331.SpeedMax * v2176;
            u2331.Scale = u2331.Scale * v2176;

            if u2331.ScaleMin then
                u2331.ScaleMin = u2331.ScaleMin * v2176;
            end;

            if u2331.ScaleMax then
                u2331.ScaleMax = u2331.ScaleMax * v2176;
            end;

            u2331.MinSpeed = 1.5 * v2176;
        end;

        if u2170.spContinuous == true then
            local v2357 = tonumber(u2170.duration);
            local math_max_ret = math.max(v2357 == nil and 1 or (v2357 or 1), 0);
            u2331.Continuous = true;
            local v2358 = tonumber(u2170.spRate);
            u2331.Rate = emitCount(math.max((v2358 == nil or not v2358) and 30 or v2358, 0.1), u2173);
            u2331.Duration = math_max_ret;

            function u2331.GetOrigin() -- Line: 6451
                -- upvalues: u2170 (copy), u2173 (copy), math_max_ret (copy), blockWorldCF (ref), u2172 (copy), u2331 (copy)
                local v2359 = u2170;
                local v2360 = u2173;
                local v2361;

                if v2360.localOf then
                    v2361 = v2360.localOf(v2359);
                else
                    v2361 = (v2360.clock or 0) - (v2359.time or 0);
                end;

                local math_clamp_ret = math.clamp(v2361, 0, math_max_ret);
                local success, result = pcall(blockWorldCF, u2170, u2172, u2173, math_clamp_ret);

                if not (success and (typeof(result) == "CFrame" and result)) then
                    result = u2331.Origin;
                end;

                return result;
            end;
        end;

        for _, v in ipairs({ "Amount", "AmountMin", "AmountMax" }) do
            if u2331[v] then
                u2331[v] = emitCount(u2331[v], u2173);
            end;
        end;

        return u2331;
    end;

    local v2362 = {};
    local v2363 = tonumber(u2170.duration);
    v2362.Duration = v2363 == nil and 1 or (v2363 or 1);
    local v2364 = tonumber(u2170.csIntensity);
    v2362.Intensity = v2364 == nil and 0.5 or (v2364 or 0.5);
    v2362.Decay = u2170.csDecay ~= false;
    v2362.Seed = Random.new():NextInteger(1, 2000000000);
    local csIntensityTrack = u2170.csIntensityTrack;

    if type(csIntensityTrack) == "table" and (csIntensityTrack.animated and (type(csIntensityTrack.keyframes) == "table" and #csIntensityTrack.keyframes > 0)) then
        local Duration = v2362.Duration;
        local math_max_ret = math.max(0.016666666666666666, Duration / 120);
        local v2365 = 0;
        local v2366 = {};

        while v2365 <= Duration + 0.001 do
            local v2367 = {
                t = v2365
            };
            local csIntensityTrack2 = u2170.csIntensityTrack;
            local v2368;

            if csIntensityTrack2 and csIntensityTrack2.animated then
                v2368 = u57.eval(csIntensityTrack2, v2365);

                if v2368 == nil then
                    v2368 = u2170.csIntensity;
                end;
            else
                v2368 = u2170.csIntensity;
            end;

            local Intensity = v2362.Intensity;
            local v2369 = tonumber(v2368);

            if v2369 ~= nil and v2369 then
                Intensity = v2369;
            end;

            v2367.v = Intensity;
            v2366[#v2366 + 1] = v2367;
            v2365 = v2365 + math_max_ret;
        end;

        v2362.IntensityPath = v2366;
    end;

    if u2170.csPositional == true then
        v2362.Origin = v2175;
        local v2370 = tonumber(u2170.csMaxDist);
        v2362.MaxDistance = math.max(v2370 == nil and 60 or (v2370 or 60), 1);

        if v2176 ~= 1 then
            v2362.MaxDistance = v2362.MaxDistance * v2176;
        end;
    end;

    if u2170.csTargets == "self" and true or u2170.csPositional ~= true then
        local v2371 = u90.resolve(u2170, u2172, u2173);

        if typeof(v2371) ~= "Instance" then
            v2371 = u2172.character;
        end;

        if typeof(v2371) == "Instance" and not v2371:IsA("Model") then
            v2371 = v2371:FindFirstAncestorOfClass("Model") or v2371;
        end;

        if typeof(v2371) == "Instance" then
            v2362.Targets = { v2371 };

            return v2362;
        end;

        warnOnce(u2173, "cs:noref:" .. tostring(u2170.id), "CameraShake set to Self but its Reference resolved to nothing - shaking everyone");
    end;

    return v2362;
end;

local function fireContentAt(p2372, p2373, p2374, p2375) -- Line: 6525
    -- upvalues: moduleFor (copy), buildModuleConfig (copy), deepCopy (copy)
    if not (p2372 and p2373) then
        return;
    end;

    if (p2372.category or "Effects") ~= "Modules" then
        if p2375.addDynamicBlock then
            local v2376 = deepCopy(p2372);
            v2376.id = tostring(p2372.id) .. "@rock" .. tostring(p2375.rng:NextInteger(1, 1000000000));
            v2376.time = p2375.timelineTime and p2375.timelineTime() or (p2375.clock or 0);
            v2376.positionType = "Anchor";
            v2376.anchoredCFrame = { p2373:GetComponents() };
            v2376.__worldAnchored = true;
            v2376.__evOwner = nil;
            v2376.referenceTarget = nil;
            p2375.addDynamicBlock(v2376);
        end;

        return;
    end;

    local u2377 = moduleFor(p2375, p2372.name);

    if u2377 and type(u2377.Play) == "function" then
        local success, result = pcall(buildModuleConfig, p2372, p2373, p2374, p2375);
        local u2378 = (not success or type(result) ~= "table") and {
            refPos = p2373.Position,
            refUp = p2373.UpVector
        } or result;
        task.spawn(function() -- Line: 6532
            -- upvalues: u2377 (copy), u2378 (ref)
            pcall(u2377.Play, u2378);
        end);
    end;
end;

function u1774.windowEnd(p2379) -- Line: 6550
    local v2380 = tonumber(p2379.duration);
    local math_max_ret = math.max((v2380 == nil or not v2380) and 1 or v2380, 0.05);
    local v2381 = tonumber(p2379.debrisLifetime);
    local v2382 = tonumber(p2379.frLifetime);
    local v2383 = tonumber(p2379.rtLingerMax);

    return math_max_ret + math.max((v2381 == nil or not v2381) and 0 or v2381, (v2382 == nil or not v2382) and 0 or v2382, (v2383 == nil or not v2383) and 0 or v2383, 4);
end;

function u1774.start(u2384, u2385, u2386) -- Line: 6559
    -- upvalues: moduleFor (copy), warnOnce (copy), blockWorldCF (copy), buildModuleConfig (copy), fireContentAt (copy)
    if u2384.name == "CameraShake" and (u2386.seekT and (u2384.time or 0) < u2386.seekT - 0.001) then
        return nil;
    end;

    local u2387 = moduleFor(u2386, u2384.name);

    if not u2387 then
        warnOnce(u2386, "mod:" .. tostring(u2384.name), ("library module \'%s\' missing from skill data - block skipped"):format((tostring(u2384.name))));

        return nil;
    end;

    local u2388 = {
        block = u2384
    };
    local v2389 = tonumber(u2384.duration);
    u2388.dur = math.max((v2389 == nil or not v2389) and 1 or v2389, 0.05);
    local v2390 = blockWorldCF(u2384, u2385, u2386, 0);
    local success, result = pcall(buildModuleConfig, u2384, v2390, u2385, u2386, 0);
    local u2391 = (not success or type(result) ~= "table") and {
        refPos = v2390.Position,
        refUp = v2390.UpVector,
        Seed = Random.new():NextInteger(1, 2000000000)
    } or result;

    if (u2386.scale or 1) ~= 1 and u2387.CastScale ~= true then
        if u2384.name == "Crater" then
            u2391.sizemult = u2384.sizemult;
            warnOnce(u2386, "castscale:Crater", "module \'Crater\' in this skill predates cast scale, so its craters keep their authored size; re-export the skill to scale them");
        elseif u2384.name == "RockTrail" or u2384.name == "Split Rocks" then
            warnOnce(u2386, "castscale:" .. u2384.name, ("module \'%s\' in this skill predates cast scale and only partly scales; re-export the skill"):format(u2384.name));
        end;
    end;

    local function slotFirer(p2392) -- Line: 6585
        -- upvalues: u2384 (copy), fireContentAt (ref), u2385 (copy), u2386 (copy)
        local u2393 = u2384.events and u2384.events[p2392];

        return type(u2393) == "table" and type(u2393.layers) == "table" and function(u2394) -- Line: 6588
            -- upvalues: u2393 (copy), fireContentAt (ref), u2385 (ref), u2386 (ref)
            if typeof(u2394) ~= "CFrame" then
                if typeof(u2394) ~= "Vector3" then
                    return;
                end;

                u2394 = CFrame.new(u2394);
            end;

            for _, v in ipairs(u2393.layers) do
                if v.visible ~= false then
                    for _, v2 in ipairs(v.blocks or {}) do
                        local math_max_ret = math.max(0, v2.time or 0);

                        if math_max_ret <= 0.001 then
                            fireContentAt(v2, u2394, u2385, u2386);
                        else
                            task.delay(math_max_ret, function() -- Line: 6599
                                -- upvalues: fireContentAt (ref), v2 (copy), u2394 (ref), u2385 (ref), u2386 (ref)
                                fireContentAt(v2, u2394, u2385, u2386);
                            end);
                        end;
                    end;
                end;
            end;
        end or nil;
    end;

    if u2384.name == "RockTrail" then
        local u2395 = u2384.events and u2384.events.onRock;
        u2391.OnRock = type(u2395) == "table" and type(u2395.layers) == "table" and function(u2396) -- Line: 6588
            -- upvalues: u2395 (copy), fireContentAt (ref), u2385 (copy), u2386 (copy)
            if typeof(u2396) ~= "CFrame" then
                if typeof(u2396) ~= "Vector3" then
                    return;
                end;

                u2396 = CFrame.new(u2396);
            end;

            for _, v in ipairs(u2395.layers) do
                if v.visible ~= false then
                    for _, v2 in ipairs(v.blocks or {}) do
                        local math_max_ret = math.max(0, v2.time or 0);

                        if math_max_ret <= 0.001 then
                            fireContentAt(v2, u2396, u2385, u2386);
                        else
                            task.delay(math_max_ret, function() -- Line: 6599
                                -- upvalues: fireContentAt (ref), v2 (copy), u2396 (ref), u2385 (ref), u2386 (ref)
                                fireContentAt(v2, u2396, u2385, u2386);
                            end);
                        end;
                    end;
                end;
            end;
        end or nil;
    elseif u2384.name == "FlyingRocks" then
        local u2397 = u2384.events and u2384.events.start;
        u2391.OnSpawn = type(u2397) == "table" and type(u2397.layers) == "table" and function(u2398) -- Line: 6588
            -- upvalues: u2397 (copy), fireContentAt (ref), u2385 (copy), u2386 (copy)
            if typeof(u2398) ~= "CFrame" then
                if typeof(u2398) ~= "Vector3" then
                    return;
                end;

                u2398 = CFrame.new(u2398);
            end;

            for _, v in ipairs(u2397.layers) do
                if v.visible ~= false then
                    for _, v2 in ipairs(v.blocks or {}) do
                        local math_max_ret = math.max(0, v2.time or 0);

                        if math_max_ret <= 0.001 then
                            fireContentAt(v2, u2398, u2385, u2386);
                        else
                            task.delay(math_max_ret, function() -- Line: 6599
                                -- upvalues: fireContentAt (ref), v2 (copy), u2398 (ref), u2385 (ref), u2386 (ref)
                                fireContentAt(v2, u2398, u2385, u2386);
                            end);
                        end;
                    end;
                end;
            end;
        end or nil;
        local u2399 = u2384.events and u2384.events["end"];
        u2391.OnLand = type(u2399) == "table" and type(u2399.layers) == "table" and function(u2400) -- Line: 6588
            -- upvalues: u2399 (copy), fireContentAt (ref), u2385 (copy), u2386 (copy)
            if typeof(u2400) ~= "CFrame" then
                if typeof(u2400) ~= "Vector3" then
                    return;
                end;

                u2400 = CFrame.new(u2400);
            end;

            for _, v in ipairs(u2399.layers) do
                if v.visible ~= false then
                    for _, v2 in ipairs(v.blocks or {}) do
                        local math_max_ret = math.max(0, v2.time or 0);

                        if math_max_ret <= 0.001 then
                            fireContentAt(v2, u2400, u2385, u2386);
                        else
                            task.delay(math_max_ret, function() -- Line: 6599
                                -- upvalues: fireContentAt (ref), v2 (copy), u2400 (ref), u2385 (ref), u2386 (ref)
                                fireContentAt(v2, u2400, u2385, u2386);
                            end);
                        end;
                    end;
                end;
            end;
        end or nil;
    end;

    local __evOwner = u2384.__evOwner;

    if u2384.name == "FlyingRocks" and (u2391.Continuous and (type(__evOwner) == "table" and __evOwner.__live)) then
        local v2401 = v2390 or CFrame.new();
        local v2402 = tonumber(u2391.Duration);
        local v2403 = 0;
        local v2404 = {};

        while v2403 <= ((v2402 == nil or not v2402) and 1 or v2402) + 0.001 do
            v2404[#v2404 + 1] = {
                t = v2403,
                pos = v2401.Position,
                look = v2401.LookVector,
                up = v2401.UpVector
            };
            v2403 = v2403 + 0.016666666666666666;
        end;

        u2391.OriginPath = v2404;
        local Folder = Instance.new("Folder");
        Folder.Name = "FlyingRocksLive";
        Folder.Parent = u2386.container;
        u2391.Parent = Folder;
        u2388.livePath = v2404;
        u2388.liveFolder = Folder;
    end;

    if (u2384.name == "FlyingRocks" or u2384.name == "Surface Strip") and type(u2387.CreateSim) == "function" then
        local success2, result2 = pcall(u2387.CreateSim, u2391);

        if success2 and (type(result2) == "table" and type(result2.Seek) == "function") then
            u2388.sim = result2;
            local v2405 = tonumber(result2.Length) or u2388.dur;
            local v2406 = tonumber(u2384.frFadeTime);
            u2388.simEnd = v2405 + ((v2406 == nil or not v2406) and 0.35 or v2406) + 1;

            return u2388;
        end;
    end;

    if u2384.name == "FlyingRocks" and (u2386.scale or 1) ~= 1 then
        warnOnce(u2386, "castscale:FlyingRocksPlay", "module \'FlyingRocks\' in this skill has no CreateSim, so its real-physics rocks cannot follow the cast scale; re-export the skill");
    end;

    if type(u2387.Play) == "function" then
        task.spawn(function() -- Line: 6647
            -- upvalues: u2387 (copy), u2391 (ref), warnOnce (ref), u2386 (copy), u2384 (copy), u2388 (copy)
            local shared___VFXCoreRockTrailActive = shared.__VFXCoreRockTrailActive;
            local v2407 = {};

            if type(shared___VFXCoreRockTrailActive) == "table" then
                for i in pairs(shared___VFXCoreRockTrailActive) do
                    v2407[i] = true;
                end;
            end;

            local success2, result2 = pcall(u2387.Play, u2391);

            if not success2 then
                warnOnce(u2386, "modplay:" .. tostring(u2384.name), ("module \'%s\' Play errored: %s"):format(tostring(u2384.name), (tostring(result2))));
            end;

            local shared___VFXCoreRockTrailActive2 = shared.__VFXCoreRockTrailActive;

            if type(shared___VFXCoreRockTrailActive2) == "table" then
                for i, v in pairs(shared___VFXCoreRockTrailActive2) do
                    if not (v2407[i] or (type(v) ~= "table" or type(v.stop) ~= "function")) then
                        u2388.modStop = v.stop;
                        local v2408;

                        if type(v.finish) == "function" then
                            v2408 = v.finish or nil;
                        else
                            v2408 = nil;
                        end;

                        u2388.modFinish = v2408;

                        return;
                    end;
                end;
            end;
        end);
    end;

    return u2388;
end;

function u1774.frame(u2409, p2410, p2411, u2412) -- Line: 6679
    -- upvalues: blockWorldCF (copy), u1774 (copy)
    if not u2409.sim then
        if p2411.release then
            return false;
        end;

        return u2412 <= u1774.windowEnd(u2409.block);
    end;

    if u2409.livePath and not u2409.liveStopped then
        local success, result = pcall(blockWorldCF, u2409.block, p2410, p2411, u2412);

        if success and typeof(result) == "CFrame" then
            for _, v in ipairs(u2409.livePath) do
                if v.t >= u2412 - 0.001 then
                    local LookVector = result.LookVector;
                    local UpVector = result.UpVector;
                    v.pos = result.Position;
                    v.look = LookVector;
                    v.up = UpVector;
                end;
            end;
        end;
    end;

    pcall(function() -- Line: 6693
        -- upvalues: u2409 (copy), u2412 (copy)
        u2409.sim:Seek((math.max(u2412, 0)));
    end);
    local v2413 = tonumber(u2409.sim.Length);

    if v2413 then
        local v2414 = tonumber(u2409.block.frFadeTime);
        u2409.simEnd = v2413 + ((v2414 == nil or not v2414) and 0.35 or v2414) + 1;
    end;

    local v2415 = u1774.windowEnd(u2409.block);

    return u2412 <= math.max(v2415, u2409.simEnd or 0);
end;

function u1774.destroy(u2416) -- Line: 6708
    if u2416.liveCon then
        u2416.liveCon:Disconnect();
        u2416.liveCon = nil;
    end;

    if u2416.sim then
        pcall(function() -- Line: 6713
            -- upvalues: u2416 (copy)
            u2416.sim:Destroy();
        end);
    end;

    if u2416.hardStop and u2416.modStop then
        pcall(u2416.modStop, true);

        return;
    end;

    if u2416.modFinish then
        pcall(u2416.modFinish);

        return;
    end;

    if u2416.modStop then
        pcall(u2416.modStop, false);
    end;
end;

local u2446 = {
    start = function(p2417, p2418, p2419) -- Line: 6745, Name: start
        -- upvalues: u90 (copy)
        local v2420 = tostring(p2417.soundId or "");

        if v2420 == "" then
            return nil;
        end;

        if not v2420:find("rbxassetid://", 1, true) then
            local v2421 = v2420:match("(%d+)");

            if not v2421 then
                return nil;
            end;

            v2420 = "rbxassetid://" .. v2421;
        end;

        local Sound = Instance.new("Sound");
        Sound.Name = "VFXCoreSound_" .. tostring(p2417.customName or p2417.name);
        Sound.SoundId = v2420;
        local v2422 = u90.resolve(p2417, p2418, p2419);

        if v2422 and v2422:IsA("BasePart") then
            local v2423 = p2419.scale or 1;

            if v2423 ~= 1 then
                Sound.RollOffMinDistance = Sound.RollOffMinDistance * v2423;
                Sound.RollOffMaxDistance = Sound.RollOffMaxDistance * v2423;
            end;

            Sound.Parent = v2422;
        else
            Sound.Parent = game:GetService("SoundService");
        end;

        local v2424 = {
            block = p2417,
            sound = Sound
        };
        local v2425 = tonumber(p2417.duration);
        v2424.dur = math.max((v2425 == nil or not v2425) and 1 or v2425, 0.05);
        local v2426;

        if p2417.volRandom == true then
            local v2427 = math.random() * 2 - 1;
            local v2428 = tonumber(p2417.volRandomAmt);
            v2426 = v2427 * ((v2428 == nil or not v2428) and 0 or v2428) or 0;
        else
            v2426 = 0;
        end;

        v2424.volJitter = v2426;
        local v2429;

        if p2417.spdRandom == true then
            local v2430 = math.random() * 2 - 1;
            local v2431 = tonumber(p2417.spdRandomAmt);
            v2429 = v2430 * ((v2431 == nil or not v2431) and 0 or v2431) or 0;
        else
            v2429 = 0;
        end;

        v2424.spdJitter = v2429;

        return v2424;
    end,

    frame = function(p2432, p2433, p2434, p2435) -- Line: 6777, Name: frame
        -- upvalues: u57 (copy)
        local block = p2432.block;

        if p2432.dur < p2435 then
            return false;
        end;

        local sound = p2432.sound;

        if not (sound and sound.Parent) then
            return false;
        end;

        local v2436 = p2434.freeze or 1;

        if p2434.paused or v2436 < 0.02 then
            if p2432.started and not p2432.pausedSnd then
                p2432.pausedSnd = true;
                pcall(function() -- Line: 6788
                    -- upvalues: sound (copy)
                    sound:Pause();
                end);
            end;

            return true;
        end;

        if p2432.pausedSnd then
            p2432.pausedSnd = nil;
            pcall(function() -- Line: 6793
                -- upvalues: sound (copy)
                sound:Resume();
            end);
        end;

        local volumeTrack = block.volumeTrack;
        local v2437;

        if volumeTrack and volumeTrack.animated then
            v2437 = u57.eval(volumeTrack, p2435);

            if v2437 == nil then
                v2437 = block.volume;
            end;
        else
            v2437 = block.volume;
        end;

        local v2438 = tonumber(v2437);
        local v2439 = ((v2438 == nil or not v2438) and 1 or v2438) + p2432.volJitter;
        local playbackSpeedTrack = block.playbackSpeedTrack;
        local v2440;

        if playbackSpeedTrack and playbackSpeedTrack.animated then
            v2440 = u57.eval(playbackSpeedTrack, p2435);

            if v2440 == nil then
                v2440 = block.playbackSpeed;
            end;
        else
            v2440 = block.playbackSpeed;
        end;

        local v2441 = tonumber(v2440);
        local v2442 = (((v2441 == nil or not v2441) and 1 or v2441) + p2432.spdJitter) * p2434.speed * v2436;
        local release = p2434.release;

        if release and block.looped == true then
            if release.k <= 0 then
                return false;
            end;

            v2439 = v2439 * release.k;
        end;

        sound.Volume = math.max(0, v2439);
        sound.PlaybackSpeed = math.max(0.05, v2442);
        sound.Looped = block.looped == true;

        if not p2432.started then
            p2432.started = true;
            local math_max_ret = math.max(p2435, 0);
            local v2443 = tonumber(block.playbackSpeed);
            local v2444 = math_max_ret * math.max((v2443 == nil or not v2443) and 1 or v2443, 0.05);

            if v2444 > 0.05 then
                if block.looped == true and (sound.TimeLength and sound.TimeLength > 0) then
                    v2444 = v2444 % sound.TimeLength;
                end;

                sound.TimePosition = v2444;
            end;

            sound:Play();
        end;

        return true;
    end,

    destroy = function(u2445) -- Line: 6823, Name: destroy
        if u2445.sound then
            pcall(function() -- Line: 6825
                -- upvalues: u2445 (copy)
                u2445.sound:Stop();
            end);
            pcall(function() -- Line: 6826
                -- upvalues: u2445 (copy)
                u2445.sound:Destroy();
            end);
        end;
    end
};

local function decodeSkill(p2447) -- Line: 6834
    -- upvalues: u3 (copy), HttpService (copy)
    if typeof(p2447) == "Instance" then
        p2447 = require(p2447);
    end;

    local v2448;

    if type(p2447) == "table" and type(p2447.data) == "string" then
        local modules = p2447.modules;
        u3._decoded = u3._decoded or setmetatable({}, {
            __mode = "k"
        });
        local v2449 = u3._decoded[p2447];

        if not v2449 or v2449.src ~= p2447.data then
            v2449 = {
                src = p2447.data,
                data = HttpService:JSONDecode(p2447.data)
            };
            u3._decoded[p2447] = v2449;
        end;

        v2448 = v2449.data;
        v2448.modules = modules;
    elseif type(p2447) == "string" then
        u3._decodedStr = u3._decodedStr or {};
        v2448 = u3._decodedStr[p2447];

        if v2448 == nil then
            v2448 = HttpService:JSONDecode(p2447);

            if type(v2448) == "table" then
                u3._decodedStrN = (u3._decodedStrN or 0) + 1;

                if u3._decodedStrN > 32 then
                    u3._decodedStr = {};
                    u3._decodedStrN = 1;
                end;

                u3._decodedStr[p2447] = v2448;
            end;
        end;
    else
        v2448 = p2447;
    end;

    local v2450 = type(v2448) == "table";
    assert(v2450, "VFXCore: bad skill data");

    return v2448;
end;

local u2551 = {
    start = function(u2451, u2452, u2453) -- Line: 6879, Name: start
        -- upvalues: u90 (copy), warnOnce (copy), u3 (copy), u57 (copy)
        if u2453.seekT and (u2451.time or 0) < u2453.seekT - 0.001 then
            return nil;
        end;

        local v2454 = u90.resolve(u2451, u2452, u2453);

        if v2454 and v2454:IsA("Model") then
            v2454 = v2454.PrimaryPart or v2454:FindFirstChild("HumanoidRootPart");
        end;

        if not (v2454 and v2454:IsA("BasePart")) then
            v2454 = u2452.character;

            if v2454 then
                v2454 = v2454.PrimaryPart or (v2454:FindFirstChild("HumanoidRootPart") or v2454:FindFirstChildWhichIsA("BasePart"));
            end;
        end;

        if not v2454 then
            warnOnce(u2453, "mv:noroot", "Movement block: no rig root to move");

            return nil;
        end;

        local RunService2 = game:GetService("RunService");
        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.Name = u3.UseGameMovementDriver == true and "Movement" or "VFXCoreMove";
        local Vector3_new_ret = Vector3.new(1, u2451.mvAffectY == true and 1 or 0, 1);
        local v2455 = tonumber(u2451.mvMaxForce);
        BodyVelocity.MaxForce = Vector3_new_ret * (((v2455 == nil or not v2455) and 10000 or v2455) * math.max(u2453.scale or 1, 1));

        local function at0(p2456, p2457) -- Line: 6908
            -- upvalues: u2451 (copy), u57 (ref)
            local v2458 = u2451;
            local v2459 = v2458[p2456 .. "Track"];
            local v2460;

            if v2459 and v2459.animated then
                v2460 = u57.eval(v2459, 0);

                if v2460 == nil then
                    v2460 = v2458[p2456];
                end;
            else
                v2460 = v2458[p2456];
            end;

            local v2461 = tonumber(v2460);

            if v2461 ~= nil and v2461 then
                p2457 = v2461;
            end;

            return p2457;
        end;

        local v2462 = u2453.scale or 1;
        local mvSpeedTrack = u2451.mvSpeedTrack;
        local v2463;

        if mvSpeedTrack and mvSpeedTrack.animated then
            v2463 = u57.eval(mvSpeedTrack, 0);

            if v2463 == nil then
                v2463 = u2451.mvSpeed;
            end;
        else
            v2463 = u2451.mvSpeed;
        end;

        local v2464 = tonumber(v2463);
        local v2465 = ((v2464 == nil or not v2464) and 60 or v2464) * v2462;
        BodyVelocity:SetAttribute("Speed", v2465);
        local mvFalloutTrack = u2451.mvFalloutTrack;
        local v2466;

        if mvFalloutTrack and mvFalloutTrack.animated then
            v2466 = u57.eval(mvFalloutTrack, 0);

            if v2466 == nil then
                v2466 = u2451.mvFallout;
            end;
        else
            v2466 = u2451.mvFallout;
        end;

        local v2467 = tonumber(v2466);
        BodyVelocity:SetAttribute("Fallout", (v2467 == nil or not v2467) and 0.9 or v2467);
        local mvEndTrack = u2451.mvEndTrack;
        local v2468;

        if mvEndTrack and mvEndTrack.animated then
            v2468 = u57.eval(mvEndTrack, 0);

            if v2468 == nil then
                v2468 = u2451.mvEnd;
            end;
        else
            v2468 = u2451.mvEnd;
        end;

        local v2469 = tonumber(v2468);
        BodyVelocity:SetAttribute("End", ((v2469 == nil or not v2469) and 26 or v2469) * v2462);
        local mvGotoTrack = u2451.mvGotoTrack;
        local v2470;

        if mvGotoTrack and mvGotoTrack.animated then
            v2470 = u57.eval(mvGotoTrack, 0);

            if v2470 == nil then
                v2470 = u2451.mvGoto;
            end;
        else
            v2470 = u2451.mvGoto;
        end;

        local v2471 = tonumber(v2470);

        if ((v2471 == nil or not v2471) and 0 or v2471) > 0 then
            local mvGotoTrack2 = u2451.mvGotoTrack;
            local v2472;

            if mvGotoTrack2 and mvGotoTrack2.animated then
                v2472 = u57.eval(mvGotoTrack2, 0);

                if v2472 == nil then
                    v2472 = u2451.mvGoto;
                end;
            else
                v2472 = u2451.mvGoto;
            end;

            local v2473 = tonumber(v2472);
            BodyVelocity:SetAttribute("Goto", ((v2473 == nil or not v2473) and 0 or v2473) * v2462);
        end;

        local mvGotoDownTrack = u2451.mvGotoDownTrack;
        local v2474;

        if mvGotoDownTrack and mvGotoDownTrack.animated then
            v2474 = u57.eval(mvGotoDownTrack, 0);

            if v2474 == nil then
                v2474 = u2451.mvGotoDown;
            end;
        else
            v2474 = u2451.mvGotoDown;
        end;

        local v2475 = tonumber(v2474);

        if ((v2475 == nil or not v2475) and 0 or v2475) > 0 then
            local mvGotoDownTrack2 = u2451.mvGotoDownTrack;
            local v2476;

            if mvGotoDownTrack2 and mvGotoDownTrack2.animated then
                v2476 = u57.eval(mvGotoDownTrack2, 0);

                if v2476 == nil then
                    v2476 = u2451.mvGotoDown;
                end;
            else
                v2476 = u2451.mvGotoDown;
            end;

            local v2477 = tonumber(v2476);
            BodyVelocity:SetAttribute("GotoDown", ((v2477 == nil or not v2477) and 0 or v2477) * v2462);
        end;

        local mvLimitTrack = u2451.mvLimitTrack;
        local v2478;

        if mvLimitTrack and mvLimitTrack.animated then
            v2478 = u57.eval(mvLimitTrack, 0);

            if v2478 == nil then
                v2478 = u2451.mvLimit;
            end;
        else
            v2478 = u2451.mvLimit;
        end;

        local v2479 = tonumber(v2478);

        if ((v2479 == nil or not v2479) and 0 or v2479) > 0 then
            local mvLimitTrack2 = u2451.mvLimitTrack;
            local v2480;

            if mvLimitTrack2 and mvLimitTrack2.animated then
                v2480 = u57.eval(mvLimitTrack2, 0);

                if v2480 == nil then
                    v2480 = u2451.mvLimit;
                end;
            else
                v2480 = u2451.mvLimit;
            end;

            local v2481 = tonumber(v2480);
            BodyVelocity:SetAttribute("Limit", ((v2481 == nil or not v2481) and 0 or v2481) * v2462);
        end;

        local mvSideTrack = u2451.mvSideTrack;
        local v2482;

        if mvSideTrack and mvSideTrack.animated then
            v2482 = u57.eval(mvSideTrack, 0);

            if v2482 == nil then
                v2482 = u2451.mvSide;
            end;
        else
            v2482 = u2451.mvSide;
        end;

        local v2483 = tonumber(v2482);

        if ((v2483 == nil or not v2483) and 0 or v2483) ~= 0 then
            local mvSideTrack2 = u2451.mvSideTrack;
            local v2484;

            if mvSideTrack2 and mvSideTrack2.animated then
                v2484 = u57.eval(mvSideTrack2, 0);

                if v2484 == nil then
                    v2484 = u2451.mvSide;
                end;
            else
                v2484 = u2451.mvSide;
            end;

            local v2485 = tonumber(v2484);
            BodyVelocity:SetAttribute("Side", ((v2485 == nil or not v2485) and 0 or v2485) * v2462);
            local mvSideFalloutTrack = u2451.mvSideFalloutTrack;
            local v2486;

            if mvSideFalloutTrack and mvSideFalloutTrack.animated then
                v2486 = u57.eval(mvSideFalloutTrack, 0);

                if v2486 == nil then
                    v2486 = u2451.mvSideFallout;
                end;
            else
                v2486 = u2451.mvSideFallout;
            end;

            local v2487 = tonumber(v2486);
            BodyVelocity:SetAttribute("SideFallout", (v2487 == nil or not v2487) and 0.9 or v2487);
        end;

        local mvAerialTrack = u2451.mvAerialTrack;
        local v2488;

        if mvAerialTrack and mvAerialTrack.animated then
            v2488 = u57.eval(mvAerialTrack, 0);

            if v2488 == nil then
                v2488 = u2451.mvAerial;
            end;
        else
            v2488 = u2451.mvAerial;
        end;

        local v2489 = tonumber(v2488);

        if ((v2489 == nil or not v2489) and 0 or v2489) ~= 0 then
            local mvAerialTrack2 = u2451.mvAerialTrack;
            local v2490;

            if mvAerialTrack2 and mvAerialTrack2.animated then
                v2490 = u57.eval(mvAerialTrack2, 0);

                if v2490 == nil then
                    v2490 = u2451.mvAerial;
                end;
            else
                v2490 = u2451.mvAerial;
            end;

            local v2491 = tonumber(v2490);
            BodyVelocity:SetAttribute("Aerial", ((v2491 == nil or not v2491) and 0 or v2491) * v2462);
            local v2492 = u2451.mvMonster == true and 0.975 or 1;
            local mvAerialDecTrack = u2451.mvAerialDecTrack;
            local v2493;

            if mvAerialDecTrack and mvAerialDecTrack.animated then
                v2493 = u57.eval(mvAerialDecTrack, 0);

                if v2493 == nil then
                    v2493 = u2451.mvAerialDec;
                end;
            else
                v2493 = u2451.mvAerialDec;
            end;

            local v2494 = tonumber(v2493);

            if v2494 ~= nil and v2494 then
                v2492 = v2494;
            end;

            BodyVelocity:SetAttribute("AerialDecrease", v2492 * (u2451.mvMonster == true and 1 or v2462));
        end;

        if u2451.mvMonster == true then
            BodyVelocity:SetAttribute("Monster", true);
        end;

        if u2451.mvYImmunity == true then
            BodyVelocity:SetAttribute("YForceImmunity", true);
        end;

        if u2451.mvInverted == true then
            BodyVelocity:SetAttribute("Inverted", true);
        end;

        if u2451.mvNoY == true then
            BodyVelocity:SetAttribute("NoY", true);
        end;

        if u2451.mvRayCheck ~= false then
            BodyVelocity:SetAttribute("RayCheck", true);
        end;

        BodyVelocity.Velocity = v2454.CFrame.LookVector * v2465;
        BodyVelocity.Parent = v2454;
        local u2495 = {
            alive = true,
            elapsed = 0,
            bv = BodyVelocity,
            root = v2454
        };

        local function applyAnimated(u2496, u2497) -- Line: 6940
            -- upvalues: u2453 (copy), u2451 (copy), u57 (ref)
            local u2498 = u2453.scale or 1;

            local function anim(p2499, p2500, p2501) -- Line: 6942
                -- upvalues: u2451 (ref), u2497 (copy), u57 (ref), u2498 (copy), u2496 (copy)
                local v2502 = u2451[p2499 .. "Track"];

                if v2502 and v2502.animated then
                    local v2503 = u2451;
                    local v2504 = u2497;
                    local v2505 = v2503[p2499 .. "Track"];
                    local v2506;

                    if v2505 and v2505.animated then
                        v2506 = u57.eval(v2505, v2504);

                        if v2506 == nil then
                            v2506 = v2503[p2499];
                        end;
                    else
                        v2506 = v2503[p2499];
                    end;

                    if v2506 ~= nil then
                        if p2501 and u2498 ~= 1 then
                            local v2507 = tonumber(v2506);

                            if v2507 then
                                v2506 = v2507 * u2498;
                            end;
                        end;

                        u2496:SetAttribute(p2500, v2506);
                    end;
                end;
            end;

            local mvFalloutTrack2 = u2451.mvFalloutTrack;

            if mvFalloutTrack2 and mvFalloutTrack2.animated then
                local v2508 = u2451;
                local mvFalloutTrack3 = v2508.mvFalloutTrack;
                local v2509;

                if mvFalloutTrack3 and mvFalloutTrack3.animated then
                    v2509 = u57.eval(mvFalloutTrack3, u2497);

                    if v2509 == nil then
                        v2509 = v2508.mvFallout;
                    end;
                else
                    v2509 = v2508.mvFallout;
                end;

                if v2509 ~= nil then
                    u2496:SetAttribute("Fallout", v2509);
                end;
            end;

            local mvGotoDownTrack2 = u2451.mvGotoDownTrack;

            if mvGotoDownTrack2 and mvGotoDownTrack2.animated then
                local v2510 = u2451;
                local mvGotoDownTrack3 = v2510.mvGotoDownTrack;
                local v2511;

                if mvGotoDownTrack3 and mvGotoDownTrack3.animated then
                    v2511 = u57.eval(mvGotoDownTrack3, u2497);

                    if v2511 == nil then
                        v2511 = v2510.mvGotoDown;
                    end;
                else
                    v2511 = v2510.mvGotoDown;
                end;

                if v2511 ~= nil then
                    if u2498 ~= 1 then
                        local v2512 = tonumber(v2511);

                        if v2512 then
                            v2511 = v2512 * u2498;
                        end;
                    end;

                    u2496:SetAttribute("GotoDown", v2511);
                end;
            end;

            local mvLimitTrack2 = u2451.mvLimitTrack;

            if mvLimitTrack2 and mvLimitTrack2.animated then
                local v2513 = u2451;
                local mvLimitTrack3 = v2513.mvLimitTrack;
                local v2514;

                if mvLimitTrack3 and mvLimitTrack3.animated then
                    v2514 = u57.eval(mvLimitTrack3, u2497);

                    if v2514 == nil then
                        v2514 = v2513.mvLimit;
                    end;
                else
                    v2514 = v2513.mvLimit;
                end;

                if v2514 ~= nil then
                    if u2498 ~= 1 then
                        local v2515 = tonumber(v2514);

                        if v2515 then
                            v2514 = v2515 * u2498;
                        end;
                    end;

                    u2496:SetAttribute("Limit", v2514);
                end;
            end;

            local mvSideFalloutTrack = u2451.mvSideFalloutTrack;

            if mvSideFalloutTrack and mvSideFalloutTrack.animated then
                local v2516 = u2451;
                local mvSideFalloutTrack2 = v2516.mvSideFalloutTrack;
                local v2517;

                if mvSideFalloutTrack2 and mvSideFalloutTrack2.animated then
                    v2517 = u57.eval(mvSideFalloutTrack2, u2497);

                    if v2517 == nil then
                        v2517 = v2516.mvSideFallout;
                    end;
                else
                    v2517 = v2516.mvSideFallout;
                end;

                if v2517 ~= nil then
                    u2496:SetAttribute("SideFallout", v2517);
                end;
            end;

            local v2518 = u2451.mvMonster ~= true;
            local mvAerialDecTrack = u2451.mvAerialDecTrack;

            if mvAerialDecTrack and mvAerialDecTrack.animated then
                local v2519 = u2451;
                local mvAerialDecTrack2 = v2519.mvAerialDecTrack;
                local v2520;

                if mvAerialDecTrack2 and mvAerialDecTrack2.animated then
                    v2520 = u57.eval(mvAerialDecTrack2, u2497);

                    if v2520 == nil then
                        v2520 = v2519.mvAerialDec;
                    end;
                else
                    v2520 = v2519.mvAerialDec;
                end;

                if v2520 ~= nil then
                    if v2518 and u2498 ~= 1 then
                        local v2521 = tonumber(v2520);

                        if v2521 then
                            v2520 = v2521 * u2498;
                        end;
                    end;

                    u2496:SetAttribute("AerialDecrease", v2520);
                end;
            end;

            local mvEndTrack2 = u2451.mvEndTrack;

            if mvEndTrack2 and mvEndTrack2.animated then
                local v2522 = u2451;
                local mvEndTrack3 = v2522.mvEndTrack;
                local v2523;

                if mvEndTrack3 and mvEndTrack3.animated then
                    v2523 = u57.eval(mvEndTrack3, u2497);

                    if v2523 == nil then
                        v2523 = v2522.mvEnd;
                    end;
                else
                    v2523 = v2522.mvEnd;
                end;

                if v2523 ~= nil then
                    if u2498 ~= 1 then
                        local v2524 = tonumber(v2523);

                        if v2524 then
                            v2523 = v2524 * u2498;
                        end;
                    end;

                    u2496:SetAttribute("End", v2523);
                end;
            end;

            if u2451.mvMaxForceTrack and u2451.mvMaxForceTrack.animated then
                local v2525 = u2451;
                local mvMaxForceTrack = v2525.mvMaxForceTrack;
                local v2526;

                if mvMaxForceTrack and mvMaxForceTrack.animated then
                    v2526 = u57.eval(mvMaxForceTrack, u2497);

                    if v2526 == nil then
                        v2526 = v2525.mvMaxForce;
                    end;
                else
                    v2526 = v2525.mvMaxForce;
                end;

                if v2526 ~= nil then
                    u2496.MaxForce = Vector3.new(1, u2451.mvAffectY == true and 1 or 0, 1) * (v2526 * math.max(u2453.scale or 1, 1));
                end;
            end;
        end;

        u2495.applyAnimated = applyAnimated;

        if u3.UseGameMovementDriver ~= true then
            u2495.conn = RunService2.Heartbeat:Connect(function(p2527) -- Line: 6972
                -- upvalues: u2495 (copy), u2453 (copy), applyAnimated (copy), u2452 (copy)
                if not u2495.alive then
                    if u2495.conn then
                        u2495.conn:Disconnect();
                        u2495.conn = nil;
                    end;

                    return;
                end;

                local bv = u2495.bv;
                local root = u2495.root;

                if not (bv and (bv.Parent and root.Parent)) then
                    u2495.alive = false;

                    return;
                end;

                local v2528 = u2453.freeze or 1;

                if u2453.paused or v2528 < 0.02 then
                    bv.Velocity = Vector3.new(0, 0, 0);

                    return;
                end;

                u2495.acc = (u2495.acc or 0) + math.min(p2527, 0.25) * v2528;

                while u2495.acc >= 0.016666666666666666 do
                    local v2529 = u2495;
                    v2529.acc = v2529.acc - 0.016666666666666666;
                    applyAnimated(bv, u2495.elapsed or 0);

                    if not bv:GetAttribute("BeganTick") then
                        bv:SetAttribute("BeganTick", tick());
                    end;

                    local v2530 = bv:GetAttribute("Fallout") or 0.9;
                    local Attribute = bv:GetAttribute("Speed");

                    if not Attribute then
                        bv:SetAttribute("Speed", bv.Velocity.Magnitude);
                        Attribute = bv.Velocity.Magnitude;
                    end;

                    local v2531 = Attribute * v2530;
                    local Attribute2 = bv:GetAttribute("Goto");

                    if Attribute2 then
                        if v2531 < Attribute2 then
                            v2531 = Attribute2;
                        end;
                    end;

                    local Attribute3 = bv:GetAttribute("GotoDown");

                    if Attribute3 and Attribute2 then
                        local v2532 = u2453.scale or 1;

                        if v2532 == 1 then
                            local v2533 = bv:GetAttribute("Goto") - 0.05;
                            bv:SetAttribute("Goto", (math.clamp(v2533, Attribute3, 100)));
                        else
                            local v2534 = bv:GetAttribute("Goto") - 0.05 * v2532;
                            local math_max_ret = math.max(100 * v2532, Attribute3);
                            bv:SetAttribute("Goto", (math.clamp(v2534, Attribute3, math_max_ret)));
                        end;
                    end;

                    if bv:GetAttribute("RayCheck") then
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        local v2535 = {};
                        local Live = workspace:FindFirstChild("Live");

                        if Live then
                            v2535[#v2535 + 1] = Live;
                        end;

                        local Thrown = workspace:FindFirstChild("Thrown");

                        if Thrown then
                            v2535[#v2535 + 1] = Thrown;
                        end;

                        local v2536 = root:FindFirstAncestorOfClass("Model");

                        if v2536 then
                            v2535[#v2535 + 1] = v2536;
                        end;

                        if u2452.character then
                            v2535[#v2535 + 1] = u2452.character;
                        end;

                        if u2453.container then
                            v2535[#v2535 + 1] = u2453.container;
                        end;

                        RaycastParams_new_ret.FilterDescendantsInstances = v2535;

                        if workspace:Raycast(root.Position, root.CFrame.LookVector * 4, RaycastParams_new_ret) then
                            if not bv:GetAttribute("OldMF") then
                                bv:SetAttribute("OldMF", bv.MaxForce);
                            end;

                            bv.MaxForce = Vector3.new();
                        else
                            local Attribute4 = bv:GetAttribute("OldMF");

                            if Attribute4 then
                                bv.MaxForce = Attribute4;
                            end;
                        end;
                    end;

                    local v2537;

                    if v2530 > 1 then
                        v2537 = bv:GetAttribute("Limit");

                        if v2537 then
                            if v2537 >= v2531 then
                                v2537 = v2531;
                            end;
                        else
                            v2537 = v2531;
                        end;
                    else
                        v2537 = v2531;
                    end;

                    local v2538 = root.CFrame.LookVector * v2537;

                    if bv:GetAttribute("Inverted") then
                        v2538 = -root.CFrame.LookVector * v2537;
                    end;

                    if bv:GetAttribute("NoY") then
                        v2538 = v2538 * Vector3.new(1, 0, 1);
                    end;

                    bv.Velocity = v2538;
                    local Attribute4 = bv:GetAttribute("Side");

                    if Attribute4 then
                        bv.Velocity = bv.Velocity + root.CFrame.RightVector * Attribute4;
                        bv:SetAttribute("Side", Attribute4 * (bv:GetAttribute("SideFallout") or 0.9));
                    end;

                    local Attribute5 = bv:GetAttribute("Aerial");
                    local Attribute6 = bv:GetAttribute("Monster");

                    if Attribute5 then
                        bv.Velocity = bv.Velocity + Vector3.new(0, Attribute5, 0);

                        if not Attribute6 then
                            local v2539 = not bv:GetAttribute("AerialDecrease") and 1 or bv:GetAttribute("AerialDecrease");
                            local v2540 = bv:GetAttribute("Aerial") - v2539;
                            local math_max_ret = math.max(0, v2540);
                            bv:SetAttribute("Aerial", math_max_ret);

                            if math_max_ret <= 0 and not bv:GetAttribute("YForceImmunity") then
                                bv:SetAttribute("Aerial", nil);
                                bv.MaxForce = Vector3.new(bv.MaxForce.X, 0, bv.MaxForce.Y);
                            end;
                        end;

                        if Attribute6 then
                            local Attribute7 = bv:GetAttribute("BeganTick");

                            if tick() - Attribute7 >= 0.1715 then
                                local v2541 = bv:GetAttribute("AerialDecrease") or 0.975;
                                bv:SetAttribute("Aerial", bv:GetAttribute("Aerial") * v2541);
                            end;
                        end;
                    end;

                    bv:SetAttribute("Speed", v2537);

                    if Attribute <= (bv:GetAttribute("End") or 26) or not bv.Parent then
                        u2495.alive = false;
                        pcall(function() -- Line: 7087
                            -- upvalues: bv (copy)
                            bv:Destroy();
                        end);

                        return;
                    end;

                    u2495.elapsed = (u2495.elapsed or 0) + 0.016666666666666666;
                end;
            end);

            return u2495;
        end;

        local v2542 = false;

        for _, v in ipairs({ "mvSpeed", "mvFallout", "mvGoto", "mvGotoDown", "mvLimit", "mvEnd", "mvSide", "mvSideFallout", "mvAerial", "mvAerialDec", "mvMaxForce" }) do
            if u2451[v .. "Track"] and u2451[v .. "Track"].animated then
                v2542 = true;
                break;
            end;
        end;

        if v2542 then
            u2495.conn = RunService2.Heartbeat:Connect(function(p2543) -- Line: 7103
                -- upvalues: u2495 (copy), u2453 (copy), applyAnimated (copy)
                if not u2495.alive then
                    if u2495.conn then
                        u2495.conn:Disconnect();
                        u2495.conn = nil;
                    end;

                    return;
                end;

                local bv = u2495.bv;

                if not (bv and bv.Parent) then
                    u2495.alive = false;

                    return;
                end;

                local v2544 = u2453.freeze or 1;

                if u2453.paused or v2544 < 0.02 then
                    return;
                end;

                u2495.acc = (u2495.acc or 0) + math.min(p2543, 0.25) * v2544;

                while u2495.acc >= 0.016666666666666666 do
                    local v2545 = u2495;
                    v2545.acc = v2545.acc - 0.016666666666666666;
                    applyAnimated(bv, u2495.elapsed or 0);
                    u2495.elapsed = (u2495.elapsed or 0) + 0.016666666666666666;
                end;
            end);
        end;

        return u2495;
    end,

    frame = function(p2546, p2547, p2548, p2549) -- Line: 7123, Name: frame
        return p2546.alive ~= false;
    end,

    destroy = function(u2550) -- Line: 7126, Name: destroy
        u2550.alive = false;

        if u2550.conn then
            pcall(function() -- Line: 7128
                -- upvalues: u2550 (copy)
                u2550.conn:Disconnect();
            end);
        end;

        if u2550.bv then
            pcall(function() -- Line: 7129
                -- upvalues: u2550 (copy)
                u2550.bv:Destroy();
            end);
        end;
    end
};
local u2560 = {
    windowEnd = function(p2552) -- Line: 7143, Name: windowEnd
        local v2553 = tonumber(p2552.duration);
        local math_max_ret = math.max((v2553 == nil or not v2553) and 1 or v2553, 0.05);
        local v2554 = tonumber(p2552.trLifetime);

        return math_max_ret + math.max((v2554 == nil or not v2554) and 0.5 or v2554, 0.05) + 0.1;
    end,

    start = function(p2555, p2556, p2557) -- Line: 7148, Name: start
        local Part = Instance.new("Part");
        Part.Name = "VFXCoreTrail";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "TrailA0";
        Attachment.Parent = Part;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Name = "TrailA1";
        Attachment2.Parent = Part;
        local Trail = Instance.new("Trail");
        Trail.Attachment0 = Attachment;
        Trail.Attachment1 = Attachment2;
        Trail.Parent = Part;
        Part.Parent = p2557.container;
        local v2558 = {
            first = true,
            block = p2555,
            inst = Part,
            a0 = Attachment,
            a1 = Attachment2,
            trail = Trail
        };
        local v2559 = tonumber(p2555.duration);
        v2558.dur = math.max((v2559 == nil or not v2559) and 1 or v2559, 0.05);

        return v2558;
    end
};

function u2560.frame(p2561, p2562, p2563, p2564) -- Line: 7175
    -- upvalues: blockWorldCF (copy), u57 (copy), u2560 (copy)
    local block = p2561.block;
    local inst = p2561.inst;

    if not (inst and inst.Parent) then
        return false;
    end;

    local release = p2563.release;

    if release and release.k <= 0 then
        return false;
    end;

    local v2565 = release and (release.k or 1) or 1;

    if p2564 > p2561.dur then
        if p2561.finalized then
            if p2561.enLast ~= false then
                p2561.enLast = false;
                p2561.trail.Enabled = false;
            end;

            if release then
                local v2566 = 1 - (1 - (p2561.lastTr0 or 0.3)) * v2565;

                if p2561.trLast ~= v2566 then
                    p2561.trLast = v2566;
                    p2561.trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v2566), NumberSequenceKeypoint.new(1, 1) });
                end;
            end;

            return p2564 <= u2560.windowEnd(block);
        end;

        p2561.finalized = true;
        local v2567 = blockWorldCF(block, p2562, p2563, p2561.dur);

        if v2567 and (v2567.Position - inst.Position).Magnitude <= math.max(p2563.scale or 1, 1) * 12 then
            inst.CFrame = v2567;
        end;

        return true;
    end;

    local v2568 = blockWorldCF(block, p2562, p2563, p2564);

    if v2568 then
        if p2561.first or (v2568.Position - inst.Position).Magnitude > math.max(p2563.scale or 1, 1) * 12 then
            p2561.skipTick = true;
        end;

        p2561.first = nil;
        inst.CFrame = v2568;
    end;

    local trWidthTrack = block.trWidthTrack;
    local v2569;

    if trWidthTrack and trWidthTrack.animated then
        v2569 = u57.eval(trWidthTrack, p2564);

        if v2569 == nil then
            v2569 = block.trWidth;
        end;
    else
        v2569 = block.trWidth;
    end;

    local v2570 = tonumber(v2569);
    local v2571 = ((v2570 == nil or not v2570) and 3 or v2570) * (p2563.scale or 1);

    if p2561.wLast ~= v2571 then
        p2561.wLast = v2571;
        p2561.a0.Position = Vector3.new(0, v2571 * 0.5, 0);
        p2561.a1.Position = Vector3.new(0, -v2571 * 0.5, 0);
    end;

    local v2572 = tonumber(p2563.speed);
    local v2573 = 1 / math.clamp((v2572 == nil or not v2572) and 1 or v2572, 0.05, 4);
    local v2574 = tonumber(block.trLifetime);
    local v2575 = math.max((v2574 == nil or not v2574) and 0.5 or v2574, 0.05) * v2573;

    if p2561.lifeLast ~= v2575 then
        p2561.lifeLast = v2575;
        p2561.trail.Lifetime = v2575;
    end;

    local v2576 = block.trFaceCamera == true;

    if p2561.fcLast ~= v2576 then
        p2561.fcLast = v2576;
        p2561.trail.FaceCamera = v2576;
    end;

    local trTransparencyTrack = block.trTransparencyTrack;
    local v2577;

    if trTransparencyTrack and trTransparencyTrack.animated then
        v2577 = u57.eval(trTransparencyTrack, p2564);

        if v2577 == nil then
            v2577 = block.trTransparency;
        end;
    else
        v2577 = block.trTransparency;
    end;

    local v2578 = tonumber(v2577);
    local math_clamp_ret = math.clamp((v2578 == nil or not v2578) and 0.3 or v2578, 0, 1);
    p2561.lastTr0 = math_clamp_ret;
    local v2579 = 1 - (1 - math_clamp_ret) * v2565;

    if p2561.trLast ~= v2579 then
        p2561.trLast = v2579;
        p2561.trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v2579), NumberSequenceKeypoint.new(1, 1) });
    end;

    local v2580 = tonumber(block.trColorR);
    local math_clamp_ret2 = math.clamp((v2580 == nil or not v2580) and 255 or v2580, 0, 255);
    local v2581 = tonumber(block.trColorG);
    local math_clamp_ret3 = math.clamp((v2581 == nil or not v2581) and 255 or v2581, 0, 255);
    local v2582 = tonumber(block.trColorB);
    local math_clamp_ret4 = math.clamp((v2582 == nil or not v2582) and 255 or v2582, 0, 255);

    if p2561.cLastR ~= math_clamp_ret2 or (p2561.cLastG ~= math_clamp_ret3 or p2561.cLastB ~= math_clamp_ret4) then
        p2561.cLastR = math_clamp_ret2;
        p2561.cLastG = math_clamp_ret3;
        p2561.cLastB = math_clamp_ret4;
        p2561.trail.Color = ColorSequence.new(Color3.fromRGB(math_clamp_ret2, math_clamp_ret3, math_clamp_ret4));
    end;

    local v2583;

    if p2561.skipTick then
        p2561.skipTick = nil;
        v2583 = false;
    else
        v2583 = true;
    end;

    if p2561.enLast ~= v2583 then
        p2561.enLast = v2583;
        p2561.trail.Enabled = v2583;
    end;

    return true;
end;

function u2560.destroy(u2584) -- Line: 7270
    if u2584.inst then
        pcall(function() -- Line: 7271
            -- upvalues: u2584 (copy)
            u2584.inst:Destroy();
        end);
    end;

    u2584.inst = nil;
end;

local u2620 = {
    start = function(p2585, p2586, p2587) -- Line: 7291, Name: start
        local Part = Instance.new("Part");
        Part.Name = "VFXCorePointLight";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.5, 0.5, 0.5);
        local PointLight = Instance.new("PointLight");
        PointLight.Shadows = p2585.plShadows == true;
        PointLight.Brightness = 0;
        PointLight.Parent = Part;
        Part.Parent = p2587.container;
        local v2588 = {
            block = p2585,
            inst = Part,
            light = PointLight
        };
        local v2589 = tonumber(p2585.duration);
        v2588.dur = math.max((v2589 == nil or not v2589) and 1 or v2589, 0.01);

        return v2588;
    end,

    frame = function(p2590, p2591, p2592, p2593) -- Line: 7311, Name: frame
        -- upvalues: blockWorldCF (copy), u57 (copy)
        local block = p2590.block;

        if p2590.dur < p2593 then
            return false;
        end;

        if not (p2590.inst and p2590.inst.Parent) then
            return false;
        end;

        local v2594 = blockWorldCF(block, p2591, p2592, p2593);

        if v2594 and p2590.cfLast ~= v2594 then
            p2590.cfLast = v2594;
            p2590.inst.CFrame = v2594;
        end;

        local v2595 = tonumber(block.plTweenIn);
        local v2596 = (v2595 == nil or not v2595) and 0.25 or v2595;
        local v2597 = tonumber(block.plTweenOut);
        local v2598 = (v2597 == nil or not v2597) and 0.25 or v2597;
        local dur = p2590.dur;
        local v2599 = 1;

        if v2596 > 0 and p2593 < v2596 then
            v2599 = p2593 / v2596;
        elseif v2598 > 0 and dur - v2598 < p2593 then
            v2599 = math.max(0, (dur - p2593) / v2598);
        end;

        local plBrightnessTrack = block.plBrightnessTrack;
        local v2600;

        if plBrightnessTrack and plBrightnessTrack.animated then
            v2600 = u57.eval(plBrightnessTrack, p2593);

            if v2600 == nil then
                v2600 = block.plBrightness;
            end;
        else
            v2600 = block.plBrightness;
        end;

        local v2601 = tonumber(v2600);
        local v2602 = (v2601 == nil or not v2601) and 1 or v2601;

        if block.plType == "Pulse" then
            local v2603 = tonumber(block.plPulseRate);
            local v2604 = tonumber(block.plPulseMin);
            local math_clamp_ret = math.clamp((v2604 == nil or not v2604) and 0.2 or v2604, 0, 1);
            local v2605 = math.sin(p2593 * ((v2603 == nil or not v2603) and 2 or v2603) * 3.141592653589793 * 2) * 0.5 + 0.5;
            v2602 = v2602 * (math_clamp_ret + (1 - math_clamp_ret) * v2605);
        end;

        local release = p2592.release;

        if release then
            if release.k <= 0 then
                return false;
            end;

            v2599 = v2599 * release.k;
        end;

        local v2606 = v2602 * v2599;

        if p2590.brLast ~= v2606 then
            p2590.brLast = v2606;
            p2590.light.Brightness = v2606;
        end;

        local plRangeTrack = block.plRangeTrack;
        local v2607;

        if plRangeTrack and plRangeTrack.animated then
            v2607 = u57.eval(plRangeTrack, p2593);

            if v2607 == nil then
                v2607 = block.plRange;
            end;
        else
            v2607 = block.plRange;
        end;

        local v2608 = tonumber(v2607);
        local v2609 = ((v2608 == nil or not v2608) and 12 or v2608) * (p2592.scale or 1);

        if p2590.rgLast ~= v2609 then
            p2590.rgLast = v2609;
            p2590.light.Range = v2609;
        end;

        local plColorTrack = block.plColorTrack;
        local v2610;

        if plColorTrack and plColorTrack.animated then
            v2610 = u57.eval(plColorTrack, p2593);

            if v2610 == nil then
                v2610 = block.plColor;
            end;
        else
            v2610 = block.plColor;
        end;

        if type(v2610) == "table" then
            local Color3_fromRGB = Color3.fromRGB;
            local v2611 = tonumber(v2610.x);
            local math_clamp_ret = math.clamp((v2611 == nil or not v2611) and 255 or v2611, 0, 255);
            local v2612 = tonumber(v2610.y);
            local math_clamp_ret2 = math.clamp((v2612 == nil or not v2612) and 255 or v2612, 0, 255);
            local v2613 = tonumber(v2610.z);
            local v2614 = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2613 == nil or not v2613) and 255 or v2613, 0, 255)));

            if p2590.colLast ~= v2614 then
                p2590.colLast = v2614;
                p2590.light.Color = v2614;
            end;
        end;

        return true;
    end,

    persistOut = function(p2615, p2616) -- Line: 7372, Name: persistOut
        local light = p2615.light;

        if not (light and light.Parent) then
            return;
        end;

        local v2617 = tonumber(p2615.block.plTweenOut);
        local v2618 = tonumber(p2616);
        local math_max_ret = math.max((v2618 == nil or not v2618) and 0.25 or v2618, 0.05);
        local math_clamp_ret = math.clamp((v2617 == nil or not v2617) and 0.25 or v2617, 0.05, math_max_ret);
        pcall(function() -- Line: 7376
            -- upvalues: light (copy), math_clamp_ret (copy)
            game:GetService("TweenService"):Create(light, TweenInfo.new(math_clamp_ret, Enum.EasingStyle.Quad), {
                Brightness = 0
            }):Play();
        end);
    end,

    destroy = function(u2619) -- Line: 7382, Name: destroy
        if u2619.inst then
            pcall(function() -- Line: 7383
                -- upvalues: u2619 (copy)
                u2619.inst:Destroy();
            end);
        end;

        u2619.inst = nil;
        u2619.light = nil;
    end
};
local u2621 = {};

local function hlColor(p2622, p2623, p2624, p2625) -- Line: 7389
    if type(p2622) ~= "table" then
        return Color3.fromRGB(p2623, p2624, p2625);
    end;

    local Color3_fromRGB = Color3.fromRGB;
    local v2626 = tonumber(p2622.x);

    if v2626 ~= nil and v2626 then
        p2623 = v2626;
    end;

    local math_clamp_ret = math.clamp(p2623, 0, 255);
    local v2627 = tonumber(p2622.y);

    if v2627 ~= nil and v2627 then
        p2624 = v2627;
    end;

    local math_clamp_ret2 = math.clamp(p2624, 0, 255);
    local v2628 = tonumber(p2622.z);

    if v2628 ~= nil and v2628 then
        p2625 = v2628;
    end;

    return Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp(p2625, 0, 255)));
end;

local function hlAdornee(p2629) -- Line: 7397
    while p2629 and (p2629 ~= workspace and not (p2629:IsA("BasePart") or p2629:IsA("Model"))) do
        p2629 = p2629.Parent;
    end;

    if p2629 == workspace then
        return nil;
    end;

    return p2629;
end;

function u2621.start(p2630, p2631, p2632) -- Line: 7405
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "VFXCoreHighlight";
    Highlight.Enabled = false;
    Highlight.DepthMode = p2630.hlDepthMode == "Occluded" and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop;
    Highlight.Parent = p2632.container;
    local v2633 = {
        block = p2630,
        inst = Highlight
    };
    local v2634 = tonumber(p2630.duration);
    v2633.dur = math.max((v2634 == nil or not v2634) and 1 or v2634, 0.01);

    return v2633;
end;

function u2621.frame(p2635, p2636, p2637, p2638) -- Line: 7417
    -- upvalues: hlAdornee (copy), u90 (copy), u57 (copy), hlColor (copy)
    local block = p2635.block;

    if p2635.dur < p2638 then
        return false;
    end;

    local inst = p2635.inst;

    if not (inst and inst.Parent) then
        return false;
    end;

    local v2639 = hlAdornee(u90.resolve(block, p2636, p2637, nil, true));

    if p2635.target ~= v2639 then
        p2635.target = v2639;
        inst.Adornee = v2639;
    end;

    local release = p2637.release;
    local v2640;

    if release then
        if release.k <= 0 then
            return false;
        end;

        v2640 = release.k;
    else
        v2640 = 1;
    end;

    local hlFillTransparencyTrack = block.hlFillTransparencyTrack;
    local v2641;

    if hlFillTransparencyTrack and hlFillTransparencyTrack.animated then
        v2641 = u57.eval(hlFillTransparencyTrack, p2638);

        if v2641 == nil then
            v2641 = block.hlFillTransparency;
        end;
    else
        v2641 = block.hlFillTransparency;
    end;

    local v2642 = tonumber(v2641);
    local v2643 = 1 - (1 - math.clamp((v2642 == nil or not v2642) and 0.5 or v2642, 0, 1)) * v2640;
    local hlOutlineTransparencyTrack = block.hlOutlineTransparencyTrack;
    local v2644;

    if hlOutlineTransparencyTrack and hlOutlineTransparencyTrack.animated then
        v2644 = u57.eval(hlOutlineTransparencyTrack, p2638);

        if v2644 == nil then
            v2644 = block.hlOutlineTransparency;
        end;
    else
        v2644 = block.hlOutlineTransparency;
    end;

    local v2645 = tonumber(v2644);
    local v2646 = 1 - (1 - math.clamp((v2645 == nil or not v2645) and 0 or v2645, 0, 1)) * v2640;

    if p2635.fillT ~= v2643 then
        p2635.fillT = v2643;
        inst.FillTransparency = v2643;
    end;

    if p2635.lineT ~= v2646 then
        p2635.lineT = v2646;
        inst.OutlineTransparency = v2646;
    end;

    local hlFillColorTrack = block.hlFillColorTrack;
    local v2647;

    if hlFillColorTrack and hlFillColorTrack.animated then
        v2647 = u57.eval(hlFillColorTrack, p2638);

        if v2647 == nil then
            v2647 = block.hlFillColor;
        end;
    else
        v2647 = block.hlFillColor;
    end;

    local v2648 = hlColor(v2647, 255, 0, 0);

    if p2635.fillC ~= v2648 then
        p2635.fillC = v2648;
        inst.FillColor = v2648;
    end;

    local hlOutlineColorTrack = block.hlOutlineColorTrack;
    local v2649;

    if hlOutlineColorTrack and hlOutlineColorTrack.animated then
        v2649 = u57.eval(hlOutlineColorTrack, p2638);

        if v2649 == nil then
            v2649 = block.hlOutlineColor;
        end;
    else
        v2649 = block.hlOutlineColor;
    end;

    local v2650 = hlColor(v2649, 255, 255, 255);

    if p2635.lineC ~= v2650 then
        p2635.lineC = v2650;
        inst.OutlineColor = v2650;
    end;

    local v2651 = v2639 ~= nil;

    if inst.Enabled ~= v2651 then
        inst.Enabled = v2651;
    end;

    return true;
end;

function u2621.persistOut(p2652, p2653) -- Line: 7458
    local inst = p2652.inst;

    if not (inst and inst.Parent) then
        return;
    end;

    local v2654 = tonumber(p2653);
    local math_clamp_ret = math.clamp((v2654 == nil or not v2654) and 0.25 or v2654, 0.05, 0.25);
    pcall(function() -- Line: 7462
        -- upvalues: inst (copy), math_clamp_ret (copy)
        game:GetService("TweenService"):Create(inst, TweenInfo.new(math_clamp_ret, Enum.EasingStyle.Quad), {
            FillTransparency = 1,
            OutlineTransparency = 1
        }):Play();
    end);
end;

function u2621.destroy(u2655) -- Line: 7468
    if u2655.inst then
        pcall(function() -- Line: 7469
            -- upvalues: u2655 (copy)
            u2655.inst:Destroy();
        end);
    end;

    u2655.inst = nil;
end;

local u2656 = {};

local function obExclude(p2657, p2658) -- Line: 7490
    local v2659 = {};

    if p2658.container then
        v2659[#v2659 + 1] = p2658.container;
    end;

    if p2657.character then
        v2659[#v2659 + 1] = p2657.character;
    end;

    local Effects = workspace:FindFirstChild("Effects");

    if Effects then
        v2659[#v2659 + 1] = Effects;
    end;

    return v2659;
end;

local function sparkInstEnd(p2660, p2661, p2662, p2663) -- Line: 7501
    -- upvalues: u159 (ref)
    local v2664 = u159(p2660, p2662, p2663);

    if v2664 then
        v2664 = v2664.paths;
    end;

    if not v2664 or #v2664 == 0 then
        return nil;
    end;

    local v2665 = tonumber(p2661);
    local math_floor_ret = math.floor((v2665 == nil or not v2665) and 1 or v2665);
    local v2666 = v2664[(math.max(math_floor_ret, 1) - 1) % #v2664 + 1];

    if not (v2666 and (v2666.snaps and #v2666.snaps ~= 0)) then
        return nil;
    end;

    if v2666.live then
        return v2666.endT or 1000000;
    end;

    local v2667 = (#v2666.snaps - 1) / 60;
    local v2668 = tonumber(p2660.duration);
    local math_max_ret = math.max((v2668 == nil or not v2668) and 1 or v2668, 0.05);

    if p2660.name == "Interval" then
        return (v2666.birth or 0) + math_max_ret;
    end;

    local v2669 = v2666.settleT and math.min(v2666.settleT + 0.034, v2667);
    local v2670 = v2666.birth or 0;

    if p2660.mpPersist == true or p2660.mbEmit == "Rate" and p2660.mbPersist ~= false then
        return v2670 + (v2669 or v2667);
    end;

    return math.min(v2670 + (v2669 or math_max_ret), math_max_ret);
end;

local function obPhysicsEnd(p2671, p2672, p2673) -- Line: 7522
    -- upvalues: u1364 (copy), sparkInstEnd (copy)
    local referenceTarget = p2671.referenceTarget;

    if type(referenceTarget) ~= "table" or referenceTarget.path ~= "__anchor__" then
        return nil;
    end;

    local __evOwner = p2671.__evOwner;

    if not __evOwner then
        return nil;
    end;

    local v2674 = __evOwner.time or 0;
    local v2675 = tonumber(__evOwner.duration);
    local v2676 = v2674 + math.max((v2675 == nil or not v2675) and 1 or v2675, 0.05);

    if u1364[__evOwner.name] then
        local success, result = pcall(sparkInstEnd, __evOwner, p2671.__evAnchorIndex or 1, p2672, p2673);

        if success and type(result) == "number" then
            v2676 = v2674 + result;
        end;
    end;

    return v2676;
end;

local function obSize(p2677, u2678) -- Line: 7536
    local v2679 = tonumber(p2677.obSizeMin);
    local u2680 = (v2679 == nil or not v2679) and 0.5 or v2679;
    local v2681 = tonumber(p2677.obSizeMax);
    local v2682 = (v2681 == nil or not v2681) and 1 or v2681;

    if v2682 < u2680 then
        v2682 = u2680;
    end;

    local u2683 = v2682 - u2680;

    local function r() -- Line: 7541
        -- upvalues: u2678 (copy), u2683 (copy), u2680 (copy)
        return u2678:NextNumber() * u2683 + u2680;
    end;

    local v2684 = p2677.obShape or "Random";

    if v2684 == "Cube" then
        local v2685 = u2678:NextNumber() * u2683 + u2680;

        return Vector3.new(v2685, v2685, v2685);
    end;

    if v2684 == "Chunks" then
        local v2686 = u2678:NextNumber() * u2683 + u2680;
        local v2687 = v2686 * (u2678:NextNumber() * 0.5 + 0.5);
        local v2688 = v2686 * (u2678:NextNumber() * 0.1 + 0.35);
        local v2689 = v2686 * (u2678:NextNumber() * 0.6 + 0.6);

        return Vector3.new(v2687, v2688, v2689);
    end;

    if v2684 ~= "Plates" then
        local v2690 = u2678:NextNumber() * u2683 + u2680;
        local v2691 = u2678:NextNumber() * u2683 + u2680;
        local v2692 = u2678:NextNumber() * u2683 + u2680;

        return Vector3.new(v2690, v2691, v2692);
    end;

    local v2693 = u2678:NextNumber() * u2683 + u2680;
    local v2694 = v2693 * (u2678:NextNumber() * 1.1 + 0.5);
    local v2695 = v2693 * (u2678:NextNumber() * 0.08 + 0.08);
    local v2696 = v2693 * (u2678:NextNumber() * 1.1 + 0.5);

    return Vector3.new(v2694, v2695, v2696);
end;

local function obParts(p2697) -- Line: 7562
    local v2698 = {};

    if p2697:IsA("BasePart") then
        v2698[1] = p2697;
    end;

    for _, descendant in ipairs(p2697:GetDescendants()) do
        if descendant:IsA("BasePart") then
            v2698[#v2698 + 1] = descendant;
        end;
    end;

    return v2698;
end;

local function obResolveSource(p2699, p2700) -- Line: 7575
    local obPath = p2699.obPath;

    if type(obPath) ~= "string" or obPath == "" then
        return nil;
    end;

    local l_game = game;
    local v2701 = nil;
    local v2702 = l_game;

    for i in string.gmatch(obPath, "[^%.]+") do
        if i == "game" then
            v2701 = i;
            l_game = v2702;
        else
            l_game = v2702:FindFirstChild(i);

            if not l_game and v2702 == game then
                pcall(function() -- Line: 7584
                    -- upvalues: l_game (ref), i (copy)
                    l_game = game:GetService(i);
                end);
            end;

            if not l_game then
                v2701 = i;
                v2702 = nil;
                break;
            end;

            v2701 = i;
        end;

        v2702 = l_game;
    end;

    if v2702 and v2702 ~= game then
        return v2702;
    end;

    return v2701 and (p2700.assets and p2700.assets:FindFirstChild(v2701)) or nil;
end;

local function obBuild(u2703, p2704, p2705, p2706) -- Line: 7597
    -- upvalues: blockSeedAuthored (copy), obResolveSource (copy), warnOnce (copy), obParts (copy), obSize (copy), obExclude (copy)
    local Random_new_ret = Random.new(blockSeedAuthored(u2703) + ((u2703.__evAnchorIndex or 1) - 1) * 7919);
    local v2707 = p2706.container or workspace;
    local v2708 = {
        kind = u2703.obKind or "Debris",
        rot0 = CFrame.fromEulerAnglesXYZ(Random_new_ret:NextNumber() * 3.141592653589793 * 2, Random_new_ret:NextNumber() * 3.141592653589793 * 2, Random_new_ret:NextNumber() * 3.141592653589793 * 2)
    };
    local v2709 = Random_new_ret:NextNumber() - 0.5;
    local v2710 = Random_new_ret:NextNumber() - 0.5;
    local v2711 = Random_new_ret:NextNumber() - 0.5;
    local Vector3_new_ret = Vector3.new(v2709, v2710, v2711);
    v2708.axis = Vector3_new_ret.Magnitude > 0.0001 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
    v2708.dropRoll = { Random_new_ret:NextNumber(), Random_new_ret:NextNumber(), Random_new_ret:NextNumber() };

    if v2708.kind == "Custom" then
        local v2712 = obResolveSource(u2703, p2706);

        if not (v2712 and (v2712:IsA("BasePart") or v2712:IsA("Model"))) then
            warnOnce(p2706, "obPath:" .. tostring(u2703.obPath), ("Object source \'%s\' not found in this place - block skipped"):format((tostring(u2703.obPath))));

            return nil;
        end;

        local Archivable = v2712.Archivable;
        v2712.Archivable = true;
        local success, result = pcall(v2712.Clone, v2712);
        v2712.Archivable = Archivable;

        if not (success and result) then
            return nil;
        end;

        result.Name = "VFXCoreObject";
        local v2713 = tonumber(u2703.obScale);
        local v2714 = v2713 == nil and 1 or (v2713 or 1);

        if u2703.obScaleRandom == true then
            local v2715 = tonumber(u2703.obScaleMin);
            local v2716 = (v2715 == nil or not v2715) and 0.8 or v2715;
            local v2717 = tonumber(u2703.obScaleMax);
            local v2718 = (v2717 == nil or not v2717) and 1.2 or v2717;

            if v2718 < v2716 then
                v2718 = v2716;
            end;

            v2714 = Random_new_ret:NextNumber(v2716, v2718);
        end;

        local v2719 = v2714 * (p2706.scale or 1);

        if v2719 > 0 and v2719 ~= 1 then
            if result:IsA("Model") then
                pcall(result.ScaleTo, result, v2719);
            else
                result.Size = result.Size * v2719;
            end;
        end;

        v2708.parts = obParts(result);

        if #v2708.parts == 0 then
            result:Destroy();

            return nil;
        end;

        v2708.baseTrans = {};

        for i, v in ipairs(v2708.parts) do
            v.Anchored = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;
            v2708.baseTrans[i] = v.Transparency;
        end;

        if result:IsA("Model") then
            if not result.PrimaryPart then
                result.PrimaryPart = v2708.parts[1];
            end;

            local _, v2720 = result:GetBoundingBox();
            v2708.halfH = v2720.Y * 0.5;
        else
            v2708.halfH = result.Size.Y * 0.5;
        end;

        v2708.model = result;
        result.Parent = v2707;

        return v2708;
    end;

    local Part = Instance.new("Part");
    Part.Name = "VFXCoreObject";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Size = obSize(u2703, Random_new_ret) * (p2706.scale or 1);
    local Slate = Enum.Material.Slate;
    pcall(function() -- Line: 7667
        -- upvalues: Slate (ref), u2703 (copy)
        Slate = Enum.Material[u2703.obMaterial or "Slate"];
    end);
    Part.Material = Slate;
    local Color3_fromRGB = Color3.fromRGB;
    local v2721 = tonumber(u2703.obColorR);
    local math_clamp_ret = math.clamp((v2721 == nil or not v2721) and 100 or v2721, 0, 255);
    local v2722 = tonumber(u2703.obColorG);
    local math_clamp_ret2 = math.clamp((v2722 == nil or not v2722) and 100 or v2722, 0, 255);
    local v2723 = tonumber(u2703.obColorB);
    Part.Color = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2723 == nil or not v2723) and 100 or v2723, 0, 255)));

    if u2703.obFloorSample ~= false and p2704 then
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.IgnoreWater = true;
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = obExclude(p2705, p2706);
        local l_workspace = workspace;
        local v2724 = p2704.Position + Vector3.new(0, 2, 0);
        local v2725 = math.max(p2706.scale or 1, 1) * -120;
        local u2726 = l_workspace:Raycast(v2724, Vector3.new(0, v2725, 0), RaycastParams_new_ret);

        if u2726 and u2726.Instance then
            if u2726.Instance:IsA("Terrain") then
                Part.Material = u2726.Material;
                local success, result = pcall(function() -- Line: 7682
                    -- upvalues: u2726 (copy)
                    return workspace.Terrain:GetMaterialColor(u2726.Material);
                end);

                if success and result then
                    Part.Color = result;
                end;
            elseif u2726.Instance:IsA("BasePart") then
                Part.Material = u2726.Instance.Material;
                Part.Color = u2726.Instance.Color;
            end;
        end;
    end;

    v2708.baseMat = Part.Material;
    v2708.baseColor = Part.Color;

    if u2703.obGlowStart == true then
        local v2727 = tonumber(u2703.obGlowTime);
        v2708.glowT = math.max((v2727 == nil or not v2727) and 1.2 or v2727, 0.05);
        local Color3_fromRGB2 = Color3.fromRGB;
        local v2728 = tonumber(u2703.obGlowR);
        local math_clamp_ret3 = math.clamp((v2728 == nil or not v2728) and 255 or v2728, 0, 255);
        local v2729 = tonumber(u2703.obGlowG);
        local math_clamp_ret4 = math.clamp((v2729 == nil or not v2729) and 0 or v2729, 0, 255);
        local v2730 = tonumber(u2703.obGlowB);
        v2708.glowColor = Color3_fromRGB2(math_clamp_ret3, math_clamp_ret4, (math.clamp((v2730 == nil or not v2730) and 0 or v2730, 0, 255)));
        v2708.glowOverlay = u2703.obGlowOverlay == true;

        if u2703.obAsh == true then
            v2708.baseMat = Enum.Material.Slate;
            v2708.baseColor = Color3.new(0, 0, 0);
        end;
    end;

    v2708.model = Part;
    v2708.parts = { Part };
    v2708.baseTrans = { 0 };
    v2708.halfH = Part.Size.Y * 0.5;
    Part.Parent = v2707;

    return v2708;
end;

local function obPlace(p2731, p2732) -- Line: 7715
    if p2731.model:IsA("Model") then
        p2731.model:PivotTo(p2732);

        return;
    end;

    p2731.model.CFrame = p2732;
end;

local function obRotation(p2733, p2734, p2735) -- Line: 7723
    if (p2734.obRotMode or "Absolute") == "Absolute" then
        return nil;
    end;

    local v2736 = tonumber(p2734.obSpin);
    local math_rad_ret = math.rad((v2736 == nil or not v2736) and 240 or v2736);

    return CFrame.fromAxisAngle(p2733.axis, math_rad_ret * p2735) * p2733.rot0;
end;

local function obFlatRot(p2737) -- Line: 7732
    local v2738 = -2;
    local v2739 = nil;

    for _, v in ipairs({
        p2737.XVector,
        p2737.YVector,
        p2737.ZVector,
        -p2737.XVector,
        -p2737.YVector,
        -p2737.ZVector
    }) do
        local v2740 = v:Dot(Vector3.new(0, 1, 0));

        if v2738 < v2740 then
            v2739 = v;
            v2738 = v2740;
        end;
    end;

    if not v2739 or v2738 > 0.9999 then
        return p2737;
    end;

    local v2741 = v2739:Cross(Vector3.new(0, 1, 0));

    if v2741.Magnitude < 0.00001 then
        return p2737;
    end;

    local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
    local Unit = v2741.Unit;
    local math_clamp_ret = math.clamp(v2738, -1, 1);

    return CFrame_fromAxisAngle(Unit, (math.acos(math_clamp_ret))) * p2737;
end;

local function obSetTrans(p2742, p2743) -- Line: 7745
    for i, v in ipairs(p2742.parts) do
        local v2744 = p2742.baseTrans[i] or 0;
        v.Transparency = v2744 + (1 - v2744) * p2743;
    end;
end;

local function obMakeGlowOverlay(u2745, p2746) -- Line: 7752
    local Archivable = u2745.Archivable;
    u2745.Archivable = true;
    local u2747 = u2745:Clone();
    u2745.Archivable = Archivable;

    if not u2747 then
        return nil;
    end;

    for _, child in ipairs(u2747:GetChildren()) do
        if not child:IsA("DataModelMesh") then
            child:Destroy();
        end;
    end;

    for i in pairs(u2747:GetAttributes()) do
        u2747:SetAttribute(i, nil);
    end;

    if u2747:IsA("MeshPart") then
        pcall(function() -- Line: 7763
            -- upvalues: u2747 (copy)
            u2747.TextureID = "";
        end);
    end;

    u2747.Name = "GlowOverlay";
    u2747.Archivable = false;
    u2747.Material = Enum.Material.Neon;
    u2747.Color = p2746 or Color3.new(1, 0, 0);
    u2747.Transparency = 0;
    u2747.Reflectance = 0;
    u2747.CastShadow = false;
    u2747.CanCollide = false;
    u2747.CanQuery = false;
    u2747.CanTouch = false;
    u2747.Massless = true;
    u2747.Anchored = false;
    u2747.Size = u2745.Size + Vector3.new(0.01, 0.01, 0.01);
    u2747.CFrame = u2745.CFrame;
    u2747.Parent = u2745;
    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = u2745;
    WeldConstraint.Part1 = u2747;
    WeldConstraint.Parent = u2747;
    local u2748 = u2745:GetPropertyChangedSignal("Size"):Connect(function() -- Line: 7783
        -- upvalues: u2747 (copy), u2745 (copy)
        if u2747.Parent then
            u2747.Size = u2745.Size + Vector3.new(0.01, 0.01, 0.01);
        end;
    end);
    u2747.Destroying:Connect(function() -- Line: 7786
        -- upvalues: u2748 (copy)
        u2748:Disconnect();
    end);

    return u2747;
end;

local function obGlow(p2749, p2750) -- Line: 7790
    -- upvalues: obMakeGlowOverlay (copy)
    local model = p2749.model;

    if not (p2749.glowT and model:IsA("BasePart")) then
        return;
    end;

    if p2749.glowOverlay then
        model.Material = p2749.baseMat;
        model.Color = p2749.baseColor;

        if p2750 >= 0 and (p2750 < p2749.glowT and model.Transparency < 1) then
            if not (p2749.ovl and p2749.ovl.Parent) then
                p2749.ovl = obMakeGlowOverlay(model, p2749.glowColor);
            end;

            if p2749.ovl then
                local ovl = p2749.ovl;
                local v2751 = 3.141592653589793 * math.clamp(p2750 / p2749.glowT, 0, 1);
                local v2752 = 0.5 - math.cos(v2751) * 0.5;
                ovl.Transparency = math.max(v2752, model.Transparency);

                return;
            end;
        elseif p2749.ovl then
            p2749.ovl:Destroy();
            p2749.ovl = nil;
        end;

        return;
    end;

    if p2750 < p2749.glowT then
        model.Material = p2750 < p2749.glowT * 0.4 and Enum.Material.Neon or p2749.baseMat;
        model.Color = p2749.glowColor:Lerp(p2749.baseColor, (math.clamp(p2750 / p2749.glowT, 0, 1)));

        return;
    end;

    model.Material = p2749.baseMat;
    model.Color = p2749.baseColor;
end;

local function obDropBuild(p2753, p2754, p2755, p2756, p2757, p2758) -- Line: 7817
    -- upvalues: obExclude (copy)
    local v2759 = p2758.scale or 1;
    local workspace_Gravity = workspace.Gravity;
    local v2760 = (workspace_Gravity <= 0 and 196.2 or workspace_Gravity) * v2759;
    local v2761 = tonumber(p2754.obDropBounce);
    local math_clamp_ret = math.clamp((v2761 == nil or not v2761) and 0.4 or v2761, 0, 0.95);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = obExclude(p2757, p2758);
    local l_workspace = workspace;
    local v2762 = math.max(v2759, 1) * -300;
    local v2763 = l_workspace:Raycast(p2755 + Vector3.new(0, 1, 0), Vector3.new(0, v2762, 0), RaycastParams_new_ret);
    local v2764 = v2763 and v2763.Position.Y + p2753.halfH or p2755.Y - 60 * v2759;
    local v2765 = {};
    local v2766 = 0;

    for i = 1, 8 do
        local v2767 = p2756.Y * p2756.Y + 2 * v2760 * math.max(p2755.Y - v2764, 0);
        local math_sqrt_ret = math.sqrt(v2767);
        local math_max_ret = math.max((p2756.Y + math_sqrt_ret) / v2760, 0.001);
        v2765[#v2765 + 1] = {
            t0 = v2766,
            p = p2755,
            v = p2756
        };
        local v2768 = p2756.Y - v2760 * math_max_ret;
        p2755 = Vector3.new(p2755.X + p2756.X * math_max_ret, v2764, p2755.Z + p2756.Z * math_max_ret);
        v2766 = v2766 + math_max_ret;
        p2756 = Vector3.new(p2756.X * 0.6, -v2768 * math_clamp_ret, p2756.Z * 0.6);

        if p2756.Y < 3 * v2759 then
            break;
        end;

        local _ = i;
    end;

    p2753.drop = {
        segs = v2765,
        restT = v2766,
        restP = p2755,
        g = v2760
    };
end;

local function obDropPos(p2769, p2770) -- Line: 7843
    if p2769.restT <= p2770 then
        return p2769.restP;
    end;

    local v2771 = p2769.segs[1];

    for i = #p2769.segs, 1, -1 do
        if p2769.segs[i].t0 <= p2770 then
            v2771 = p2769.segs[i];
            break;
        end;

        local _ = i;
    end;

    local v2772 = p2770 - v2771.t0;

    return Vector3.new(v2771.p.X + v2771.v.X * v2772, v2771.p.Y + v2771.v.Y * v2772 - 0.5 * p2769.g * v2772 * v2772, v2771.p.Z + v2771.v.Z * v2772);
end;

local function obRetire(u2773) -- Line: 7859
    if not (u2773 and u2773.Parent) then
        return;
    end;

    local Descendants = u2773:GetDescendants();
    table.insert(Descendants, u2773);
    local u2774 = 0;

    for _, v in ipairs(Descendants) do
        if v:IsA("ParticleEmitter") then
            pcall(function() -- Line: 7866
                -- upvalues: u2774 (ref), v (copy)
                u2774 = math.max(u2774, v.Lifetime.Max);
            end);
            pcall(function() -- Line: 7867
                -- upvalues: v (copy)
                v.Enabled = false;
            end);
        elseif v:IsA("Trail") then
            pcall(function() -- Line: 7869
                -- upvalues: u2774 (ref), v (copy)
                u2774 = math.max(u2774, v.Lifetime);
            end);
            pcall(function() -- Line: 7870
                -- upvalues: v (copy)
                v.Enabled = false;
            end);
        elseif v:IsA("Beam") then
            pcall(function() -- Line: 7872
                -- upvalues: v (copy)
                v.Enabled = false;
            end);
        elseif v:IsA("PointLight") or (v:IsA("SpotLight") or (v:IsA("SurfaceLight") or v:IsA("Highlight"))) then
            pcall(function() -- Line: 7874
                -- upvalues: v (copy)
                v.Enabled = false;
            end);
        elseif v:IsA("BasePart") then
            pcall(function() -- Line: 7876
                -- upvalues: v (copy)
                v.Transparency = 1;
                v.Anchored = true;
            end);
        elseif v:IsA("Decal") or v:IsA("Texture") then
            pcall(function() -- Line: 7881
                -- upvalues: v (copy)
                v.Transparency = 1;
            end);
        end;
    end;

    if u2774 <= 0 then
        u2773:Destroy();
    else
        local u2775 = workspace:FindFirstChild("Effects") or (workspace:FindFirstChild("Thrown") or workspace);
        pcall(function() -- Line: 7890
            -- upvalues: u2773 (copy), u2775 (copy)
            u2773.Parent = u2775;
        end);
        task.delay(u2774 + 0.25, function() -- Line: 7891
            -- upvalues: u2773 (copy)
            if u2773.Parent then
                u2773:Destroy();
            end;
        end);
    end;
end;

function u2656.windowEnd(p2776) -- Line: 7897
    local v2777 = tonumber(p2776.duration);
    local math_max_ret = math.max((v2777 == nil or not v2777) and 1 or v2777, 0.05);

    if p2776.obLife == "Physics" then
        local __evOwner = p2776.__evOwner;

        if __evOwner then
            local v2778 = tonumber(__evOwner.duration);
            local math_max_ret2 = math.max((v2778 == nil or not v2778) and 1 or v2778, 0.05);

            if __evOwner.mpPersist == true or __evOwner.mbEmit == "Rate" and __evOwner.mbPersist ~= false then
                math_max_ret2 = math_max_ret2 + 30;
            end;

            math_max_ret = math.max((__evOwner.time or 0) + math_max_ret2 - (p2776.time or 0), 0.05);
        end;
    end;

    local v2779 = p2776.obEnd or "Destroy";
    local v2780 = 0;
    local v2781;

    if v2779 == "Fade" then
        local v2782 = tonumber(p2776.obFadeTime);
        v2781 = math.max((v2782 == nil or not v2782) and 0.3 or v2782, 0);
    else
        v2781 = v2779 == "Drop" and 12 or v2780;
    end;

    return math_max_ret + v2781 + 0.1;
end;

function u2656.start(p2783, p2784, p2785) -- Line: 7922
    -- upvalues: obPhysicsEnd (copy)
    local v2786 = {
        block = p2783
    };
    local v2787 = tonumber(p2783.duration);
    local math_max_ret = math.max((v2787 == nil or not v2787) and 1 or v2787, 0.05);

    if p2783.obLife == "Physics" then
        local v2788 = obPhysicsEnd(p2783, p2784, p2785);

        if v2788 then
            local v2789 = tonumber(p2783.obEndPct);
            local v2790 = math.clamp((v2789 == nil or not v2789) and 100 or v2789, 1, 100) / 100;
            math_max_ret = math.max((v2788 - (p2783.time or 0)) * v2790, 0.05);

            if p2783.obFlat ~= false and (p2783.obRotMode or "Absolute") == "Tumble" then
                v2786.settleRel = v2788 - (p2783.time or 0) - 0.05;
            end;
        end;
    end;

    v2786.endLocal = math_max_ret;

    return v2786;
end;

function u2656.frame(u2791, u2792, u2793, p2794) -- Line: 7942
    -- upvalues: blockWorldCF (copy), obFlatRot (copy), obBuild (copy), obGlow (copy), obSetTrans (copy), obRetire (copy), obDropBuild (copy), obDropPos (copy)
    local block = u2791.block;
    local v2795 = block.obEnd or "Destroy";
    local v2796 = tonumber(block.obFadeTime);
    local math_max_ret = math.max((v2796 == nil or not v2796) and 0.3 or v2796, 0);
    local v2797 = tonumber(block.obLinger);
    local math_max_ret2 = math.max((v2797 == nil or not v2797) and 3 or v2797, 0);

    local function pose(p2798) -- Line: 7948
        -- upvalues: blockWorldCF (ref), block (copy), u2792 (copy), u2793 (copy), u2791 (copy), obFlatRot (ref)
        local v2799 = blockWorldCF(block, u2792, u2793, p2798);

        if not v2799 then
            return nil;
        end;

        local entry = u2791.entry;
        local v2800, v2801;

        if u2791.settleRel and u2791.settleRel < p2798 then
            v2800 = u2791.settleRel;
            v2801 = math.clamp((p2798 - u2791.settleRel) / 0.25, 0, 1);
        else
            v2800 = p2798;
            v2801 = 0;
        end;

        local v2802 = block;
        local v2803;

        if (v2802.obRotMode or "Absolute") == "Absolute" then
            v2803 = nil;
        else
            local v2804 = tonumber(v2802.obSpin);
            local math_rad_ret = math.rad((v2804 == nil or not v2804) and 240 or v2804);
            v2803 = CFrame.fromAxisAngle(entry.axis, math_rad_ret * v2800) * entry.rot0;
        end;

        if v2803 and v2801 > 0 then
            v2803 = v2803:Lerp(obFlatRot(v2803), v2801);
        end;

        local v2805;

        if v2803 then
            v2805 = CFrame.new(v2799.Position) * v2803 or v2799;
        else
            v2805 = v2799;
        end;

        if entry.model:IsA("Model") then
            entry.model:PivotTo(v2805);
        else
            entry.model.CFrame = v2805;
        end;

        u2791.lastSpinT = v2800;

        return v2799;
    end;

    if p2794 <= u2791.endLocal then
        if not u2791.entry then
            local v2806 = blockWorldCF(block, u2792, u2793, p2794);

            if not v2806 then
                return true;
            end;

            u2791.entry = obBuild(block, v2806, u2792, u2793);

            if not u2791.entry then
                return false;
            end;

            u2791.model = u2791.entry.model;
        end;

        local v2807 = pose(p2794);
        obGlow(u2791.entry, p2794);
        obSetTrans(u2791.entry, 0);

        if v2807 then
            local v2808;

            if u2791.lastT then
                v2808 = p2794 - u2791.lastT or nil;
            else
                v2808 = nil;
            end;

            if v2808 and (v2808 > 0 and (v2808 <= 0.25 and u2791.lastPos)) then
                u2791.entry.vel = (v2807.Position - u2791.lastPos) / v2808;
            end;

            u2791.lastPos = v2807.Position;
            u2791.lastT = p2794;
        end;

        return true;
    end;

    local entry = u2791.entry;

    if not entry then
        return false;
    end;

    local v2809 = p2794 - u2791.endLocal;
    local v2810 = 0;
    local v2811;

    if v2795 == "Fade" then
        v2811 = math_max_ret;
    else
        v2811 = v2795 == "Drop" and (entry.drop and (entry.drop.restT + math_max_ret2 + math_max_ret or 12) or 12) or v2810;
    end;

    if v2811 + (v2795 == "Destroy" and 0.001 or 0.05) >= v2809 then
        local v2812 = u2791.lastSpinT or u2791.endLocal;

        if v2795 == "Fade" then
            pose(p2794);
            obSetTrans(entry, math_max_ret > 0 and math.clamp(v2809 / math_max_ret, 0, 1) or 1);
        elseif v2795 == "Drop" then
            if not entry.drop then
                local v2813 = u2791.lastPos or entry.model:GetPivot().Position;
                local v2814 = entry.vel or Vector3.new(0, 0, 0);
                local v2815 = u2793.scale or 1;

                if v2814.Magnitude > 150 * v2815 then
                    v2814 = v2814.Unit * (150 * v2815);
                end;

                local v2816 = tonumber(block.obDropKick);
                local v2817 = math.max((v2816 == nil or not v2816) and 0 or v2816, 0) * v2815;
                obDropBuild(entry, block, v2813, v2814 + Vector3.new((entry.dropRoll[1] - 0.5) * v2817 * 0.6, v2817, (entry.dropRoll[3] - 0.5) * v2817 * 0.6), u2792, u2793);
            end;

            local drop = entry.drop;
            local v2818 = obDropPos(drop, v2809);
            local v2819 = v2812 + math.min(v2809, drop.restT);
            local v2820;

            if (block.obRotMode or "Absolute") == "Absolute" then
                v2820 = nil;
            else
                local v2821 = tonumber(block.obSpin);
                local math_rad_ret = math.rad((v2821 == nil or not v2821) and 240 or v2821);
                v2820 = CFrame.fromAxisAngle(entry.axis, math_rad_ret * v2819) * entry.rot0;
            end;

            if v2820 and (block.obFlat ~= false and drop.restT < v2809) then
                v2820 = v2820:Lerp(obFlatRot(v2820), (math.clamp((v2809 - drop.restT) / 0.25, 0, 1)));
            end;

            local v2822 = v2820 and CFrame.new(v2818) * v2820 or CFrame.new(v2818) * entry.model:GetPivot().Rotation;

            if entry.model:IsA("Model") then
                entry.model:PivotTo(v2822);
            else
                entry.model.CFrame = v2822;
            end;

            obGlow(entry, v2812 + v2809);
            local v2823 = drop.restT + math_max_ret2;
            local v2824 = v2823 < v2809 and (math_max_ret > 0 and math.clamp((v2809 - v2823) / math_max_ret, 0, 1) or 1) or 0;
            local v2825 = v2824 * v2824;
            obSetTrans(entry, v2825);

            if not entry.fadeBaseSizes then
                entry.fadeBaseSizes = {};

                for i, v in ipairs(entry.parts) do
                    entry.fadeBaseSizes[i] = v.Size;
                end;

                if entry.model:IsA("Model") then
                    local success, result = pcall(entry.model.GetScale, entry.model);
                    entry.fadeBaseScale = success and result and result or 1;
                end;
            end;

            if entry.model:IsA("Model") then
                local ScaleTo = entry.model.ScaleTo;
                local model = entry.model;
                local v2826 = math.max(1 - v2825, 0.001) * (entry.fadeBaseScale or 1);
                pcall(ScaleTo, model, v2826);
            else
                for i, v in ipairs(entry.parts) do
                    local v2827 = entry.fadeBaseSizes[i];

                    if v2827 then
                        v.Size = v2827 * math.max(1 - v2825, 0);
                    end;
                end;
            end;
        end;

        return true;
    end;

    obRetire(entry.model);
    u2791.entry = nil;
    u2791.model = nil;

    return false;
end;

function u2656.destroy(p2828) -- Line: 8060
    -- upvalues: obRetire (copy)
    if p2828.entry and p2828.entry.model then
        pcall(obRetire, p2828.entry.model);
    end;

    p2828.entry = nil;
    p2828.model = nil;
end;

local u2829 = {};

local function shiftSubtree(p2830, p2831, p2832) -- Line: 8083
    -- upvalues: shiftSubtree (copy)
    p2831.time = (p2831.time or 0) + p2832;

    if p2830.bumpEndTime then
        local bumpEndTime = p2830.bumpEndTime;
        local v2833 = p2831.time or 0;
        local v2834 = tonumber(p2831.duration);
        bumpEndTime(v2833 + math.max((v2834 == nil or not v2834) and 1 or v2834, 0.05));
    end;

    local v2835 = p2830.evKids and p2830.evKids[p2831];

    if v2835 then
        for _, v in ipairs(v2835) do
            shiftSubtree(p2830, v, p2832);
        end;
    end;
end;

local function cancelSubtree(p2836, p2837) -- Line: 8094
    -- upvalues: cancelSubtree (copy)
    if p2836.cancelBlock then
        p2836.cancelBlock(p2837);
    end;

    local v2838 = p2836.evKids and p2836.evKids[p2837];

    if v2838 then
        for _, v in ipairs(v2838) do
            cancelSubtree(p2836, v);
        end;
    end;
end;

local function parkSubtree(p2839, p2840, p2841) -- Line: 8102
    -- upvalues: parkSubtree (copy)
    p2840.time = (p2840.time or 0) + p2841;
    local v2842 = p2839.evKids and p2839.evKids[p2840];

    if v2842 then
        for _, v in ipairs(v2842) do
            parkSubtree(p2839, v, p2841);
        end;
    end;
end;

local function retimeRiders(p2843, p2844, p2845) -- Line: 8110
    -- upvalues: u159 (ref), parkSubtree (copy), sparkInstEnd (copy), cancelSubtree (copy), shiftSubtree (copy)
    local v2846 = p2845.retime and p2845.retime[p2843];

    if not v2846 then
        return;
    end;

    p2845.retime[p2843] = nil;
    local v2847 = p2843.time or 0;
    local v2848 = tonumber(p2843.duration);
    local math_max_ret = math.max((v2848 == nil or not v2848) and 1 or v2848, 0.05);
    local v2849 = {};
    local success, result = pcall(u159, p2843, p2844, p2845);
    local u2850;

    if success and type(result) == "table" then
        u2850 = result.paths or nil;
    else
        u2850 = nil;
    end;

    local v2851;

    if u2850 and (u2850[1] and u2850[1].live) then
        v2851 = u2850[1] or nil;
    else
        v2851 = nil;
    end;

    if v2851 then
        local v2852 = {
            contact = {},
            ["end"] = {},
            clip = {}
        };

        for _, v in ipairs(v2846) do
            if v.slot == "contact" or v.slot == "end" then
                parkSubtree(p2845, v.block, 1000000);
                table.insert(v2852[v.slot], v);
            elseif not v.sound then
                table.insert(v2852.clip, v.block);
            end;
        end;

        v2851.pend = v2852;

        return;
    end;

    local function recOf(p2853) -- Line: 8133
        -- upvalues: u2850 (copy)
        if not u2850 or #u2850 == 0 then
            return nil;
        end;

        local v2854 = tonumber(p2853);
        local math_floor_ret = math.floor((v2854 == nil or not v2854) and 1 or v2854);

        return u2850[(math.max(math_floor_ret, 1) - 1) % #u2850 + 1];
    end;

    local v2855 = nil;

    for _, v in ipairs(v2846) do
        local v2856 = v.inst or 1;

        if v2849[v2856] == nil then
            local success2, result2 = pcall(sparkInstEnd, p2843, v2856, p2844, p2845);

            if not (success2 and (type(result2) == "number" and result2)) then
                result2 = math_max_ret;
            end;

            v2849[v2856] = result2;
        end;

        local v2857 = v2847 + v2849[v2856];
        local block = v.block;
        local v2858 = v.off or 0;
        local v2859;

        if u2850 and #u2850 ~= 0 then
            local v2860 = tonumber(v2856);
            local math_floor_ret = math.floor((v2860 == nil or not v2860) and 1 or v2860);
            v2859 = u2850[(math.max(math_floor_ret, 1) - 1) % #u2850 + 1];
        else
            v2859 = nil;
        end;

        if v2859 and v2859.dead then
            cancelSubtree(p2845, block);
        elseif v.slot == "contact" then
            local v2861;

            if u2850 and #u2850 ~= 0 then
                local v2862 = tonumber(v2856);
                local math_floor_ret = math.floor((v2862 == nil or not v2862) and 1 or v2862);
                v2861 = u2850[(math.max(math_floor_ret, 1) - 1) % #u2850 + 1];
            else
                v2861 = nil;
            end;

            if v2861 and v2861.contactT then
                shiftSubtree(p2845, block, v2847 + (v2861.birth or 0) + v2861.contactT + v2858 - (block.time or 0));
            else
                cancelSubtree(p2845, block);
            end;
        elseif v.slot == "end" then
            local v2863;

            if u2850 and #u2850 ~= 0 then
                local v2864 = tonumber(v2856);
                local math_floor_ret = math.floor((v2864 == nil or not v2864) and 1 or v2864);
                v2863 = u2850[(math.max(math_floor_ret, 1) - 1) % #u2850 + 1];
            else
                v2863 = nil;
            end;

            if p2843.mbDetect == true and (v2863 and v2863.contactT) then
                cancelSubtree(p2845, block);
            else
                if v.sound then
                    if v2855 == nil then
                        for i = 1, math.max(u2850 and (#u2850 or 1) or 1, 1) do
                            local success2, result2 = pcall(sparkInstEnd, p2843, i, p2844, p2845);

                            if not (success2 and (type(result2) == "number" and result2)) then
                                result2 = math_max_ret;
                            end;

                            local v2865;

                            if v2855 == nil or result2 < v2855 then
                                v2855 = result2;
                                v2865 = i;
                            else
                                v2865 = i;
                            end;
                        end;
                    end;

                    v2857 = v2847 + v2855;
                end;

                shiftSubtree(p2845, block, v2857 + v2858 - (block.time or 0));
            end;
        elseif v.slot == "start" and (p2843.name ~= "Spark" and not v.sound) then
            local v2866 = v2857 - (block.time or 0);

            if v2866 > 0.01 and v2866 < (block.duration or 0) then
                block.duration = v2866;
            end;
        elseif v.slot == "active" then
            local v2867 = v2857 - (block.time or 0);

            if v2867 <= 0.01 then
                if p2845.cancelBlock then
                    p2845.cancelBlock(block);
                end;
            elseif v.fullSpan or v2867 < (block.duration or 0) then
                block.duration = v2867;

                if p2845.bumpEndTime then
                    p2845.bumpEndTime((block.time or 0) + v2867);
                end;
            end;
        end;
    end;
end;

function u2829.windowEnd(p2868) -- Line: 8195
    -- upvalues: mbBirths (copy)
    local v2869 = tonumber(p2868.duration);
    local math_max_ret = math.max((v2869 == nil or not v2869) and 1 or v2869, 0.05);

    if p2868.name == "Interval" then
        local v2870 = mbBirths(p2868);

        return math_max_ret + (v2870 and v2870[#v2870] or 0);
    end;

    if p2868.mpPersist == true or p2868.mbEmit == "Rate" and p2868.mbPersist ~= false then
        return math_max_ret + 30;
    end;

    return math_max_ret;
end;

function u2829.start(p2871, p2872, p2873) -- Line: 8207
    -- upvalues: u159 (ref), retimeRiders (copy)
    pcall(u159, p2871, p2872, p2873);
    pcall(retimeRiders, p2871, p2872, p2873);
    local livePendingResolve = p2873.livePendingResolve;

    if livePendingResolve and (p2873.liveRecs and (p2873.liveRecs[p2871] and p2873.resolveLive)) then
        p2873.livePendingResolve = nil;
        p2873.resolveLive(p2871, livePendingResolve.kind, livePendingResolve.cf);
    end;

    return {
        block = p2871
    };
end;

function u2829.frame(p2874, p2875, p2876, p2877) -- Line: 8221
    -- upvalues: u2829 (copy)
    if p2876.release then
        return false;
    end;

    local v2878 = p2876.liveRecs and p2876.liveRecs[p2874.block];

    if v2878 and not (v2878.resolved or (not p2876.resolveLive or u2829.windowEnd(p2874.block) - 0.05 > p2877)) then
        p2876.resolveLive(p2874.block, "end");
    end;

    return p2877 <= u2829.windowEnd(p2874.block);
end;

function u2829.destroy(p2879) -- Line: 8232
end;

local function categoryOf(p2880) -- Line: 8234
    return p2880.category or "Effects";
end;

local function driverFor(p2881) -- Line: 8240
    -- upvalues: u907 (copy), u1505 (copy), u2656 (copy), u2560 (copy), u2620 (copy), u2621 (copy), u1662 (copy), u1661 (copy), u2551 (copy), u1364 (copy), u2829 (copy), u1363 (copy), u1774 (copy), u2446 (copy)
    local v2882 = p2881.category or "Effects";

    if p2881.serverOwned then
        return nil, true;
    end;

    if v2882 == "Effects" then
        return u907;
    end;

    if p2881.name == "Beam Circle" or p2881.name == "Beam Line" then
        return u1505;
    end;

    if p2881.name == "Object" then
        return u2656;
    end;

    if p2881.name == "Trail" then
        return u2560;
    end;

    if p2881.name == "PointLight" then
        return u2620;
    end;

    if p2881.name == "Highlight" then
        return u2621;
    end;

    if u1662[p2881.name] then
        return u1661;
    end;

    if p2881.name == "Reference Part" or (p2881.name == "Random" or p2881.name == "Wait") then
        return nil, true;
    end;

    if v2882 == "Motion" and p2881.name == "Movement" then
        return u2551;
    end;

    if v2882 == "Motion" and u1364[p2881.name] then
        return u2829;
    end;

    if v2882 == "Motion" and not u1363[p2881.name] then
        return nil, true;
    end;

    if p2881.name == "Freeze" then
        return nil, true;
    end;

    if v2882 == "Modules" then
        return u1774;
    end;

    if v2882 == "Sound" then
        return u2446;
    end;

    return nil, false;
end;

local u2883 = {};
local u2884 = {
    [u907] = true,
    [u2656] = true,
    [u1661] = true,
    [u2551] = true
};

function u3.play(p2885, p2886) -- Line: 8297
    -- upvalues: decodeSkill (copy), u3 (copy), deepCopy (copy), u2883 (copy), toCF (copy), driverFor (copy), warnOnce (copy), expandEvents (copy), u1774 (copy), cancelSubtree (copy), shiftSubtree (copy), u907 (copy), u57 (copy), RunService (copy), u2884 (copy), u2551 (copy), u459 (copy)
    local u2887 = p2886 or {};
    local v2888 = decodeSkill(p2885);
    local branch = u2887.branch;
    local v2889 = "Main";
    local v2890;

    if v2888.branches then
        branch = branch;
        local v2891;

        if branch then
            v2891 = v2888.branches[branch];
        else
            v2891 = branch;
        end;

        if v2891 then
            v2889 = tostring(branch);
        else
            if branch and u3.Warnings then
                warn("[VFXCore] branch \'" .. tostring(branch) .. "\' not in skill - falling back");
            end;

            local defaultBranch = v2888.defaultBranch;
            defaultBranch = defaultBranch;

            if defaultBranch then
                v2891 = v2888.branches[defaultBranch];
            else
                v2891 = defaultBranch;
            end;

            if v2891 then
                v2889 = tostring(defaultBranch);
            else
                v2891 = v2888.branches.Main;

                if v2891 then
                    v2889 = "Main";
                else
                    local v2892;
                    v2892, v2891 = next(v2888.branches);
                    v2889 = tostring(v2892 or "Main");
                end;
            end;
        end;

        v2890 = v2891 and (v2891.layers or (v2891 or {})) or {};
    else
        v2890 = v2888.layers or v2888;
    end;

    if u2887.intervalPath ~= nil or u2887.intervalSpeed ~= nil then
        v2890 = deepCopy(v2890);
        local u2893;

        if type(u2887.intervalPath) == "table" then
            u2893 = {};

            for _, v in ipairs(u2887.intervalPath) do
                local v2894 = typeof(v) == "Vector3" and v or (typeof(v) == "CFrame" and v.Position or nil);

                if v2894 then
                    u2893[#u2893 + 1] = v2894;
                end;
            end;

            if #u2893 < 2 then
                u2893 = nil;
            end;
        else
            u2893 = nil;
        end;

        local u2895 = tonumber(u2887.intervalSpeed);
        local u2896 = 0;

        if u2893 then
            for i = 2, #u2893 do
                u2896 = u2896 + (u2893[i] - u2893[i - 1]).Magnitude;
                local _ = i;
            end;
        end;

        local v2897 = u3._clampScale(u2887.scale) or 1;
        local u2898 = (u2896 + 0.5) / math.min(v2897, 1) + 0.001;

        local function patchIntervals(p2899, p2900) -- Line: 8350
            -- upvalues: u2893 (ref), u2896 (ref), u2898 (copy), u2895 (copy), patchIntervals (copy)
            if p2900 > 6 or type(p2899) ~= "table" then
                return;
            end;

            for _, v in ipairs(p2899) do
                for _, v2 in ipairs(type(v) == "table" and type(v.blocks) == "table" and (v.blocks or {}) or {}) do
                    if v2.name == "Interval" then
                        if u2893 then
                            v2.__ivPath = u2893;
                            local v2901 = tonumber(v2.ivLength);
                            local math_max_ret = math.max((v2901 == nil or not v2901) and 100 or v2901, u2896);
                            v2.ivLength = math.min(math_max_ret, u2898);
                        end;

                        if u2895 then
                            v2.ivSpeed = math.max(u2895, 0);
                        end;
                    end;

                    if type(v2.events) == "table" then
                        for _, v3 in pairs(v2.events) do
                            if type(v3) == "table" then
                                patchIntervals(v3.layers, p2900 + 1);
                            end;
                        end;
                    end;
                end;
            end;
        end;

        patchIntervals(v2890, 0);
    end;

    if u2887.liveBullet then
        v2890 = deepCopy(v2890);

        for _, v in ipairs(v2890) do
            for _, v2 in ipairs(type(v) == "table" and type(v.blocks) == "table" and (v.blocks or {}) or {}) do
                if v2.name == "Bullet" and (u2887.liveBullet == true or u2887.liveBullet == v2.customName) then
                    v2.__live = true;
                end;
            end;
        end;
    end;

    local u2902 = {
        container = nil,
        rng = Random.new()
    };
    local v2903 = tonumber(u2887.speed);
    u2902.speed = math.max(v2903 == nil and 1 or (v2903 or 1), 0.01);
    u2902.scale = u3._clampScale(u2887.scale) or 1;
    local v2904 = typeof(p2885) == "Instance" and p2885.Name;

    if not v2904 then
        local v2905 = type(p2885) == "table" and p2885.name or "?";
        v2904 = tostring(v2905);
    end;

    u2902.skillId = v2904;
    u2902.caster = u2887.character;
    u2902.branchName = v2889;
    local v2906;

    if type(v2888.defaultWhitelist) == "table" and #v2888.defaultWhitelist > 0 then
        v2906 = v2888.defaultWhitelist or nil;
    else
        v2906 = nil;
    end;

    u2902.fileWhitelist = v2906;
    u2883[u2902] = true;
    local v2907 = tonumber(u2887.emitScale);

    if v2907 == nil or (v2907 ~= v2907 or (v2907 < 0 or v2907 == (1 / 0))) then
        if u2887.emitScale ~= nil and u3.Warnings then
            warn(("[VFXCore] bindings.emitScale = %s is not a number >= 0 -- IGNORED, the cast uses VFXCorePlayer.EmitScale alone."):format((tostring(u2887.emitScale))));
        end;
    else
        u2902.emitScale = v2907;
    end;

    if u3.Warnings and (u2887.scale ~= nil and u3._clampScale(u2887.scale) == nil) then
        warn(("[VFXCore] bindings.scale = %s is not a positive number -- IGNORED, the cast plays at scale 1."):format((tostring(u2887.scale))));
    end;

    local v2908 = toCF(u2887.origin);

    if u3.Warnings and (u2887.origin ~= nil and not v2908) then
        warn(("[VFXCore] bindings.origin was given as a %s, which is not a CFrame, Vector3, BasePart, Attachment or Model -- IGNORED, so this cast will fall back to the world origin."):format((typeof(u2887.origin))));
    end;

    if v2908 then
        local v2909 = nil;
        local u2910;

        if type(v2888.origin) == "table" and #v2888.origin >= 12 then
            local v2911;
            v2911, u2910 = pcall(CFrame.new, unpack(v2888.origin, 1, 12));

            if not v2911 then
                u2910 = v2909;
            end;
        else
            u2910 = v2909;
        end;

        if not u2910 then
            local u2912 = nil;

            local function scan(p2913, p2914) -- Line: 8440
                -- upvalues: u2912 (ref), u2910 (ref), scan (copy)
                if p2914 > 5 or type(p2913) ~= "table" then
                    return;
                end;

                for _, v in ipairs(p2913) do
                    for _, v2 in ipairs(v.blocks or {}) do
                        local anchoredCFrame = v2.anchoredCFrame;

                        if (v2.positionType or "Weld") == "Anchor" and (type(anchoredCFrame) == "table" and #anchoredCFrame >= 12) then
                            local v2915 = tonumber(v2.time);
                            local v2916 = (v2915 == nil or not v2915) and 0 or v2915;

                            if u2912 == nil or v2916 < u2912 then
                                local success, result = pcall(CFrame.new, unpack(anchoredCFrame, 1, 12));

                                if success then
                                    u2912 = v2916;
                                    u2910 = result;
                                end;
                            end;
                        end;

                        if type(v2.events) == "table" then
                            for _, v3 in pairs(v2.events) do
                                if type(v3) == "table" and type(v3.layers) == "table" then
                                    scan(v3.layers, p2914 + 1);
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            scan(v2890, 0);
        end;

        if u2910 then
            local u2917 = v2908 * u2910:Inverse();
            local u2918 = {};
            u2902.rebaseByBlock = u2918;
            u2902.anchorOriginCF = u2910;

            function u2902.rebaseFor(p2919) -- Line: 8469
                -- upvalues: u2918 (copy), u2902 (copy), u2910 (ref), u2917 (copy)
                local v2920 = u2918[p2919];

                if v2920 == nil then
                    v2920 = u2902.resyncCF and u2902.resyncCF * u2910:Inverse() or u2917;
                    u2918[p2919] = v2920;
                end;

                return v2920;
            end;
        end;
    elseif type(v2888.origin) == "table" and (#v2888.origin >= 12 and u2887.character) then
        local success, result = pcall(CFrame.new, unpack(v2888.origin, 1, 12));

        if success then
            local function heading(p2921) -- Line: 8497
                local _, v2922 = p2921:ToOrientation();

                return CFrame.fromOrientation(0, v2922, 0);
            end;

            local v2923 = u2887.character.PrimaryPart or u2887.character:FindFirstChild("HumanoidRootPart");
            local u2924;

            if v2923 then
                local _, v2925 = v2923.CFrame:ToOrientation();
                u2924 = CFrame.fromOrientation(0, v2925, 0);
            else
                u2924 = nil;
            end;

            local u2926 = {};
            u2902.rebaseByBlock = u2926;
            u2902.anchorOriginCF = result;

            function u2902.rebaseFor(u2927) -- Line: 8510
                -- upvalues: u2926 (copy), u2887 (ref), u2902 (copy), result (copy), u3 (ref), u2924 (ref)
                local u2928 = u2926[u2927];

                if u2928 == nil then
                    local u2929 = u2887.character and (u2887.character.PrimaryPart or u2887.character:FindFirstChild("HumanoidRootPart"));

                    if u2902.resyncCF then
                        local CFrame_new_ret2 = CFrame.new(u2902.resyncCF.Position);
                        local _, v2930 = u2902.resyncCF:ToOrientation();
                        u2928 = CFrame_new_ret2 * CFrame.fromOrientation(0, v2930, 0) * result:Inverse();

                        if u3.Debug then
                            local _, v2931 = u2902.resyncCF:ToOrientation();
                            local l_print = print;
                            local v2932 = type(u2927.customName) == "string" and u2927.customName ~= "" and u2927.customName or u2927.name;
                            l_print(("[VFXCore] anchor \'%s\' fired at t=%.2f | pinned to the Resync frame (heading %.0f deg)"):format(tostring(v2932), tonumber(u2927.time) or 0, (math.deg(v2931))));
                        end;
                    elseif u2929 then
                        local v2933 = u2887.lockFacing == true and u2924;

                        if not v2933 then
                            local _, v2934 = u2929.CFrame:ToOrientation();
                            v2933 = CFrame.fromOrientation(0, v2934, 0);
                        end;

                        u2928 = CFrame.new(u2929.Position) * v2933 * result:Inverse();

                        if u3.Debug then
                            pcall(function() -- Line: 8532
                                -- upvalues: u2929 (copy), u2924 (ref), u2928 (ref), u2927 (copy), u2902 (ref), result (ref), u2887 (ref)
                                local v2935, v2936, v2937 = u2929.CFrame:ToOrientation();
                                local _, v2938 = (u2924 or CFrame.identity):ToOrientation();
                                local v2939 = u2928 * CFrame.new(unpack(u2927.anchoredCFrame, 1, 12));
                                local v2940 = u2902.scale or 1;

                                if v2940 ~= 1 then
                                    local v2941 = result:Inverse() * CFrame.new(unpack(u2927.anchoredCFrame, 1, 12));
                                    v2939 = u2928 * result * CFrame.new(v2941.Position * v2940) * v2941.Rotation;
                                end;

                                local CFrame_new_ret2 = CFrame.new(u2929.Position);
                                local _, v2942 = u2929.CFrame:ToOrientation();
                                local v2943 = (CFrame_new_ret2 * CFrame.fromOrientation(0, v2942, 0)):ToObjectSpace(CFrame.new(v2939.Position));
                                local Vector3_new_ret = Vector3.new(v2943.X, 0, v2943.Z);
                                local v2944;

                                if math.abs(v2943.Z) >= math.abs(v2943.X) then
                                    v2944 = v2943.Z < 0 and "in front of" or "behind";
                                else
                                    v2944 = v2943.X > 0 and "to the right of" or "to the left of";
                                end;

                                local l_print = print;
                                local v2945 = type(u2927.customName) == "string" and u2927.customName ~= "" and u2927.customName or u2927.name;
                                l_print(("[VFXCore] anchor \'%s\' fired at t=%.2f | heading at cast %.0f deg, now %.0f deg (turned %.0f) | tilt now pitch %.0f roll %.0f | rule=%s | lands %.1f studs %s the root"):format(tostring(v2945), tonumber(u2927.time) or 0, math.deg(v2938), math.deg(v2936), (math.deg(v2936 - v2938) + 540) % 360 - 180, math.deg(v2935), math.deg(v2937), u2887.lockFacing == true and "cast facing" or "facing when it fires", Vector3_new_ret.Magnitude, v2944) .. (v2940 == 1 and "" or ((" | scale x%.2f"):format(v2940) or "")));
                            end);
                        end;
                    else
                        u2928 = false;
                    end;

                    u2926[u2927] = u2928;
                end;

                return u2928 or nil;
            end;
        end;
    end;

    if u3.Debug then
        local function fmt(p2946) -- Line: 8571
            return not p2946 and "nil" or ("(%.1f, %.1f, %.1f)"):format(p2946.X, p2946.Y, p2946.Z);
        end;

        print(("[VFXCore] play \'%s\' branch \'%s\' | character=%s | origin=%s | anchorRebase=%s"):format(tostring(v2888.name or "?"), tostring(v2889), u2887.character and (u2887.character:GetFullName() or "nil") or "nil", not v2908 and "nil" or ("(%.1f, %.1f, %.1f)"):format(v2908.X, v2908.Y, v2908.Z), u2902.rebaseFor and "yes" or "NO") .. (u2902.scale == 1 and "" or ((" | scale x%.2f"):format(u2902.scale) or "")));
    end;

    local v2947 = u2887.parent or (workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace));

    local function ensureFolder(p2948, p2949) -- Line: 8592
        local v2950 = p2948:FindFirstChild(p2949);

        if not (v2950 and v2950:IsA("Folder")) then
            v2950 = Instance.new("Folder");
            v2950.Name = p2949;
            v2950.Parent = p2948;
        end;

        return v2950;
    end;

    local v2951 = tostring(v2888.name or "Skill");
    local u2952 = v2947:FindFirstChild(v2951);

    if not (u2952 and u2952:IsA("Folder")) then
        u2952 = Instance.new("Folder");
        u2952.Name = v2951;
        u2952.Parent = v2947;
    end;

    local u2953 = u2952:FindFirstChild(v2889);

    if not (u2953 and u2953:IsA("Folder")) then
        u2953 = Instance.new("Folder");
        u2953.Name = v2889;
        u2953.Parent = u2952;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "Cast";
    Folder.Parent = u2953;
    u2902.container = Folder;
    local assets = u2887.assets;

    if not assets then
        local script_Parent = script.Parent;
        assets = script_Parent and script_Parent:FindFirstChild("Assets");
    end;

    assert(assets, "VFXCore: Assets folder not found (pass bindings.assets)");
    u2902.assets = assets;
    u2902.data = v2888;
    local u2954 = {};
    local u2955 = {};
    local u2956 = {};
    local u2957 = {};
    local u2958 = {};
    local u2959 = {};
    local u2960 = {};
    local u2961 = 0;
    local u2962 = {};
    local u2963 = 0;

    local function addBlock(p2964) -- Line: 8629
        -- upvalues: u2902 (copy), driverFor (ref), u2955 (copy), u2956 (copy), u2961 (ref), u2962 (copy), warnOnce (ref), u2957 (copy), u2963 (ref)
        if p2964.id then
            u2902.blockById = u2902.blockById or {};
            u2902.blockById[tostring(p2964.id)] = p2964;
        end;

        local v2965, v2966 = driverFor(p2964);

        if v2965 then
            u2955[#u2955 + 1] = p2964;
            u2956[p2964] = v2965;
            local v2967 = v2965.windowEnd and v2965.windowEnd(p2964);

            if not v2967 then
                local v2968 = tonumber(p2964.duration);
                v2967 = math.max((v2968 == nil or not v2968) and 1 or v2968, 0.05);
            end;

            local v2969 = (p2964.time or 0) + v2967;

            if u2961 < v2969 then
                u2961 = v2969;
            end;

            if (u2962[p2964] or (-1 / 0)) < v2969 then
                u2962[p2964] = v2969;
            end;
        elseif not v2966 then
            warnOnce(u2902, "cat:" .. tostring(p2964.name), ("block type \'%s\' not supported by this engine version - skipped"):format((tostring(p2964.name))));
        end;

        if p2964.name == "Freeze" then
            u2957[#u2957 + 1] = p2964;
            local v2970 = p2964.time or 0;
            local v2971 = tonumber(p2964.duration);
            local v2972 = v2970 + math.max((v2971 == nil or not v2971) and 0.35 or v2971, 0);

            if u2961 < v2972 then
                u2961 = v2972;
            end;

            if u2963 < v2972 then
                u2963 = v2972;
            end;
        end;

        if p2964.category == "Motion" then
            local v2973 = p2964.time or 0;
            local v2974 = tonumber(p2964.duration);
            local v2975 = v2973 + math.max((v2974 == nil or not v2974) and 1 or v2974, 0.05);

            if u2961 < v2975 then
                u2961 = v2975;
            end;

            if v2965 then
                if (u2962[p2964] or (-1 / 0)) < v2975 then
                    u2962[p2964] = v2975;
                end;
            elseif u2963 < v2975 then
                u2963 = v2975;
            end;
        end;
    end;

    local function lowerEndTime() -- Line: 8671
        -- upvalues: u2963 (ref), u2962 (copy), u2958 (copy), u2961 (ref)
        local v2976 = u2963;

        for i, v in pairs(u2962) do
            if not u2958[i] and v2976 < v then
                v2976 = v;
            end;
        end;

        if v2976 < u2961 then
            u2961 = v2976;
        end;
    end;

    for _, v in ipairs(v2890) do
        if v.visible ~= false then
            local v2977 = v;

            for _, v2 in ipairs(v.blocks or {}) do
                local v2978;

                if type(v2977) == "table" then
                    v2978 = v2977.hiddenSubRows;
                else
                    v2978 = false;
                end;

                local v2979;

                if type(v2978) == "table" then
                    local v2980 = tonumber(v2.subRow) or 0;
                    v2979 = v2978[v2980] == true and true or v2978[tostring(v2980)] == true;
                else
                    v2979 = false;
                end;

                if v2979 then
                    if v2.id then
                        u2902.blockById = u2902.blockById or {};
                        u2902.blockById[tostring(v2.id)] = v2;
                    end;
                else
                    addBlock(v2);
                end;
            end;
        end;
    end;

    expandEvents(v2890, u2902, addBlock);

    function u2902.addDynamicBlock(p2981) -- Line: 8693
        -- upvalues: u2959 (copy), addBlock (copy)
        u2959[p2981] = true;
        addBlock(p2981);
    end;

    function u2902.cancelBlock(p2982) -- Line: 8700
        -- upvalues: u2958 (copy)
        u2958[p2982] = true;
    end;

    function u2902.bumpEndTime(p2983) -- Line: 8701
        -- upvalues: u2961 (ref), u2963 (ref)
        if type(p2983) == "number" and u2961 < p2983 then
            u2961 = p2983;
        end;

        if type(p2983) == "number" and u2963 < p2983 then
            u2963 = p2983;
        end;
    end;

    local u2984 = {
        Playing = true
    };
    local u2985 = {};
    u2984.Finished = {
        Connect = function(p2986, u2987) -- Line: 8710, Name: Connect
            -- upvalues: u2985 (copy)
            u2985[#u2985 + 1] = u2987;

            return {
                Disconnect = function() -- Line: 8712, Name: Disconnect
                    -- upvalues: u2985 (ref), u2987 (copy)
                    for i, v in ipairs(u2985) do
                        if v == u2987 then
                            table.remove(u2985, i);

                            return;
                        end;
                    end;
                end
            };
        end
    };
    local u2988 = 0;
    local u2989 = 0;
    local u2990 = {};

    local function offAt(p2991) -- Line: 8733
        -- upvalues: u2990 (ref)
        local v2992 = #u2990;

        if v2992 == 0 then
            return 0;
        end;

        if p2991 <= u2990[1][1] then
            return u2990[1][2];
        end;

        if u2990[v2992][1] <= p2991 then
            return u2990[v2992][2];
        end;

        local v2993 = 1;

        while v2992 - v2993 > 1 do
            local v2994 = (v2993 + v2992) // 2;

            if u2990[v2994][1] <= p2991 then
                v2993 = v2994;
                v2994 = v2992;
            end;

            v2992 = v2994;
        end;

        local v2995 = u2990[v2993];
        local v2996 = u2990[v2992];
        local v2997 = v2996[1] - v2995[1];

        if v2997 <= 1e-9 then
            return v2996[2];
        end;

        return v2995[2] + (v2996[2] - v2995[2]) * (p2991 - v2995[1]) / v2997;
    end;

    local function offOf(p2998) -- Line: 8748
        -- upvalues: u2989 (ref), u2988 (ref), offAt (copy)
        if u2989 == 0 then
            return 0;
        end;

        for i = 1, 8 do
            local __evOwner = p2998.__evOwner;

            if type(__evOwner) ~= "table" then
                break;
            end;

            p2998 = __evOwner;
            local _ = i;
        end;

        local v2999 = p2998.time or 0;

        if u2988 + u2989 <= v2999 then
            return u2989;
        end;

        return offAt(v2999);
    end;

    local function localOf(p3000) -- Line: 8760
        -- upvalues: u2988 (ref), offOf (copy)
        return u2988 + offOf(p3000) - (p3000.time or 0);
    end;

    u2902.fzOff = offOf;
    u2902.localOf = localOf;

    function u2902.timelineTime() -- Line: 8765
        -- upvalues: u2988 (ref), u2989 (ref)
        return u2988 + u2989;
    end;

    function u2902.resolveLive(p3001, p3002, p3003) -- Line: 8766
        -- upvalues: u2902 (copy), toCF (ref), u2988 (ref), offOf (copy), u2954 (ref), u2956 (copy), u1774 (ref), u2958 (copy), cancelSubtree (ref), shiftSubtree (ref)
        local v3004 = u2902.liveRecs and u2902.liveRecs[p3001];

        if not v3004 or v3004.resolved then
            return;
        end;

        v3004.resolved = true;
        local v3005 = toCF(p3003);

        if v3005 then
            v3004.liveCF = v3005;
        end;

        local v3006 = u2988 + offOf(p3001) - (p3001.time or 0);
        local math_max_ret = math.max(v3006, 0);
        v3004.endT = math_max_ret;
        v3004.settleT = math_max_ret;

        if p3002 == "contact" then
            v3004.contactT = math_max_ret;
            v3004.contactCF = v3004.liveCF;
        end;

        local pend = v3004.pend;

        if not pend then
            return;
        end;

        for _, v in ipairs(pend.clip) do
            local v3007 = u2988 + offOf(v) - (v.time or 0);

            if v3007 >= 0 then
                local v3008 = u2954[v];
                local v3009 = u2956[v];
                local v3010 = tonumber(v.duration);
                local math_max_ret2 = math.max(v3007, 0.01);
                v.duration = math.min((v3010 == nil or not v3010) and 1 or v3010, math_max_ret2);

                if v3008 then
                    if type(v3008.dur) == "number" then
                        v3008.dur = math.min(v3008.dur, v3007);
                    end;

                    if v3009 == u1774 then
                        if v3008.sim then
                            if v3008.liveFolder and not v3008.liveStopped then
                                v3008.liveStopped = true;
                                v3008.liveCon = v3008.liveFolder.ChildAdded:Connect(function(u3011) -- Line: 8793
                                    task.defer(function() -- Line: 8794
                                        -- upvalues: u3011 (copy)
                                        pcall(function() -- Line: 8795
                                            -- upvalues: u3011 (ref)
                                            u3011:Destroy();
                                        end);
                                    end);
                                end);
                            end;
                        else
                            pcall(v3009.destroy, v3008);
                            u2954[v] = nil;
                            u2958[v] = true;
                        end;
                    end;
                end;
            else
                cancelSubtree(u2902, v);
            end;
        end;

        local v3012 = p3002 == "contact" and pend["end"] or pend.contact;

        for _, v in ipairs(p3002 == "contact" and pend.contact or pend["end"]) do
            shiftSubtree(u2902, v.block, (p3001.time or 0) + math_max_ret + (v.off or 0) - (v.block.time or 0));
        end;

        for _, v in ipairs(v3012) do
            cancelSubtree(u2902, v.block);
        end;
    end;

    local u3013 = nil;

    function u2902.blockPersists(p3014) -- Line: 8831
        return p3014.persist ~= false;
    end;

    local function cleanup() -- Line: 8836
        -- upvalues: u3013 (ref), u2902 (copy), u907 (ref), u2954 (ref), u2956 (copy), Folder (copy), u2953 (copy), u2952 (copy)
        if u3013 then
            u3013:Disconnect();
            u3013 = nil;
        end;

        if u2902.preClone then
            for _, v in pairs(u2902.preClone) do
                u907.dropPrep(v);
            end;

            u2902.preClone = nil;
        end;

        for i, v in pairs(u2954) do
            local v3015 = u2956[i];

            if v3015 then
                if i.persist ~= false and not (u2902.release or u2902.killAll) then
                    local v3016 = v3015.windowEnd and select(2, pcall(v3015.windowEnd, i));

                    if type(v3016) ~= "number" then
                        local v3017 = tonumber(i.duration);
                        v3016 = ((v3017 == nil or not v3017) and 1 or v3017) + 4;
                    end;

                    local v3018 = u2902;
                    local v3019;

                    if v3018.localOf then
                        v3019 = v3018.localOf(i);
                    else
                        v3019 = (v3018.clock or 0) - (i.time or 0);
                    end;

                    local math_max_ret = math.max(v3016 - v3019, 0.5);
                    local u3020 = workspace:FindFirstChild("Effects") or (workspace:FindFirstChild("Thrown") or workspace);
                    local v3021 = v;

                    for _, v2 in ipairs({ "model", "inst" }) do
                        local u3022 = v3021[v2];

                        if typeof(u3022) == "Instance" and u3022.Parent then
                            pcall(function() -- Line: 8862
                                -- upvalues: u3022 (copy), u3020 (copy), math_max_ret (copy)
                                u3022.Parent = u3020;
                                task.delay(math_max_ret + 1, function() -- Line: 8864
                                    -- upvalues: u3022 (ref)
                                    if u3022.Parent then
                                        u3022:Destroy();
                                    end;
                                end);
                            end);
                        end;
                    end;

                    if type(v3015.persistOut) == "function" then
                        pcall(v3015.persistOut, v3021, math_max_ret);
                    end;
                else
                    if u2902.killAll then
                        v.hardStop = true;
                    end;

                    pcall(v3015.destroy, v);
                end;
            end;
        end;

        u2954 = {};
        task.delay(0.05, function() -- Line: 8878
            -- upvalues: Folder (ref), u2953 (ref), u2952 (ref)
            pcall(function() -- Line: 8879
                -- upvalues: Folder (ref)
                Folder:Destroy();
            end);
            task.defer(function() -- Line: 8884
                -- upvalues: u2953 (ref), u2952 (ref)
                pcall(function() -- Line: 8885
                    -- upvalues: u2953 (ref), u2952 (ref)
                    if u2953 and (u2953.Parent and #u2953:GetChildren() == 0) then
                        local Parent = u2953.Parent;
                        u2953:Destroy();

                        if Parent and (Parent == u2952 and (Parent.Parent and #Parent:GetChildren() == 0)) then
                            Parent:Destroy();
                        end;
                    end;
                end);
            end);
        end);
    end;

    local function finish() -- Line: 8898
        -- upvalues: u2984 (copy), u2883 (ref), u2902 (copy), u2988 (ref), cleanup (copy), u2985 (copy)
        if not u2984.Playing then
            return;
        end;

        u2984.Playing = false;
        u2883[u2902] = nil;

        if u2902.releaseMomentum then
            pcall(u2902.releaseMomentum);
        end;

        u2902.stoppedClock = u2988;
        u2902.stoppedAt = os.clock();
        cleanup();

        for _, v in ipairs(u2985) do
            task.spawn(v);
        end;
    end;

    local function govern(p3023, p3024) -- Line: 8925
        -- upvalues: u2902 (copy)
        if not p3023:IsA("ParticleEmitter") then
            return;
        end;

        if u2902.tsGoverned and u2902.tsGoverned[p3023] then
            return;
        end;

        local Attribute = p3023:GetAttribute("VFXCoreBaseTS");

        if Attribute == nil then
            Attribute = p3023.TimeScale;
            p3023:SetAttribute("VFXCoreBaseTS", Attribute);
        end;

        p3023.TimeScale = Attribute * p3024;
    end;

    local function applyParticleTimeScale() -- Line: 8936
        -- upvalues: u2902 (copy), Folder (copy), govern (copy), u2954 (ref)
        local v3025 = u2902.paused and 0 or u2902.speed * (u2902.freeze or 1);

        for _, descendant in ipairs(Folder:GetDescendants()) do
            govern(descendant, v3025);
        end;

        for _, v in pairs(u2954) do
            if v.attached then
                for _, v2 in ipairs(v.attached) do
                    govern(v2, v3025);
                end;
            end;
        end;
    end;

    u2902.applyParticleTimeScale = applyParticleTimeScale;
    local u3026 = {};

    local function freezeStep(p3027) -- Line: 8960
        -- upvalues: u2957 (copy), u3026 (copy), u2988 (ref), u57 (ref)
        if #u2957 == 0 then
            return 1, false, nil, 1, 1, 1;
        end;

        local v3028 = 1;
        local v3029 = 1;
        local v3030 = 1;
        local v3031 = nil;
        local v3032 = 1;
        local v3033 = false;

        for _, v in ipairs(u2957) do
            local v3034 = u3026[v];

            if not v3034 and u2988 >= (v.time or 0) then
                v3034 = {
                    age = 0
                };
                u3026[v] = v3034;
            end;

            if v3034 and not v3034.done then
                local v3035 = tonumber(v.duration);
                local math_max_ret = math.max((v3035 == nil or not v3035) and 0.35 or v3035, 0);
                local math_min_ret = math.min(v3034.age, math_max_ret);
                local fzScaleTrack = v.fzScaleTrack;
                local v3036;

                if fzScaleTrack and fzScaleTrack.animated then
                    v3036 = u57.eval(fzScaleTrack, math_min_ret);

                    if v3036 == nil then
                        v3036 = v.fzScale;
                    end;
                else
                    v3036 = v.fzScale;
                end;

                local v3037 = tonumber(v3036);
                local math_clamp_ret = math.clamp((v3037 == nil or not v3037) and 0 or v3037, 0, 4);
                local fzTarget = v.fzTarget;

                if v.fzMomentum ~= false then
                    v3032 = v3032 * math_clamp_ret;
                end;

                if fzTarget == nil or fzTarget == "Self" then
                    v3028 = v3028 * math_clamp_ret;

                    if v.fzAnim == false then
                        v3029 = v3029 * math_clamp_ret;
                    else
                        v3030 = v3030 * math_clamp_ret;
                        v3033 = true;
                    end;
                else
                    v3031 = v3031 or {};
                    local v3038 = v3031[fzTarget] or {
                        mul = 1,
                        anim = false,
                        mom = false
                    };
                    v3038.mul = v3038.mul * math_clamp_ret;

                    if v.fzAnim ~= false then
                        v3038.anim = true;
                    end;

                    if v.fzMomentum ~= false then
                        v3038.mom = true;
                    end;

                    v3031[fzTarget] = v3038;
                end;

                v3034.age = v3034.age + p3027;

                if math_max_ret < v3034.age then
                    v3034.done = true;
                end;
            end;
        end;

        return v3028, v3033, v3031, v3032, v3030, v3029;
    end;

    local u3039 = {};

    local function publishCross(p3040) -- Line: 9010
        -- upvalues: u3039 (copy), u2902 (copy), u2883 (ref)
        for i in pairs(u3039) do
            if i.extFreeze then
                i.extFreeze[u2902] = nil;
            end;

            u3039[i] = nil;
        end;

        if not p3040 then
            return;
        end;

        for i in pairs(u2883) do
            if i ~= u2902 and (i.skillId == u2902.skillId and i.caster == u2902.caster) then
                local v3041 = p3040[i.branchName];

                if v3041 then
                    i.extFreeze = i.extFreeze or {};
                    i.extFreeze[u2902] = v3041;
                    u3039[i] = true;
                end;
            end;
        end;
    end;

    local u3042 = setmetatable({}, {
        __mode = "k"
    });
    local u3043 = false;

    local function applyAnimFreeze(u3044) -- Line: 9033
        -- upvalues: u3043 (ref), u2887 (ref), u3042 (copy)
        local u3045 = u3044 < 0.999;

        if not (u3045 or u3043) then
            return;
        end;

        local character = u2887.character;

        if character then
            character = character:FindFirstChildOfClass("Humanoid");
        end;

        if character then
            character = character:FindFirstChildOfClass("Animator");
        end;

        if not character then
            u3043 = false;

            return;
        end;

        local success, result = pcall(function() -- Line: 9040
            -- upvalues: character (copy)
            return character:GetPlayingAnimationTracks();
        end);

        if not (success and result) then
            return;
        end;

        for _, v in ipairs(result) do
            if u3042[v] == nil then
                u3042[v] = v.Speed;
            end;

            local u3046 = u3042[v] or 1;
            pcall(function() -- Line: 9045
                -- upvalues: v (copy), u3045 (copy), u3046 (copy), u3044 (copy)
                v:AdjustSpeed(u3045 and u3046 * u3044 or u3046);
            end);
        end;

        u3043 = u3045;
    end;

    local u3047 = nil;

    local function collectChars() -- Line: 9057
        -- upvalues: u2887 (ref)
        local u3048 = {};
        local u3049 = {};

        local function v3052(p3050) -- Line: 9059
            -- upvalues: u3049 (copy), u3048 (copy)
            if typeof(p3050) ~= "Instance" then
                return;
            end;

            local v3051 = p3050:IsA("Model") and p3050 and p3050 or p3050:FindFirstAncestorOfClass("Model");

            if not v3051 or u3049[v3051] then
                return;
            end;

            if not v3051:FindFirstChildOfClass("Humanoid") then
                return;
            end;

            u3049[v3051] = true;
            u3048[#u3048 + 1] = v3051;
        end;

        v3052(u2887.character);

        if type(u2887.refs) == "table" then
            for _, v in pairs(u2887.refs) do
                v3052(v);
            end;
        end;

        return u3048;
    end;

    local u3053 = { "Speed", "Side", "Aerial" };
    local u3054 = { "Fallout", "SideFallout", "AerialDecrease" };

    local function liveBV(p3055) -- Line: 9085
        for _, child in ipairs(p3055:GetChildren()) do
            if child:IsA("BodyVelocity") then
                local Attribute = child:GetAttribute("Speed");
                local v3056 = child:GetAttribute("End") or 26;

                if child.Velocity.Magnitude > 1 or type(Attribute) == "number" and v3056 < Attribute then
                    return child;
                end;
            end;
        end;

        return nil;
    end;

    local function stretchBV(p3057, p3058, p3059) -- Line: 9099
        -- upvalues: u3054 (copy), u3053 (copy), u2902 (copy)
        p3057.bvBase = p3057.bvBase or {};
        local v3060 = p3057.bvBase[p3058];

        if not v3060 then
            v3060 = {
                mul = 1,
                attrs = {}
            };

            for _, v in ipairs(u3054) do
                v3060.attrs[v] = p3058:GetAttribute(v);
            end;

            v3060.endv = p3058:GetAttribute("End");
            p3057.bvBase[p3058] = v3060;
        end;

        if math.abs(p3059 - v3060.mul) < 0.02 then
            return;
        end;

        local v3061 = p3059 / math.max(v3060.mul, 0.0001);

        for _, v in ipairs(u3053) do
            local Attribute = p3058:GetAttribute(v);

            if type(Attribute) == "number" then
                p3058:SetAttribute(v, Attribute * v3061);
            end;
        end;

        for _, v in ipairs(u3054) do
            local v3062 = v3060.attrs[v];

            if type(v3062) == "number" then
                local v3063 = u2902.scale or 1;

                if v == "AerialDecrease" and (v3063 ~= 1 and p3058:GetAttribute("Monster") ~= true) then
                    p3058:SetAttribute(v, v3063 * (v3062 / v3063) ^ p3059);
                else
                    p3058:SetAttribute(v, v3062 ^ p3059);
                end;
            end;
        end;

        if type(v3060.endv) == "number" then
            p3058:SetAttribute("End", v3060.endv * p3059);
        end;

        v3060.mul = p3059;
    end;

    local function unstretchBV(p3064) -- Line: 9128
        -- upvalues: u3053 (copy), u3054 (copy)
        for i, v in pairs(p3064.bvBase or {}) do
            if i.Parent and v.mul ~= 1 then
                pcall(function() -- Line: 9131
                    -- upvalues: v (copy), u3053 (ref), i (copy), u3054 (ref)
                    local v3065 = 1 / math.max(v.mul, 0.0001);

                    for _, v2 in ipairs(u3053) do
                        local Attribute = i:GetAttribute(v2);

                        if type(Attribute) == "number" then
                            i:SetAttribute(v2, Attribute * v3065);
                        end;
                    end;

                    for _, v2 in ipairs(u3054) do
                        if v.attrs[v2] ~= nil then
                            i:SetAttribute(v2, v.attrs[v2]);
                        end;
                    end;

                    if v.endv ~= nil then
                        i:SetAttribute("End", v.endv);
                    end;
                end);
            end;
        end;

        p3064.bvBase = nil;
    end;

    local function applyMomentumFreeze(u3066, p3067) -- Line: 9146
        -- upvalues: u3047 (ref), unstretchBV (copy), collectChars (copy), liveBV (copy), stretchBV (copy)
        if not p3067 then
            if u3047 then
                for _, v in ipairs(u3047) do
                    unstretchBV(v);

                    if v.root and v.root.Parent then
                        pcall(function() -- Line: 9152
                            -- upvalues: v (copy)
                            v.root.Anchored = v.anch;

                            if v.anchVel then
                                v.root.AssemblyLinearVelocity = v.anchVel;
                            end;
                        end);
                    end;

                    if v.hum and v.hum.Parent then
                        pcall(function() -- Line: 9161
                            -- upvalues: v (copy)
                            v.hum.WalkSpeed = v.ws;
                            v.hum.JumpPower = v.jp;
                        end);
                    end;
                end;

                u3047 = nil;
            end;

            return;
        end;

        if not u3047 then
            u3047 = {};

            for _, v in ipairs((collectChars())) do
                local v3068 = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart");
                local v3069 = v:FindFirstChildOfClass("Humanoid");

                if v3068 and not game:GetService("Players"):GetPlayerFromCharacter(v) then
                    u3047[#u3047 + 1] = {
                        root = v3068,
                        hum = v3069,
                        vel = v3068.AssemblyLinearVelocity,
                        anch = v3068.Anchored,
                        ws = v3069 and (v3069.WalkSpeed or 16) or 16,
                        jp = v3069 and v3069.JumpPower or 50
                    };
                end;
            end;
        end;

        local v3070 = u3066 < 0.02;

        for _, v in ipairs(u3047) do
            if v.root and v.root.Parent then
                local u3071;

                if v3070 then
                    u3071 = nil;
                else
                    u3071 = liveBV(v.root) or nil;
                end;

                if u3071 then
                    pcall(function() -- Line: 9194
                        -- upvalues: v (copy), stretchBV (ref), u3071 (copy), u3066 (copy)
                        v.root.Anchored = v.anch;
                        stretchBV(v, u3071, u3066);
                    end);
                else
                    pcall(function() -- Line: 9202
                        -- upvalues: v (copy)
                        if v.anchVel == nil then
                            v.anchVel = v.root.AssemblyLinearVelocity;
                        end;

                        v.root.Anchored = true;
                        v.root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    end);
                end;
            end;

            if v.hum and v.hum.Parent then
                pcall(function() -- Line: 9211
                    -- upvalues: v (copy), u3066 (copy)
                    v.hum.WalkSpeed = v.ws * u3066;
                    v.hum.JumpPower = v.jp * u3066;
                end);
            end;
        end;
    end;

    function u2902.releaseMomentum() -- Line: 9217
        -- upvalues: applyMomentumFreeze (copy)
        applyMomentumFreeze(1, false);
    end;

    local function seekTo(p3072) -- Line: 9233
        -- upvalues: u2988 (ref), u2954 (ref), u2956 (copy), u2960 (ref), u2959 (copy), u2958 (copy), u2957 (copy), u3026 (copy), u2989 (ref), u2990 (ref), u2902 (copy)
        local v3073 = tonumber(p3072);
        local math_max_ret = math.max((v3073 == nil or not v3073) and 0 or v3073, 0);

        if math_max_ret < u2988 - 1e-6 then
            for i, v in pairs(u2954) do
                v.hardStop = true;
                local v3074 = u2956[i];

                if v3074 then
                    pcall(v3074.destroy, v);
                end;
            end;

            u2954 = {};
            u2960 = {};

            for i in pairs(u2959) do
                u2958[i] = true;
            end;
        end;

        for _, v in ipairs(u2957) do
            if (v.time or 0) < math_max_ret - 1e-6 then
                u3026[v] = {
                    age = (1 / 0),
                    done = true
                };
            else
                u3026[v] = nil;
            end;
        end;

        u2988 = math_max_ret;
        u2989 = 0;
        u2990 = {};
        u2902.clock = math_max_ret;
        u2902.seekT = math_max_ret;
    end;

    if u2887.startTime ~= nil then
        seekTo(u2887.startTime);
    end;

    local u3075 = 1;
    u3013 = RunService.Heartbeat:Connect(function(p3076) -- Line: 9261
        -- upvalues: freezeStep (copy), publishCross (copy), u2902 (copy), u2883 (ref), applyMomentumFreeze (copy), u2957 (copy), u3043 (ref), applyAnimFreeze (copy), u3075 (ref), u2988 (ref), u2989 (ref), u2990 (ref), u2955 (copy), u2958 (copy), u2956 (copy), offOf (copy), u2954 (ref), u2887 (ref), warnOnce (ref), u2884 (ref), u2960 (ref), finish (copy), u2961 (ref)
        local v3077, v3078, v3079, v3080, v3081, v3082 = freezeStep(p3076);
        publishCross(v3079);
        local v3083 = 1;
        local v3084 = false;
        local v3085 = 1;

        if u2902.extFreeze then
            for i, v in pairs(u2902.extFreeze) do
                if u2883[i] then
                    v3083 = v3083 * (v.mul or 1);
                    v3084 = v.anim and true or v3084;

                    if v.mom then
                        v3085 = v3085 * (v.mul or 1);
                    end;
                else
                    u2902.extFreeze[i] = nil;
                end;
            end;
        end;

        local v3086 = v3077 * v3083;
        u2902.freeze = v3086;
        local v3087 = v3080 * v3085;
        applyMomentumFreeze(v3087, v3087 < 0.999);

        if #u2957 > 0 or (v3083 ~= 1 or u3043) then
            applyAnimFreeze((v3078 or v3084) and (v3081 * v3083 or 1) or 1);

            if math.abs(v3086 - u3075) > 0.001 then
                u3075 = v3086;

                if u2902.applyParticleTimeScale then
                    pcall(u2902.applyParticleTimeScale);
                end;
            end;
        end;

        if not u2902.paused then
            local v3088 = p3076 * u2902.speed * v3081 * v3083;
            u2988 = u2988 + v3088 * v3082;

            if v3082 < 1 and v3088 > 0 then
                local v3089 = u2989;
                u2989 = u2989 + v3088 * (1 - v3082);
                local v3090 = u2988 + u2989;
                local v3091 = u2990[#u2990];

                if not v3091 or v3091[1] < v3090 - v3088 - 1e-9 then
                    u2990[#u2990 + 1] = { v3090 - v3088, v3089 };
                end;

                u2990[#u2990 + 1] = { v3090, u2989 };
            end;
        end;

        u2902.clock = u2988;
        local release = u2902.release;

        if release then
            local v3092;

            if release.fade > 0 then
                local v3093 = 1 - (os.clock() - release.t0) / release.fade;
                v3092 = math.clamp(v3093, 0, 1) or 0;
            else
                v3092 = 0;
            end;

            release.k = v3092;
        end;

        local v3094 = false;

        for _, v in ipairs(u2955) do
            if not u2958[v] then
                local v3095 = u2956[v];
                local v3096 = v.name == "Movement" and v.category == "Motion" and u2988 - (v.time or 0) or u2988 + offOf(v) - (v.time or 0);
                local v3097 = u2954[v];

                if v3097 then
                    local success, result = pcall(v3095.frame, v3097, u2887, u2902, v3096);

                    if not success then
                        warnOnce(u2902, "err:" .. tostring(v.name), tostring(v.name) .. " errored: " .. tostring(result));
                        result = false;
                    end;

                    if result then
                        v3094 = true;
                    else
                        pcall(v3095.destroy, v3097);
                        u2954[v] = nil;

                        if u2884[v3095] then
                            u2960[v] = true;
                        end;
                    end;
                elseif not u2960[v] then
                    if release then
                        u2958[v] = true;
                    else
                        local v3098 = v3095.windowEnd and v3095.windowEnd(v);

                        if not v3098 then
                            local v3099 = tonumber(v.duration);
                            v3098 = math.max((v3099 == nil or not v3099) and 1 or v3099, 0.05);
                        end;

                        if v3096 >= 0 and v3096 <= v3098 then
                            local success, result = pcall(v3095.start, v, u2887, u2902);

                            if success and result then
                                u2954[v] = result;
                                pcall(v3095.frame, result, u2887, u2902, v3096);
                                v3094 = true;
                            elseif not success then
                                warnOnce(u2902, "err:" .. tostring(v.name), tostring(v.name) .. " failed to start: " .. tostring(result));
                                u2958[v] = true;
                            end;
                        elseif v3096 < 0 then
                            v3094 = true;
                        end;
                    end;
                end;
            end;
        end;

        if release then
            if os.clock() >= release.deadline or not v3094 then
                finish();
            end;
        elseif not v3094 and u2961 < u2988 then
            finish();
        end;
    end);

    function u2984.Stop(p3100) -- Line: 9372
        -- upvalues: finish (copy)
        finish();
    end;

    function u2984.Destroy(p3101) -- Line: 9379
        -- upvalues: u2902 (copy), finish (copy)
        u2902.killAll = true;
        finish();
    end;

    function u2984.Release(p3102, p3103, p3104) -- Line: 9398
        -- upvalues: u2984 (copy), u2902 (copy), u2955 (copy), u2954 (ref), u2958 (copy), u2957 (copy), u3026 (copy), publishCross (copy), u2956 (copy), u2551 (ref)
        if not u2984.Playing then
            return u2984;
        end;

        local os_clock_ret = os.clock();
        local v3105 = tonumber(p3103);

        if u2902.release then
            if v3105 then
                local release = u2902.release;
                local deadline = u2902.release.deadline;
                local v3106 = os_clock_ret + math.max(v3105, 0);
                release.deadline = math.min(deadline, v3106);
            end;

            return u2984;
        end;

        local v3107 = tonumber(p3104);
        local math_max_ret = math.max((v3107 == nil or not v3107) and 0.25 or v3107, 0);
        u2902.release = {
            t0 = os_clock_ret,
            fade = math_max_ret,
            k = math_max_ret > 0 and 1 or 0,
            deadline = os_clock_ret + (v3105 and math.max(v3105, 0) or math.max(10, math_max_ret))
        };
        u2984.Released = true;

        if u2902.paused then
            u2984:Resume();
        end;

        for _, v in ipairs(u2955) do
            if not u2954[v] then
                u2958[v] = true;
            end;
        end;

        for _, v in ipairs(u2957) do
            u3026[v] = {
                age = (1 / 0),
                done = true
            };
        end;

        pcall(publishCross, nil);

        if u2902.releaseMomentum then
            pcall(u2902.releaseMomentum);
        end;

        for i, v in pairs(u2954) do
            local v3108 = u2956[i];

            if v3108 and (v3108 == u2551 or i.persist == false) then
                pcall(v3108.destroy, v);
                u2954[i] = nil;
            end;
        end;

        return u2984;
    end;

    function u2984.Finish(p3109, p3110, p3111) -- Line: 9434
        -- upvalues: u2984 (copy)
        return u2984:Release(p3110, p3111);
    end;

    function u2984.Pause(p3112) -- Line: 9438
        -- upvalues: u2902 (copy), u2984 (copy), applyParticleTimeScale (copy)
        if u2902.paused or not u2984.Playing then
            return;
        end;

        u2902.paused = true;
        u2984.Paused = true;
        applyParticleTimeScale();
    end;

    function u2984.Resume(p3113) -- Line: 9445
        -- upvalues: u2902 (copy), u2984 (copy), applyParticleTimeScale (copy)
        if not u2902.paused then
            return;
        end;

        u2902.paused = false;
        u2984.Paused = false;
        applyParticleTimeScale();
    end;

    function u2984.SetSpeed(p3114, p3115) -- Line: 9454
        -- upvalues: u2902 (copy), applyParticleTimeScale (copy)
        local v3116 = tonumber(p3115);
        u2902.speed = math.max((v3116 == nil or not v3116) and 1 or v3116, 0.01);
        applyParticleTimeScale();
    end;

    function u2984.SetScale(p3117, p3118) -- Line: 9459
        -- upvalues: u3 (ref), warnOnce (ref), u2902 (copy), u2984 (copy), u2954 (ref), u2956 (copy), u2551 (ref), u3047 (ref)
        local u3119 = u3._clampScale(p3118);

        if not u3119 then
            warnOnce(u2902, "badScale", ("handle:SetScale(%s): the scale must be a positive number -- ignored"):format((tostring(p3118))));

            return u2984;
        end;

        local v3120 = u2902.scale or 1;

        if u3119 == v3120 then
            return u2984;
        end;

        u2902.scale = u3119;
        local u3121 = u3119 / v3120;
        local v3122 = {};

        for i, v in pairs(u2954) do
            local u3123;

            if u2956[i] == u2551 then
                u3123 = v.bv;
            else
                u3123 = false;
            end;

            if u3123 and u3123.Parent then
                local u3124 = u3123:GetAttribute("Monster") == true;
                pcall(function() -- Line: 9474
                    -- upvalues: u3123 (copy), u3121 (copy), u3119 (copy), u3124 (copy)
                    for _, v2 in ipairs({ "Speed", "Goto", "Side", "Aerial", "End", "GotoDown", "Limit" }) do
                        local Attribute = u3123:GetAttribute(v2);

                        if type(Attribute) == "number" then
                            u3123:SetAttribute(v2, Attribute * u3121);
                        end;
                    end;

                    if u3123:GetAttribute("End") == nil then
                        u3123:SetAttribute("End", 26 * u3119);
                    end;

                    if not u3124 then
                        local Attribute = u3123:GetAttribute("AerialDecrease");

                        if type(Attribute) == "number" then
                            u3123:SetAttribute("AerialDecrease", Attribute * u3121);
                        end;
                    end;

                    u3123.Velocity = u3123.Velocity * u3121;
                end);
                v3122[u3123] = u3124;
            end;
        end;

        if u3047 then
            for _, v in ipairs(u3047) do
                for i, v2 in pairs(v.bvBase or {}) do
                    if v3122[i] ~= nil then
                        if type(v2.endv) == "number" then
                            v2.endv = v2.endv * u3121;
                        end;

                        if v3122[i] == false and type(v2.attrs.AerialDecrease) == "number" then
                            v2.attrs.AerialDecrease = v2.attrs.AerialDecrease * u3121;
                        end;
                    end;
                end;
            end;
        end;

        return u2984;
    end;

    u2984.ScaleTo = u2984.SetScale;
    u2984.Scale = u2984.SetScale;

    function u2984.GetScale(p3125) -- Line: 9506
        -- upvalues: u2902 (copy)
        return u2902.scale or 1;
    end;

    function u2984.SetEmitScale(p3126, u3127) -- Line: 9510
        -- upvalues: u2902 (copy), warnOnce (ref), u2984 (copy)
        local v3128 = tonumber(u3127);

        if u3127 == nil then
            u2902.emitScale = nil;
        elseif v3128 == nil or (v3128 ~= v3128 or (v3128 < 0 or v3128 == (1 / 0))) then
            warnOnce(u2902, "badEmitScale", function() -- Line: 9517
                -- upvalues: u3127 (copy)
                return ("handle:SetEmitScale(%s): needs a number >= 0 -- ignored"):format((tostring(u3127)));
            end);
        else
            u2902.emitScale = v3128;
        end;

        return u2984;
    end;

    function u2984.GetEmitScale(p3129) -- Line: 9524
        -- upvalues: u2902 (copy)
        return u2902.emitScale or 1;
    end;

    function u2984.SetTime(p3130, p3131) -- Line: 9530
        -- upvalues: u2984 (copy), seekTo (copy)
        if not u2984.Playing then
            return false;
        end;

        seekTo(p3131);

        return true;
    end;

    function u2984.GetTime(p3132) -- Line: 9537
        -- upvalues: u2988 (ref), u2989 (ref)
        return u2988 + u2989;
    end;

    function u2984.SetRef(p3133, p3134, p3135) -- Line: 9545
        -- upvalues: u2887 (ref)
        u2887.refs = u2887.refs or {};
        u2887.refs[p3134] = p3135;
    end;

    function u2984.bind(p3136, p3137, p3138) -- Line: 9557
        -- upvalues: u2887 (ref), u2984 (copy)
        u2887.refs = u2887.refs or {};
        u2887.refs[p3137] = p3138;

        return u2984;
    end;

    function u2984.SetCharacter(p3139, p3140) -- Line: 9563
        -- upvalues: u2887 (ref)
        u2887.character = p3140;
    end;

    function u2984.SetWhitelist(p3141, p3142, p3143) -- Line: 9576
        -- upvalues: u2887 (ref), u2984 (copy)
        u2887.whitelist = p3142;

        if p3143 ~= nil then
            u2887.whitelistOverride = p3143 == true;
        end;

        return u2984;
    end;

    function u2984.Resync(p3144, p3145, p3146) -- Line: 9589
        -- upvalues: u2887 (ref), toCF (ref), u2984 (copy), u2902 (copy)
        if p3145 == nil and u2887.character then
            p3145 = u2887.character.PrimaryPart or u2887.character:FindFirstChild("HumanoidRootPart");
        end;

        local v3147 = toCF(p3145);

        if not v3147 then
            return u2984;
        end;

        u2902.resyncCF = v3147;
        local rebaseByBlock = u2902.rebaseByBlock;

        if p3146 and rebaseByBlock then
            local v3148;

            if type(p3146) == "table" then
                v3148 = {};

                for _, v in ipairs(p3146) do
                    v3148[v] = true;
                end;
            else
                v3148 = nil;
            end;

            for i in pairs(rebaseByBlock) do
                if not v3148 or v3148[type(i.customName) == "string" and i.customName ~= "" and i.customName or i.name] then
                    rebaseByBlock[i] = nil;
                end;
            end;
        end;

        return u2984;
    end;

    function u2984.SetBullet(p3149, p3150) -- Line: 9617
        -- upvalues: toCF (ref), u2984 (copy), u2902 (copy)
        local v3151 = toCF(p3150);

        if not v3151 then
            return u2984;
        end;

        u2902.liveBulletCF = v3151;

        for _, v in pairs(u2902.liveRecs or {}) do
            if not v.resolved then
                v.liveCF = v3151;
            end;
        end;

        return u2984;
    end;

    local function resolveAllLive(p3152, p3153) -- Line: 9627
        -- upvalues: u2984 (copy), u2902 (copy)
        if p3153 ~= nil then
            u2984:SetBullet(p3153);
        end;

        local v3154 = false;

        for i in pairs(u2902.liveRecs or {}) do
            u2902.resolveLive(i, p3152, p3153);
            v3154 = true;
        end;

        if not v3154 then
            u2902.livePendingResolve = {
                kind = p3152,
                cf = p3153
            };
        end;

        return u2984;
    end;

    function u2984.BulletContact(p3155, p3156) -- Line: 9640
        -- upvalues: resolveAllLive (copy)
        return resolveAllLive("contact", p3156);
    end;

    function u2984.BulletEnd(p3157, p3158) -- Line: 9644
        -- upvalues: resolveAllLive (copy)
        return resolveAllLive("end", p3158);
    end;

    function u2984.Cancel(p3159, p3160) -- Line: 9648
        -- upvalues: finish (copy), u2955 (copy), u2958 (copy), u2954 (ref), u2956 (copy), lowerEndTime (copy)
        if p3160 == nil then
            finish();

            return;
        end;

        for _, v in ipairs(u2955) do
            if v.customName == p3160 or v.name == p3160 and not v.customName then
                u2958[v] = true;
                local v3161 = u2954[v];

                if v3161 then
                    local v3162 = u2956[v];

                    if v3162 then
                        pcall(v3162.destroy, v3161);
                    end;

                    u2954[v] = nil;
                end;
            end;
        end;

        lowerEndTime();
    end;

    u2902.preClone = {};
    task.spawn(function() -- Line: 9669
        -- upvalues: u2984 (copy), u2902 (copy), u2955 (copy), u2956 (copy), u907 (ref), assets (ref), u459 (ref), u2954 (ref), u2958 (copy), u2988 (ref), offOf (copy)
        task.wait();
        pcall(function() -- Line: 9671
            -- upvalues: u2984 (ref), u2902 (ref), u2955 (ref), u2956 (ref), u907 (ref), assets (ref), u459 (ref), u2954 (ref), u2958 (ref), u2988 (ref), offOf (ref)
            local os_clock_ret = os.clock();

            local function alive() -- Line: 9673
                -- upvalues: u2984 (ref), u2902 (ref)
                return u2984.Playing and not u2902.release and u2902.preClone ~= nil;
            end;

            local function pace() -- Line: 9676
                -- upvalues: os_clock_ret (ref), u2984 (ref), u2902 (ref)
                if os.clock() - os_clock_ret > 0.002 then
                    task.wait();
                    os_clock_ret = os.clock();
                end;

                return u2984.Playing and not u2902.release and u2902.preClone ~= nil;
            end;

            local v3163 = {};
            local v3164 = {};

            for _, v in ipairs(u2955) do
                if u2956[v] == u907 then
                    v3163[#v3163 + 1] = v;
                end;
            end;

            table.sort(v3163, function(p3165, p3166) -- Line: 9687
                return (p3165.time or 0) < (p3166.time or 0);
            end);

            for _, v in ipairs(v3163) do
                local v3167 = v.assetKey or v.itemId and "item_" .. v.itemId;

                if v3167 then
                    v3167 = assets:FindFirstChild(v3167);
                end;

                if v3167 and not v3164[v3167] then
                    v3164[v3167] = true;

                    for _, descendant in ipairs(v3167:GetDescendants()) do
                        if descendant:IsA("BasePart") and descendant:GetAttribute("VFXCoreMeshSpec") == true then
                            u459.warm(descendant);

                            if os.clock() - os_clock_ret > 0.002 then
                                task.wait();
                                os_clock_ret = os.clock();
                            end;

                            if not (u2984.Playing and not u2902.release and u2902.preClone ~= nil) then
                                return;
                            end;
                        end;
                    end;
                end;
            end;

            for _, v in ipairs(v3163) do
                local v3168 = v;

                while true do
                    if not (u2984.Playing and not u2902.release and u2902.preClone ~= nil and (u2954[v3168] == nil and (not u2958[v3168] and u2988 + offOf(v3168) - (v3168.time or 0) < -0.5))) then
                        break;
                    end;

                    task.wait();
                    os_clock_ret = os.clock();
                end;

                if not (u2984.Playing and not u2902.release and u2902.preClone ~= nil) then
                    return;
                end;

                local v3169 = v3168.assetKey or v3168.itemId and "item_" .. v3168.itemId;

                if v3169 then
                    v3169 = assets:FindFirstChild(v3169);
                end;

                if v3169 and (u2954[v3168] == nil and not (u2958[v3168] or (u2902.preClone[v3168] or u2988 + offOf(v3168) - (v3168.time or 0) >= -0.05))) then
                    local v3170 = u907.prep(v3169, v3168, u2902);

                    if v3170 then
                        if u2984.Playing and not u2902.release and u2902.preClone ~= nil and (u2902.preClone and u2954[v3168] == nil) then
                            u2902.preClone[v3168] = v3170;
                        else
                            u907.dropPrep(v3170);
                        end;
                    end;

                    if os.clock() - os_clock_ret > 0.002 then
                        task.wait();
                        os_clock_ret = os.clock();
                    end;

                    if not (u2984.Playing and not u2902.release and u2902.preClone ~= nil) then
                        return;
                    end;
                end;
            end;
        end);
    end);

    return u2984;
end;

function u3.branches(p3171) -- Line: 9728
    -- upvalues: decodeSkill (copy)
    local v3172 = decodeSkill(p3171);
    local v3173 = {};

    if type(v3172.branches) == "table" then
        for i in pairs(v3172.branches) do
            v3173[#v3173 + 1] = tostring(i);
        end;
    end;

    table.sort(v3173);

    return v3173, v3172.defaultBranch;
end;

local function skillAssetKeys(p3174, u3175) -- Line: 9738
    local function u3179(p3176, p3177) -- Line: 9739
        -- upvalues: u3175 (copy), u3179 (copy)
        if p3177 > 6 or type(p3176) ~= "table" then
            return;
        end;

        for _, v in ipairs(p3176) do
            if type(v) == "table" and type(v.blocks) == "table" then
                for _, v2 in ipairs(v.blocks) do
                    if type(v2) == "table" then
                        local v3178 = v2.assetKey or v2.itemId and "item_" .. v2.itemId;

                        if v3178 and (not v2.serverOwned and (v2.category or "Effects") == "Effects") then
                            u3175[v3178] = true;
                        end;

                        if type(v2.events) == "table" then
                            for _, v3 in pairs(v2.events) do
                                if type(v3) == "table" then
                                    u3179(v3.layers, p3177 + 1);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if type(p3174.branches) == "table" then
        for _, v in pairs(p3174.branches) do
            if type(v) == "table" then
                u3179(v.layers or v, 0);
            end;
        end;

        return;
    end;

    u3179(p3174.layers or p3174, 0);
end;

function u3.warm(p3180, p3181, u3182) -- Line: 9766
    -- upvalues: decodeSkill (copy), skillAssetKeys (copy), queueReady (copy)
    local u3183 = {};

    if typeof(p3180) == "Instance" and not p3180:IsA("ModuleScript") then
        for _, child in ipairs(p3180:GetChildren()) do
            if child:IsA("ModuleScript") then
                u3183[#u3183 + 1] = child;
            end;
        end;
    elseif type(p3180) == "table" and p3180[1] ~= nil then
        u3183 = p3180;
    elseif p3180 ~= nil then
        u3183 = { p3180 };
    end;

    local u3184 = tonumber(p3181) or 0;
    task.spawn(function() -- Line: 9778
        -- upvalues: u3182 (copy), u3183 (ref), decodeSkill (ref), skillAssetKeys (ref), queueReady (ref), u3184 (copy)
        local v3185 = typeof(u3182) == "Instance" and u3182 or (u3182 == true and (script.Parent and script.Parent:FindFirstChild("Assets")) or nil);

        for i, v in ipairs(u3183) do
            local success, result = pcall(decodeSkill, v);
            local v3186;

            if v3185 and (success and type(result) == "table") then
                local v3187 = {};
                pcall(skillAssetKeys, result, v3187);
                v3186 = i;

                for i2 in pairs(v3187) do
                    local v3188 = v3185:FindFirstChild(i2);

                    if v3188 then
                        queueReady(v3188);
                    end;
                end;
            else
                v3186 = i;
            end;

            if v3186 < #u3183 then
                if u3184 > 0 then
                    task.wait(u3184);
                else
                    task.wait();
                end;
            end;
        end;
    end);

    return #u3183;
end;

function u3.preload(u3189) -- Line: 9800
    -- upvalues: u459 (copy)
    local ContentProvider = game:GetService("ContentProvider");
    task.spawn(function() -- Line: 9802
        -- upvalues: ContentProvider (copy), u3189 (copy)
        pcall(function() -- Line: 9803
            -- upvalues: ContentProvider (ref), u3189 (ref)
            ContentProvider:PreloadAsync({ u3189 });
        end);
    end);
    task.spawn(function() -- Line: 9805
        -- upvalues: u3189 (copy), u459 (ref)
        if typeof(u3189) ~= "Instance" then
            return;
        end;

        task.wait();
        local os_clock_ret = os.clock();

        for _, descendant in ipairs(u3189:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant:GetAttribute("VFXCoreMeshSpec") == true then
                pcall(u459.warm, descendant);

                if os.clock() - os_clock_ret > 0.002 then
                    task.wait();
                    os_clock_ret = os.clock();
                end;
            end;
        end;
    end);
end;

local u3190 = { "mpWhitelist", "frWhitelist", "craterWhitelist", "rtWhitelist", "srWhitelist", "groundWhitelist", "spWhitelist" };
local u3191 = {
    Spark = true,
    Ember = true,
    Shape = true,
    Bullet = true,
    Suction = true,
    FlyingRocks = true,
    Crater = true,
    ["Split Rocks"] = true,
    RockTrail = true,
    Sparks = true
};

function u3.checkWhitelists(p3192, p3193) -- Line: 9838
    -- upvalues: decodeSkill (copy), u3190 (copy), u3191 (copy), u3 (copy)
    local u3194 = decodeSkill(p3192);

    local function resolvePath(p3195) -- Line: 9840
        local l_game = game;

        for i in string.gmatch(tostring(p3195 or ""), "[^%.]+") do
            if l_game == game and i == "Workspace" then
                l_game = workspace;
            else
                l_game = l_game:FindFirstChild(i);

                if not l_game then
                    return nil;
                end;
            end;
        end;

        if l_game == game then
            return nil;
        end;

        return l_game;
    end;

    local u3196 = {};
    local u3197 = {};

    local function u3208(p3198, p3199, p3200) -- Line: 9856
        -- upvalues: u3197 (copy), u3190 (ref), resolvePath (copy), u3196 (copy), u3191 (ref), u3194 (copy), u3208 (copy)
        if p3200 > 6 or type(p3198) ~= "table" then
            return;
        end;

        for _, v in ipairs(p3198) do
            for _, v2 in ipairs(v.blocks or {}) do
                local v3201;

                if u3197[v2] then
                    v3201 = v2;
                else
                    u3197[v2] = true;
                    v3201 = v2;
                    local v3202 = false;

                    for _, v3 in ipairs(u3190) do
                        local v3203 = v3201[v3];

                        if type(v3203) == "table" and #v3203 > 0 then
                            local v3204 = v3;
                            v3202 = true;

                            for _, v4 in ipairs(v3203) do
                                local v3205 = resolvePath(v4.path);
                                u3196[#u3196 + 1] = {
                                    where = p3199,
                                    block = tostring(v3201.name),
                                    field = v3204,
                                    path = tostring(v4.path),
                                    ok = v3205 ~= nil,
                                    class = v3205 and v3205.ClassName or nil
                                };
                            end;
                        end;
                    end;

                    if not v3202 and u3191[v3201.name] then
                        local v3206 = type(u3194.defaultWhitelist) == "table" and (u3194.defaultWhitelist or {}) or {};

                        for _, v3 in ipairs(v3206) do
                            local v3207 = resolvePath(v3.path);
                            u3196[#u3196 + 1] = {
                                field = "(file default)",
                                where = p3199,
                                block = tostring(v3201.name),
                                path = tostring(v3.path),
                                ok = v3207 ~= nil,
                                class = v3207 and v3207.ClassName or nil
                            };
                        end;

                        if #v3206 == 0 then
                            u3196[#u3196 + 1] = {
                                field = "(not set)",
                                path = "-",
                                ok = false,
                                where = p3199,
                                block = tostring(v3201.name)
                            };
                        end;
                    end;
                end;

                if type(v3201.events) == "table" then
                    for i, v3 in pairs(v3201.events) do
                        if type(v3) == "table" and type(v3.layers) == "table" then
                            u3208(v3.layers, p3199 .. " > " .. tostring(v3201.name) .. ":" .. tostring(i), p3200 + 1);
                        end;
                    end;
                end;
            end;
        end;
    end;

    if type(u3194.branches) == "table" then
        for i, v in pairs(u3194.branches) do
            if p3193 == nil or tostring(i) == tostring(p3193) then
                u3208(v.layers or v, tostring(i), 0);
            end;
        end;
    else
        u3208(u3194.layers or u3194, "Main", 0);
    end;

    local v3209 = nil;

    if type(v3209) ~= "table" or #v3209 <= 0 then
        v3209 = u3.DefaultWhitelist;

        if type(v3209) ~= "table" or #v3209 <= 0 then
            v3209 = nil;
        end;
    end;

    print(("[VFXCore] whitelist check for \'%s\'%s"):format(tostring(u3194.name or "?"), p3193 and " branch \'" .. tostring(p3193) .. "\'" or ""));
    print(("  runtime list: %s   override=%s"):format(v3209 and #v3209 .. " instance(s)" or "(none set)", (tostring(u3.WhitelistOverride == true))));

    if #u3196 == 0 then
        print("  no whitelist-capable blocks found");
    end;

    for _, v in ipairs(u3196) do
        print(("  %-6s %-13s %-16s %-34s %s"):format(v.ok and "OK" or "MISS", v.block, v.field, v.path, v.ok and "(" .. tostring(v.class) .. ")  in " .. v.where or "in " .. v.where));
    end;

    return u3196;
end;

return u3;