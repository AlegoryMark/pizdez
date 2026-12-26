-- ModuleScript: VFXCorePlayer
-- Path: ReplicatedStorage/Resources/Zombie/StayPutVFX/VFXCorePlayer

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local u3 = {
    Version = 31,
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

local function ease(p36, p37, p38) -- Line: 149
    -- upvalues: u35 (copy), TweenService (copy)
    local math_clamp_ret = math.clamp(p36, 0, 1);
    local v39 = tostring(p37 or "Linear");

    if v39 == "Linear" or (v39 == "None" or v39 == "Step") then
        return math_clamp_ret;
    end;

    if v39 == "Sextic" then
        local v40 = tostring(p38 or "Out");

        if v40 == "In" then
            return math_clamp_ret ^ 6;
        end;

        if v40 ~= "InOut" then
            return 1 - (1 - math_clamp_ret) ^ 6;
        end;

        if math_clamp_ret < 0.5 then
            return 32 * math_clamp_ret ^ 6;
        end;

        return 1 - 32 * (1 - math_clamp_ret) ^ 6;
    end;

    local v41 = u35[v39] or Enum.EasingStyle.Quad;
    local Out = Enum.EasingDirection.Out;
    local v42 = tostring(p38 or "Out");

    if v42 == "In" then
        Out = Enum.EasingDirection.In;
    elseif v42 == "InOut" then
        Out = Enum.EasingDirection.InOut;
    end;

    return TweenService:GetValue(math_clamp_ret, v41, Out);
end;

local u47 = {
    sorted = function(p43) -- Line: 177, Name: sorted
        local v44;

        if p43 then
            v44 = p43.keyframes;
        else
            v44 = p43;
        end;

        if not v44 or #v44 == 0 then
            return nil;
        end;

        if not p43._rtSorted then
            table.sort(v44, function(p45, p46) -- Line: 181
                return (p45.t or 0) < (p46.t or 0);
            end);
            p43._rtSorted = true;
        end;

        return v44;
    end
};

function u47.step(p48, p49) -- Line: 190
    -- upvalues: u47 (copy)
    local v50 = u47.sorted(p48);

    if not v50 then
        return nil;
    end;

    if p49 <= (v50[1].t or 0) then
        return v50[1].value;
    end;

    local value = v50[1].value;

    for _, v in ipairs(v50) do
        if (v.t or 0) > p49 then
            break;
        end;

        value = v.value;
    end;

    return value;
end;

local function lerpV(p51, p52, p53) -- Line: 201
    if type(p51) == "table" and type(p52) == "table" then
        return {
            x = (p51.x or 0) + ((p52.x or 0) - (p51.x or 0)) * p53,
            y = (p51.y or 0) + ((p52.y or 0) - (p51.y or 0)) * p53,
            z = (p51.z or 0) + ((p52.z or 0) - (p51.z or 0)) * p53
        };
    end;

    local v54 = tonumber(p51) or 0;

    return v54 + ((tonumber(p52) or 0) - v54) * p53;
end;

function u47.eval(p55, p56) -- Line: 214
    -- upvalues: u47 (copy), lerpV (copy), ease (copy)
    local v57 = u47.sorted(p55);

    if not v57 then
        return nil;
    end;

    if #v57 == 1 then
        return v57[1].value;
    end;

    if p56 <= (v57[1].t or 0) then
        return v57[1].value;
    end;

    if (v57[#v57].t or 0) <= p56 then
        return v57[#v57].value;
    end;

    for i = 1, #v57 - 1 do
        local v58 = v57[i];
        local v59 = v57[i + 1];

        if (v58.t or 0) <= p56 and p56 <= (v59.t or 0) then
            local v60 = (v59.t or 0) - (v58.t or 0);

            return lerpV(v58.value, v59.value, ease(v60 > 0 and ((p56 - (v58.t or 0)) / v60 or 0) or 0, v58.easing, v58.easingDir));
        end;

        local _ = i;
    end;

    return v57[#v57].value;
end;

function u47.evalRot(p61, p62) -- Line: 232
    -- upvalues: u47 (copy), lerpV (copy), ease (copy)
    local v63 = u47.sorted(p61);

    if not v63 then
        return nil;
    end;

    local v64 = false;

    for _, v in ipairs(v63) do
        if type(v.rot) == "table" then
            v64 = true;
            break;
        end;
    end;

    if not v64 then
        return nil;
    end;

    local function rotOf(p65, p66) -- Line: 240
        local v67 = type(p65.rot) == "table" and p65.rot or (p66 and (type(p66.rot) == "table" and p66.rot) or nil);

        return v67 and {
            x = v67.x or 0,
            y = v67.y or 0,
            z = v67.z or 0
        } or {
            x = 0,
            y = 0,
            z = 0
        };
    end;

    if #v63 == 1 then
        return rotOf(v63[1]);
    end;

    if p62 <= (v63[1].t or 0) then
        return rotOf(v63[1], v63[2]);
    end;

    if (v63[#v63].t or 0) <= p62 then
        return rotOf(v63[#v63], v63[#v63 - 1]);
    end;

    for i = 1, #v63 - 1 do
        local v68 = v63[i];
        local v69 = v63[i + 1];

        if (v68.t or 0) <= p62 and p62 <= (v69.t or 0) then
            local v70 = (v69.t or 0) - (v68.t or 0);
            local v71 = v70 > 0 and ((p62 - (v68.t or 0)) / v70 or 0) or 0;

            return lerpV(rotOf(v68, v69), rotOf(v69, v68), ease(v71, v68.easing, v68.easingDir));
        end;

        local _ = i;
    end;

    return rotOf(v63[#v63], v63[#v63 - 1]);
end;

local function evalProp(p72, p73, p74) -- Line: 261
    -- upvalues: u47 (copy)
    local v75 = p72[p73 .. "Track"];

    if v75 and v75.animated then
        local v76 = u47.eval(v75, p74);

        if v76 ~= nil then
            return v76;
        end;
    end;

    return p72[p73];
end;

local u80 = {
    subPath = function(p77, p78) -- Line: 276, Name: subPath
        for i in tostring(p78 or ""):gmatch("[^/>]+") do
            local v79 = i:match("^%s*(.-)%s*$");

            if #v79 > 0 and p77 then
                p77 = p77:FindFirstChild(v79);
            end;
        end;

        return p77;
    end
};

local function blockLabel(p81) -- Line: 292
    local customName = p81.customName;

    if type(customName) == "string" and customName ~= "" then
        return customName;
    end;

    return tostring(p81.name or "");
end;

local function blockBinding(p82, p83) -- Line: 310
    if type(p83.refs) ~= "table" then
        return nil;
    end;

    local customName = p82.customName;

    if type(customName) ~= "string" or customName == "" then
        customName = tostring(p82.name or "");
    end;

    if customName == "" then
        return nil;
    end;

    local v84 = p83.refs[customName];

    if type(v84) == "string" or typeof(v84) == "Instance" then
        return v84;
    end;

    return nil;
end;

local function toCF(u85) -- Line: 322
    if u85 == nil then
        return nil;
    end;

    local v86 = typeof(u85);

    if v86 == "CFrame" then
        return u85;
    end;

    if v86 == "Vector3" then
        return CFrame.new(u85);
    end;

    if v86 ~= "table" then
        if v86 == "Instance" then
            if u85:IsA("BasePart") then
                return u85.CFrame;
            end;

            if u85:IsA("Attachment") then
                return u85.WorldCFrame;
            end;

            local v87 = u85:IsA("Model") and (u85.PrimaryPart or (u85:FindFirstChild("HumanoidRootPart") or u85:FindFirstChildWhichIsA("BasePart")));

            if v87 then
                return v87.CFrame;
            end;
        end;

        return nil;
    end;

    if #u85 >= 12 then
        local success, result = pcall(CFrame.new, unpack(u85, 1, 12));

        if success then
            return result;
        end;
    end;

    if #u85 == 3 then
        local success, result = pcall(function() -- Line: 335
            -- upvalues: u85 (copy)
            return CFrame.new(u85[1], u85[2], u85[3]);
        end);

        if success then
            return result;
        end;
    end;

    local v88 = u85.x or u85.X;
    local v89 = u85.y or u85.Y;
    local v90 = u85.z or u85.Z;

    if type(v88) == "number" and (type(v89) == "number" and type(v90) == "number") then
        return CFrame.new(v88, v89, v90);
    end;

    return nil;
end;

function u80.resolve(p91, p92, p93, p94) -- Line: 358
    -- upvalues: toCF (copy), u80 (copy), warnOnce (copy)
    local v95 = (p94 or 0) + 1;

    if v95 > 5 then
        return nil;
    end;

    local referenceTarget = p91.referenceTarget;
    local v96 = nil;

    if type(referenceTarget) == "table" then
        local name = referenceTarget.name;
        local refs = p92.refs;

        if refs then
            if name then
                refs = p92.refs[name];
            else
                refs = name;
            end;
        end;

        if typeof(refs) == "Instance" then
            v96 = refs;
        elseif refs == nil or (type(refs) == "string" or not toCF(refs)) then
            if referenceTarget.kind == "block" and (referenceTarget.id and (p93 and p93.blockById)) then
                local v97 = p93.blockById[tostring(referenceTarget.id)];

                if v97 and v97 ~= p91 then
                    v96 = u80.resolve(v97, p92, p93, v95);
                end;
            elseif referenceTarget.kind == "rig" or referenceTarget.path == "__anchor__" then
                v96 = p92.character;
            elseif p92.character and name then
                v96 = p92.character:FindFirstChild(name, true);
            end;
        else
            v96 = nil;
        end;
    elseif p92.character then
        v96 = p92.character;
    end;

    local v98 = p91.refSubPath == nil and "" or (tostring(p91.refSubPath) or "");
    local v99;

    if type(p92.refs) == "table" then
        local customName = p91.customName;

        if type(customName) ~= "string" or customName == "" then
            customName = tostring(p91.name or "");
        end;

        if customName == "" then
            v99 = nil;
        else
            v99 = p92.refs[customName];

            if type(v99) ~= "string" and typeof(v99) ~= "Instance" then
                v99 = nil;
            end;
        end;
    else
        v99 = nil;
    end;

    local customName = p91.customName;

    if type(customName) ~= "string" or customName == "" then
        customName = tostring(p91.name or "");
    end;

    if typeof(v99) == "Instance" then
        v96 = v99;
        v98 = "";
    elseif type(v99) == "string" then
        v98 = v99;
    end;

    if v96 and v98 ~= "" then
        local v100 = u80.subPath(v96, v98);

        if v100 then
            v96 = v100;
        elseif p93 then
            local v101 = "sub:" .. tostring(p91.id or customName);

            if not (p93._warned and p93._warned[v101]) then
                local v102 = {};
                local v103 = {};

                for _, child in ipairs(v96:GetChildren()) do
                    if child:IsA("Model") or (child:IsA("Folder") or (child:IsA("Tool") or child:IsA("Accessory"))) then
                        v102[#v102 + 1] = child.Name;
                    else
                        v103[#v103 + 1] = child.Name;
                    end;
                end;

                warnOnce(p93, v101, ("block \'%s\': Ref Sub Path \'%s\'%s not found under %s -- using the rig root.\n    models there: %s\n    other children: %s\n    Fix: handle:bind(%q, \"<path under the rig>\") right after play(), or refs = { [%q] = \"<path>\" } in play()."):format(customName, v98, type(v99) == "string" and " (from :bind)" or "", v96:GetFullName(), #v102 > 0 and table.concat(v102, ", ") or "none", #v103 > 0 and table.concat(v103, ", ") or "none", customName, customName));
            end;
        end;
    end;

    if v96 and v96:IsA("Model") then
        v96 = v96.PrimaryPart or (v96:FindFirstChild("HumanoidRootPart") or v96:FindFirstChildWhichIsA("BasePart"));
    end;

    return v96;
end;

local function deepCopy(p104) -- Line: 442
    -- upvalues: deepCopy (copy)
    if type(p104) ~= "table" then
        return p104;
    end;

    local v105 = {};

    for i, v in pairs(p104) do
        v105[i] = deepCopy(v);
    end;

    return v105;
end;

local function activeWL(p106) -- Line: 452
    -- upvalues: u3 (copy)
    if p106 then
        p106 = p106.whitelist;
    end;

    if type(p106) == "table" and #p106 > 0 then
        return p106;
    end;

    local DefaultWhitelist = u3.DefaultWhitelist;

    if type(DefaultWhitelist) == "table" and #DefaultWhitelist > 0 then
        return DefaultWhitelist;
    end;

    return nil;
end;

local function wlOverride(p107) -- Line: 468
    -- upvalues: u3 (copy)
    if p107 and p107.whitelistOverride ~= nil then
        return p107.whitelistOverride == true;
    end;

    return u3.WhitelistOverride == true;
end;

local u108 = nil;

local function groundProject(u109, p110, p111, p112) -- Line: 490
    -- upvalues: u108 (ref), warnOnce (copy)
    local v113 = u109.groundAnchor ~= false;

    if v113 and (p111 and (p111._groundCF and p111._groundCF[u109])) then
        return p111._groundCF[u109];
    end;

    if not v113 and (p111 and p111._groundMemo) then
        local v114 = p111._groundMemo[u109];

        if v114 and v114.base == p112 then
            return v114.cf;
        end;
    end;

    local v115 = u109.groundDir or {
        x = 0,
        y = -1,
        z = 0
    };
    local v116 = tonumber(v115.x);
    local v117 = tonumber(v115.y);
    local v118 = tonumber(v115.z);
    local Vector3_new_ret = Vector3.new((v116 == nil or not v116) and 0 or v116, (v117 == nil or not v117) and -1 or v117, (v118 == nil or not v118) and 0 or v118);
    local v119;

    if Vector3_new_ret.Magnitude > 1e-6 then
        local groundDirRelative = u109.groundDirRelative;

        if groundDirRelative == nil and true or groundDirRelative then
            Vector3_new_ret = p112:VectorToWorldSpace(Vector3_new_ret);
        end;

        if Vector3_new_ret.Magnitude > 1e-6 then
            local math_max_ret = math.max(p111 and (p111.scale or 1) or 1, 1);
            local v120 = tonumber(u109.rayLift);
            local v121 = math.max((v120 == nil or not v120) and 0 or v120, 0) * math_max_ret;
            local v122 = p112.Position - Vector3_new_ret.Unit * v121;
            local Unit = Vector3_new_ret.Unit;
            local v123 = tonumber(u109.rayDistance);
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.IgnoreWater = true;
            local v124 = u108(u109.groundWhitelist, p110, p111);

            if v124 then
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret.FilterDescendantsInstances = v124;
                v119 = p112;
            else
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                local v125 = {};

                if p111 and p111.container then
                    v125[#v125 + 1] = p111.container;
                end;

                if p110.character then
                    v125[#v125 + 1] = p110.character;
                end;

                if workspace.CurrentCamera then
                    v125[#v125 + 1] = workspace.CurrentCamera;
                end;

                v119 = p112;

                for _, v in ipairs({ "Effects", "Thrown", "Live" }) do
                    local v126 = workspace:FindFirstChild(v);

                    if v126 then
                        v125[#v125 + 1] = v126;
                    end;
                end;

                RaycastParams_new_ret.FilterDescendantsInstances = v125;
            end;

            local v127 = workspace:Raycast(v122, Unit * (((v123 == nil or not v123) and 100 or v123) * math_max_ret + v121), RaycastParams_new_ret);

            if v127 then
                local Normal = v127.Normal;
                local v128 = v119.LookVector - Normal * v119.LookVector:Dot(Normal);

                if v128.Magnitude < 0.0001 then
                    v128 = v119.UpVector - Normal * v119.UpVector:Dot(Normal);
                end;

                if v128.Magnitude < 0.0001 then
                    p112 = v119 - v119.Position + v127.Position;
                else
                    p112 = CFrame.lookAt(v127.Position, v127.Position + v128.Unit, Normal);
                end;
            elseif p111 then
                warnOnce(p111, "ground:" .. tostring(u109.id or u109.name), function() -- Line: 562
                    -- upvalues: u109 (copy), math_max_ret (copy)
                    local v129 = tostring(u109.name);
                    local v130 = tonumber(u109.rayDistance);

                    return ("block \'%s\' is positionType=Ground but the ray found no surface within %d studs -- it stays at its unprojected base."):format(v129, (math.floor(((v130 == nil or not v130) and 100 or v130) * math_max_ret)));
                end);
            end;
        else
            v119 = p112;
        end;
    else
        v119 = p112;
    end;

    if not (v113 and p111) then
        if p111 then
            p111._groundMemo = p111._groundMemo or {};
            p111._groundMemo[u109] = {
                base = v119,
                cf = p112
            };
        end;

        return p112;
    end;

    p111._groundCF = p111._groundCF or {};
    p111._groundCF[u109] = p112;

    return p112;
end;

local function blockBaseCF(u131, u132, p133) -- Line: 579
    -- upvalues: toCF (copy), groundProject (copy), u80 (copy), warnOnce (copy)
    local u134 = u131.positionType or "Weld";

    if u134 == "Anchor" and u131.anchoredCFrame then
        local anchoredCFrame = u131.anchoredCFrame;
        local v135 = nil;

        if typeof(anchoredCFrame) ~= "CFrame" then
            if type(anchoredCFrame) == "table" and #anchoredCFrame >= 12 then
                local v136;
                v136, anchoredCFrame = pcall(CFrame.new, unpack(anchoredCFrame, 1, 12));

                if not v136 then
                    anchoredCFrame = v135;
                end;
            else
                anchoredCFrame = v135;
            end;
        end;

        if anchoredCFrame then
            if p133.rebaseFor and not u131.__worldAnchored then
                local v137 = p133.rebaseFor(u131);

                if v137 then
                    local v138 = p133.scale or 1;
                    local anchorOriginCF = p133.anchorOriginCF;

                    if v138 ~= 1 and anchorOriginCF then
                        local v139 = anchorOriginCF:Inverse() * anchoredCFrame;

                        return v137 * anchorOriginCF * CFrame.new(v139.Position * v138) * v139.Rotation;
                    end;

                    anchoredCFrame = v137 * anchoredCFrame;
                end;
            end;

            return anchoredCFrame;
        end;
    end;

    local referenceTarget = u131.referenceTarget;
    local v140;

    if type(referenceTarget) == "table" then
        v140 = referenceTarget.name or nil;
    else
        v140 = nil;
    end;

    local v141 = v140 and u132.refs and u132.refs[v140];
    local v142 = v141 ~= nil and typeof(v141) ~= "Instance" and toCF(v141);

    if v142 then
        if u134 == "Ground" then
            return groundProject(u131, u132, p133, v142);
        end;

        return v142;
    end;

    local v143 = u80.resolve(u131, u132, p133);

    if v143 and v143:IsA("BasePart") then
        if u134 == "Ground" then
            return groundProject(u131, u132, p133, v143.CFrame);
        end;

        return v143.CFrame;
    end;

    local v144 = nil;

    if u132.character then
        local v145 = u132.character.PrimaryPart or u132.character:FindFirstChild("HumanoidRootPart");

        if v145 then
            v144 = v145.CFrame;
        end;
    end;

    local v146 = v144 or toCF(u132.origin);

    if v146 then
        if u134 == "Ground" then
            return groundProject(u131, u132, p133, v146);
        end;

        return v146;
    end;

    if p133 then
        warnOnce(p133, "noBase:" .. tostring(u131.id or u131.name), function() -- Line: 657
            -- upvalues: u131 (copy), u134 (copy), u132 (copy)
            return ("block \'%s\' (positionType=%s, reference=%s): nothing to position it -- no reference resolved, bindings.character=%s, bindings.origin=%s. Playing at the WORLD ORIGIN."):format(tostring(u131.name), tostring(u134), type(u131.referenceTarget) == "table" and (tostring(u131.referenceTarget.name) or "nil") or "nil", u132.character and "set" or "nil", u132.origin == nil and "nil" or ("a " .. typeof(u132.origin) or "nil"));
        end);
    end;

    return CFrame.new();
end;

local u147 = nil;
local u148 = nil;

local function skillLocal(p149, p150) -- Line: 676
    if p150.localOf then
        return p150.localOf(p149);
    end;

    return (p150.clock or 0) - (p149.time or 0);
end;

local function rndRotCF(p151) -- Line: 686
    if p151.rndRotOn ~= true or type(p151.rndRot) ~= "table" then
        return nil;
    end;

    local __rndRotCF = p151.__rndRotCF;

    if __rndRotCF ~= nil then
        return __rndRotCF or nil;
    end;

    local rndRot = p151.rndRot;
    local v152 = tonumber(rndRot.x);
    local v153 = (v152 == nil or not v152) and 0 or v152;
    local v154 = tonumber(rndRot.y);
    local v155 = (v154 == nil or not v154) and 0 or v154;
    local v156 = tonumber(rndRot.z);
    local v157 = (v156 == nil or not v156) and 0 or v156;

    if v153 == 0 and (v155 == 0 and v157 == 0) then
        p151.__rndRotCF = false;

        return nil;
    end;

    local v158 = tostring(p151.id);
    local v159 = v158:match("^[^#&@~]+") or v158;
    local v160 = 0;

    for _, v in utf8.codes(v159 .. "#" .. tostring(p151.__evAnchorIndex or 0)) do
        v160 = (v160 * 31 + v) % 2147483647;
    end;

    local v161 = tonumber(p151.simSalt);
    local Random_new_ret = Random.new((v160 + ((v161 == nil or not v161) and 0 or v161)) % 2147483647);
    local v162 = Random_new_ret:NextNumber(-v153, v153);
    local v163 = Random_new_ret:NextNumber(-v155, v155);
    local v164 = Random_new_ret:NextNumber(-v157, v157);
    local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(math.rad(v162), math.rad(v163), (math.rad(v164)));
    p151.__rndRotCF = CFrame_fromEulerAnglesXYZ_ret;

    return CFrame_fromEulerAnglesXYZ_ret;
end;

local function spinCFAt(p165, p166) -- Line: 714
    -- upvalues: u47 (copy)
    local spin = p165.spin;

    if type(spin) ~= "table" then
        return nil;
    end;

    local spinTrack = p165.spinTrack;
    local u167;

    if type(spinTrack) == "table" then
        u167 = spinTrack.animated;

        if u167 then
            if type(spinTrack.keyframes) == "table" then
                u167 = #spinTrack.keyframes > 0;
            else
                u167 = false;
            end;
        end;
    else
        u167 = false;
    end;

    if not u167 then
        local v168 = tonumber(spin.x);

        if ((v168 == nil or not v168) and 0 or v168) == 0 then
            local v169 = tonumber(spin.y);

            if ((v169 == nil or not v169) and 0 or v169) == 0 then
                local v170 = tonumber(spin.z);

                if ((v170 == nil or not v170) and 0 or v170) == 0 then
                    return nil;
                end;
            end;
        end;
    end;

    local v171 = tonumber(p165.duration);
    local math_clamp_ret = math.clamp(p166 or 0, 0, (v171 == nil or not v171) and 0 or v171);
    local u172;

    if u167 then
        u172 = u47.sorted(spinTrack);
    else
        u172 = u167;
    end;

    local function integ(u173) -- Line: 722
        -- upvalues: u167 (copy), spin (copy), math_clamp_ret (copy), u172 (copy)
        if not u167 then
            local v174 = tonumber(spin[u173]);

            return ((v174 == nil or not v174) and 0 or v174) * math_clamp_ret;
        end;

        local function kv(p175) -- Line: 724
            -- upvalues: u173 (copy)
            local v176;

            if type(p175.value) == "table" then
                local v177 = tonumber(p175.value[u173]);
                v176 = (v177 == nil or not v177) and 0 or v177 or 0;
            else
                v176 = 0;
            end;

            return v176;
        end;

        local v178 = 0;
        local v179 = 0;
        local v180 = u172[1];
        local v181;

        if type(v180.value) == "table" then
            local v182 = tonumber(v180.value[u173]);
            v181 = (v182 == nil or not v182) and 0 or v182 or 0;
        else
            v181 = 0;
        end;

        for _, v in ipairs(u172) do
            local v183 = tonumber(v.t);
            local v184 = (v183 == nil or not v183) and 0 or v183;
            local v185;

            if type(v.value) == "table" then
                local v186 = tonumber(v.value[u173]);
                v185 = (v186 == nil or not v186) and 0 or v186 or 0;
            else
                v185 = 0;
            end;

            if math_clamp_ret <= v184 then
                local v187 = v184 - v179;

                if v187 > 1e-6 then
                    v185 = v181 + (v185 - v181) * ((math_clamp_ret - v179) / v187) or v185;
                end;

                return v178 + (v181 + v185) * 0.5 * math.max(math_clamp_ret - v179, 0);
            end;

            if v179 < v184 then
                v178 = v178 + (v181 + v185) * 0.5 * (v184 - v179);
            end;

            v179 = math.max(v184, v179);
            v181 = v185;
        end;

        return v178 + v181 * math.max(math_clamp_ret - v179, 0);
    end;

    local CFrame_fromEulerAnglesXYZ = CFrame.fromEulerAnglesXYZ;
    local v188 = integ("x");
    local math_rad_ret = math.rad(v188);
    local v189 = integ("y");
    local math_rad_ret2 = math.rad(v189);
    local v190 = integ("z");

    return CFrame_fromEulerAnglesXYZ(math_rad_ret, math_rad_ret2, (math.rad(v190)));
end;

local function blockWorldCF(p191, p192, p193, p194) -- Line: 741
    -- upvalues: u147 (ref), u148 (ref), groundProject (copy), blockWorldCF (copy), blockBaseCF (copy), u47 (copy), rndRotCF (copy), spinCFAt (copy)
    local v195 = nil;

    if p191.__evOwner and u147 then
        local referenceTarget = p191.referenceTarget;

        if referenceTarget == nil or type(referenceTarget) == "table" and referenceTarget.path == "__anchor__" then
            if p191.__evSlot == "contact" and u148 then
                local success, result = pcall(u148, p191.__evOwner, p192, p193);

                if success then
                    if type(result) == "table" then
                        success = result.paths;
                    else
                        success = false;
                    end;
                end;

                if success and #success > 0 then
                    local v196 = tonumber(p191.__evAnchorIndex);
                    local math_floor_ret = math.floor((v196 == nil or not v196) and 1 or v196);
                    local v197 = success[(math.max(math_floor_ret, 1) - 1) % #success + 1];

                    if v197 and typeof(v197.contactCF) == "CFrame" then
                        v195 = v197.contactCF;
                    end;
                end;
            end;

            v195 = v195 or u147(p191.__evOwner, p192, p193, (p191.time or 0) + (p194 or 0), p191.__evAnchorIndex);

            if v195 and (p191.positionType == "Ground" and p191.__evSlot ~= "contact") then
                v195 = groundProject(p191, p192, p193, v195);
            end;
        end;
    end;

    if not v195 then
        local referenceTarget = p191.referenceTarget;

        if type(referenceTarget) == "table" and (referenceTarget.kind == "block" and (referenceTarget.id and p193.blockById)) then
            local v198 = p193.blockById[tostring(referenceTarget.id)];

            if v198 and v198 ~= p191 then
                p193._refDepth = (p193._refDepth or 0) + 1;

                if p193._refDepth < 5 then
                    local v199 = (p191.time or 0) + (p194 or 0);
                    local v200 = p193.fzOff and (p193.fzOff(v198) - p193.fzOff(p191) or 0) or 0;
                    local success, result = pcall(blockWorldCF, v198, p192, p193, v199 - (v198.time or 0) + v200);

                    if success then
                        v195 = result;
                    end;
                end;

                p193._refDepth = p193._refDepth - 1;
            end;
        end;
    end;

    local v201 = v195 or blockBaseCF(p191, p192, p193);
    local offsetTrack = p191.offsetTrack;
    local v202;

    if offsetTrack and offsetTrack.animated then
        v202 = u47.eval(offsetTrack, p194);

        if v202 == nil then
            v202 = p191.offset;
        end;
    else
        v202 = p191.offset;
    end;

    local rotationTrack = p191.rotationTrack;
    local v203;

    if rotationTrack and rotationTrack.animated then
        v203 = u47.eval(rotationTrack, p194);

        if v203 == nil then
            v203 = p191.rotation;
        end;
    else
        v203 = p191.rotation;
    end;

    local offsetTrack2 = p191.offsetTrack;

    if offsetTrack2 and (offsetTrack2.animated and not (p191.rotationTrack and p191.rotationTrack.animated)) then
        v203 = u47.evalRot(offsetTrack2, p194) or v203;
    end;

    if typeof(v202) ~= "Vector3" then
        if type(v202) == "table" then
            local v204 = tonumber(v202.x);
            local v205 = tonumber(v202.y);
            local v206 = tonumber(v202.z);
            v202 = Vector3.new((v204 == nil or not v204) and 0 or v204, (v205 == nil or not v205) and 0 or v205, (v206 == nil or not v206) and 0 or v206);
        else
            v202 = Vector3.new(0, 0, 0);
        end;
    end;

    local v207 = v202 * (p193.scale or 1);

    if typeof(v203) ~= "Vector3" then
        if type(v203) == "table" then
            local v208 = tonumber(v203.x);
            local v209 = tonumber(v203.y);
            local v210 = tonumber(v203.z);
            v203 = Vector3.new((v208 == nil or not v208) and 0 or v208, (v209 == nil or not v209) and 0 or v209, (v210 == nil or not v210) and 0 or v210);
        else
            v203 = Vector3.new(0, 0, 0);
        end;
    end;

    local v211 = v201 * CFrame.new(v207);

    if v203.Magnitude > 0.0001 then
        v211 = v211 * CFrame.fromEulerAnglesXYZ(math.rad(v203.X), math.rad(v203.Y), (math.rad(v203.Z)));
    end;

    local v212 = rndRotCF(p191);

    if v212 then
        v211 = v211 * v212;
    end;

    local v213 = spinCFAt(p191, p194);

    if v213 then
        v211 = v211 * v213;
    end;

    return v211;
end;

local function groundTintInst(u214, u215, u216) -- Line: 820
    pcall(function() -- Line: 821
        -- upvalues: u214 (copy), u215 (copy), u216 (copy)
        if u214:IsA("BasePart") then
            u214.Color = u214.Color:Lerp(u215, u216);
            local v217 = u214:FindFirstChildOfClass("SpecialMesh");

            if v217 and v217.TextureId ~= "" then
                v217.VertexColor = v217.VertexColor:Lerp(Vector3.new(u215.R, u215.G, u215.B), u216);
            end;
        elseif u214:IsA("Decal") or u214:IsA("Texture") then
            u214.Color3 = u214.Color3:Lerp(u215, u216);
        end;
    end);
end;

local HttpService2 = game:GetService("HttpService");
local u218 = {};
local u219 = { 0, 0, 0.215, 0.61, 0.355, 1, 1, 1 };
local u220 = {};
local u221 = 0;
local u222 = setmetatable({}, {
    __mode = "k"
});
local u223 = setmetatable({}, {
    __mode = "k"
});

local function bez(p224, p225, p226, p227, p228) -- Line: 843
    local v229 = 1 - p228;

    return v229 * v229 * v229 * p224 + 3 * v229 * v229 * p228 * p225 + 3 * v229 * p228 * p228 * p226 + p228 * p228 * p228 * p227;
end;

local function dbez(p230, p231, p232, p233, p234) -- Line: 848
    local v235 = 1 - p234;

    return 3 * v235 * v235 * (p231 - p230) + 6 * v235 * p234 * (p232 - p231) + 3 * p234 * p234 * (p233 - p232);
end;

local function rawCurve(p236, p237) -- Line: 853
    local v238 = (#p236 - 2) // 6;

    if v238 < 1 then
        return p237;
    end;

    local v239 = -1;

    for i = 0, v238 - 1 do
        if p236[i * 6 + 1] <= p237 and p237 < p236[i * 6 + 7] then
            v239 = i;
            break;
        end;

        local _ = i;
    end;

    if v239 < 0 then
        return p236[v238 * 6 + 2];
    end;

    local v240 = v239 * 6;
    local v241 = p236[v240 + 1];
    local v242 = p236[v240 + 2];
    local v243 = p236[v240 + 3];
    local v244 = p236[v240 + 4];
    local v245 = p236[v240 + 5];
    local v246 = p236[v240 + 6];
    local v247 = p236[v240 + 7];
    local v248 = p236[v240 + 8];
    local v249 = v241 < v247 and ((p237 - v241) / (v247 - v241) or 0) or 0;

    for i = 1, 5 do
        local v250 = 1 - v249;
        local v251 = 3 * v250 * v250 * (v243 - v241) + 6 * v250 * v249 * (v245 - v243) + 3 * v249 * v249 * (v247 - v245);

        if v251 == 0 then
            break;
        end;

        local v252 = 1 - v249;
        local v253 = (v252 * v252 * v252 * v241 + 3 * v252 * v252 * v249 * v243 + 3 * v252 * v249 * v249 * v245 + v249 * v249 * v249 * v247 - p237) / v251;
        v249 = math.clamp(v249 - v253, 0, 1);

        if math.abs(v253) < 0.001 then
            break;
        end;

        local _ = i;
    end;

    local v254 = 1 - v249;

    return v254 * v254 * v254 * v242 + 3 * v254 * v254 * v249 * v244 + 3 * v254 * v249 * v249 * v246 + v249 * v249 * v249 * v248;
end;

local function prep(p255) -- Line: 877
    -- upvalues: u222 (copy), rawCurve (copy)
    local v256 = u222[p255];

    if v256 then
        return v256;
    end;

    local table_create_ret = table.create(65);

    for i = 0, 64 do
        table_create_ret[i + 1] = rawCurve(p255, i / 64);
        local _ = i;
    end;

    local table_create_ret2 = table.create(65);
    table_create_ret2[1] = 0;

    for i = 1, 64 do
        table_create_ret2[i + 1] = table_create_ret2[i] + (table_create_ret[i] + table_create_ret[i + 1]) * 0.5 / 64;
        local _ = i;
    end;

    local v257 = {
        s = table_create_ret,
        a = table_create_ret2
    };
    u222[p255] = v257;

    return v257;
end;

local function curveOf(p258) -- Line: 890
    -- upvalues: u219 (copy)
    if p258 == "OC" then
        return u219;
    end;

    if type(p258) == "table" then
        return p258;
    end;

    return nil;
end;

function u218.curve(p259, p260) -- Line: 896
    -- upvalues: u219 (copy), prep (copy)
    local math_clamp_ret = math.clamp(p260 ~= p260 and 0 or p260, 0, 1);

    if p259 == "OC" then
        p259 = u219;
    elseif type(p259) ~= "table" then
        p259 = nil;
    end;

    if not p259 then
        return math_clamp_ret;
    end;

    local v261 = prep(p259);
    local v262 = math_clamp_ret * 64;
    local math_floor_ret = math.floor(v262);

    if math_floor_ret >= 64 then
        return v261.s[65];
    end;

    return v261.s[math_floor_ret + 1] + (v261.s[math_floor_ret + 2] - v261.s[math_floor_ret + 1]) * (v262 - math_floor_ret);
end;

function u218.area(p263, p264) -- Line: 909
    -- upvalues: u219 (copy), prep (copy)
    local math_clamp_ret = math.clamp(p264, 0, 1);

    if p263 == "OC" then
        p263 = u219;
    elseif type(p263) ~= "table" then
        p263 = nil;
    end;

    if not p263 then
        return math_clamp_ret * math_clamp_ret * 0.5;
    end;

    local v265 = prep(p263);
    local v266 = math_clamp_ret * 64;
    local math_floor_ret = math.floor(v266);

    if math_floor_ret >= 64 then
        return v265.a[65];
    end;

    local v267 = v266 - math_floor_ret;
    local v268 = v265.s[math_floor_ret + 1];

    return v265.a[math_floor_ret + 1] + (v268 + (v268 + (v265.s[math_floor_ret + 2] - v268) * v267)) * 0.5 * v267 / 64;
end;

function u218.warp(p269, p270) -- Line: 923
    -- upvalues: u218 (copy)
    if type(p269) ~= "table" then
        return p270;
    end;

    local v271 = p269[1] or 1;
    local v272 = p269[2] or 1;
    local v273 = p269[3] or 0;

    if v273 <= 0 then
        return v272 * p270;
    end;

    local v274 = p270 / v273;

    if v274 <= 1 then
        return v273 * (v271 * v274 + (v272 - v271) * u218.area(p269[4], v274));
    end;

    return v273 * (v271 + (v272 - v271) * u218.area(p269[4], 1)) + v272 * (p270 - v273);
end;

function u218.speed(p275, p276) -- Line: 932
    -- upvalues: u218 (copy)
    if type(p275) ~= "table" then
        return 1;
    end;

    local v277 = p275[1] or 1;
    local v278 = p275[2] or 1;
    local v279 = p275[3] or 0;

    if v279 <= 0 or v279 <= p276 then
        return v278;
    end;

    return v277 + (v278 - v277) * u218.curve(p275[4], p276 / v279);
end;

local function toLin(p280) -- Line: 939
    if p280 <= 0.04045 then
        return p280 / 12.92;
    end;

    return ((p280 + 0.055) / 1.055) ^ 2.4;
end;

local function toSrgb(p281) -- Line: 944
    if p281 <= 0.0031308 then
        return 12.92 * p281;
    end;

    return 1.055 * p281 ^ 0.4166666666666667 - 0.055;
end;

local function cbrt(p282) -- Line: 949
    if p282 < 0 then
        return -(-p282) ^ 0.3333333333333333;
    end;

    return p282 ^ 0.3333333333333333;
end;

local function oklab(p283, p284, p285) -- Line: 954
    local math_clamp_ret = math.clamp(p283, 0, 1);
    local v286;

    if math_clamp_ret <= 0.04045 then
        v286 = math_clamp_ret / 12.92;
    else
        v286 = ((math_clamp_ret + 0.055) / 1.055) ^ 2.4;
    end;

    local math_clamp_ret2 = math.clamp(p284, 0, 1);
    local v287;

    if math_clamp_ret2 <= 0.04045 then
        v287 = math_clamp_ret2 / 12.92;
    else
        v287 = ((math_clamp_ret2 + 0.055) / 1.055) ^ 2.4;
    end;

    local math_clamp_ret3 = math.clamp(p285, 0, 1);
    local v288;

    if math_clamp_ret3 <= 0.04045 then
        v288 = math_clamp_ret3 / 12.92;
    else
        v288 = ((math_clamp_ret3 + 0.055) / 1.055) ^ 2.4;
    end;

    local v289 = 0.4122214708 * v286 + 0.5363325363 * v287 + 0.0514459929 * v288;
    local v290;

    if v289 < 0 then
        v290 = -(-v289) ^ 0.3333333333333333;
    else
        v290 = v289 ^ 0.3333333333333333;
    end;

    local v291 = 0.2119034982 * v286 + 0.6806995451 * v287 + 0.1073969566 * v288;
    local v292;

    if v291 < 0 then
        v292 = -(-v291) ^ 0.3333333333333333;
    else
        v292 = v291 ^ 0.3333333333333333;
    end;

    local v293 = 0.0883024619 * v286 + 0.2817188376 * v287 + 0.6299787005 * v288;
    local v294;

    if v293 < 0 then
        v294 = -(-v293) ^ 0.3333333333333333;
    else
        v294 = v293 ^ 0.3333333333333333;
    end;

    return 0.2104542553 * v290 + 0.793617785 * v292 - 0.0040720468 * v294, 1.9779984951 * v290 - 2.428592205 * v292 + 0.4505937099 * v294, 0.0259040371 * v290 + 0.7827717662 * v292 - 0.808675766 * v294;
end;

local function fromOklab(p295, p296, p297) -- Line: 964
    local v298 = p295 + 0.3963377774 * p296 + 0.2158037573 * p297;
    local v299 = p295 - 0.1055613458 * p296 - 0.0638541728 * p297;
    local v300 = p295 - 0.0894841775 * p296 - 1.291485548 * p297;
    local v301 = v298 * v298 * v298;
    local v302 = v299 * v299 * v299;
    local v303 = v300 * v300 * v300;
    local Color3_new = Color3.new;
    local math_clamp_ret = math.clamp(4.0767416621 * v301 - 3.3077115913 * v302 + 0.2309699292 * v303, 0, 1);
    local v304;

    if math_clamp_ret <= 0.0031308 then
        v304 = 12.92 * math_clamp_ret;
    else
        v304 = 1.055 * math_clamp_ret ^ 0.4166666666666667 - 0.055;
    end;

    local math_clamp_ret2 = math.clamp(-1.2684380046 * v301 + 2.6097574011 * v302 - 0.3413193965 * v303, 0, 1);
    local v305;

    if math_clamp_ret2 <= 0.0031308 then
        v305 = 12.92 * math_clamp_ret2;
    else
        v305 = 1.055 * math_clamp_ret2 ^ 0.4166666666666667 - 0.055;
    end;

    local math_clamp_ret3 = math.clamp(-0.0041960863 * v301 - 0.7034186147 * v302 + 1.707614701 * v303, 0, 1);
    local v306;

    if math_clamp_ret3 <= 0.0031308 then
        v306 = 12.92 * math_clamp_ret3;
    else
        v306 = 1.055 * math_clamp_ret3 ^ 0.4166666666666667 - 0.055;
    end;

    return Color3_new(v304, v305, v306);
end;

local function decodeVal(u307) -- Line: 975
    if type(u307) == "table" then
        if u307.c then
            local c = u307.c;

            return {
                k = "c",
                r = c[1] or 0,
                g = c[2] or 0,
                b = c[3] or 0,
                ok = u307.ok == 1 and true or u307.ok == true
            };
        end;

        if u307.ns then
            return {
                k = "s",
                ns = u307.ns
            };
        end;

        if u307.e then
            local success, result = pcall(function() -- Line: 983
                -- upvalues: u307 (copy)
                return Enum[u307.e][u307.v];
            end);

            return {
                k = "e",
                item = success and result and result or nil
            };
        end;

        if #u307 == 3 then
            return {
                k = "v",
                x = u307[1],
                y = u307[2],
                z = u307[3]
            };
        end;
    else
        if type(u307) == "number" then
            return {
                k = "n",
                n = u307
            };
        end;

        if type(u307) == "boolean" then
            return {
                k = "b",
                b = u307
            };
        end;
    end;

    return nil;
end;

local function lerpVal(p308, p309, p310, p311) -- Line: 996
    -- upvalues: oklab (copy), fromOklab (copy)
    local k = p308.k;

    if k == "n" then
        return (p308.n + (p309.n - p308.n) * p310) * p311;
    end;

    if k == "v" then
        return Vector3.new(p308.x + (p309.x - p308.x) * p310, p308.y + (p309.y - p308.y) * p310, p308.z + (p309.z - p308.z) * p310) * p311;
    end;

    if k == "c" then
        if not p308.ok then
            return Color3.new(p308.r + (p309.r - p308.r) * p310, p308.g + (p309.g - p308.g) * p310, p308.b + (p309.b - p308.b) * p310);
        end;

        if not p308.lab then
            p308.lab = { oklab(p308.r, p308.g, p308.b) };
        end;

        if not p309.lab then
            p309.lab = { oklab(p309.r, p309.g, p309.b) };
        end;

        local lab = p308.lab;
        local lab2 = p309.lab;

        return fromOklab(lab[1] + (lab2[1] - lab[1]) * p310, lab[2] + (lab2[2] - lab[2]) * p310, lab[3] + (lab2[3] - lab[3]) * p310);
    end;

    if k ~= "s" then
        if k == "b" then
            if p310 >= 0.5 then
                return p309.b;
            end;

            return p308.b;
        end;

        if k ~= "e" then
            return nil;
        end;

        if p310 >= 0.5 then
            return p309.item;
        end;

        return p308.item;
    end;

    local ns = p308.ns;
    local ns2 = p309.ns;
    local table_create_ret = table.create(#ns);

    for i = 1, #ns do
        local v312 = ns[i];
        local v313 = ns2[i] or ns[i];
        table_create_ret[i] = NumberSequenceKeypoint.new(v312[1], v312[2] + (v313[2] - v312[2]) * p310, (v312[3] or 0) + ((v313[3] or 0) - (v312[3] or 0)) * p310);
        local _ = i;
    end;

    return NumberSequence.new(table_create_ret);
end;

local function scaleSeq(p314, p315) -- Line: 1028
    local Keypoints = p314.Keypoints;
    local table_create_ret = table.create(#Keypoints);

    for i, v in ipairs(Keypoints) do
        local Value = v.Value;
        local v316;

        if p315 <= 1 then
            v316 = Value * p315;
        else
            v316 = Value + (1 - Value) * (p315 - 1);
        end;

        table_create_ret[i] = NumberSequenceKeypoint.new(v.Time, math.clamp(v316, 0, 1), v.Envelope);
    end;

    return NumberSequence.new(table_create_ret);
end;

local function blendSeq(p317, p318) -- Line: 1039
    if p318 <= 0 then
        return p317;
    end;

    local Keypoints = p317.Keypoints;
    local table_create_ret = table.create(#Keypoints);

    for i, v in ipairs(Keypoints) do
        table_create_ret[i] = NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * (1 - p318), v.Envelope);
    end;

    return NumberSequence.new(table_create_ret);
end;

local function parse(u319) -- Line: 1049
    -- upvalues: u220 (ref), u221 (ref), HttpService2 (copy), decodeVal (copy)
    local v320 = u220[u319];

    if v320 ~= nil then
        return v320;
    end;

    if u221 > 2000 then
        u220 = {};
        u221 = 0;
    end;

    local success, result = pcall(function() -- Line: 1056
        -- upvalues: HttpService2 (ref), u319 (copy)
        return HttpService2:JSONDecode(u319);
    end);
    local v321;

    if success and (type(result) == "table" and type(result.t) == "table") then
        local v322 = (1 / 0);
        local v323 = {};
        local v324 = {};
        local v325 = {};
        local v326 = 0;

        for _, v in ipairs(result.t) do
            if type(v) == "table" then
                v.t0 = tonumber(v.t0) or 0;
                local v327 = tonumber(v.d) or 0;
                v.d = math.max(v327, 0);

                if v.a ~= nil then
                    v.va = decodeVal(v.a);
                end;

                if v.b ~= nil then
                    v.vb = decodeVal(v.b);
                end;

                local v328;

                if v.k == "p" then
                    v328 = not (v.va and v.vb and v.va.k == v.vb.k);
                else
                    v328 = false;
                end;

                local v329 = not v328;
                local v330 = tonumber(v.e) or (v.t1 and tonumber(v.t1) or v.t0 + v.d);
                v.e = v330;

                if v329 then
                    if v326 >= v330 then
                        v330 = v326;
                    end;
                else
                    v330 = v326;
                end;

                if v329 and v.t0 < v322 then
                    v322 = v.t0;
                end;

                if v329 and (v.k == "sp" or v.k == "scr") then
                    v323[#v323 + 1] = v;
                    v326 = v330;
                elseif v329 then
                    local v331 = v.p or (v.k == "en" and "Enabled" or (v.k == "fb" and "Texture" or (v.k == "ts" and "Transparency" or (v.k == "tsp" and "TextureSpeed" or nil))));

                    if v331 then
                        v.p = v331;

                        if not v324[v331] then
                            v324[v331] = {
                                en = false
                            };
                            v325[#v325 + 1] = v331;
                        end;

                        table.insert(v324[v331], v);

                        if v.k == "en" then
                            v324[v331].en = true;
                            v326 = v330;
                        else
                            v326 = v330;
                        end;
                    else
                        v326 = v330;
                    end;
                else
                    v326 = v330;
                end;
            end;
        end;

        v321 = {
            props = v324,
            order = v325,
            special = v323,
            maxE = v326,
            d0 = tonumber(result.d0) or (v322 < (1 / 0) and v322 and v322 or 0)
        };
    else
        v321 = false;
    end;

    u220[u319] = v321;
    u221 = u221 + 1;

    return v321;
end;

local function pickTrack(p332, p333) -- Line: 1096
    local v334 = (-1 / 0);
    local v335 = (-1 / 0);
    local v336 = (-1 / 0);
    local v337 = (-1 / 0);
    local v338 = nil;
    local v339 = nil;

    for i = 1, #p332 do
        local v340 = p332[i];
        local v341;

        if v340.t0 <= p333 and (not v340.t1 or v340.t1 > p333) then
            local v342 = v340.pr or 0;

            if p333 < v340.e then
                if v334 < v342 or v342 == v334 and v335 <= v340.t0 then
                    v335 = v340.t0;
                    v338 = v340;
                    v334 = v342;
                    v341 = i;
                else
                    v341 = i;
                end;
            elseif v336 < v340.e or v340.e == v336 and v337 <= v342 then
                v336 = v340.e;
                v339 = v340;
                v337 = v342;
                v341 = i;
            else
                v341 = i;
            end;
        else
            v341 = i;
        end;
    end;

    return v338 or v339;
end;

local function progress(p343, p344) -- Line: 1115
    -- upvalues: u218 (copy)
    local v345 = u218.warp(p343.w, p344 - p343.t0);
    local d = p343.d;

    return d > 0 and v345 / d or 1;
end;

local function tsScaleAt(p346, p347) -- Line: 1121
    -- upvalues: u218 (copy)
    local v348 = tonumber(p346.a) or 1;
    local v349 = (tonumber(p346.b) or v348) - v348;
    local curve = u218.curve;
    local c = p346.c;
    local v350 = u218.warp(p346.w, p347 - p346.t0);
    local d = p346.d;

    return v348 + v349 * curve(c, d > 0 and v350 / d or 1);
end;

local function evalTrack(p351, p352, p353, p354) -- Line: 1127
    -- upvalues: u218 (copy), lerpVal (copy)
    local k = p351.k;

    if k == "tsp" then
        local v355 = p352 - p351.t0;
        local v356 = tonumber(p351.bd) or 0;
        local v357 = v356 > 0 and (u218.curve(p351.bc, v355 / v356) or 1) or 1;
        local v358 = tonumber(p351.b0) or 0;

        return (v358 + ((tonumber(p351.b1) or v358) - v358) * v357) * u218.speed(p351.w, v355);
    end;

    local v359 = u218.warp(p351.w, p352 - p351.t0);
    local d = p351.d;
    local v360 = d > 0 and v359 / d or 1;

    if p351.r and v360 >= 1 then
        if k == "p" then
            return lerpVal(p351.va, p351.va, 0, p354);
        end;

        return p353;
    end;

    local v361 = u218.curve(p351.c, v360);

    if k == "p" then
        return lerpVal(p351.va, p351.vb, v361, p354);
    end;

    if k ~= "fb" then
        return nil;
    end;

    local f = p351.f;

    if type(f) ~= "table" or #f == 0 then
        return nil;
    end;

    local v362 = #f;
    local math_floor_ret = math.floor(v362 * v361 + 0.5);
    local math_max_ret = math.max(math_floor_ret, 1);
    local v363 = f[math.clamp(math_max_ret, 1, v362)];

    return "rbxassetid://" .. tostring(v363);
end;

local u364 = {
    Width0 = true,
    Width1 = true,
    CurveSize0 = true,
    CurveSize1 = true
};

local function shiftOf(p365, p366) -- Line: 1157
    if p366.d0 == nil then
        return 0;
    end;

    local v367 = tonumber(p365:GetAttribute("EmitDelay"));

    return v367 == nil and 0 or v367 - p366.d0;
end;

local function scanRoot(p368) -- Line: 1164
    -- upvalues: u223 (copy), parse (copy)
    local v369 = u223[p368];

    if v369 then
        return v369;
    end;

    local u370 = {};
    local u371 = 0;
    local u372 = false;
    local u373 = false;

    local function visit(u374, p375) -- Line: 1170
        -- upvalues: parse (ref), u370 (copy), u371 (ref), u372 (ref), u373 (ref)
        local Attribute = u374:GetAttribute("MFX");
        local v376 = type(Attribute) == "string" and (#Attribute > 0 and parse(Attribute));

        if v376 then
            local v377 = u374:IsA("Beam");
            local v378 = {
                sp = v376,
                base = {},
                last = {},
                tsS = {},
                beam = v377
            };
            local v379 = not v377 and u374:IsA("Trail");
            v378.trail = v379;

            if not p375 then
                v378.inst = u374;
            end;

            for _, v in ipairs(v376.order) do
                local success, result = pcall(function() -- Line: 1179
                    -- upvalues: u374 (copy), v (copy)
                    return u374[v];
                end);

                if success then
                    v378.base[v] = result;
                end;
            end;

            u370[#u370 + 1] = v378;
            local maxE = v376.maxE;
            local v380;

            if v376.d0 == nil then
                v380 = 0;
            else
                local v381 = tonumber(u374:GetAttribute("EmitDelay"));
                v380 = v381 == nil and 0 or v381 - v376.d0;
            end;

            local v382 = maxE + math.max(v380, 0);

            if u371 < v382 then
                u371 = v382;
            end;

            for _, v in ipairs(v376.special) do
                if v.k == "sp" then
                    u372 = true;
                end;

                if v.k == "scr" then
                    u373 = true;
                end;
            end;
        end;
    end;

    visit(p368, true);

    local function walk(p383) -- Line: 1193
        -- upvalues: visit (copy), walk (copy)
        for _, child in ipairs(p383:GetChildren()) do
            if child.Name ~= "VFXCoreMeshLive" and (not child:IsA("BasePart") or child:GetAttribute("VFXCoreMeshSpec") ~= true) then
                visit(child, false);
                walk(child);
            end;
        end;
    end;

    walk(p368);
    local v384 = {
        items = u370,
        maxE = u371,
        needRoot = u372,
        hasScr = u373
    };
    u223[p368] = v384;

    return v384;
end;

function u218.has(p385) -- Line: 1207
    -- upvalues: scanRoot (copy)
    if typeof(p385) == "Instance" then
        return #scanRoot(p385).items > 0;
    end;

    return false;
end;

function u218.forget(p386) -- Line: 1212
    -- upvalues: u223 (copy)
    u223[p386] = nil;
end;

function u218.hasScr(p387) -- Line: 1216
    -- upvalues: scanRoot (copy)
    if typeof(p387) == "Instance" then
        return scanRoot(p387).hasScr;
    end;

    return false;
end;

function u218.maxEnd(p388) -- Line: 1221
    -- upvalues: scanRoot (copy)
    return typeof(p388) ~= "Instance" and 0 or scanRoot(p388).maxE;
end;

local function applySpecial(u389, u390, p391, p392, p393, p394, p395) -- Line: 1226
    -- upvalues: u218 (copy)
    if p391.k ~= "sp" then
        if p391.k == "scr" then
            if not u390:IsA("BasePart") then
                return;
            end;

            if p392 < p391.t0 or p391.t1 and p391.t1 <= p392 then
                return;
            end;

            local u396 = p393 and p393.cam or workspace.CurrentCamera;

            if not u396 then
                return;
            end;

            if not u389.baseZ then
                u389.baseZ = u390.Size.Z;
            end;

            local u397 = tonumber(p391.dist) or 1.5;
            local v398 = math.rad(u396.FieldOfView) / 2;
            local u399 = math.tan(v398) * 2 * u397;
            local ViewportSize = u396.ViewportSize;
            local u400 = u399 * (ViewportSize.X / math.max(ViewportSize.Y, 1));
            local u401 = p391.sc or { 1, 1, 1 };
            local u402 = p391.op or { 0, 0, 0 };
            local u403 = p391.ro or { 0, 0, 0 };
            pcall(function() -- Line: 1270
                -- upvalues: u390 (copy), u400 (copy), u401 (copy), u399 (copy), u389 (copy), u396 (copy), u397 (copy), u402 (copy), u403 (copy)
                local math_max_ret = math.max(u400 * (u401[1] or 1), 0.001);
                local math_max_ret2 = math.max(u399 * (u401[2] or 1), 0.001);
                local math_max_ret3 = math.max(u389.baseZ * (u401[3] or 1), 0.001);
                u390.Size = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
                u390.CFrame = u396.CFrame * CFrame.new(0, 0, -u397) * CFrame.new(u402[1] or 0, u402[2] or 0, u402[3] or 0) * CFrame.fromOrientation(math.rad(u403[1] or 0), math.rad(u403[2] or 0), (math.rad(u403[3] or 0)));
            end);
        end;

        return;
    end;

    if not p395 then
        return;
    end;

    local rest = u389.rest;

    if not rest then
        local success, result = pcall(function() -- Line: 1231
            -- upvalues: u390 (copy)
            return u390:GetPivot();
        end);

        if not success then
            return;
        end;

        rest = p395:Inverse() * result;
        u389.rest = rest;
        u389.restS = p394;
    end;

    if u389.restS and (u389.restS ~= 0 and p394 ~= u389.restS) then
        rest = CFrame.new(rest.Position * (p394 / u389.restS)) * rest.Rotation;
    end;

    local v404 = p392 - p391.t0;
    local u405;

    if v404 < 0 or p391.t1 and (p391.t1 <= p392 and p391.rs ~= false) then
        u405 = p395 * rest;
    else
        local v406 = u218.warp(p391.w, (math.min(v404, p391.t1 and (p391.t1 - p391.t0 or (1 / 0)) or (1 / 0))));
        local v407 = tonumber(p391.sd) or (1 / 0);
        local v408 = math.min(v406, v407) * 3.141592653589793 / 180;
        local v409 = p391.rot or { 0, 0, 0 };
        u405 = p395 * rest * CFrame.fromOrientation((v409[1] or 0) * v408, (v409[2] or 0) * v408, (v409[3] or 0) * v408);
    end;

    if u389.lastSp ~= u405 then
        u389.lastSp = u405;
        pcall(function() -- Line: 1255
            -- upvalues: u390 (copy), u405 (ref)
            u390:PivotTo(u405);
        end);
    end;
end;

function u218.applyScr(p410, p411, p412) -- Line: 1278
    -- upvalues: scanRoot (copy), applySpecial (copy)
    if typeof(p410) ~= "Instance" then
        return;
    end;

    local v413 = scanRoot(p410);

    if not v413.hasScr then
        return;
    end;

    for _, v in ipairs(v413.items) do
        local v414 = v.inst or p410;

        if v414.Parent then
            local sp = v.sp;
            local v415;

            if sp.d0 == nil then
                v415 = 0;
            else
                local v416 = tonumber(v414:GetAttribute("EmitDelay"));
                v415 = v416 == nil and 0 or v416 - sp.d0;
            end;

            local v417 = p411 - v415;
            local v418 = v;

            for _, v2 in ipairs(v.sp.special) do
                if v2.k == "scr" then
                    applySpecial(v418, v414, v2, v417, p412, 1, nil);
                end;
            end;
        end;
    end;
end;

function u218.apply(u419, p420, p421) -- Line: 1293
    -- upvalues: scanRoot (copy), applySpecial (copy), pickTrack (copy), u218 (copy), scaleSeq (copy), u364 (copy), evalTrack (copy), blendSeq (copy)
    if typeof(u419) ~= "Instance" then
        return;
    end;

    local v422 = scanRoot(u419);

    if #v422.items == 0 then
        return;
    end;

    local v423 = p421 and (tonumber(p421.s) or 1) or 1;
    local v424 = p421 and (tonumber(p421.g) or 0) or 0;
    local v425 = p421 and (tonumber(p421.m) or 1) or 1;
    local v426 = p421 and (tonumber(p421.tg) or 0) or 0;
    local v427;

    if p421 then
        v427 = p421.force == true;
    else
        v427 = p421;
    end;

    local v428;

    if p421 then
        v428 = p421.rootCF;
    else
        v428 = p421;
    end;

    local v429;

    if v428 or not v422.needRoot then
        v429 = v428;
    else
        local v430;
        v430, v429 = pcall(function() -- Line: 1304
            -- upvalues: u419 (copy)
            return u419:GetPivot();
        end);

        if not v430 then
            v429 = v428;
        end;
    end;

    for _, v in ipairs(v422.items) do
        local u431 = v.inst or u419;

        if u431.Parent then
            local sp = v.sp;
            local v432;

            if sp.d0 == nil then
                v432 = 0;
            else
                local v433 = tonumber(u431:GetAttribute("EmitDelay"));
                v432 = v433 == nil and 0 or v433 - sp.d0;
            end;

            local v434 = p420 - v432;
            local v435 = v;

            for _, v2 in ipairs(sp.special) do
                applySpecial(v435, u431, v2, v434, p421, v423, v429);
            end;

            local beam = v435.beam;
            local trail = v435.trail;

            if (beam or trail) and (v435.lg ~= v424 or (v435.lm ~= v425 or v435.ltg ~= v426)) then
                v435.lg = v424;
                v435.lm = v425;
                v435.ltg = v426;
                table.clear(v435.last);
            end;

            for _, v2 in ipairs(sp.order) do
                local v436 = sp.props[v2];
                local v437 = v435.base[v2];
                local u438 = nil;
                local v439 = false;
                local u440;

                if v436.en then
                    u440 = v2;
                    u438 = false;

                    for i = 1, #v436 do
                        local v441 = v436[i];

                        if v441.k == "en" and (v441.t0 <= v434 and (v441.t1 == nil or v434 < v441.t1)) then
                            u438 = true;
                            break;
                        end;

                        local _ = i;
                    end;
                else
                    local v442 = pickTrack(v436, v434);

                    if v442 == nil then
                        v435.tsS[v2] = nil;
                        u440 = v2;
                        u438 = v437;
                    elseif v442.k == "ts" then
                        local v443 = tonumber(v442.a) or 1;
                        local v444 = (tonumber(v442.b) or v443) - v443;
                        local curve = u218.curve;
                        local c = v442.c;
                        local v445 = u218.warp(v442.w, v434 - v442.t0);
                        local d = v442.d;
                        local v446 = v443 + v444 * curve(c, d > 0 and v445 / d or 1);
                        local v447 = v435.tsS[v2];

                        if v447 == nil or (math.abs(v447 - v446) >= 0.001 or (v435.last[v2] == nil or v427)) then
                            if typeof(v437) == "NumberSequence" then
                                v435.tsS[v2] = v446;
                                u438 = scaleSeq(v437, v446);
                                u440 = v2;
                            else
                                u440 = v2;
                            end;
                        else
                            u440 = v2;
                            v439 = true;
                        end;
                    else
                        v435.tsS[v2] = nil;
                        u438 = evalTrack(v442, v434, v437, (v442.sc == 1 or v442.sc == nil and u364[v2]) and v423 and v423 or 1);
                        u440 = v2;
                    end;
                end;

                if not v439 and u438 ~= nil then
                    if beam then
                        if u440 == "Transparency" and (v424 > 0 and typeof(u438) == "NumberSequence") then
                            u438 = blendSeq(u438, v424);
                        elseif u440 == "TextureSpeed" and type(u438) == "number" then
                            u438 = u438 * v425;
                        elseif u440 == "Enabled" and v424 >= 1 then
                            u438 = false;
                        end;
                    elseif trail and (u440 == "Transparency" and (v426 > 0 and typeof(u438) == "NumberSequence")) then
                        u438 = blendSeq(u438, v426);
                    end;

                    if v427 or v435.last[u440] ~= u438 then
                        v435.last[u440] = u438;
                        pcall(function() -- Line: 1367
                            -- upvalues: u431 (copy), u440 (copy), u438 (ref)
                            u431[u440] = u438;
                        end);
                    end;
                end;
            end;
        end;
    end;
end;

local u448 = {
    _kdCache = {},
    _fbCache = {},
    _jCache = {},
    _jN = 0
};

function u448.json(u449) -- Line: 1384
    -- upvalues: u448 (copy), HttpService (copy)
    if type(u449) ~= "string" or u449 == "" then
        return nil;
    end;

    local v450 = u448._jCache[u449];

    if v450 == nil then
        if u448._jN > 512 then
            u448._jCache = {};
            u448._jN = 0;
        end;

        local v451;
        v451, v450 = pcall(function() -- Line: 1392
            -- upvalues: HttpService (ref), u449 (copy)
            return HttpService:JSONDecode(u449);
        end);

        if not (v451 and (v450 ~= nil and v450)) then
            v450 = false;
        end;

        if type(v450) == "table" and (type(v450[1]) == "table" and v450[1].t ~= nil) then
            table.sort(v450, function(p452, p453) -- Line: 1395
                return (p452.t or 0) < (p453.t or 0);
            end);
        end;

        u448._jCache[u449] = v450;
        local v454 = u448;
        v454._jN = v454._jN + 1;
    end;

    return v450 or nil;
end;

function u448.seg(p455, p456) -- Line: 1403
    -- upvalues: u218 (copy), ease (copy)
    local v457 = #p455;
    local v458 = p455[v457];
    local v459 = p455[v457];

    if p456 <= (p455[1].t or 0) then
        v458 = p455[1];
        v459 = p455[1];
    else
        for i = 1, v457 - 1 do
            if p456 <= (p455[i + 1].t or 0) then
                v458 = p455[i];
                v459 = p455[i + 1];
                break;
            end;

            local _ = i;
        end;
    end;

    local v460 = (v459.t or 0) - (v458.t or 0);
    local v461 = v460 > 1e-6 and (math.clamp((p456 - (v458.t or 0)) / v460, 0, 1) or 1) or 1;

    if v458.c == nil then
        return v458, v459, ease(v461, v458.ease, v458.easeDir);
    end;

    return v458, v459, u218.curve(v458.c, v461);
end;

function u448.chanNum(p462, p463, p464) -- Line: 1422
    -- upvalues: u448 (copy)
    if type(p462) ~= "table" or #p462 == 0 then
        return p464;
    end;

    local v465, v466, v467 = u448.seg(p462, p463);
    local v468 = tonumber(v465.v) or 0;
    local v469 = tonumber(v466.v);

    if v469 == nil then
        v469 = v468;
    end;

    return v468 + (v469 - v468) * v467;
end;

function u448.chanVec(p470, p471) -- Line: 1431
    -- upvalues: u448 (copy)
    if type(p470) ~= "table" or #p470 == 0 then
        return nil;
    end;

    local v472, v473, v474 = u448.seg(p470, p471);
    local v475 = type(v472.v) == "table" and (v472.v or { 0, 0, 0 }) or { 0, 0, 0 };
    local v476;

    if type(v473.v) == "table" then
        v476 = v473.v or v475;
    else
        v476 = v475;
    end;

    return (v475[1] or 0) + ((v476[1] or 0) - (v475[1] or 0)) * v474, (v475[2] or 0) + ((v476[2] or 0) - (v475[2] or 0)) * v474, (v475[3] or 0) + ((v476[3] or 0) - (v475[3] or 0)) * v474;
end;

function u448.extraLife(p477) -- Line: 1439
    -- upvalues: u448 (copy)
    local Attribute = p477:GetAttribute("MMDelay");
    local v478 = tonumber(Attribute);
    local math_max_ret = math.max((v478 == nil or not v478) and 0 or v478, 0);

    if p477:GetAttribute("MMEmit") == "List" then
        local v479 = u448.json(p477:GetAttribute("MMList"));
        local v480 = 0;

        if type(v479) == "table" then
            for _, v in ipairs(v479) do
                if type(v) == "table" then
                    local v481 = tonumber(v[1]);

                    if v480 < ((v481 == nil or not v481) and 0 or v481) then
                        v480 = tonumber(v[1]);

                        if v480 == nil or not v480 then
                            v480 = 0;
                        end;
                    end;
                end;
            end;
        end;

        math_max_ret = math_max_ret + v480;
    end;

    return math_max_ret;
end;

function u448.spinCF(p482, p483, p484, p485) -- Line: 1454
    -- upvalues: u218 (copy)
    if not (p482.axis and (p482.w0 ~= 0 or p482.w1 ~= 0)) then
        return p482.cf0;
    end;

    local v486;

    if p483 <= 1 then
        v486 = p484 * (p482.w0 * p483 + (p482.w1 - p482.w0) * u218.area(p482.c, p483));
    else
        local v487 = p482.w0 + (p482.w1 - p482.w0) * u218.curve(p482.c, 1);
        v486 = p484 * (p482.w0 + (p482.w1 - p482.w0) * u218.area(p482.c, 1)) + v487 * math.max(p485 - p484, 0);
    end;

    return p482.cf0 * CFrame.fromAxisAngle(p482.axis, p482.mag * v486);
end;

function u448.onBirth(p488) -- Line: 1466
    for _, descendant in ipairs(p488:GetDescendants()) do
        if descendant:GetAttribute("MMOn") == true then
            if descendant:IsA("Trail") then
                pcall(function() -- Line: 1470
                    -- upvalues: descendant (copy)
                    descendant.Enabled = true;
                    descendant:Clear();
                end);
            else
                pcall(function() -- Line: 1475
                    -- upvalues: descendant (copy)
                    descendant.Enabled = true;
                end);
            end;
        end;
    end;
end;

function u448.fbIndex(p489, p490, p491) -- Line: 1481
    -- upvalues: u218 (copy)
    local v492 = #p489.frames;
    local math_max_ret = math.max(0, p490 - (p489.delay or 0));

    if not p489.dur then
        if not p489.fit then
            return math.floor(math_max_ret * p489.fps) % v492;
        end;

        local v493 = math_max_ret / math.max(p491 - (p489.delay or 0), 0.01) * v492;
        local math_floor_ret = math.floor(v493);

        return math.clamp(math_floor_ret, 0, v492 - 1);
    end;

    local v494 = u218.curve(p489.c, p489.dur > 0 and (math_max_ret / p489.dur or 1) or 1);

    if not p489.rnd then
        local math_floor_ret = math.floor(v494 * v492);

        return math.clamp(math_floor_ret, 0, v492 - 1);
    end;

    local math_floor_ret = math.floor(v492 * v494 + 0.5);
    local math_max_ret2 = math.max(math_floor_ret, 1);

    return math.clamp(math_max_ret2, 1, v492) - 1;
end;

local function meshChannels(p495) -- Line: 1495
    -- upvalues: u448 (copy), HttpService (copy)
    local Attribute = p495:GetAttribute("MMKeys");
    local v496;

    if type(Attribute) == "string" and #Attribute > 0 then
        local v497 = u448._kdCache[Attribute];

        if v497 == nil then
            local v498;
            v498, v497 = pcall(function() -- Line: 1501
                -- upvalues: HttpService (ref), Attribute (copy)
                return HttpService:JSONDecode(Attribute);
            end);

            if not (v498 and (type(v497) == "table" and v497)) then
                v497 = false;
            end;

            u448._kdCache[Attribute] = v497;
        end;

        v496 = v497 or nil;
    else
        v496 = nil;
    end;

    return v496;
end;

function u448.flipbook(u499) -- Line: 1510
    -- upvalues: u448 (copy), HttpService (copy)
    local v500 = u448._fbCache[u499];

    if not v500 then
        local success, result = pcall(function() -- Line: 1513
            -- upvalues: HttpService (ref), u499 (copy)
            return HttpService:JSONDecode(u499);
        end);

        if success and (type(result) == "table" and (type(result.frames) == "table" and #result.frames > 0)) then
            v500 = {
                src = u499,
                frames = result.frames
            };
            local v501 = tonumber(result.fps);
            v500.fps = (v501 == nil or not v501) and 24 or v501;
            v500.fit = result.fit ~= false;
            local v502 = tonumber(result.delay);
            v500.delay = math.max((v502 == nil or not v502) and 0 or v502, 0);
            v500.dur = tonumber(result.dur);
            v500.c = result.c;
            v500.rnd = result.rnd == true;
        else
            v500 = {
                src = u499
            };
        end;

        u448._fbCache[u499] = v500;
    end;

    return v500;
end;

function u448.warm(p503) -- Line: 1525
    -- upvalues: meshChannels (copy), u448 (copy)
    meshChannels(p503);
    local Attribute = p503:GetAttribute("MMFb");

    if type(Attribute) == "string" and #Attribute > 0 then
        u448.flipbook(Attribute);
    end;

    for _, child in ipairs(p503:GetChildren()) do
        if child:IsA("Decal") then
            local Attribute2 = child:GetAttribute("MMFb");

            if type(Attribute2) == "string" and #Attribute2 > 0 then
                u448.flipbook(Attribute2);
            end;
        end;
    end;
end;

local function evCh(p504, p505, p506, p507, p508) -- Line: 1537
    -- upvalues: u218 (copy), ease (copy)
    if type(p504) ~= "table" then
        return p506, p507, p508;
    end;

    local v509 = #p504;

    if v509 == 0 then
        return p506, p507, p508;
    end;

    local v510;

    if v509 == 1 or p505 <= (p504[1].t or 0) then
        v510 = p504[1];
    elseif (p504[v509].t or 0) <= p505 then
        v510 = p504[v509];
    else
        for i = 1, v509 - 1 do
            local v511 = p504[i];
            local v512 = p504[i + 1];

            if (v511.t or 0) <= p505 and p505 <= (v512.t or 0) then
                local v513 = (v512.t or 0) - (v511.t or 0);
                local v514 = v513 > 0 and ((p505 - (v511.t or 0)) / v513 or 0) or 0;
                local v515 = v511.c ~= nil and u218.curve(v511.c, v514) or ease(v514, v511.ease, v511.easeDir);
                local v = v511.v;
                local v2 = v512.v;
                local v516, v517, v518;

                if type(v) == "table" then
                    v516 = v[1] or 0;
                    v517 = v[2] or 0;
                    v518 = v[3] or 0;
                else
                    v516 = tonumber(v) or 0;
                    v517 = 0;
                    v518 = 0;
                end;

                local v519, v520, v521;

                if type(v2) == "table" then
                    v519 = v2[1] or 0;
                    v520 = v2[2] or 0;
                    v521 = v2[3] or 0;
                else
                    v519 = tonumber(v2) or 0;
                    v520 = 0;
                    v521 = 0;
                end;

                return v516 + (v519 - v516) * v515, v517 + (v520 - v517) * v515, v518 + (v521 - v518) * v515;
            end;

            local _ = i;
        end;

        v510 = p504[v509];
    end;

    local v = v510.v;

    if type(v) == "table" then
        return v[1] or 0, v[2] or 0, v[3] or 0;
    end;

    return tonumber(v) or 0, 0, 0;
end;

local function keyRotCF(p522) -- Line: 1568
    local _rcf = p522._rcf;

    if _rcf == nil then
        local v = p522.v;
        local v523 = type(v) == "table" and (v[1] or 0) or 0;
        local v524 = type(v) == "table" and (v[2] or 0) or 0;
        local v525 = type(v) == "table" and (v[3] or 0) or 0;
        _rcf = CFrame.fromEulerAnglesXYZ(math.rad(v523), math.rad(v524), (math.rad(v525)));
        p522._rcf = _rcf;
    end;

    return _rcf;
end;

local CFrame_new_ret = CFrame.new();

local function evChRot(p526, p527) -- Line: 1584
    -- upvalues: CFrame_new_ret (copy), keyRotCF (copy), u218 (copy), ease (copy)
    if type(p526) ~= "table" then
        return CFrame_new_ret;
    end;

    local v528 = #p526;

    if v528 == 0 then
        return CFrame_new_ret;
    end;

    if v528 == 1 or p527 <= (p526[1].t or 0) then
        return keyRotCF(p526[1]);
    end;

    if (p526[v528].t or 0) <= p527 then
        return keyRotCF(p526[v528]);
    end;

    for i = 1, v528 - 1 do
        local v529 = p526[i];
        local v530 = p526[i + 1];

        if (v529.t or 0) <= p527 and p527 <= (v530.t or 0) then
            local v531 = (v530.t or 0) - (v529.t or 0);
            local v532 = v531 > 0 and ((p527 - (v529.t or 0)) / v531 or 0) or 0;
            local v533 = v529.c ~= nil and u218.curve(v529.c, v532) or ease(v532, v529.ease, v529.easeDir);

            return keyRotCF(v529):Lerp(keyRotCF(v530), v533);
        end;

        local _ = i;
    end;

    return keyRotCF(p526[v528]);
end;

local function spinTokens(p534) -- Line: 1602
    local v535 = {};

    if type(p534) == "string" then
        for i in p534:gmatch("(-?[%d%.eE+-]+)") do
            v535[#v535 + 1] = tonumber(i) or 0;
        end;
    end;

    return v535;
end;

local function fbTexOf(p536, p537) -- Line: 1610
    local _tex = p536._tex;

    if not _tex then
        _tex = {};
        p536._tex = _tex;
    end;

    local v538 = _tex[p537];

    if not v538 then
        v538 = "rbxassetid://" .. tostring(p536.frames[p537]);
        _tex[p537] = v538;
    end;

    return v538;
end;

local function meshSpec(p539, u540) -- Line: 1624
    -- upvalues: u448 (copy), spinTokens (copy), parseCF12 (copy), u218 (copy)
    local _spec = p539._spec;

    if not _spec then
        _spec = {};
        p539._spec = _spec;
        p539._specConn = {};
    end;

    local v541 = _spec[u540];

    if v541 and not v541.dirty then
        return v541;
    end;

    if not p539._specConn[u540] then
        p539._specConn[u540] = u540.AttributeChanged:Connect(function() -- Line: 1634
            -- upvalues: _spec (ref), u540 (copy)
            local v542 = _spec[u540];

            if v542 then
                v542.dirty = true;
            end;
        end);
    end;

    local Attributes = u540:GetAttributes();
    local v543 = tonumber(Attributes.MMLife);
    local v544 = (v543 == nil or not v543) and 1 or v543;
    local v545 = tonumber(Attributes.MMRate);
    local v546 = (v545 == nil or not v545) and 0 or v545;
    local MMEmit = Attributes.MMEmit;
    local v547 = MMEmit ~= "Burst" and (MMEmit ~= "Rate" and (MMEmit ~= "Iterate" and MMEmit ~= "List")) and (v546 > 0 and "Rate" or "Burst") or MMEmit;
    local v548, v549 = tostring(Attributes.MMLifeRnd or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v550 = tonumber(v548);
    local v551 = tonumber(v549);

    if v550 and v551 then
        if v551 >= v550 then
            local v552 = v550;
            v550 = v551;
            v551 = v552;
        end;
    else
        v551 = nil;
        v550 = nil;
    end;

    local v553, v554 = tostring(Attributes.MMRotX or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v555 = tonumber(v553);
    local v556 = tonumber(v554);

    if v555 and v556 then
        if v556 >= v555 then
            local v557 = v555;
            v555 = v556;
            v556 = v557;
        end;
    else
        v556 = nil;
        v555 = nil;
    end;

    local v558, v559 = tostring(Attributes.MMRotY or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v560 = tonumber(v558);
    local v561 = tonumber(v559);

    if v560 and v561 then
        if v561 >= v560 then
            local v562 = v560;
            v560 = v561;
            v561 = v562;
        end;
    else
        v561 = nil;
        v560 = nil;
    end;

    local v563, v564 = tostring(Attributes.MMRotZ or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v565 = tonumber(v563);
    local v566 = tonumber(v564);

    if v565 and v566 then
        if v566 >= v565 then
            local v567 = v565;
            v565 = v566;
            v566 = v567;
        end;
    else
        v566 = nil;
        v565 = nil;
    end;

    local v568, v569 = tostring(Attributes.MMScaleRnd or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v570 = tonumber(v568);
    local v571 = tonumber(v569);

    if v570 and v571 then
        if v571 >= v570 then
            local v572 = v570;
            v570 = v571;
            v571 = v572;
        end;
    else
        v571 = nil;
        v570 = nil;
    end;

    local v573, v574, v575 = tostring(Attributes.MMRotOff or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v576;

    if v573 then
        local v577 = tonumber(v573) or 0;
        local v578 = tonumber(v574) or 0;
        local v579 = tonumber(v575) or 0;
        v576 = Vector3.new(v577, v578, v579);
    else
        v576 = Vector3.new(0, 0, 0);
    end;

    local v580, v581, v582 = tostring(Attributes.MMStartScale or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v583;

    if v580 then
        local v584 = tonumber(v580) or 0;
        local v585 = tonumber(v581) or 0;
        local v586 = tonumber(v582) or 0;
        v583 = Vector3.new(v584, v585, v586);
    else
        v583 = Vector3.new(1, 1, 1);
    end;

    local v587, v588, v589 = tostring(Attributes.MMNativeSize or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v590;

    if v587 then
        local v591 = tonumber(v587) or 0;
        local v592 = tonumber(v588) or 0;
        local v593 = tonumber(v589) or 0;
        v590 = Vector3.new(v591, v592, v593);
    else
        v590 = Vector3.new(0, 0, 0);
    end;

    local MMRotSpeed = Attributes.MMRotSpeed;
    local v594, v595;

    if type(MMRotSpeed) == "number" then
        v594 = 0;
        v595 = 0;
    else
        local v596, v597, v598 = tostring(MMRotSpeed or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
        local v599;

        if v596 then
            local v600 = tonumber(v596) or 0;
            local v601 = tonumber(v597) or 0;
            local v602 = tonumber(v598) or 0;
            v599 = Vector3.new(v600, v601, v602);
        else
            v599 = Vector3.new(0, 0, 0);
        end;

        v594 = v599.X;
        MMRotSpeed = v599.Y;
        v595 = v599.Z;
    end;

    local MMSpinInit = Attributes.MMSpinInit;
    local v603;

    if type(MMSpinInit) == "string" then
        local MMSpinC = Attributes.MMSpinC;
        local v604 = "OC";

        if MMSpinC == "L" then
            v603 = nil;
        else
            v603 = type(MMSpinC) == "string" and (u448.json(MMSpinC) or "OC") or v604;
        end;
    else
        v603 = nil;
    end;

    local MMFb = Attributes.MMFb;
    local v605 = {
        life = v544,
        rate = v546,
        emitMode = v547,
        lifeMin = v551,
        lifeMax = v550
    };
    local v606;

    if v551 then
        v606 = math.max(v551, v550, 0.05) or v544;
    else
        v606 = v544;
    end;

    v605.lifeBound = v606;
    local v607 = tonumber(Attributes.MMDelay);
    v605.mmDelay = math.max((v607 == nil or not v607) and 0 or v607, 0);
    local v608 = tonumber(Attributes.MMBurstCount);
    local math_floor_ret = math.floor((v608 == nil or not v608) and 1 or v608);
    v605.bc = math.clamp(math_floor_ret, 1, 50);
    local v609 = tonumber(Attributes.MMIterInterval);
    v605.iterInterval = math.max((v609 == nil or not v609) and 0.5 or v609, 0.005);
    local v610 = tonumber(Attributes.MMIterCount);
    local math_floor_ret2 = math.floor((v610 == nil or not v610) and 3 or v610);
    v605.iterCount = math.clamp(math_floor_ret2, 1, 50);
    local v611;

    if v547 == "List" then
        v611 = u448.json(Attributes.MMList) or nil;
    else
        v611 = nil;
    end;

    v605.list = v611;
    v605.rx0 = v556;
    v605.rx1 = v555;
    v605.ry0 = v561;
    v605.ry1 = v560;
    v605.rz0 = v566;
    v605.rz1 = v565;
    v605.rotOffCF = CFrame.fromEulerAnglesXYZ(math.rad(v576.X), math.rad(v576.Y), (math.rad(v576.Z)));
    v605.yxz = Attributes.MMRotOrder == "YXZ";
    local v612, v613, v614 = tostring(Attributes.MMOffset or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v615;

    if v612 then
        local v616 = tonumber(v612) or 0;
        local v617 = tonumber(v613) or 0;
        local v618 = tonumber(v614) or 0;
        v615 = Vector3.new(v616, v617, v618);
    else
        v615 = Vector3.new(0, 0, 0);
    end;

    v605.posOff = v615;
    local v619;

    if type(MMSpinInit) == "string" then
        v619 = spinTokens(MMSpinInit) or nil;
    else
        v619 = nil;
    end;

    v605.siV = v619;
    v605.swV = spinTokens(Attributes.MMSpinW);
    v605.spinC = v603;
    v605.rmr = Attributes.MMSpinMode == "RMR";
    v605.smn = v571;
    v605.smx = v570;
    v605.sDef = v583;
    local X = v583.X;
    local Y = v583.Y;
    local Z = v583.Z;
    local v620, v621, v622 = tostring(Attributes.MMEndScale or ""):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
    local v623;

    if v620 then
        local v624 = tonumber(v620) or 0;
        local v625 = tonumber(v621) or 0;
        local v626 = tonumber(v622) or 0;
        v623 = Vector3.new(v624, v625, v626);
    else
        v623 = Vector3.new(X or 0, Y or 0, Z or 0);
    end;

    v605.eDef = v623;
    v605.ease = Attributes.MMEase;
    v605.easeDir = Attributes.MMEaseDir;
    v605.nat = v590;
    local v627;

    if v590.X == 0 or v590.Y == 0 then
        v627 = false;
    else
        v627 = v590.Z ~= 0;
    end;

    v605.natOn = v627;
    v605.endRel = parseCF12(Attributes.MMEndRel);
    v605.sxV = v594;
    v605.syV = MMRotSpeed;
    v605.szV = v595;
    v605.spinOn = (v594 ~= 0 or MMRotSpeed ~= 0) and true or v595 ~= 0;
    v605.lockFree = Attributes.MMLockToBlock ~= true;
    local v628 = tonumber(Attributes.MMDur);

    if v628 == nil or not v628 then
        v628 = v544;
    end;

    v605.dK = v628;
    local v629 = tonumber(Attributes.MMStartT);
    v605.t0 = (v629 == nil or not v629) and 0 or v629;
    local v630 = tonumber(Attributes.MMEndT);
    v605.t1 = (v630 == nil or not v630) and 1 or v630;
    v605.tEase = Attributes.MMTEase;
    v605.tEaseDir = Attributes.MMTEaseDir;
    v605.xfer = Attributes.MMXferT == true;
    v605.freezeBirth = Attributes.MMFreezeBirth == true;
    v605.ground = Attributes.TakeGroundColor == true;
    local v631 = tonumber(Attributes.GroundColorPercent);
    v605.groundPct = math.clamp((v631 == nil or not v631) and 100 or v631, 0, 100) / 100;
    v605.groundOnly = Attributes.GroundEmitOnly ~= false;
    local v632;

    if type(MMFb) == "string" and #MMFb > 0 then
        v632 = u448.flipbook(MMFb) or nil;
    else
        v632 = nil;
    end;

    v605.fbD = v632;
    v605.fxt = u218.has(u540);
    _spec[u540] = v605;

    return v605;
end;

function u448.newRuntime(p633) -- Line: 1723
    local v634 = {};

    for _, descendant in ipairs(p633:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant:GetAttribute("VFXCoreMeshSpec") == true then
            descendant.Transparency = 1;

            for _, child in ipairs(descendant:GetChildren()) do
                if child:IsA("Decal") then
                    child.Transparency = 1;
                end;
            end;

            v634[#v634 + 1] = descendant;
        end;
    end;

    return {
        templates = v634,
        slots = {},
        rolls = {},
        rng = Random.new()
    };
end;

local function poolableTemplate(p635) -- Line: 1737
    -- upvalues: u218 (copy)
    if u218.has(p635) then
        return false;
    end;

    for _, descendant in ipairs(p635:GetDescendants()) do
        if not (descendant:IsA("SpecialMesh") or (descendant:IsA("Decal") or descendant:IsA("Texture"))) then
            return false;
        end;
    end;

    return true;
end;

function u448.fillPool(p636, p637) -- Line: 1745
    -- upvalues: poolableTemplate (copy), u448 (copy)
    local v638 = p637 or 64;
    local v639 = 0;

    for _, v in ipairs(p636.templates) do
        if v638 <= v639 then
            break;
        end;

        if poolableTemplate(v) then
            local Attribute = v:GetAttribute("MMEmit");
            local Attribute2 = v:GetAttribute("MMRate");
            local v640 = tonumber(Attribute2);
            local v641 = Attribute ~= "Burst" and (Attribute ~= "Rate" and (Attribute ~= "Iterate" and Attribute ~= "List")) and (((v640 == nil or not v640) and 0 or v640) > 0 and "Rate" or "Burst") or Attribute;
            local v642 = 0;

            if v641 == "Burst" then
                local Attribute3 = v:GetAttribute("MMBurstCount");
                local v643 = tonumber(Attribute3);
                local math_floor_ret = math.floor((v643 == nil or not v643) and 1 or v643);
                local math_clamp_ret = math.clamp(math_floor_ret, 1, 50);
                v642 = math_clamp_ret <= 1 and 1 or math_clamp_ret;
            elseif v641 == "Iterate" then
                local Attribute3 = v:GetAttribute("MMIterCount");
                local v644 = tonumber(Attribute3);
                local math_floor_ret = math.floor((v644 == nil or not v644) and 3 or v644);
                v642 = math.clamp(math_floor_ret, 1, 50);
            elseif v641 == "List" then
                local v645 = u448.json(v:GetAttribute("MMList"));
                v642 = type(v645) == "table" and #v645 or 0;
            end;

            local math_min_ret = math.min(v642, 50, v638 - v639);

            if math_min_ret > 0 then
                local Archivable = v.Archivable;
                v.Archivable = true;
                local u646 = v;
                local v647 = {};

                for i = 1, math_min_ret do
                    local success, result = pcall(function() -- Line: 1772
                        -- upvalues: u646 (copy)
                        return u646:Clone();
                    end);
                    local v648;

                    if success and result then
                        result:SetAttribute("VFXCoreMeshSpec", nil);
                        result.Name = "VFXCoreMeshLive";
                        v647[#v647 + 1] = result;
                        v648 = i;
                    else
                        v648 = i;
                    end;
                end;

                u646.Archivable = Archivable;
                p636.pool = p636.pool or {};
                p636.pool[u646] = v647;
                v639 = v639 + #v647;
            end;
        end;
    end;

    return v639;
end;

function u448.dropPool(p649) -- Line: 1789
    local v650;

    if p649 then
        v650 = p649.pool;
    else
        v650 = p649;
    end;

    if not v650 then
        return;
    end;

    p649.pool = nil;

    for _, v in pairs(v650) do
        for _, v2 in ipairs(v) do
            pcall(function() -- Line: 1795
                -- upvalues: v2 (copy)
                v2:Destroy();
            end);
        end;
    end;
end;

local function rollFor(p651, p652, p653, p654, p655, p656) -- Line: 1800
    local v657 = p651.rolls[p652];

    if not v657 then
        v657 = {};
        p651.rolls[p652] = v657;
    end;

    local v658 = v657[p654];

    if not v658 then
        v658 = {};
        v657[p654] = v658;
    end;

    local v659 = v658[p653];

    if v659 == nil then
        v659 = p651.rng:NextNumber(p655, p656);
        v658[p653] = v659;
    end;

    return v659;
end;

local function cloneState(u660, u661, p662, p663, p664) -- Line: 1820
    -- upvalues: rollFor (copy), u448 (copy)
    local u665 = p664.rk or p664.n;
    local v666 = p662.rx0 and (rollFor(u660, u661, u665, "rx", p662.rx0, p662.rx1) or 0) or 0;
    local v667 = p662.ry0 and (rollFor(u660, u661, u665, "ry", p662.ry0, p662.ry1) or 0) or 0;
    local v668 = p662.rz0 and (rollFor(u660, u661, u665, "rz", p662.rz0, p662.rz1) or 0) or 0;
    local v669;

    if p662.siV then
        u660.spinC = u660.spinC or setmetatable({}, {
            __mode = "k"
        });
        v669 = u660.spinC[p663];

        if v669 == nil then
            local siV = p662.siV;

            local function pick(p670, p671, p672) -- Line: 1831
                -- upvalues: rollFor (ref), u660 (copy), u661 (copy), u665 (copy)
                if p670 == p671 then
                    return p670;
                end;

                return rollFor(u660, u661, u665, p672, math.min(p670, p671), (math.max(p670, p671)));
            end;

            if #siV >= 6 then
                local v673 = {};
                local v674 = siV[1];
                local v675 = siV[2];

                if v674 ~= v675 then
                    v674 = rollFor(u660, u661, u665, "sx", math.min(v674, v675), (math.max(v674, v675)));
                end;

                local v676 = siV[3];
                local v677 = siV[4];

                if v676 ~= v677 then
                    v676 = rollFor(u660, u661, u665, "sy", math.min(v676, v677), (math.max(v676, v677)));
                end;

                local v678 = siV[5];
                local v679 = siV[6];

                if v678 ~= v679 then
                    v678 = rollFor(u660, u661, u665, "sz", math.min(v678, v679), (math.max(v678, v679)));
                end;

                v673[1], v673[2], v673[3] = v674, v676, v678;
                local swV = p662.swV;
                local v680;

                if #swV >= 2 then
                    local v681 = swV[1];
                    local v682 = swV[2];

                    if v681 ~= v682 then
                        v681 = rollFor(u660, u661, u665, "w0", math.min(v681, v682), (math.max(v681, v682)));
                    end;

                    v680 = v681 or 0;
                else
                    v680 = 0;
                end;

                local v683;

                if #swV >= 4 then
                    local v684 = swV[3];
                    local v685 = swV[4];

                    if v684 ~= v685 then
                        v684 = rollFor(u660, u661, u665, "w1", math.min(v684, v685), (math.max(v684, v685)));
                    end;

                    v683 = v684 or v680;
                else
                    v683 = v680;
                end;

                local math_sign_ret = math.sign(v673[1]);
                local math_sign_ret2 = math.sign(v673[2]);
                local math_sign_ret3 = math.sign(v673[3]);
                local Vector3_new_ret = Vector3.new(math_sign_ret, math_sign_ret2, math_sign_ret3);
                v669 = {
                    cf0 = CFrame.fromOrientation(math.rad(v673[1]), math.rad(v673[2]), (math.rad(v673[3])))
                };
                local v686;

                if Vector3_new_ret.Magnitude > 0 then
                    v686 = Vector3_new_ret.Unit or nil;
                else
                    v686 = nil;
                end;

                v669.axis = v686;
                v669.mag = Vector3_new_ret.Magnitude;
                v669.w0 = v680;
                v669.w1 = v683;
                v669.c = p662.spinC;
                v669.rmr = p662.rmr;
            else
                v669 = false;
            end;

            u660.spinC[p663] = v669;
        end;
    else
        v669 = nil;
    end;

    local v687;

    if p662.smn and not p664.single then
        local v688 = rollFor(u660, u661, u665, "scl", p662.smn, p662.smx);
        v687 = math.max(v688, 0.01);
    else
        v687 = 1;
    end;

    local posOff = p662.posOff;

    if p664.lo then
        local v689 = tonumber(p664.lo[2]);
        local v690 = tonumber(p664.lo[3]);
        local v691 = tonumber(p664.lo[4]);
        posOff = posOff + Vector3.new((v689 == nil or not v689) and 0 or v689, (v690 == nil or not v690) and 0 or v690, (v691 == nil or not v691) and 0 or v691);
    end;

    local v692 = {};

    for _, child in ipairs(p663:GetChildren()) do
        if child:IsA("Decal") then
            local Attribute = child:GetAttribute("MMFb");
            local v693 = {
                inst = child,
                dt = u448.json(child:GetAttribute("MMDT")),
                dc = u448.json(child:GetAttribute("MMDC"))
            };
            local v694;

            if type(Attribute) == "string" and #Attribute > 0 then
                v694 = u448.flipbook(Attribute) or nil;
            else
                v694 = nil;
            end;

            v693.fb = v694;
            v692[#v692 + 1] = v693;
        end;
    end;

    return {
        clone = p663,
        instRot = p662.rotOffCF * (p662.yxz and CFrame.fromOrientation(math.rad(v666), math.rad(v667), (math.rad(v668))) or CFrame.fromEulerAnglesXYZ(math.rad(v666), math.rad(v667), (math.rad(v668)))),
        spR = v669,
        scl = v687,
        posOff = posOff,
        sm = p663:FindFirstChildOfClass("SpecialMesh"),
        decals = v692
    };
end;

function u448.frame(u695, p696, p697, p698, u699, p700, p701) -- Line: 1889
    -- upvalues: meshSpec (copy), meshChannels (copy), rollFor (copy), cloneState (copy), evCh (copy), ease (copy), evChRot (copy), CFrame_new_ret (copy), u448 (copy), u218 (copy)
    local v702 = u695.fxS or 1;
    u695._pc = u695._pc or setmetatable({}, {
        __mode = "k"
    });
    local _pc = u695._pc;

    for _, v in ipairs(u695.templates) do
        if v.Parent then
            local u703 = meshSpec(u695, v);
            local life = u703.life;
            local v704 = u695._kd and u695._kd[v];

            if v704 == nil then
                u695._kd = u695._kd or {};
                v704 = meshChannels(v) or false;
                u695._kd[v] = v704;
            end;

            if v704 == false then
                v704 = nil;
            end;

            if v704 then
                v704 = v704.ch;
            end;

            local emitMode = u703.emitMode;
            local lifeMin = u703.lifeMin;
            local lifeMax = u703.lifeMax;
            local mmDelay = u703.mmDelay;

            local function buildEmit(p705, u706, p707, p708) -- Line: 1916
                -- upvalues: lifeMin (copy), life (copy), rollFor (ref), u695 (copy), v (copy), lifeMax (copy), emitMode (copy), u703 (copy), u699 (copy)
                local v709 = p708 or (1 / 0);

                local function rid(p710) -- Line: 1918
                    -- upvalues: u706 (copy)
                    return u706 == 0 and p710 and p710 or u706 .. ":" .. p710;
                end;

                local function rollLife(p711) -- Line: 1919
                    -- upvalues: lifeMin (ref), life (ref), rollFor (ref), u695 (ref), v (ref), u706 (copy), lifeMax (ref)
                    if not lifeMin then
                        return life;
                    end;

                    local v712 = rollFor(u695, v, u706 == 0 and p711 and p711 or u706 .. ":" .. p711, "life", lifeMin, lifeMax);

                    return math.max(v712, 0.05);
                end;

                local v713 = {};

                if emitMode ~= "Burst" then
                    if emitMode ~= "Iterate" then
                        if emitMode == "List" then
                            local list = u703.list;

                            if type(list) == "table" then
                                for i, v2 in ipairs(list) do
                                    if type(v2) == "table" then
                                        local v714 = tonumber(v2[1]);
                                        local v715 = (v714 == nil or not v714) and 0 or v714;
                                        local v716 = p705 - v715;
                                        local v717 = i - 1;
                                        local v718;

                                        if lifeMin then
                                            local v719 = rollFor(u695, v, u706 == 0 and v717 and v717 or u706 .. ":" .. v717, "life", lifeMin, lifeMax);
                                            v718 = math.max(v719, 0.05);
                                        else
                                            v718 = life;
                                        end;

                                        if v716 >= 0 and (v716 <= v718 and v715 <= v709 + 1e-6) then
                                            local v720 = {};
                                            local v721 = i + 1;
                                            v720.key = u706 == 0 and v721 and v721 or u706 .. ":" .. v721;
                                            v720.tl = v716;
                                            v720.n = i - 1;
                                            local v722 = i - 1;
                                            v720.rk = u706 == 0 and v722 and v722 or u706 .. ":" .. v722;
                                            v720.lifeI = v718;
                                            v720.lo = v2;
                                            v713[#v713 + 1] = v720;
                                        end;
                                    end;
                                end;

                                return v713;
                            end;
                        else
                            local v723 = 1 / math.max(u703.rate, 0.05);
                            local v724 = math.min(p705, p707 or (u699 or p705), v709) / v723;
                            local math_floor_ret = math.floor(v724);

                            if lifeMin then
                                u695._rolled = u695._rolled or {};
                                local v725 = u695._rolled[v];

                                if not v725 then
                                    v725 = {};
                                    u695._rolled[v] = v725;
                                end;

                                local v726 = v725[u706] or -1;

                                for i = v726 + 1, math_floor_ret do
                                    local v727;

                                    if lifeMin then
                                        local v728 = rollFor(u695, v, u706 == 0 and i and i or u706 .. ":" .. i, "life", lifeMin, lifeMax);
                                        math.max(v728, 0.05);
                                        v727 = i;
                                    else
                                        v727 = i;
                                    end;
                                end;

                                if v726 < math_floor_ret then
                                    v725[u706] = math_floor_ret;
                                end;
                            end;

                            local v729 = math.floor((p705 - u703.lifeBound) / v723) - 1;

                            for i = math.max(v729, 0), math_floor_ret do
                                local v730 = p705 - i * v723;
                                local v731;

                                if lifeMin then
                                    local v732 = rollFor(u695, v, u706 == 0 and i and i or u706 .. ":" .. i, "life", lifeMin, lifeMax);
                                    v731 = math.max(v732, 0.05);
                                else
                                    v731 = life;
                                end;

                                local v733;

                                if v730 >= 0 and v730 <= v731 then
                                    local v734 = {};
                                    local v735 = i + 2;
                                    v734.key = u706 == 0 and v735 and v735 or u706 .. ":" .. v735;
                                    v734.tl = v730;
                                    v734.n = i;
                                    v734.rk = u706 == 0 and i and i or u706 .. ":" .. i;
                                    v734.lifeI = v731;
                                    v713[#v713 + 1] = v734;
                                    v733 = i;
                                else
                                    v733 = i;
                                end;
                            end;
                        end;

                        return v713;
                    end;

                    local iterInterval = u703.iterInterval;

                    for i = 0, u703.iterCount - 1 do
                        local v736 = i * iterInterval;
                        local v737 = p705 - v736;
                        local v738;

                        if lifeMin then
                            local v739 = rollFor(u695, v, u706 == 0 and i and i or u706 .. ":" .. i, "life", lifeMin, lifeMax);
                            v738 = math.max(v739, 0.05);
                        else
                            v738 = life;
                        end;

                        local v740;

                        if v737 >= 0 and (v737 <= v738 and v736 <= v709 + 1e-6) then
                            local v741 = {};
                            local v742 = i + 2;
                            v741.key = u706 == 0 and v742 and v742 or u706 .. ":" .. v742;
                            v741.tl = v737;
                            v741.n = i;
                            v741.rk = u706 == 0 and i and i or u706 .. ":" .. i;
                            v741.lifeI = v738;
                            v713[#v713 + 1] = v741;
                            v740 = i;
                        else
                            v740 = i;
                        end;
                    end;

                    return v713;
                end;

                local bc = u703.bc;

                if bc > 1 then
                    for i = 0, bc - 1 do
                        local v743;

                        if lifeMin then
                            local v744 = rollFor(u695, v, u706 == 0 and i and i or u706 .. ":" .. i, "life", lifeMin, lifeMax);
                            v743 = math.max(v744, 0.05);
                        else
                            v743 = life;
                        end;

                        local v745;

                        if p705 >= 0 and p705 <= v743 then
                            local v746 = {};
                            local v747 = i + 2;
                            v746.key = u706 == 0 and v747 and v747 or u706 .. ":" .. v747;
                            v746.tl = p705;
                            v746.n = i;
                            v746.rk = u706 == 0 and i and i or u706 .. ":" .. i;
                            v746.lifeI = v743;
                            v713[#v713 + 1] = v746;
                            v745 = i;
                        else
                            v745 = i;
                        end;
                    end;

                    return v713;
                end;

                local v748 = {
                    n = 0,
                    single = true,
                    key = u706 == 0 and 1 or u706 .. ":" .. 1,
                    tl = p705,
                    rk = u706 == 0 and 0 or u706 .. ":" .. 0
                };
                local v749;

                if lifeMin then
                    local v750 = rollFor(u695, v, u706 == 0 and 0 or u706 .. ":" .. 0, "life", lifeMin, lifeMax);
                    v749 = math.max(v750, 0.05);
                else
                    v749 = life;
                end;

                v748.lifeI = v749;
                v713[1] = v748;

                return v713;
            end;

            local u751, v752;

            if p700 then
                u751 = v;
                v752 = {};

                for _, v2 in ipairs(p700) do
                    for _, v3 in ipairs((buildEmit(v2.t - mmDelay, v2.idx, v2.durF and v2.durF - mmDelay, v2.cap and v2.cap - mmDelay))) do
                        v752[#v752 + 1] = v3;
                    end;
                end;
            else
                local v753;

                if p701 then
                    v753 = p701 - mmDelay;
                else
                    v753 = p701;
                end;

                v752 = buildEmit(p698 - mmDelay, 0, nil, v753);
                u751 = v;
            end;

            u695.slots[u751] = u695.slots[u751] or {};
            local v754 = u695.slots[u751];
            local fbD = u703.fbD;
            local v755 = {};

            for _, v2 in ipairs(v752) do
                v755[v2.key] = true;
                local v756 = v2.lifeI or life;
                local tl = v2.tl;

                if v756 ~= life and life > 0 then
                    tl = v2.tl * (life / v756);
                end;

                if tl < 0 or life < tl then
                    local v757 = v754[v2.key];

                    if v757 then
                        v757:Destroy();
                        v754[v2.key] = nil;
                    end;
                else
                    local u758, v759;
                    local v760 = 0;

                    while true do
                        if v760 == 0 then
                            v760 = -1;
                            u758 = v754[v2.key];

                            if u758 and u758.Parent then
                                v760 = 4;
                                continue;
                            end;

                            v759 = u695.pool and u695.pool[u751];

                            if v759 and #v759 > 0 then
                                v760 = 1;
                                continue;
                            end;

                            v760 = 3;
                            continue;
                        elseif v760 == 1 then
                            v760 = -1;
                            u758 = table.remove(v759);
                            v760 = 2;
                            continue;
                        elseif v760 == 2 then
                            v760 = -1;
                            u758.Parent = p696;
                            v754[v2.key] = u758;
                            u695.born = u695.born or setmetatable({}, {
                                __mode = "k"
                            });
                            u695.born[u758] = true;
                            v760 = 4;
                            continue;
                        elseif v760 == 3 then
                            v760 = -1;
                            local success, result = pcall(function() -- Line: 2026
                                -- upvalues: u751 (copy)
                                local Archivable = u751.Archivable;
                                u751.Archivable = true;
                                local v761 = u751:Clone();
                                u751.Archivable = Archivable;

                                return v761;
                            end);
                            u758 = result;

                            if success and u758 then
                                u758:SetAttribute("VFXCoreMeshSpec", nil);
                                u758.Name = "VFXCoreMeshLive";
                                v760 = 2;
                                continue;
                            end;

                            v760 = 5;
                            continue;
                        elseif v760 == 4 then
                            v760 = -1;
                            local v762 = _pc[u758];

                            if not v762 then
                                v762 = cloneState(u695, u751, u703, u758, v2);
                                _pc[u758] = v762;
                            end;

                            local spR = v762.spR;
                            local scl = v762.scl;
                            local posOff = v762.posOff;
                            local v763 = life > 0 and (math.clamp(tl / life, 0, 1) or 1) or 1;
                            local sDef = u703.sDef;
                            local v764, v765, v766;

                            if v704 and v704.scale then
                                v764, v765, v766 = evCh(v704.scale, tl, sDef.X, sDef.Y, sDef.Z);
                            else
                                local eDef = u703.eDef;
                                local v767 = ease(v763, u703.ease, u703.easeDir);
                                v764 = sDef.X + (eDef.X - sDef.X) * v767;
                                v765 = sDef.Y + (eDef.Y - sDef.Y) * v767;
                                v766 = sDef.Z + (eDef.Z - sDef.Z) * v767;
                            end;

                            local u768 = v764 * scl * v702;
                            local u769 = v765 * scl * v702;
                            local u770 = v766 * scl * v702;
                            local sm = v762.sm;

                            if sm then
                                local nat = u703.nat;
                                local Vector3_new_ret = Vector3.new(u768, u769, u770);

                                if u703.natOn then
                                    Vector3_new_ret = Vector3.new(Vector3_new_ret.X / nat.X, Vector3_new_ret.Y / nat.Y, Vector3_new_ret.Z / nat.Z);
                                end;

                                sm.Scale = Vector3_new_ret;
                            else
                                pcall(function() -- Line: 2075
                                    -- upvalues: u758 (ref), u768 (ref), u769 (ref), u770 (ref)
                                    u758.Size = Vector3.new(u768, u769, u770);
                                end);
                            end;

                            local v771 = 0;
                            local v772 = 0;
                            local v773 = 0;
                            local v774;

                            if v704 then
                                v771, v772, v773 = evCh(v704.pos, tl, 0, 0, 0);
                                v774 = evChRot(v704.rot, tl);
                            else
                                local endRel = u703.endRel;

                                if endRel then
                                    local v775 = CFrame_new_ret:Lerp(endRel, (ease(v763, u703.ease, u703.easeDir)));
                                    v771 = v775.X;
                                    v772 = v775.Y;
                                    v773 = v775.Z;
                                    v774 = v775 - v775.Position;
                                else
                                    v774 = CFrame_new_ret;
                                end;
                            end;

                            local v776 = CFrame_new_ret;

                            if u703.spinOn then
                                v776 = CFrame.fromEulerAnglesXYZ(math.rad(u703.sxV * tl), math.rad(u703.syV * tl), (math.rad(u703.szV * tl)));
                            end;

                            local instRot = v762.instRot;
                            local lockFree = u703.lockFree;
                            local v777;

                            if lockFree then
                                u695.lockBase = u695.lockBase or setmetatable({}, {
                                    __mode = "k"
                                });
                                v777 = u695.lockBase[u758] or p697;
                            else
                                v777 = p697;
                            end;

                            if spR then
                                local dK = u703.dK;
                                local v778 = u448.spinCF(spR, dK > 0 and (tl / dK or 1) or 1, dK * (life > 0 and (v756 / life or 1) or 1), v2.tl);

                                if spR.rmr then
                                    u758.CFrame = v777 * CFrame.new(posOff * v702) * instRot * v778 * CFrame.new(v771 * v702, v772 * v702, v773 * v702) * (v774 or CFrame_new_ret) * v778 * v776;
                                else
                                    u758.CFrame = v777 * CFrame.new(posOff * v702) * instRot * CFrame.new(v771 * v702, v772 * v702, v773 * v702) * (v774 or CFrame_new_ret) * v778 * v778 * v776;
                                end;
                            else
                                u758.CFrame = v777 * CFrame.new(posOff * v702) * instRot * CFrame.new(v771 * v702, v772 * v702, v773 * v702) * (v774 or CFrame_new_ret) * v776;
                            end;

                            local v779;

                            if v704 and v704.tr then
                                local v780 = evCh(v704.tr, tl, 0, 0, 0);
                                v779 = math.clamp(v780, 0, 1);
                            else
                                local t0 = u703.t0;
                                v779 = t0 + (u703.t1 - t0) * ease(v763, u703.tEase, u703.tEaseDir);
                            end;

                            local xfer = u703.xfer;

                            if lockFree and not (u695.lockBase[u758] or v779 >= 0.999 and not u703.freezeBirth) then
                                u695.lockBase[u758] = p697;
                            end;

                            local v781, v782;

                            if u703.ground and u695.groundSampler then
                                u695.groundC = u695.groundC or setmetatable({}, {
                                    __mode = "k"
                                });
                                v781 = u695.groundC[u758];

                                if v781 == nil and v779 < 0.999 then
                                    local v783, u784 = u695.groundSampler(CFrame.new(u758.Position) * v777.Rotation);
                                    v781 = {
                                        found = v783,
                                        gc = u784,
                                        pct = u703.groundPct
                                    };
                                    u695.groundC[u758] = v781;

                                    if u784 then
                                        local u785 = u758;
                                        local pct = v781.pct;
                                        pcall(function() -- Line: 821
                                            -- upvalues: u785 (copy), u784 (copy), pct (copy)
                                            if u785:IsA("BasePart") then
                                                u785.Color = u785.Color:Lerp(u784, pct);
                                                local v786 = u785:FindFirstChildOfClass("SpecialMesh");

                                                if v786 and v786.TextureId ~= "" then
                                                    v786.VertexColor = v786.VertexColor:Lerp(Vector3.new(u784.R, u784.G, u784.B), pct);
                                                end;
                                            elseif u785:IsA("Decal") or u785:IsA("Texture") then
                                                u785.Color3 = u785.Color3:Lerp(u784, pct);
                                            end;
                                        end);
                                        v782 = v2;

                                        for _, child in ipairs(u758:GetChildren()) do
                                            if child:IsA("Decal") or child:IsA("Texture") then
                                                local pct2 = v781.pct;
                                                pcall(function() -- Line: 821
                                                    -- upvalues: child (copy), u784 (copy), pct2 (copy)
                                                    if child:IsA("BasePart") then
                                                        child.Color = child.Color:Lerp(u784, pct2);
                                                        local v787 = child:FindFirstChildOfClass("SpecialMesh");

                                                        if v787 and v787.TextureId ~= "" then
                                                            v787.VertexColor = v787.VertexColor:Lerp(Vector3.new(u784.R, u784.G, u784.B), pct2);
                                                        end;
                                                    elseif child:IsA("Decal") or child:IsA("Texture") then
                                                        child.Color3 = child.Color3:Lerp(u784, pct2);
                                                    end;
                                                end);
                                            end;
                                        end;
                                    else
                                        v782 = v2;
                                    end;
                                else
                                    v782 = v2;
                                end;

                                if v781 and (not v781.found and u703.groundOnly) then
                                    v779 = 1;
                                end;
                            else
                                v782 = v2;
                                v781 = nil;
                            end;

                            u758.Transparency = xfer and 1 or v779;
                            local u788 = nil;

                            if v704 and v704.color then
                                local v789, v790, v791 = evCh(v704.color, tl, -1, -1, -1);

                                if v789 >= 0 then
                                    u788 = Color3.new(math.max(0, v789) / 255, math.max(0, v790) / 255, math.max(0, v791) / 255);
                                end;
                            end;

                            if u788 and (v781 and v781.gc) then
                                u788 = u788:Lerp(v781.gc, v781.pct);
                            end;

                            if u788 and not xfer then
                                pcall(function() -- Line: 2184
                                    -- upvalues: u758 (ref), u788 (ref)
                                    u758.Color = u788;
                                end);
                            end;

                            local v792;

                            if fbD and fbD.frames then
                                local math_max_ret = math.max(0, tl - (fbD.delay or 0));
                                local v793;

                                if fbD.fit then
                                    local v794 = math_max_ret / math.max(life - (fbD.delay or 0), 0.01) * #fbD.frames;
                                    local math_floor_ret = math.floor(v794);
                                    v793 = math.clamp(math_floor_ret, 0, #fbD.frames - 1);
                                else
                                    v793 = math.floor(math_max_ret * fbD.fps) % #fbD.frames;
                                end;

                                local v795 = v793 + 1;
                                local _tex = fbD._tex;

                                if not _tex then
                                    _tex = {};
                                    fbD._tex = _tex;
                                end;

                                v792 = _tex[v795];

                                if not v792 then
                                    v792 = "rbxassetid://" .. tostring(fbD.frames[v795]);
                                    _tex[v795] = v792;
                                end;
                            else
                                v792 = nil;
                            end;

                            for _, v3 in ipairs(v762.decals) do
                                local inst = v3.inst;
                                local dt = v3.dt;

                                if dt then
                                    local v796 = u448.chanNum(dt, tl, v779);
                                    inst.Transparency = math.clamp(v796, 0, 1);
                                else
                                    inst.Transparency = v779;
                                end;

                                local dc = v3.dc;

                                if dc then
                                    local v797, v798, v799 = u448.chanVec(dc, tl);

                                    if v797 then
                                        inst.Color3 = Color3.new(math.max(v797, 0) / 255, math.max(v798, 0) / 255, math.max(v799, 0) / 255);
                                    end;
                                elseif u788 and xfer then
                                    inst.Color3 = u788;
                                end;

                                local fb = v3.fb;
                                local v800;

                                if fb and fb.frames then
                                    local v801 = u448.fbIndex(fb, tl, life) + 1;
                                    local _tex = fb._tex;

                                    if not _tex then
                                        _tex = {};
                                        fb._tex = _tex;
                                    end;

                                    v800 = _tex[v801];

                                    if not v800 then
                                        v800 = "rbxassetid://" .. tostring(fb.frames[v801]);
                                        _tex[v801] = v800;
                                    end;
                                else
                                    v800 = v792;
                                end;

                                if v800 and inst.Texture ~= v800 then
                                    inst.Texture = v800;
                                end;
                            end;

                            if u695.born and u695.born[u758] then
                                u695.born[u758] = nil;
                                u448.onBirth(u758);
                            end;

                            if u703.fxt then
                                u218.apply(u758, v782.tl, {
                                    force = true,
                                    s = v702
                                });
                            end;

                            v760 = 5;
                            continue;
                        elseif v760 == 5 then
                            v760 = -1;
                            break;
                        else
                            break;
                        end;
                    end;
                end;
            end;

            for i, v2 in pairs(v754) do
                if not v755[i] then
                    v2:Destroy();
                    v754[i] = nil;
                end;
            end;
        end;
    end;
end;

function u448.maxLife(p802) -- Line: 2241
    -- upvalues: u448 (copy)
    local v803 = 0;

    for _, v in ipairs(p802.templates) do
        local Attribute = v:GetAttribute("MMLife");
        local v804 = tonumber(Attribute);
        local v805 = (v804 == nil or not v804) and 1 or v804;
        local v806 = v:GetAttribute("MMLifeRnd") or "";
        local v807, v808 = tostring(v806):match("(-?[%d%.eE+-]+)[,%s]+(-?[%d%.eE+-]+)");
        local v809 = tonumber(v807);
        local v810 = tonumber(v808);

        if v809 and v810 then
            if v810 >= v809 then
                local v811 = v809;
                v809 = v810;
                v810 = v811;
            end;
        else
            v809 = nil;
        end;

        if v809 then
            if v805 >= v809 then
                v809 = v805;
            end;
        else
            v809 = v805;
        end;

        if v:GetAttribute("MMEmit") == "Iterate" then
            local Attribute2 = v:GetAttribute("MMIterInterval");
            local v812 = tonumber(Attribute2);
            local math_max_ret = math.max((v812 == nil or not v812) and 0.5 or v812, 0.005);
            local Attribute3 = v:GetAttribute("MMIterCount");
            local v813 = tonumber(Attribute3);
            local math_floor_ret = math.floor((v813 == nil or not v813) and 3 or v813);
            v809 = v809 + (math.clamp(math_floor_ret, 1, 50) - 1) * math_max_ret;
        end;

        local v814 = v809 + u448.extraLife(v);

        if v803 < v814 then
            v803 = v814;
        end;
    end;

    return v803;
end;

local u815 = {};

local function emitCount(p816, p817) -- Line: 2265
    -- upvalues: u3 (copy)
    local v818 = tonumber(u3.EmitScale);

    if p817 then
        p817 = p817.emitScale;
    end;

    if p817 ~= nil then
        v818 = (v818 or 1) * p817;
    end;

    if not (v818 and (v818 ~= 1 and (v818 == v818 and (v818 >= 0 and (v818 ~= (1 / 0) and (type(p816) == "number" and p816 > 0)))))) then
        return p816;
    end;

    if v818 == 0 then
        return 0;
    end;

    local math_floor_ret = math.floor(p816 * v818 + 0.5);

    return math.max(1, math_floor_ret);
end;

local function sanitizeParts(p819) -- Line: 2278
    local u820 = {};

    for _, descendant in ipairs(p819:GetDescendants()) do
        if descendant:IsA("WeldConstraint") or (descendant:IsA("Weld") or (descendant:IsA("Motor6D") or (descendant:IsA("Motor") or descendant:IsA("Snap")))) then
            if descendant.Part0 then
                u820[descendant.Part0] = true;
            end;

            if descendant.Part1 then
                u820[descendant.Part1] = true;
            end;
        elseif descendant:IsA("RigidConstraint") then
            local Attachment0 = descendant.Attachment0;
            local Attachment1 = descendant.Attachment1;

            if Attachment0 and Attachment0.Parent then
                u820[Attachment0.Parent] = true;
            end;

            if Attachment1 and Attachment1.Parent then
                u820[Attachment1.Parent] = true;
            end;
        end;
    end;

    local function fix(p821) -- Line: 2290
        -- upvalues: u820 (copy)
        if not p821:IsA("BasePart") then
            return;
        end;

        p821.CanCollide = false;
        p821.CanQuery = false;
        p821.CanTouch = false;
        p821.Massless = true;

        if p821:GetAttribute("VFXCoreCastShadow") ~= true then
            p821.CastShadow = false;
        end;

        if not u820[p821] then
            p821.Anchored = true;
        end;
    end;

    if p819:IsA("BasePart") and p819:IsA("BasePart") then
        p819.CanCollide = false;
        p819.CanQuery = false;
        p819.CanTouch = false;
        p819.Massless = true;

        if p819:GetAttribute("VFXCoreCastShadow") ~= true then
            p819.CastShadow = false;
        end;

        if not u820[p819] then
            p819.Anchored = true;
        end;
    end;

    for _, descendant in ipairs(p819:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.Massless = true;

            if descendant:GetAttribute("VFXCoreCastShadow") ~= true then
                descendant.CastShadow = false;
            end;

            if not u820[descendant] then
                descendant.Anchored = true;
            end;
        end;
    end;
end;

local function collectEmitters(p822) -- Line: 2305
    local v823 = 0;
    local v824 = 0;
    local v825 = {};
    local v826 = {};

    for _, descendant in ipairs(p822:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            if v823 < descendant.Lifetime.Max then
                v823 = descendant.Lifetime.Max;
            end;

            local Attribute = descendant:GetAttribute("EmitDuration");
            local v827 = tonumber(Attribute);
            local math_max_ret = math.max((v827 == nil or not v827) and 0 or v827, 0);

            if descendant.Enabled and math_max_ret <= 0 then
                v825[#v825 + 1] = descendant;
                descendant.Enabled = false;
            else
                descendant.Enabled = false;
                local v828 = {
                    em = descendant
                };
                local Attribute2 = descendant:GetAttribute("EmitCount");
                local v829 = tonumber(Attribute2);
                v828.count = math.floor((v829 == nil or not v829) and 15 or v829);
                local Attribute3 = descendant:GetAttribute("EmitDelay");
                local v830 = tonumber(Attribute3);
                v828.delay = (v830 == nil or not v830) and 0 or v830;
                v828.dur = math_max_ret;
                v826[#v826 + 1] = v828;

                if math_max_ret > 0 then
                    local v831 = math.max(v828.delay, 0) + math_max_ret + descendant.Lifetime.Max;

                    if v824 < v831 then
                        v824 = v831;
                    end;
                end;
            end;
        end;
    end;

    return v826, v825, v823, v824;
end;

local function applyFxScale(u832, p833) -- Line: 2342
    -- upvalues: u448 (copy)
    local model = u832.model;
    local u834 = tonumber(p833);

    if u834 and u834 > 0 then
        local v835 = model:IsA("Model");

        if v835 then
            local success, result = pcall(function() -- Line: 2348
                -- upvalues: model (copy)
                return model:GetScale();
            end);

            if not success or math.abs(result - u834) <= 0.001 then
                return;
            end;
        elseif not model:IsA("BasePart") or math.abs((u832.appliedScale or 1) - u834) <= 0.001 then
            return;
        end;

        if u832.meshRT then
            u448.dropPool(u832.meshRT);
        end;

        if u832.tsComp then
            for i, v in pairs(u832.tsComp) do
                if v.f then
                    pcall(function() -- Line: 2360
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

            u832.tsComp = {};
        end;

        if v835 then
            pcall(function() -- Line: 2369
                -- upvalues: model (copy), u834 (ref)
                model:ScaleTo(u834);
            end);

            return true;
        end;

        local u836 = u834 / (u832.appliedScale or 1);
        u832.baseSize = u832.baseSize or model.Size;
        pcall(function() -- Line: 2374
            -- upvalues: model (copy), u832 (copy), u834 (ref)
            model.Size = u832.baseSize * u834;
        end);

        for _, descendant in ipairs(model:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                pcall(function() -- Line: 2377
                    -- upvalues: descendant (copy), u836 (copy)
                    local v837 = {};

                    for _, v in ipairs(descendant.Size.Keypoints) do
                        v837[#v837 + 1] = NumberSequenceKeypoint.new(v.Time, v.Value * u836, v.Envelope * u836);
                    end;

                    descendant.Size = NumberSequence.new(v837);
                    descendant.Speed = NumberRange.new(descendant.Speed.Min * u836, descendant.Speed.Max * u836);
                    descendant.Acceleration = descendant.Acceleration * u836;
                end);
            elseif descendant:IsA("Attachment") then
                pcall(function() -- Line: 2387
                    -- upvalues: descendant (copy), u836 (copy)
                    descendant.Position = descendant.Position * u836;
                end);
            elseif descendant:IsA("Beam") then
                pcall(function() -- Line: 2390
                    -- upvalues: descendant (copy), u836 (copy)
                    descendant.Width0 = descendant.Width0 * u836;
                    descendant.Width1 = descendant.Width1 * u836;
                    descendant.CurveSize0 = descendant.CurveSize0 * u836;
                    descendant.CurveSize1 = descendant.CurveSize1 * u836;
                end);
            elseif descendant:IsA("SpecialMesh") then
                pcall(function() -- Line: 2397
                    -- upvalues: descendant (copy), u836 (copy)
                    descendant.Scale = descendant.Scale * u836;
                    descendant.Offset = descendant.Offset * u836;
                end);
            elseif descendant:IsA("BasePart") then
                pcall(function() -- Line: 2402
                    -- upvalues: descendant (copy), u836 (copy)
                    descendant.Size = descendant.Size * u836;
                end);
            end;
        end;

        u832.appliedScale = u834;

        return true;
    end;
end;

local function liveFxScale(u838) -- Line: 2410
    if not u838.model:IsA("Model") then
        return u838.appliedScale or 1;
    end;

    local success, result = pcall(function() -- Line: 2412
        -- upvalues: u838 (copy)
        return u838.model:GetScale();
    end);

    return success and result and result or 1;
end;

local function attachIntoRef(p839, p840) -- Line: 2419
    local v841 = {};

    for _, child in ipairs(p839:GetChildren()) do
        local v842 = child;

        for _, v in ipairs(child:IsA("BasePart") and ({ child } or {}) or {}) do
            for _, child2 in ipairs(v:GetChildren()) do
                if child2:IsA("ParticleEmitter") or child2:IsA("Attachment") then
                    child2.Parent = p840;
                    v841[#v841 + 1] = child2;
                end;
            end;
        end;

        if v842:IsA("ParticleEmitter") or v842:IsA("Attachment") then
            v842.Parent = p840;
            v841[#v841 + 1] = v842;
        end;
    end;

    return v841;
end;

local function groundParamsKey(p843, p844, p845) -- Line: 2458
    -- upvalues: u3 (copy)
    if p845 then
        p845 = p845.groundWhitelist;
    end;

    if type(p845) == "table" and #p845 > 0 then
        return nil;
    end;

    local v846;

    if p843 then
        v846 = p843.whitelist;
    else
        v846 = p843;
    end;

    if type(v846) ~= "table" or #v846 <= 0 then
        v846 = u3.DefaultWhitelist;

        if type(v846) ~= "table" or #v846 <= 0 then
            v846 = nil;
        end;
    end;

    local v847 = {};
    local v848 = p844 and p844.container or false;
    local v849 = p843.character or false;
    local v850;

    if typeof(p843.parent) == "Instance" and p843.parent ~= workspace then
        v850 = p843.parent or false;
    else
        v850 = false;
    end;

    v847[1], v847[2], v847[3], v847[4], v847[5], v847[6] = v846 or false, v848, v849, v850, workspace:FindFirstChild("Effects") or false, workspace:FindFirstChild("Thrown") or false;

    if v846 then
        for i = 1, #v846 do
            v847[#v847 + 1] = v846[i];
            local _ = i;
        end;
    end;

    return v847;
end;

local function sameKey(p851, p852) -- Line: 2471
    if not (p851 and (p852 and #p851 == #p852)) then
        return false;
    end;

    for i = 1, #p851 do
        if p851[i] ~= p852[i] then
            return false;
        end;

        local _ = i;
    end;

    return true;
end;

local function groundSample(p853, p854, p855, p856) -- Line: 2479
    -- upvalues: groundParamsKey (copy), u108 (ref)
    local v857;

    if p855 then
        v857 = groundParamsKey(p854, p855, p856);
    else
        v857 = p855;
    end;

    local v858 = v857 and p855._gsParams and p855._gsParams[p856 or false];
    local v859, v860, v861, v862, v863, v864;

    if v858 then
        local key = v858.key;
        local v865;

        if key and (v857 and #key == #v857) then
            v865 = true;

            for i = 1, #key do
                if key[i] ~= v857[i] then
                    v865 = false;
                    break;
                end;

                local _ = i;
            end;
        else
            v865 = false;
        end;

        if v865 then
            v859 = v858.params;
        else
            v859 = RaycastParams.new();
            v859.IgnoreWater = true;
            v860 = u108;

            if p856 then
                v861 = p856.groundWhitelist;
            else
                v861 = p856;
            end;

            v862 = v860(v861, p854, p855);

            if v862 then
                v859.FilterType = Enum.RaycastFilterType.Include;
                v859.FilterDescendantsInstances = v862;
            else
                v859.FilterType = Enum.RaycastFilterType.Exclude;
                v863 = {};

                if p855 and p855.container then
                    v863[#v863 + 1] = p855.container;
                end;

                if p854.character then
                    v863[#v863 + 1] = p854.character;
                end;

                if typeof(p854.parent) == "Instance" and p854.parent ~= workspace then
                    v863[#v863 + 1] = p854.parent;
                end;

                for _, v in ipairs({ "Effects", "Thrown", "Live" }) do
                    v864 = workspace:FindFirstChild(v);

                    if v864 then
                        v863[#v863 + 1] = v864;
                    end;
                end;

                v859.FilterDescendantsInstances = v863;
            end;

            if v857 then
                p855._gsParams = p855._gsParams or {};
                p855._gsParams[p856 or false] = {
                    key = v857,
                    params = v859
                };
            end;
        end;
    else
        v859 = RaycastParams.new();
        v859.IgnoreWater = true;
        v860 = u108;

        if p856 then
            v861 = p856.groundWhitelist;
        else
            v861 = p856;
        end;

        v862 = v860(v861, p854, p855);

        if v862 then
            v859.FilterType = Enum.RaycastFilterType.Include;
            v859.FilterDescendantsInstances = v862;
        else
            v859.FilterType = Enum.RaycastFilterType.Exclude;
            v863 = {};

            if p855 and p855.container then
                v863[#v863 + 1] = p855.container;
            end;

            if p854.character then
                v863[#v863 + 1] = p854.character;
            end;

            if typeof(p854.parent) == "Instance" and p854.parent ~= workspace then
                v863[#v863 + 1] = p854.parent;
            end;

            for _, v in ipairs({ "Effects", "Thrown", "Live" }) do
                v864 = workspace:FindFirstChild(v);

                if v864 then
                    v863[#v863 + 1] = v864;
                end;
            end;

            v859.FilterDescendantsInstances = v863;
        end;

        if v857 then
            p855._gsParams = p855._gsParams or {};
            p855._gsParams[p856 or false] = {
                key = v857,
                params = v859
            };
        end;
    end;

    local v866 = tonumber(p854.groundProbeLift);
    local math_max_ret = math.max((v866 == nil or not v866) and 1 or v866, 0);
    local v867 = tonumber(p854.groundProbeRadius);
    local math_max_ret2 = math.max(v867 == nil and 0 or (v867 or 0), 0);
    local Position = (p853 * CFrame.new(0, math_max_ret, 0)).Position;
    local v868 = p853.UpVector * (-(math_max_ret + 15) * math.max(p855 and p855.scale or 1, 1));
    local u869;

    if math_max_ret2 > 0 then
        u869 = workspace:Spherecast(Position, math_max_ret2, v868, v859);
    else
        u869 = workspace:Raycast(Position, v868, v859);
    end;

    if not (u869 and u869.Instance) then
        return false, nil;
    end;

    local v870 = nil;

    if u869.Instance:IsA("Terrain") then
        local success, result = pcall(function() -- Line: 2528
            -- upvalues: u869 (ref)
            return workspace.Terrain:GetMaterialColor(u869.Material);
        end);
        v870 = success and result and result or nil;
    elseif u869.Instance:IsA("BasePart") then
        v870 = u869.Instance.Color;
    end;

    return true, v870;
end;

local function groundPct(p871) -- Line: 2536
    local Attribute = p871:GetAttribute("GroundColorPercent");
    local v872 = tonumber(Attribute);

    return math.clamp((v872 == nil or not v872) and 100 or v872, 0, 100) / 100;
end;

local function groundProbe(p873, p874, p875, p876, p877) -- Line: 2541
    -- upvalues: groundSample (copy)
    local Parent = p873.Parent;
    local v878 = nil;

    if Parent and Parent:IsA("Attachment") then
        v878 = Parent.WorldCFrame;
    elseif Parent and Parent:IsA("BasePart") then
        v878 = Parent.CFrame;
    end;

    if not v878 then
        return false, nil;
    end;

    local v879, v880 = groundSample(v878, p874, p875, p876);

    if not v880 then
        return v879, nil;
    end;

    local Attribute = p873:GetAttribute("GroundColorPercent");
    local v881 = tonumber(Attribute);
    local v882 = math.clamp((v881 == nil or not v881) and 100 or v881, 0, 100) / 100;
    local v883 = {};

    for _, v in ipairs((p877 or p873.Color).Keypoints) do
        v883[#v883 + 1] = ColorSequenceKeypoint.new(v.Time, v.Value:Lerp(v880, v882));
    end;

    return true, ColorSequence.new(v883);
end;

local function applyGroundFX(p884, p885, p886, p887) -- Line: 2565
    -- upvalues: groundProbe (copy), groundSample (copy)
    local v888 = nil;

    for _, descendant in ipairs(p884:GetDescendants()) do
        if descendant:GetAttribute("TakeGroundColor") == true then
            if descendant:IsA("ParticleEmitter") then
                p886.groundBase = p886.groundBase or setmetatable({}, {
                    __mode = "k"
                });
                local v889 = p886.groundBase[descendant] or descendant.Color;
                p886.groundBase[descendant] = v889;
                local v890, u891 = groundProbe(descendant, p885, p886, p887, v889);

                if u891 then
                    pcall(function() -- Line: 2574
                        -- upvalues: descendant (copy), u891 (copy)
                        descendant.Color = u891;
                    end);
                end;

                if not v890 and descendant:GetAttribute("GroundEmitOnly") ~= false then
                    descendant:SetAttribute("GroundBlocked", true);
                    pcall(function() -- Line: 2577
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end);
                    v888 = v888 or {};
                    v888[descendant] = true;
                end;
            elseif descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                local v892 = descendant:IsA("BasePart") and descendant and descendant or descendant.Parent;

                if v892 and (v892:IsA("BasePart") and v892:GetAttribute("VFXCoreMeshSpec") ~= true) then
                    local v893, u894 = groundSample(v892.CFrame, p885, p886, p887);

                    if u894 then
                        local Attribute = descendant:GetAttribute("GroundColorPercent");
                        local v895 = tonumber(Attribute);
                        local u896 = math.clamp((v895 == nil or not v895) and 100 or v895, 0, 100) / 100;
                        pcall(function() -- Line: 821
                            -- upvalues: descendant (copy), u894 (copy), u896 (copy)
                            if descendant:IsA("BasePart") then
                                descendant.Color = descendant.Color:Lerp(u894, u896);
                                local v897 = descendant:FindFirstChildOfClass("SpecialMesh");

                                if v897 and v897.TextureId ~= "" then
                                    v897.VertexColor = v897.VertexColor:Lerp(Vector3.new(u894.R, u894.G, u894.B), u896);
                                end;
                            elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                                descendant.Color3 = descendant.Color3:Lerp(u894, u896);
                            end;
                        end);
                    end;

                    if not v893 and descendant:GetAttribute("GroundEmitOnly") ~= false then
                        descendant:SetAttribute("GroundBlocked", true);
                        pcall(function() -- Line: 2588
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

    return v888;
end;

local function colorSeqDelta(p898, p899) -- Line: 2606
    local Keypoints = p898.Keypoints;
    local Keypoints2 = p899.Keypoints;

    if #Keypoints ~= #Keypoints2 then
        return (1 / 0);
    end;

    local v900 = 0;

    for i = 1, #Keypoints do
        local Value = Keypoints[i].Value;
        local Value2 = Keypoints2[i].Value;
        local math_abs_ret = math.abs(Value.R - Value2.R);
        local math_abs_ret2 = math.abs(Value.G - Value2.G);
        local math_abs_ret3 = math.abs(Value.B - Value2.B);
        v900 = math.max(v900, math_abs_ret, math_abs_ret2, math_abs_ret3);
        local _ = i;
    end;

    return v900;
end;

local function retintGroundEmitters(p901, p902, p903, p904) -- Line: 2617
    -- upvalues: groundProbe (copy), colorSeqDelta (copy)
    local groundBase = p903.groundBase;

    if not groundBase then
        return;
    end;

    local v905 = nil;

    for _, descendant in ipairs(p901.model:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and (groundBase[descendant] and (descendant:GetAttribute("GroundBlocked") ~= true and descendant:GetAttribute("GroundRetired") ~= true)) then
            local _, v906 = groundProbe(descendant, p902, p903, p904, groundBase[descendant]);

            if v906 and colorSeqDelta(v906, descendant.Color) > 0.03 then
                v905 = v905 or {};
                v905[descendant] = v906;
            end;
        end;
    end;

    if not v905 then
        return;
    end;

    local v907 = {};

    for i, v in pairs(v905) do
        local success, result = pcall(function() -- Line: 2633
            -- upvalues: i (copy)
            return i:Clone();
        end);

        if success and result then
            result.Color = v;
            groundBase[result] = groundBase[i];

            if p901.tsComp and p901.tsComp[i] then
                p901.tsComp[result] = table.clone(p901.tsComp[i]);
            end;

            result.Parent = i.Parent;
            i.Enabled = false;
            i:SetAttribute("GroundRetired", true);
            v907[i] = result;

            if not p901.tsOn and p901.nowLocal then
                local Attribute = i:GetAttribute("VFXCoreBaseTS");
                local TimeScale = i.TimeScale;
                local v908 = tonumber(Attribute);

                if v908 ~= nil and v908 then
                    TimeScale = v908;
                end;

                if TimeScale > 0.001 then
                    p901.retired = p901.retired or {};
                    p901.retired[#p901.retired + 1] = {
                        em = i,
                        at = p901.nowLocal + i.Lifetime.Max / math.min(TimeScale, 1) * 1.05 + 0.5
                    };
                end;
            end;
        end;
    end;

    for _, v in ipairs(p901.burst or {}) do
        if v907[v.em] then
            v.em = v907[v.em];
        end;
    end;

    for i, v in ipairs(p901.continuous or {}) do
        if v907[v] then
            p901.continuous[i] = v907[v];
        end;
    end;
end;

local function tsTrack(p909) -- Line: 2665
    local fxTimeScaleTrack = p909.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) == "table" and (fxTimeScaleTrack.animated == true and (type(fxTimeScaleTrack.keyframes) == "table" and #fxTimeScaleTrack.keyframes > 0)) then
        return fxTimeScaleTrack;
    end;

    return nil;
end;

local function tsOn(p910) -- Line: 2673
    local fxTimeScaleTrack = p910.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
        fxTimeScaleTrack = nil;
    end;

    if fxTimeScaleTrack then
        return true;
    end;

    local v911 = tonumber(p910.fxTimeScale);
    local v912;

    if v911 == nil then
        v912 = false;
    else
        v912 = math.abs(v911 - 1) > 0.0001;
    end;

    return v912;
end;

local function tsAt(p913, p914) -- Line: 2679
    -- upvalues: u47 (copy)
    local fxTimeScaleTrack = p913.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
        fxTimeScaleTrack = nil;
    end;

    if fxTimeScaleTrack then
        local v915 = tonumber(u47.eval(fxTimeScaleTrack, p914)) or 1;

        return math.max(v915, 0);
    end;

    local v916 = tonumber(p913.fxTimeScale) or 1;

    return math.max(v916, 0);
end;

local function tsTable(p917, p918) -- Line: 2685
    -- upvalues: u47 (copy)
    if p917.tsTab ~= nil then
        return p917.tsTab or nil;
    end;

    local fxTimeScaleTrack = p918.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
        fxTimeScaleTrack = nil;
    end;

    if not fxTimeScaleTrack then
        p917.tsTab = false;

        return nil;
    end;

    local v919 = tonumber(p918.duration);
    local math_max_ret = math.max((v919 == nil or not v919) and 1 or v919, 0.01);
    local __tsTab = p918.__tsTab;

    if __tsTab and __tsTab.dur == math_max_ret then
        p917.tsTab = __tsTab.tab;

        return __tsTab.tab;
    end;

    local math_max_ret2 = math.max(math_max_ret / 4000, 0.0005);
    local math_min_ret = math.min(math_max_ret2, 0.004166666666666667);
    local v920 = { 0 };
    local v921 = { 0 };
    local v922 = 0;
    local fxTimeScaleTrack2 = p918.fxTimeScaleTrack;

    if type(fxTimeScaleTrack2) ~= "table" or (fxTimeScaleTrack2.animated ~= true or (type(fxTimeScaleTrack2.keyframes) ~= "table" or #fxTimeScaleTrack2.keyframes <= 0)) then
        fxTimeScaleTrack2 = nil;
    end;

    local v923;

    if fxTimeScaleTrack2 then
        local v924 = tonumber(u47.eval(fxTimeScaleTrack2, 0)) or 1;
        v923 = math.max(v924, 0);
    else
        local v925 = tonumber(p918.fxTimeScale) or 1;
        v923 = math.max(v925, 0);
    end;

    local v926 = 0;

    while v922 < math_max_ret - 1e-9 and #v920 < 20000 do
        local math_min_ret2 = math.min(v922 + math_min_ret, math_max_ret);
        local fxTimeScaleTrack3 = p918.fxTimeScaleTrack;

        if type(fxTimeScaleTrack3) ~= "table" or (fxTimeScaleTrack3.animated ~= true or (type(fxTimeScaleTrack3.keyframes) ~= "table" or #fxTimeScaleTrack3.keyframes <= 0)) then
            fxTimeScaleTrack3 = nil;
        end;

        local v927;

        if fxTimeScaleTrack3 then
            local v928 = tonumber(u47.eval(fxTimeScaleTrack3, math_min_ret2)) or 1;
            v927 = math.max(v928, 0);
        else
            local v929 = tonumber(p918.fxTimeScale) or 1;
            v927 = math.max(v929, 0);
        end;

        v926 = v926 + (v923 + v927) * 0.5 * (math_min_ret2 - v922);
        v920[#v920 + 1] = math_min_ret2;
        v921[#v921 + 1] = v926;
        v923 = v927;
        v922 = math_min_ret2;
    end;

    p917.tsTab = {
        t = v920,
        w = v921,
        h = math_min_ret,
        dur = v922,
        endS = v923
    };
    p918.__tsTab = {
        dur = math_max_ret,
        tab = p917.tsTab
    };

    return p917.tsTab;
end;

local function tsWarp(p930, p931, p932) -- Line: 2713
    -- upvalues: tsTable (copy), u47 (copy)
    local v933 = tsTable(p930, p931);

    if not v933 then
        local v934 = tonumber(p931.fxTimeScale) or 1;

        return p932 * math.max(v934, 0);
    end;

    if p932 <= 0 then
        local fxTimeScaleTrack = p931.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v935;

        if fxTimeScaleTrack then
            local v936 = tonumber(u47.eval(fxTimeScaleTrack, 0)) or 1;
            v935 = math.max(v936, 0);
        else
            local v937 = tonumber(p931.fxTimeScale) or 1;
            v935 = math.max(v937, 0);
        end;

        return p932 * v935;
    end;

    if v933.dur <= p932 then
        return v933.w[#v933.w] + (p932 - v933.dur) * v933.endS;
    end;

    local v938 = math.floor(p932 / v933.h) + 1;
    local math_clamp_ret = math.clamp(v938, 1, #v933.t - 1);

    while math_clamp_ret > 1 and p932 < v933.t[math_clamp_ret] do
        math_clamp_ret = math_clamp_ret - 1;
    end;

    while math_clamp_ret < #v933.t - 1 and v933.t[math_clamp_ret + 1] < p932 do
        math_clamp_ret = math_clamp_ret + 1;
    end;

    local v939 = v933.t[math_clamp_ret];
    local v940 = v933.t[math_clamp_ret + 1];

    return v933.w[math_clamp_ret] + (v933.w[math_clamp_ret + 1] - v933.w[math_clamp_ret]) * (v939 < v940 and (p932 - v939) / (v940 - v939) or 0);
end;

local function tsUnwarp(p941, p942, p943) -- Line: 2727
    -- upvalues: tsTable (copy)
    local v944 = tsTable(p941, p942);

    if not v944 then
        local v945 = tonumber(p942.fxTimeScale) or 1;
        local math_max_ret = math.max(v945, 0);

        if math_max_ret > 1e-6 then
            return p943 / math_max_ret;
        end;

        local v946;

        if p943 > 0 then
            local v947 = tonumber(p942.duration);
            v946 = (v947 == nil or not v947) and 0 or v947 or 0;
        else
            v946 = 0;
        end;

        return v946;
    end;

    if p943 <= 0 then
        return 0;
    end;

    local v948 = v944.w[#v944.w];

    if v948 <= p943 then
        if v944.endS > 1e-6 then
            return v944.dur + (p943 - v948) / v944.endS;
        end;

        return v944.dur;
    end;

    local v949 = #v944.w;
    local v950 = 1;

    while v950 < v949 - 1 do
        local v951 = (v950 + v949) // 2;

        if v944.w[v951] < p943 then
            v950 = v951;
            v951 = v949;
        end;

        v949 = v951;
    end;

    local v952 = v944.w[v950];
    local v953 = v944.w[v949];

    return v944.t[v950] + (v944.t[v949] - v944.t[v950]) * (v952 < v953 and (p943 - v952) / (v953 - v952) or 0);
end;

local function tsGovernParticles(p954, p955, p956) -- Line: 2755
    if not p954.tsEms then
        local u957 = {};

        local function add(p958) -- Line: 2758
            -- upvalues: u957 (copy)
            if p958:IsA("ParticleEmitter") then
                u957[#u957 + 1] = p958;
            end;
        end;

        for _, descendant in ipairs(p954.model:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                u957[#u957 + 1] = descendant;
            end;
        end;

        for _, v in ipairs(p954.attached or {}) do
            if v:IsA("ParticleEmitter") then
                u957[#u957 + 1] = v;
            end;

            for _, descendant in ipairs(v:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    u957[#u957 + 1] = descendant;
                end;
            end;
        end;

        p954.tsEms = u957;
        p954.tsComp = {};
        p954.model.DescendantAdded:Connect(add);
    end;

    p955.tsGoverned = p955.tsGoverned or setmetatable({}, {
        __mode = "k"
    });
    local v959 = (p955.paused and 0 or (p955.speed or 1) * (p955.freeze or 1)) * p956;
    local math_clamp_ret = math.clamp(v959, 0, 1);
    local math_max_ret = math.max(1, v959);
    p954.tsBase = p954.tsBase or {};
    local tsBase = p954.tsBase;

    for _, v in ipairs(p954.tsEms) do
        if v.Parent then
            p955.tsGoverned[v] = true;
            local v960 = tsBase[v];

            if v960 == nil then
                v960 = v:GetAttribute("VFXCoreBaseTS");

                if v960 == nil then
                    v960 = v.TimeScale;
                    v:SetAttribute("VFXCoreBaseTS", v960);
                end;

                tsBase[v] = v960;
            end;

            local v961 = v960 * math_clamp_ret;

            if v.TimeScale ~= v961 then
                v.TimeScale = v961;
            end;

            local u962 = p954.tsComp[v];

            if math_max_ret > 1.001 then
                if not u962 then
                    u962 = {
                        speed = v.Speed,
                        drag = v.Drag,
                        life = v.Lifetime,
                        accel = v.Acceleration,
                        rate = v.Rate,
                        rotSpeed = v.RotSpeed
                    };
                    p954.tsComp[v] = u962;
                end;

                if u962.f ~= math_max_ret then
                    u962.f = math_max_ret;
                    pcall(function() -- Line: 2801
                        -- upvalues: v (copy), u962 (ref), math_max_ret (copy)
                        v.Speed = NumberRange.new(u962.speed.Min * math_max_ret, u962.speed.Max * math_max_ret);
                        v.Drag = u962.drag * math_max_ret;
                        v.Lifetime = NumberRange.new(u962.life.Min / math_max_ret, u962.life.Max / math_max_ret);
                        v.Acceleration = u962.accel * (math_max_ret * math_max_ret);
                        v.Rate = u962.rate * math_max_ret;
                        v.RotSpeed = NumberRange.new(u962.rotSpeed.Min * math_max_ret, u962.rotSpeed.Max * math_max_ret);
                    end);
                end;
            elseif u962 and u962.f then
                u962.f = nil;
                pcall(function() -- Line: 2812
                    -- upvalues: v (copy), u962 (ref)
                    v.Speed = u962.speed;
                    v.Drag = u962.drag;
                    v.Lifetime = u962.life;
                    v.Acceleration = u962.accel;
                    v.Rate = u962.rate;
                    v.RotSpeed = u962.rotSpeed;
                end);
            end;
        end;
    end;
end;

local function beamFXAuthored(p963) -- Line: 2831
    if p963.fxBeamTransparency ~= nil or p963.fxBeamTexSpeed ~= nil then
        return true;
    end;

    for _, v in ipairs({ "fxBeamTransparencyTrack", "fxBeamTexSpeedTrack" }) do
        local v964 = p963[v];

        if type(v964) == "table" and (v964.animated and (type(v964.keyframes) == "table" and #v964.keyframes > 0)) then
            return true;
        end;
    end;

    return false;
end;

local function trailFXAuthored(p965) -- Line: 2842
    if p965.fxTrailTransparency ~= nil then
        return true;
    end;

    local fxTrailTransparencyTrack = p965.fxTrailTransparencyTrack;
    local v966;

    if type(fxTrailTransparencyTrack) == "table" then
        v966 = fxTrailTransparencyTrack.animated;

        if v966 then
            if type(fxTrailTransparencyTrack.keyframes) == "table" then
                v966 = #fxTrailTransparencyTrack.keyframes > 0;
            else
                v966 = false;
            end;
        end;
    else
        v966 = false;
    end;

    return v966;
end;

local function relBlendSeq(p967, p968) -- Line: 2855
    local v969 = {};

    for _, v in ipairs(p967.Keypoints) do
        v969[#v969 + 1] = NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * p968, v.Envelope);
    end;

    return NumberSequence.new(v969);
end;

local function relFadeContent(p970, p971, u972, p973) -- Line: 2863
    -- upvalues: relBlendSeq (copy)
    if not p970.relFadeList then
        local v974 = {};

        for _, v in ipairs(p971) do
            if typeof(v) == "Instance" then
                for _, descendant in ipairs(v:GetDescendants()) do
                    if not descendant:FindFirstAncestor("VFXCoreMeshLive") then
                        if descendant:IsA("Trail") or descendant:IsA("Beam") then
                            if not p973 then
                                v974[#v974 + 1] = {
                                    inst = descendant,
                                    seq = descendant.Transparency
                                };
                            end;
                        elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                            v974[#v974 + 1] = {
                                inst = descendant,
                                tr = descendant.Transparency
                            };
                        elseif descendant:IsA("Light") then
                            v974[#v974 + 1] = {
                                inst = descendant,
                                br = descendant.Brightness
                            };
                        end;
                    end;
                end;
            end;
        end;

        p970.relFadeList = v974;
    end;

    if p970.relFadeK == u972 then
        return;
    end;

    p970.relFadeK = u972;

    for _, v in ipairs(p970.relFadeList) do
        local inst = v.inst;

        if inst.Parent then
            pcall(function() -- Line: 2888
                -- upvalues: v (copy), inst (copy), relBlendSeq (ref), u972 (copy)
                if v.seq then
                    inst.Transparency = relBlendSeq(v.seq, u972);

                    return;
                end;

                if v.tr then
                    inst.Transparency = 1 - (1 - v.tr) * u972;

                    return;
                end;

                inst.Brightness = v.br * u972;
            end);
        end;
    end;
end;

local function inMeshTemplate(p975, p976) -- Line: 2904
    local Parent = p975.Parent;

    while Parent do
        if Parent.Name == "VFXCoreMeshLive" then
            return false;
        end;

        if Parent:IsA("BasePart") and Parent:GetAttribute("VFXCoreMeshSpec") == true then
            return true;
        end;

        if Parent == p976 then
            return false;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function writeBeam(p977, p978) -- Line: 2916
    -- upvalues: relBlendSeq (copy)
    p977.inst.Transparency = p978.g > 0 and relBlendSeq(p977.t, 1 - p978.g) or p977.t;
    p977.inst.TextureSpeed = p977.s * p978.m;
end;

local function writeTrail(p979, p980) -- Line: 2921
    -- upvalues: relBlendSeq (copy)
    p979.inst.Transparency = p980.g > 0 and relBlendSeq(p979.t, 1 - p980.g) or p979.t;
end;

local function collectCard(u981, u982, u983, u984) -- Line: 2927
    -- upvalues: inMeshTemplate (copy)
    local u985 = {};

    local function v990(p986) -- Line: 2929
        -- upvalues: u982 (copy), inMeshTemplate (ref), u981 (copy), u985 (copy), u983 (copy), u984 (copy)
        if not p986:IsA(u982) or inMeshTemplate(p986, u981) then
            return;
        end;

        local v987 = 0;

        for i = 1, #u985 do
            local v988;

            if u985[i].inst.Parent then
                v987 = v987 + 1;
                u985[v987] = u985[i];
                v988 = i;
            else
                v988 = i;
            end;
        end;

        for i = #u985, v987 + 1, -1 do
            u985[i] = nil;
            local _ = i;
        end;

        local v989 = u983(p986);
        u985[#u985 + 1] = v989;

        if u985.g ~= nil then
            pcall(u984, v989, u985);
        end;
    end;

    for _, descendant in ipairs(u981:GetDescendants()) do
        v990(descendant);
    end;

    u981.DescendantAdded:Connect(v990);

    return u985;
end;

local function collectBeams(p991) -- Line: 2948
    -- upvalues: collectCard (copy), writeBeam (copy)
    return collectCard(p991, "Beam", function(p992) -- Line: 2949
        return {
            inst = p992,
            t = p992.Transparency,
            s = p992.TextureSpeed
        };
    end, writeBeam);
end;

local function collectTrails(p993) -- Line: 2954
    -- upvalues: collectCard (copy), writeTrail (copy)
    return collectCard(p993, "Trail", function(p994) -- Line: 2955
        return {
            inst = p994,
            t = p994.Transparency
        };
    end, writeTrail);
end;

local function applyBeamFX(p995, p996) -- Line: 2960
    -- upvalues: u47 (copy), writeBeam (copy)
    local block = p995.block;
    local beams = p995.beams;
    local fxBeamTransparencyTrack = block.fxBeamTransparencyTrack;
    local v997;

    if fxBeamTransparencyTrack and fxBeamTransparencyTrack.animated then
        v997 = u47.eval(fxBeamTransparencyTrack, p996);

        if v997 == nil then
            v997 = block.fxBeamTransparency;
        end;
    else
        v997 = block.fxBeamTransparency;
    end;

    local v998 = tonumber(v997);
    local math_clamp_ret = math.clamp((v998 == nil or not v998) and 0 or v998, 0, 1);

    if p995.relK then
        math_clamp_ret = 1 - (1 - math_clamp_ret) * p995.relK;
    end;

    local fxBeamTexSpeedTrack = block.fxBeamTexSpeedTrack;
    local v999;

    if fxBeamTexSpeedTrack and fxBeamTexSpeedTrack.animated then
        v999 = u47.eval(fxBeamTexSpeedTrack, p996);

        if v999 == nil then
            v999 = block.fxBeamTexSpeed;
        end;
    else
        v999 = block.fxBeamTexSpeed;
    end;

    local v1000 = tonumber(v999);
    local v1001 = (v1000 == nil or not v1000) and 1 or v1000;

    if p995.tsOn then
        local fxTimeScaleTrack = block.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1002;

        if fxTimeScaleTrack then
            local v1003 = tonumber(u47.eval(fxTimeScaleTrack, p996)) or 1;
            v1002 = math.max(v1003, 0);
        else
            local v1004 = tonumber(block.fxTimeScale) or 1;
            v1002 = math.max(v1004, 0);
        end;

        v1001 = v1001 * v1002;
    end;

    if beams.g == math_clamp_ret and beams.m == v1001 then
        return;
    end;

    beams.g = math_clamp_ret;
    beams.m = v1001;

    for _, v in ipairs(beams) do
        pcall(writeBeam, v, beams);
    end;
end;

local function applyTrailFX(p1005, p1006) -- Line: 2974
    -- upvalues: u47 (copy), writeTrail (copy)
    local trails = p1005.trails;
    local block = p1005.block;
    local fxTrailTransparencyTrack = block.fxTrailTransparencyTrack;
    local v1007;

    if fxTrailTransparencyTrack and fxTrailTransparencyTrack.animated then
        v1007 = u47.eval(fxTrailTransparencyTrack, p1006);

        if v1007 == nil then
            v1007 = block.fxTrailTransparency;
        end;
    else
        v1007 = block.fxTrailTransparency;
    end;

    local v1008 = tonumber(v1007);
    local math_clamp_ret = math.clamp((v1008 == nil or not v1008) and 0 or v1008, 0, 1);

    if p1005.relK then
        math_clamp_ret = 1 - (1 - math_clamp_ret) * p1005.relK;
    end;

    if trails.g == math_clamp_ret then
        return;
    end;

    trails.g = math_clamp_ret;

    for _, v in ipairs(trails) do
        pcall(writeTrail, v, trails);
    end;
end;

local function burstsDue(p1009, p1010, p1011, p1012) -- Line: 2992
    local v1013;

    if p1010.seekT == nil then
        v1013 = false;
    else
        v1013 = p1011 < p1010.seekT - 0.001;
    end;

    local v1014 = {};

    for _, v in ipairs(p1009.burst) do
        if v1013 then
            local v1015 = v.delay - p1012;

            if v1015 >= -0.001 then
                v1014[#v1014 + 1] = {
                    e = v,
                    delay = math.max(v1015, 0)
                };
            elseif v.dur > 0 and v1015 + v.dur > 0.001 then
                v1014[#v1014 + 1] = {
                    delay = 0,
                    noBurst = true,
                    e = v
                };
            end;
        else
            v1014[#v1014 + 1] = {
                e = v,
                delay = v.delay
            };
        end;
    end;

    return v1014;
end;

local function fbcStamp(p1016, p1017) -- Line: 3010
    local v1018 = tonumber(p1017.fxBurstCount);
    local math_floor_ret = math.floor((v1018 == nil or not v1018) and 1 or v1018);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 50);

    if math_clamp_ret > 1 then
        for _, descendant in ipairs(p1016:GetDescendants()) do
            if descendant:GetAttribute("VFXCoreMeshSpec") == true then
                local Attribute = descendant:GetAttribute("MMEmit");

                if Attribute ~= "Rate" and Attribute ~= "Iterate" then
                    local Attribute2 = descendant:GetAttribute("MMRate");
                    local v1019 = tonumber(Attribute2);

                    if ((v1019 == nil or not v1019) and 0 or v1019) <= 0 then
                        local Attribute3 = descendant:GetAttribute("MMBurstCount");
                        local v1020 = tonumber(Attribute3);
                        local math_floor_ret2 = math.floor((v1020 == nil or not v1020) and 1 or v1020);
                        descendant:SetAttribute("MMBurstCount", (math.max(math_clamp_ret, math_floor_ret2)));
                    end;
                end;
            end;
        end;
    end;
end;

local function staticScaleOf(p1021, p1022) -- Line: 3025
    if p1021.fxScaleRandom == true then
        return nil;
    end;

    local fxScaleTrack = p1021.fxScaleTrack;

    if type(fxScaleTrack) == "table" and (fxScaleTrack.animated and (type(fxScaleTrack.keyframes) == "table" and #fxScaleTrack.keyframes > 0)) then
        return nil;
    end;

    local v1023 = tonumber(p1021.fxScale);

    return ((v1023 == nil or not v1023) and 1 or v1023) * (p1022.scale or 1);
end;

function u815.prep(p1024, p1025, p1026, p1027) -- Line: 3032
    -- upvalues: sanitizeParts (copy), fbcStamp (copy), applyFxScale (copy), collectEmitters (copy), u448 (copy), u218 (copy)
    local v1028 = p1024:Clone();

    if not v1028 then
        return nil;
    end;

    sanitizeParts(v1028);
    local v1029 = {
        tpl = p1024,
        model = v1028
    };
    local v1030 = true;

    if p1025 then
        fbcStamp(v1028, p1025);
        v1029.stamped = true;
        local v1031;

        if p1025.fxScaleRandom == true then
            v1031 = nil;
        else
            local fxScaleTrack = p1025.fxScaleTrack;

            if type(fxScaleTrack) == "table" and (fxScaleTrack.animated and (type(fxScaleTrack.keyframes) == "table" and #fxScaleTrack.keyframes > 0)) then
                v1031 = nil;
            else
                local v1032 = tonumber(p1025.fxScale);
                v1031 = ((v1032 == nil or not v1032) and 1 or v1032) * (p1026.scale or 1);
            end;
        end;

        if v1031 then
            local v1033 = {
                model = v1028
            };
            applyFxScale(v1033, v1031);
            v1029.scaleS = v1031;
            v1029.appliedScale = v1033.appliedScale;
            v1029.baseSize = v1033.baseSize;
        else
            v1030 = false;
        end;
    end;

    local v1034, v1035, v1036, v1037 = collectEmitters(v1028);
    v1029.burst = v1034;
    v1029.continuous = v1035;
    v1029.partLife = v1036;
    v1029.durTail = v1037;
    v1029.meshRT = u448.newRuntime(v1028);
    v1029.meshLife = u448.maxLife(v1029.meshRT);
    local v1038 = false;

    for _, v in ipairs(v1029.meshRT.templates) do
        local Attribute = v:GetAttribute("MMEmit");

        if Attribute == "Rate" then
            v1038 = true;
            break;
        end;

        if Attribute ~= "Burst" and Attribute ~= "Iterate" then
            local Attribute2 = v:GetAttribute("MMRate");
            local v1039 = tonumber(Attribute2);

            if ((v1039 == nil or not v1039) and 0 or v1039) > 0 then
                v1038 = true;
                break;
            end;
        end;
    end;

    v1029.rateT = v1038;

    if v1030 then
        v1029.fxtEnd = u218.has(v1028) and u218.maxEnd(v1028) or nil;
        v1029.fxtDone = true;

        if not p1027 then
            u448.fillPool(v1029.meshRT);
        end;
    end;

    return v1029;
end;

function u815.dropPrep(u1040) -- Line: 3072
    -- upvalues: u448 (copy)
    if not u1040 then
        return;
    end;

    u448.dropPool(u1040.meshRT);
    pcall(function() -- Line: 3075
        -- upvalues: u1040 (copy)
        u1040.model:Destroy();
    end);
end;

local u1041 = {};
local u1042 = 0;
local u1043 = {};
local u1044 = {};
local u1045 = 0;
u3.ReadyMax = 64;

local function queueReady(p1046) -- Line: 3082
    -- upvalues: u1041 (copy), u1044 (copy), u1042 (ref), u3 (copy), u1043 (copy), u1045 (ref), u815 (copy)
    if u1041[p1046] or (u1044[p1046] or u1042 >= (tonumber(u3.ReadyMax) or 0)) then
        return;
    end;

    u1044[p1046] = true;
    u1043[#u1043 + 1] = p1046;

    if os.clock() - u1045 <= 0.5 then
        return;
    end;

    u1045 = os.clock();
    task.spawn(function() -- Line: 3088
        -- upvalues: u1043 (ref), u1045 (ref), u1044 (ref), u1041 (ref), u1042 (ref), u3 (ref), u815 (ref)
        task.wait();
        local os_clock_ret = os.clock();

        while #u1043 > 0 do
            u1045 = os.clock();
            local table_remove_ret = table.remove(u1043, 1);
            u1044[table_remove_ret] = nil;

            if table_remove_ret.Parent and (not u1041[table_remove_ret] and u1042 < (tonumber(u3.ReadyMax) or 0)) then
                local success, result = pcall(u815.prep, table_remove_ret);

                if success and result then
                    u1041[table_remove_ret] = result;
                    u1042 = u1042 + 1;
                end;
            end;

            if os.clock() - os_clock_ret > 0.002 then
                task.wait();
                os_clock_ret = os.clock();
            end;
        end;

        u1045 = 0;
    end);
end;

local function takeReady(p1047) -- Line: 3111
    -- upvalues: u1041 (copy), u1042 (ref), queueReady (copy)
    local v1048 = u1041[p1047];

    if v1048 then
        u1041[p1047] = nil;
        u1042 = u1042 - 1;
    end;

    queueReady(p1047);

    return v1048;
end;

local u1049 = {
    Attachment = true,
    Folder = true,
    Model = true,
    WeldConstraint = true,
    Weld = true,
    Motor6D = true,
    Snap = true,
    RigidConstraint = true
};
local u1050 = setmetatable({}, {
    __mode = "k"
});

local function seekScan(p1051) -- Line: 3124
    -- upvalues: u1050 (copy), u1049 (copy)
    local v1052 = u1050[p1051];

    if v1052 ~= nil then
        return v1052 or nil;
    end;

    local Descendants = p1051:GetDescendants();
    table.insert(Descendants, 1, p1051);
    local v1053 = {
        partLife = 0,
        durTail = 0,
        lifeEnd = 0,
        ems = {}
    };

    for _, v in ipairs(Descendants) do
        local Attribute = v:GetAttribute("MFX");

        if type(Attribute) == "string" and #Attribute > 0 then
            v1053 = false;
            break;
        end;

        if v:IsA("ParticleEmitter") then
            if v.Lifetime.Max > v1053.partLife then
                v1053.partLife = v.Lifetime.Max;
            end;

            local Attribute2 = v:GetAttribute("EmitDuration");
            local v1054 = tonumber(Attribute2);
            local math_max_ret = math.max((v1054 == nil or not v1054) and 0 or v1054, 0);

            if v.Enabled and math_max_ret <= 0 then
                v1053 = false;
                break;
            end;

            local Attribute3 = v:GetAttribute("EmitDelay");
            local v1055 = tonumber(Attribute3);
            local v1056 = (v1055 == nil or not v1055) and 0 or v1055;
            v1053.ems[#v1053.ems + 1] = { v1056, math_max_ret };

            if math_max_ret > 0 then
                local v1057 = math.max(v1056, 0) + math_max_ret + v.Lifetime.Max;

                if v1053.durTail < v1057 then
                    v1053.durTail = v1057;
                end;
            end;

            local TimeScale = v.TimeScale;
            local v1058 = TimeScale > 0.001 and math.max(v1056, 0) + math_max_ret + v.Lifetime.Max / math.min(TimeScale, 1) or (1 / 0);

            if v1053.lifeEnd < v1058 then
                v1053.lifeEnd = v1058;
            end;
        elseif v:IsA("BasePart") then
            if v:GetAttribute("VFXCoreMeshSpec") == true or v.Transparency < 1 then
                v1053 = false;
                break;
            end;
        elseif v:IsA("Decal") or v:IsA("Texture") then
            if v.Transparency < 1 then
                v1053 = false;
                break;
            end;
        elseif not u1049[v.ClassName] then
            v1053 = false;
            break;
        end;
    end;

    u1050[p1051] = v1053;

    return v1053 or nil;
end;

local function seekIdleInfo(p1059, p1060, p1061) -- Line: 3159
    -- upvalues: seekScan (copy)
    local seekT = p1060.seekT;

    if seekT == nil or (p1059.time or 0) >= seekT - 0.001 then
        return nil;
    end;

    if p1059.fxEmit ~= "Rate" and p1059.fxEmit ~= "Iterate" then
        local fxTimeScaleTrack = p1059.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1062;

        if fxTimeScaleTrack then
            v1062 = true;
        else
            local v1063 = tonumber(p1059.fxTimeScale);

            if v1063 == nil then
                v1062 = false;
            else
                v1062 = math.abs(v1063 - 1) > 0.0001;
            end;
        end;

        if not v1062 then
            local v1064 = p1060.localOf and p1060.localOf(p1059);

            if type(v1064) ~= "number" or v1064 <= 0 then
                return nil;
            end;

            local v1065 = seekScan(p1061);

            if not v1065 then
                return nil;
            end;

            for _, v in ipairs(v1065.ems) do
                local v1066 = v[1] - v1064;

                if v1066 >= -0.001 or v[2] > 0 and v1066 + v[2] > 0.001 then
                    return nil;
                end;
            end;

            return v1065;
        end;
    end;

    return nil;
end;

function u815.start(u1067, u1068, u1069) -- Line: 3174
    -- upvalues: warnOnce (copy), u815 (copy), seekIdleInfo (copy), blockWorldCF (copy), u47 (copy), u1041 (copy), u1042 (ref), queueReady (copy), fbcStamp (copy), applyFxScale (copy), groundSample (copy), u218 (copy), RunService (copy), HttpService (copy), seekScan (copy), tsWarp (copy), beamFXAuthored (copy), collectCard (copy), writeBeam (copy), applyBeamFX (copy), writeTrail (copy), applyTrailFX (copy), applyGroundFX (copy), u80 (copy), attachIntoRef (copy)
    local assets = u1069.assets;
    local u1070 = u1067.assetKey or u1067.itemId and "item_" .. u1067.itemId;

    if u1070 then
        if assets then
            assets = assets:FindFirstChild(u1070);
        end;
    else
        assets = u1070;
    end;

    if not assets then
        warnOnce(u1069, "asset:" .. tostring(u1070), function() -- Line: 3179
            -- upvalues: u1070 (copy), u1067 (copy)
            return ("no asset \'%s\' for block \'%s\'"):format(tostring(u1070), (tostring(u1067.customName or u1067.name)));
        end);

        return nil;
    end;

    local v1071 = nil;
    local v1072 = u1069.preClone and u1069.preClone[u1067];

    if v1072 then
        u1069.preClone[u1067] = nil;

        if v1072.tpl == assets then
            v1071 = v1072;
        else
            u815.dropPrep(v1072);
        end;
    end;

    local v1073 = seekIdleInfo(u1067, u1069, assets);

    if v1073 then
        if v1071 then
            u815.dropPrep(v1071);
        end;

        if u1067.fxScaleRandom == true then
            local v1074 = tonumber(u1067.fxScaleMin);
            local v1075 = (v1074 == nil or not v1074) and 0.8 or v1074;
            local v1076 = tonumber(u1067.fxScaleMax);
            local v1077 = (v1076 == nil or not v1076) and 1.2 or v1076;
            u1069.rng:NextNumber(math.min(v1075, v1077), (math.max(v1075, v1077)));
        end;

        pcall(blockWorldCF, u1067, u1068, u1069, 0);
        local v1078 = {
            ghost = true,
            block = u1067
        };
        local v1079 = tonumber(u1067.duration);
        v1078.dur = math.max((v1079 == nil or not v1079) and 1 or v1079, 0.05);
        v1078.linger = math.max(v1073.partLife, v1073.durTail);
        v1078.lingerR = v1073.partLife;

        return v1078;
    end;

    local v1080 = tonumber(u1067.fxScale);
    local v1081 = (v1080 == nil or not v1080) and 1 or v1080;
    local v1082 = nil;

    if u1067.fxScaleRandom == true then
        local v1083 = tonumber(u1067.fxScaleMin);
        local v1084 = (v1083 == nil or not v1083) and 0.8 or v1083;
        local v1085 = tonumber(u1067.fxScaleMax);
        local v1086 = (v1085 == nil or not v1085) and 1.2 or v1085;
        v1081 = u1069.rng:NextNumber(math.min(v1084, v1086), (math.max(v1084, v1086)));
    else
        local fxScaleTrack = u1067.fxScaleTrack;

        if type(fxScaleTrack) == "table" and (fxScaleTrack.animated and (type(fxScaleTrack.keyframes) == "table" and #fxScaleTrack.keyframes > 0)) then
            local v1087 = u47.eval(fxScaleTrack, 0);
            local v1088 = tonumber(v1087);

            if v1088 == nil or not v1088 then
                v1082 = fxScaleTrack;
            else
                v1082 = fxScaleTrack;
                v1081 = v1088;
            end;
        end;
    end;

    local v1089 = u1069.scale or 1;

    if v1071 and (v1071.scaleS ~= nil and v1071.scaleS ~= v1081 * v1089) then
        u815.dropPrep(v1071);
        v1071 = nil;
    end;

    if not v1071 then
        v1071 = u1041[assets];

        if v1071 then
            u1041[assets] = nil;
            u1042 = u1042 - 1;
        end;

        queueReady(assets);
    end;

    local v1090 = v1071 or u815.prep(assets, u1067, u1069, true);
    local model = v1090.model;
    model.Name = tostring(u1067.customName or u1067.name);

    if not v1090.stamped then
        fbcStamp(model, u1067);
    end;

    local u1091 = {
        burst = nil,
        continuous = nil,
        partLife = 0,
        attached = nil,
        block = u1067,
        model = model,
        meshRT = v1090.meshRT,
        fired = {},
        startT = u1067.time or 0
    };
    local v1092 = tonumber(u1067.duration);
    u1091.dur = math.max((v1092 == nil or not v1092) and 1 or v1092, 0.05);
    u1091.scaleTrack = v1082;
    u1091.fxBase = v1081;
    u1091.castS = v1089;
    u1091.appliedScale = v1090.appliedScale;
    u1091.baseSize = v1090.baseSize;
    local v1093 = applyFxScale(u1091, v1081 * u1091.castS);
    local continuous = v1090.continuous;
    local partLife = v1090.partLife;
    local durTail = v1090.durTail;
    u1091.burst = v1090.burst;
    u1091.continuous = continuous;
    u1091.partLife = partLife;
    u1091.durTail = durTail;

    function u1091.meshRT.groundSampler(p1094) -- Line: 3256
        -- upvalues: groundSample (ref), u1068 (copy), u1069 (copy), u1067 (copy)
        return groundSample(p1094, u1068, u1069, u1067);
    end;

    u1091.meshLife = v1090.meshLife;

    if v1090.fxtDone and not v1093 then
        u1091.fxtEnd = v1090.fxtEnd;
    else
        if v1090.fxtDone then
            u218.forget(model);
        end;

        local v1095;

        if u218.has(model) then
            v1095 = u218.maxEnd(model) or nil;
        else
            v1095 = nil;
        end;

        u1091.fxtEnd = v1095;
    end;

    if u1091.fxtEnd and (u218.hasScr(model) and RunService:IsClient()) then
        u1091.scrBind = "VFXCoreScr_" .. HttpService:GenerateGUID(false);
        pcall(function() -- Line: 3266
            -- upvalues: RunService (ref), u1091 (copy), u218 (ref)
            RunService:BindToRenderStep(u1091.scrBind, Enum.RenderPriority.Last.Value + 2, function() -- Line: 3267
                -- upvalues: u1091 (ref), u218 (ref), RunService (ref)
                if u1091.model and u1091.model.Parent then
                    u218.applyScr(u1091.model, u1091.lastWT or 0);

                    return;
                end;

                if u1091.scrBind then
                    local scrBind = u1091.scrBind;
                    u1091.scrBind = nil;
                    pcall(function() -- Line: 3273
                        -- upvalues: RunService (ref), scrBind (copy)
                        RunService:UnbindFromRenderStep(scrBind);
                    end);
                end;
            end);
        end);
    end;

    if not v1090.rateT then
        u1091.meshEnd = math.max(u1091.meshLife, 0.05) + 0.1;
    end;

    local fxTimeScaleTrack = u1067.fxTimeScaleTrack;

    if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
        fxTimeScaleTrack = nil;
    end;

    local v1096;

    if fxTimeScaleTrack then
        v1096 = true;
    else
        local v1097 = tonumber(u1067.fxTimeScale);

        if v1097 == nil then
            v1096 = false;
        else
            v1096 = math.abs(v1097 - 1) > 0.0001;
        end;
    end;

    u1091.tsOn = v1096;

    if u1067.fxEmit ~= "Rate" and u1067.fxEmit ~= "Iterate" then
        local fxTimeScaleTrack2 = u1067.fxTimeScaleTrack;

        if type(fxTimeScaleTrack2) ~= "table" or (fxTimeScaleTrack2.animated ~= true or (type(fxTimeScaleTrack2.keyframes) ~= "table" or #fxTimeScaleTrack2.keyframes <= 0)) then
            fxTimeScaleTrack2 = nil;
        end;

        if not fxTimeScaleTrack2 then
            local v1098 = seekScan(assets);

            if v1098 and v1098.lifeEnd < (1 / 0) then
                local v1099;

                if u1091.tsOn then
                    local v1100 = tonumber(u1067.fxTimeScale) or 1;
                    v1099 = math.max(v1100, 0) or 1;
                else
                    v1099 = 1;
                end;

                if v1099 > 0.001 then
                    u1091.lifeEndRel = v1098.lifeEnd / v1099;
                    u1091.lifeTs = u1091.tsOn or nil;
                end;
            end;
        end;
    end;

    u1091.cDur = u1091.tsOn and tsWarp(u1091, u1067, u1091.dur) or u1091.dur;

    if beamFXAuthored(u1067) or u1091.tsOn then
        u1091.beams = collectCard(model, "Beam", function(p1101) -- Line: 2949
            return {
                inst = p1101,
                t = p1101.Transparency,
                s = p1101.TextureSpeed
            };
        end, writeBeam);
        applyBeamFX(u1091, 0);
    end;

    local v1102;

    if u1067.fxTrailTransparency == nil then
        local fxTrailTransparencyTrack = u1067.fxTrailTransparencyTrack;

        if type(fxTrailTransparencyTrack) == "table" then
            v1102 = fxTrailTransparencyTrack.animated;

            if v1102 then
                if type(fxTrailTransparencyTrack.keyframes) == "table" then
                    v1102 = #fxTrailTransparencyTrack.keyframes > 0;
                else
                    v1102 = false;
                end;
            end;
        else
            v1102 = false;
        end;
    else
        v1102 = true;
    end;

    if v1102 then
        u1091.trails = collectCard(model, "Trail", function(p1103) -- Line: 2955
            return {
                inst = p1103,
                t = p1103.Transparency
            };
        end, writeTrail);
        applyTrailFX(u1091, 0);
    end;

    local v1104 = blockWorldCF(u1067, u1068, u1069, 0);
    model:PivotTo(v1104);

    if u1067.fxSurfAccel == true then
        local UpVector = v1104.UpVector;
        local v1105 = (Vector3.new(0, 1, 0)):Dot(UpVector);

        if v1105 < 0.9999 then
            local v1106 = v1105 < -0.9999 and CFrame.fromAxisAngle(Vector3.new(1, 0, 0), 3.141592653589793);

            if not v1106 then
                local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
                local Unit = (Vector3.new(0, 1, 0)):Cross(UpVector).Unit;
                local math_clamp_ret = math.clamp(v1105, -1, 1);
                v1106 = CFrame_fromAxisAngle(Unit, (math.acos(math_clamp_ret)));
            end;

            for _, descendant in ipairs(model:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Acceleration = v1106:VectorToWorldSpace(descendant.Acceleration);
                end;
            end;
        end;
    end;

    model.Parent = u1069.container;
    local v1107 = applyGroundFX(model, u1068, u1069, u1067);

    for _, descendant in ipairs(model:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and (descendant:GetAttribute("TakeGroundColor") == true and descendant:GetAttribute("GroundBlocked") ~= true) then
            u1091.groundLive = true;
            break;
        end;
    end;

    if v1107 then
        local v1108 = {};

        for _, v in ipairs(u1091.burst) do
            if not v1107[v.em] then
                v1108[#v1108 + 1] = v;
            end;
        end;

        u1091.burst = v1108;
        local v1109 = {};

        for _, v in ipairs(u1091.continuous) do
            if not v1107[v] then
                v1109[#v1109 + 1] = v;
            end;
        end;

        u1091.continuous = v1109;
    end;

    for _, v in ipairs(u1091.burst) do
        if v.dur > 0 then
            u1091.timed = u1091.timed or {};
            u1091.timed[#u1091.timed + 1] = v;
        end;
    end;

    if u1067.fxAttach == true then
        local v1110 = u80.resolve(u1067, u1068, u1069);

        if v1110 and v1110:IsA("BasePart") then
            u1091.attached = attachIntoRef(model, v1110);
        end;
    end;

    if u1069.applyParticleTimeScale and (u1069.paused or math.abs(u1069.speed - 1) > 0.001) then
        u1069.applyParticleTimeScale();
    end;

    return u1091;
end;

local function rateFireTimes(u1111, u1112) -- Line: 3364
    -- upvalues: u47 (copy), tsWarp (copy)
    if u1111.fireTimes ~= nil then
        return u1111.fireTimes or nil;
    end;

    local fxRateTrack = u1112.fxRateTrack;

    if not (fxRateTrack and (fxRateTrack.animated and (type(fxRateTrack.keyframes) == "table" and #fxRateTrack.keyframes > 0))) then
        u1111.fireTimes = false;

        return nil;
    end;

    local math_max_ret = math.max(u1111.dur or 1, 0);
    local v1113 = u1111.tsOn and true or false;
    local __fireT = u1112.__fireT;

    if __fireT and (__fireT.dur == math_max_ret and __fireT.ts == v1113) then
        u1111.fireTimes = __fireT.times;

        return __fireT.times;
    end;

    local function rateAt(p1114) -- Line: 3380
        -- upvalues: u47 (ref), fxRateTrack (copy), u1111 (copy), u1112 (copy)
        local v1115 = tonumber(u47.eval(fxRateTrack, p1114)) or 0;
        local math_max_ret2 = math.max(v1115, 0);
        local v1116;

        if u1111.tsOn then
            local v1117 = u1112;
            local fxTimeScaleTrack = v1117.fxTimeScaleTrack;

            if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
                fxTimeScaleTrack = nil;
            end;

            local v1118;

            if fxTimeScaleTrack then
                local v1119 = tonumber(u47.eval(fxTimeScaleTrack, p1114)) or 1;
                v1118 = math.max(v1119, 0);
            else
                local v1120 = tonumber(v1117.fxTimeScale) or 1;
                v1118 = math.max(v1120, 0);
            end;

            v1116 = v1118 or 1;
        else
            v1116 = 1;
        end;

        return math_max_ret2 * v1116;
    end;

    local v1121 = { 0 };
    local math_max_ret2 = math.max(math_max_ret / 4000, 0.0005);
    local math_min_ret = math.min(math_max_ret2, 0.0020833333333333333);
    local v1122 = 0;
    local v1123 = 0;
    local v1124 = tonumber(u47.eval(fxRateTrack, 0)) or 0;
    local math_max_ret3 = math.max(v1124, 0);
    local v1125;

    if u1111.tsOn then
        local fxTimeScaleTrack = u1112.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1126;

        if fxTimeScaleTrack then
            local v1127 = tonumber(u47.eval(fxTimeScaleTrack, 0)) or 1;
            v1126 = math.max(v1127, 0);
        else
            local v1128 = tonumber(u1112.fxTimeScale) or 1;
            v1126 = math.max(v1128, 0);
        end;

        v1125 = v1126 or 1;
    else
        v1125 = 1;
    end;

    local v1129 = math_max_ret3 * v1125;
    local v1130 = 1;

    while v1123 < math_max_ret - 1e-9 and #v1121 < 2000 do
        local math_min_ret2 = math.min(v1123 + math_min_ret, math_max_ret);
        local v1131 = tonumber(u47.eval(fxRateTrack, math_min_ret2)) or 0;
        local math_max_ret4 = math.max(v1131, 0);
        local v1132;

        if u1111.tsOn then
            local fxTimeScaleTrack = u1112.fxTimeScaleTrack;

            if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
                fxTimeScaleTrack = nil;
            end;

            local v1133;

            if fxTimeScaleTrack then
                local v1134 = tonumber(u47.eval(fxTimeScaleTrack, math_min_ret2)) or 1;
                v1133 = math.max(v1134, 0);
            else
                local v1135 = tonumber(u1112.fxTimeScale) or 1;
                v1133 = math.max(v1135, 0);
            end;

            v1132 = v1133 or 1;
        else
            v1132 = 1;
        end;

        local v1136 = math_max_ret4 * v1132;
        local v1137 = (v1129 + v1136) * 0.5 * (math_min_ret2 - v1123);

        while v1137 > 1e-12 and (v1122 + v1137 >= v1130 - 1e-9 and #v1121 < 2000) do
            v1121[#v1121 + 1] = v1123 + (math_min_ret2 - v1123) * math.clamp((v1130 - v1122) / v1137, 0, 1);
            v1130 = v1130 + 1;
        end;

        v1122 = v1122 + v1137;
        v1129 = v1136;
        v1123 = math_min_ret2;
    end;

    if u1111.tsOn then
        for i = 1, #v1121 do
            v1121[i] = tsWarp(u1111, u1112, v1121[i]);
            local _ = i;
        end;
    end;

    u1111.fireTimes = v1121;
    u1112.__fireT = {
        dur = math_max_ret,
        ts = v1113,
        times = v1121
    };

    return v1121;
end;

function u815.rescaleAttached(p1138, u1139) -- Line: 3405
    if not (p1138.attached and (u1139 ~= 1 and (u1139 == u1139 and u1139 > 0))) then
        return;
    end;

    local tsComp = p1138.tsComp;

    for _, v in ipairs(p1138.attached) do
        local Descendants = v:GetDescendants();
        table.insert(Descendants, 1, v);

        for _, v2 in ipairs(Descendants) do
            if v2:IsA("ParticleEmitter") then
                pcall(function() -- Line: 3413
                    -- upvalues: v2 (copy), u1139 (copy), tsComp (copy)
                    local v1140 = {};

                    for _, v3 in ipairs(v2.Size.Keypoints) do
                        v1140[#v1140 + 1] = NumberSequenceKeypoint.new(v3.Time, v3.Value * u1139, v3.Envelope * u1139);
                    end;

                    v2.Size = NumberSequence.new(v1140);
                    v2.Speed = NumberRange.new(v2.Speed.Min * u1139, v2.Speed.Max * u1139);
                    v2.Acceleration = v2.Acceleration * u1139;
                    local v1141 = tsComp and tsComp[v2];

                    if v1141 then
                        v1141.speed = NumberRange.new(v1141.speed.Min * u1139, v1141.speed.Max * u1139);
                        v1141.accel = v1141.accel * u1139;
                    end;
                end);
            elseif v2:IsA("Attachment") then
                pcall(function() -- Line: 3428
                    -- upvalues: v2 (copy), u1139 (copy)
                    v2.Position = v2.Position * u1139;
                end);
            end;
        end;
    end;
end;

function u815.frame(u1142, p1143, p1144, p1145) -- Line: 3434
    -- upvalues: u47 (copy), blockWorldCF (copy), retintGroundEmitters (copy), applyFxScale (copy), u815 (copy), tsWarp (copy), tsGovernParticles (copy), rateFireTimes (copy), collectCard (copy), writeBeam (copy), writeTrail (copy), relFadeContent (copy), tsUnwarp (copy), burstsDue (copy), emitCount (copy), applyBeamFX (copy), applyTrailFX (copy), u448 (copy), u218 (copy)
    if u1142.ghost then
        local release = p1144.release;

        if release and not u1142.relLocal then
            u1142.relLocal = p1145;
        end;

        if u1142.dur + u1142.linger + 0.1 < p1145 then
            return false;
        end;

        return not (release and (u1142.relLocal and (p1145 - u1142.relLocal > u1142.lingerR + 0.1 and release.k <= 0)));
    end;

    local block = u1142.block;
    local v1146;

    if p1145 >= 0 then
        v1146 = p1145 <= u1142.dur;
    else
        v1146 = false;
    end;

    u1142.nowLocal = p1145;

    if u1142.retired then
        local v1147 = {};

        for _, v in ipairs(u1142.retired) do
            if v.at < p1145 then
                pcall(function() -- Line: 3449
                    -- upvalues: v (copy)
                    v.em:Destroy();
                end);
            else
                v1147[#v1147 + 1] = v;
            end;
        end;

        u1142.retired = #v1147 > 0 and v1147 and v1147 or nil;
    end;

    local v1148 = true;
    local fxEnabledTrack = block.fxEnabledTrack;
    local v1149;

    if fxEnabledTrack and fxEnabledTrack.animated then
        v1149 = tonumber(u47.step(fxEnabledTrack, p1145));
    else
        v1149 = nil;
    end;

    if v1149 == nil then
        v1149 = tonumber(block.fxEnabled);
    end;

    if v1149 ~= nil then
        v1148 = v1149 >= 0.5;
    end;

    if v1146 and not u1142.attachedOnly then
        local u1150 = blockWorldCF(block, p1143, p1144, p1145);

        if u1150 ~= u1142.lastCF then
            u1142.lastCF = u1150;
            pcall(function() -- Line: 3475
                -- upvalues: u1142 (copy), u1150 (copy)
                u1142.model:PivotTo(u1150);
            end);

            if u1142.groundLive and os.clock() - (u1142.lastGroundT or 0) >= 0.1 then
                u1142.lastGroundT = os.clock();
                pcall(retintGroundEmitters, u1142, p1143, p1144, block);
            end;
        end;
    end;

    local v1151 = p1144.scale or 1;

    if u1142.scaleTrack then
        if v1151 == 1 then
            applyFxScale(u1142, u47.eval(u1142.scaleTrack, p1145));
        else
            local v1152 = tonumber(u47.eval(u1142.scaleTrack, p1145));

            if v1152 then
                applyFxScale(u1142, v1152 * v1151);
            end;
        end;
    elseif u1142.castS ~= v1151 then
        applyFxScale(u1142, u1142.fxBase * v1151);
    end;

    if u1142.castS ~= v1151 then
        u815.rescaleAttached(u1142, v1151 / u1142.castS);
        u1142.castS = v1151;
    end;

    local v1153;

    if u1142.tsOn then
        v1153 = tsWarp(u1142, block, p1145) or p1145;
    else
        v1153 = p1145;
    end;

    local v1154 = u1142.cDur or u1142.dur;

    if u1142.tsOn then
        local fxTimeScaleTrack = block.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1155;

        if fxTimeScaleTrack then
            local v1156 = tonumber(u47.eval(fxTimeScaleTrack, p1145)) or 1;
            v1155 = math.max(v1156, 0);
        else
            local v1157 = tonumber(block.fxTimeScale) or 1;
            v1155 = math.max(v1157, 0);
        end;

        tsGovernParticles(u1142, p1144, v1155);
    end;

    local u1158 = 0;
    local v1159 = 0;
    local u1160 = nil;
    local u1161 = nil;
    local fxEmit = block.fxEmit;

    if fxEmit == "Rate" then
        u1161 = rateFireTimes(u1142, block);

        if u1161 then
            local math_max_ret = math.max(v1153, 0);
            local v1162 = #u1161;
            local v1163 = 1;

            while v1163 < v1162 do
                local v1164 = (v1163 + v1162 + 1) // 2;

                if u1161[v1164] <= math_max_ret + 1e-9 then
                    v1163 = v1164;
                else
                    v1162 = v1164 - 1;
                end;
            end;

            v1159 = v1163 - 1;
            u1158 = u1161[v1163];
        else
            local v1165 = tonumber(block.fxRate);
            local math_max_ret = math.max((v1165 == nil or not v1165) and 2 or v1165, 0.05);
            u1160 = 1 / math_max_ret;
            local v1166 = math.max(v1153, 0) / u1160;
            local math_floor_ret = math.floor(v1166);
            local math_floor_ret2 = math.floor(v1154 * math_max_ret + 1e-6);
            v1159 = math.clamp(math_floor_ret, 0, math_floor_ret2);
            u1158 = v1159 * u1160;
        end;
    elseif fxEmit == "Iterate" then
        local v1167 = tonumber(block.fxIterInterval);
        u1160 = math.max((v1167 == nil or not v1167) and 0.5 or v1167, 0.05);
        local v1168 = tonumber(block.fxIterCount);
        local math_floor_ret = math.floor((v1168 == nil or not v1168) and 3 or v1168);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, 50);
        local v1169 = math.max(v1153, 0) / u1160;
        local math_floor_ret2 = math.floor(v1169);
        v1159 = math.clamp(math_floor_ret2, 0, math_clamp_ret - 1);
        u1158 = v1159 * u1160;
    end;

    local v1170 = v1153 - u1158;

    local function fireStart(p1171) -- Line: 3540
        -- upvalues: u1161 (ref), u1158 (ref), u1160 (ref)
        if u1161 then
            return u1161[p1171 + 1] or u1158;
        end;

        return p1171 * (u1160 or 0);
    end;

    local release = p1144.release;

    if release and not u1142.relW then
        u1142.relW = v1153;
        u1142.relLocal = p1145;
        u1142.pendEmit = nil;

        if not u1142.beams then
            u1142.beams = collectCard(u1142.model, "Beam", function(p1172) -- Line: 2949
                return {
                    inst = p1172,
                    t = p1172.Transparency,
                    s = p1172.TextureSpeed
                };
            end, writeBeam);
        end;

        if not u1142.trails then
            u1142.trails = collectCard(u1142.model, "Trail", function(p1173) -- Line: 2955
                return {
                    inst = p1173,
                    t = p1173.Transparency
                };
            end, writeTrail);
        end;
    end;

    if release then
        u1142.relK = release.k;
        relFadeContent(u1142, { u1142.model, table.unpack(u1142.attached or {}) }, release.k, true);
    end;

    local v1174;

    if v1146 and (v1148 and (v1170 >= 0 and not release)) then
        local lastFrameT = u1142.lastFrameT;
        local lastFrameW = u1142.lastFrameW;

        if lastFrameT == nil or (lastFrameW == nil or (lastFrameT > p1145 or p1145 - lastFrameT >= 0.25)) then
            v1174 = v1159;
        else
            v1174 = v1159;

            while v1159 > 0 and v1174 - v1159 < 60 do
                local v1175 = v1159 - 1;
                local v1176;

                if u1161 then
                    v1176 = u1161[v1175 + 1] or u1158;
                else
                    v1176 = v1175 * (u1160 or 0);
                end;

                if lastFrameW >= v1176 then
                    break;
                end;

                v1159 = v1159 - 1;
            end;
        end;

        for i = v1159, v1174 do
            local v1177;

            if u1142.fired[i] then
                v1177 = i;
            else
                u1142.fired[i] = true;

                if not u1142.fireLocal then
                    u1142.fireLocal = p1145;
                    u1142.fireSF = (p1144.speed or 1) * (p1144.freeze or 1);
                end;

                local v1178;

                if u1161 then
                    v1178 = u1161[i + 1] or u1158;
                else
                    v1178 = i * (u1160 or 0);
                end;

                local v1179 = block.time or 0;
                local v1180;

                if u1142.tsOn then
                    v1180 = tsUnwarp(u1142, block, v1178) or v1178;
                else
                    v1180 = v1178;
                end;

                v1177 = i;

                for _, v in ipairs((burstsDue(u1142, p1144, v1179 + v1180, v1153 - v1178))) do
                    local e = v.e;

                    if v.delay > 0 then
                        local v1181 = v1178 + e.delay;
                        u1142.pendEmit = u1142.pendEmit or {};
                        local pendEmit = u1142.pendEmit;
                        local v1182 = #u1142.pendEmit + 1;
                        local v1183 = {
                            e = e,
                            at = v1181
                        };
                        local v1184 = block.time or 0;

                        if u1142.tsOn then
                            v1181 = tsUnwarp(u1142, block, v1181) or v1181;
                        end;

                        v1183.abs = v1184 + v1181;
                        pendEmit[v1182] = v1183;
                    else
                        if not v.noBurst then
                            e.em:Emit((emitCount(e.count, p1144)));
                        end;

                        if e.dur > 0 then
                            e.winEnd = math.max(e.winEnd or (-1 / 0), v1178 + e.delay + e.dur);
                        end;
                    end;
                end;
            end;
        end;
    else
        v1174 = v1159;
    end;

    u1142.lastFrameT = p1145;
    u1142.lastFrameW = v1153;

    if u1142.pendEmit and #u1142.pendEmit > 0 then
        local v1185 = {};

        for _, v in ipairs(u1142.pendEmit) do
            if p1144.seekT == nil or v.abs >= p1144.seekT - 0.002 then
                if v.at - 0.0001 <= v1153 then
                    if v.e.em.Parent then
                        v.e.em:Emit((emitCount(v.e.count, p1144)));
                    end;

                    if v.e.dur > 0 then
                        v.e.winEnd = math.max(v.e.winEnd or (-1 / 0), v.at + v.e.dur);
                    end;
                else
                    v1185[#v1185 + 1] = v;
                end;
            elseif v.e.dur > 0 then
                v.e.winEnd = math.max(v.e.winEnd or (-1 / 0), v.at + v.e.dur);
            end;
        end;

        u1142.pendEmit = v1185;
    end;

    if v1146 then
        if v1148 then
            v1146 = not release;
        else
            v1146 = v1148;
        end;
    end;

    if u1142.contOn ~= v1146 then
        u1142.contOn = v1146;

        for _, v in ipairs(u1142.continuous) do
            v.Enabled = v1146;
        end;
    end;

    if u1142.timed then
        for _, v in ipairs(u1142.timed) do
            local v1186 = v1148 and not release;

            if v1186 then
                if v.winEnd == nil then
                    v1186 = false;
                else
                    v1186 = v1153 < v.winEnd - 0.0001;
                end;
            end;

            if v.on ~= v1186 then
                v.on = v1186;

                if v.em.Parent then
                    v.em.Enabled = v1186;
                end;
            end;
        end;
    end;

    if u1142.beams then
        applyBeamFX(u1142, p1145);
    end;

    if u1142.trails then
        applyTrailFX(u1142, p1145);
    end;

    if u1142.meshRT and (#u1142.meshRT.templates > 0 and (not u1142.meshDone or (u1160 or (u1161 or math.max(v1170, 0) <= u1142.meshEnd)))) then
        local meshRT = u1142.meshRT;
        local v1187;

        if u1142.model:IsA("Model") then
            local success, result = pcall(function() -- Line: 2412
                -- upvalues: u1142 (copy)
                return u1142.model:GetScale();
            end);
            v1187 = success and result and result or 1;
        else
            v1187 = u1142.appliedScale or 1;
        end;

        meshRT.fxS = v1187;
        local v1188 = u1142.lastCF or u1142.model:GetPivot();
        local v1189;

        if u1160 or u1161 then
            local v1190 = (u1142.meshLife or 1) + 0.05;
            v1189 = {};

            for i = math.max(0, v1174 - 60), v1174 do
                local v1191;

                if u1161 then
                    v1191 = u1161[i + 1] or u1158;
                else
                    v1191 = i * (u1160 or 0);
                end;

                local v1192;

                if u1161 then
                    v1192 = u1161[i + 2];
                else
                    v1192 = v1191 + u1160;
                end;

                local math_min_ret = math.min((v1192 or v1154) - v1191, v1154 - v1191);
                local math_max_ret = math.max(math_min_ret, 0);
                local v1193 = v1153 - v1191;
                local v1194;

                if v1193 >= 0 and (v1193 <= v1190 + math_max_ret and (not u1142.relW or u1142.relW + 1e-6 >= v1191)) then
                    local v1195 = {
                        idx = i,
                        t = v1193,
                        durF = math_max_ret
                    };
                    local v1196;

                    if u1142.relW then
                        v1196 = u1142.relW - v1191 or nil;
                    else
                        v1196 = nil;
                    end;

                    v1195.cap = v1196;
                    v1189[#v1189 + 1] = v1195;
                    v1194 = i;
                else
                    v1194 = i;
                end;
            end;
        else
            v1189 = nil;
        end;

        u448.frame(u1142.meshRT, u1142.model, v1188, math.max(v1170, 0), v1154, v1189, u1142.relW);
        local v1197 = not v1189;

        if v1197 then
            if u1142.meshEnd == nil then
                v1197 = false;
            else
                v1197 = math.max(v1170, 0) > u1142.meshEnd;
            end;
        end;

        if v1197 then
            for _, v in pairs(u1142.meshRT.slots) do
                if next(v) then
                    v1197 = false;
                    break;
                end;
            end;
        end;

        u1142.meshDone = v1197;
    end;

    if u1142.fxtEnd then
        u1142.lastWT = v1153;
        local apply = u218.apply;
        local model = u1142.model;
        local v1198 = {};
        local v1199;

        if u1142.model:IsA("Model") then
            local success, result = pcall(function() -- Line: 2412
                -- upvalues: u1142 (copy)
                return u1142.model:GetScale();
            end);
            v1199 = success and result and result or 1;
        else
            v1199 = u1142.appliedScale or 1;
        end;

        v1198.s = v1199;
        local v1200;

        if u1142.beams then
            v1200 = u1142.beams.g or nil;
        else
            v1200 = nil;
        end;

        v1198.g = v1200;
        local v1201;

        if u1142.beams then
            v1201 = u1142.beams.m or nil;
        else
            v1201 = nil;
        end;

        v1198.m = v1201;
        local v1202;

        if u1142.trails then
            v1202 = u1142.trails.g or nil;
        else
            v1202 = nil;
        end;

        v1198.tg = v1202;
        apply(model, v1153, v1198);
    end;

    if u1142.lifeEndRel and u1142.fireLocal then
        if u1142.lifeTs and math.abs((p1144.speed or 1) * (p1144.freeze or 1) - u1142.fireSF) > 1e-6 then
            u1142.lifeEndRel = nil;
        elseif u1142.fireLocal + u1142.lifeEndRel * 1.02 + 0.25 < p1145 then
            return false;
        end;
    end;

    local math_max_ret = math.max(u1142.partLife or 0, u1142.meshLife or 0, u1142.durTail or 0);

    if u1142.tsOn then
        local dur = u1142.dur;
        local fxTimeScaleTrack = block.fxTimeScaleTrack;

        if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
            fxTimeScaleTrack = nil;
        end;

        local v1203;

        if fxTimeScaleTrack then
            local v1204 = tonumber(u47.eval(fxTimeScaleTrack, dur)) or 1;
            v1203 = math.max(v1204, 0);
        else
            local v1205 = tonumber(block.fxTimeScale) or 1;
            v1203 = math.max(v1205, 0);
        end;

        math_max_ret = math_max_ret / math.max(v1203, 0.1);
    end;

    if u1142.dur + math_max_ret + 0.1 < p1145 and (not u1142.fxtEnd or v1153 > u1142.fxtEnd + 0.1) then
        return false;
    end;

    if release and u1142.relLocal then
        local math_max_ret2 = math.max(u1142.partLife or 0, u1142.meshLife or 0);

        if u1142.tsOn then
            local fxTimeScaleTrack = block.fxTimeScaleTrack;

            if type(fxTimeScaleTrack) ~= "table" or (fxTimeScaleTrack.animated ~= true or (type(fxTimeScaleTrack.keyframes) ~= "table" or #fxTimeScaleTrack.keyframes <= 0)) then
                fxTimeScaleTrack = nil;
            end;

            local v1206;

            if fxTimeScaleTrack then
                local v1207 = tonumber(u47.eval(fxTimeScaleTrack, p1145)) or 1;
                v1206 = math.max(v1207, 0);
            else
                local v1208 = tonumber(block.fxTimeScale) or 1;
                v1206 = math.max(v1208, 0);
            end;

            math_max_ret2 = math_max_ret2 / math.max(v1206, 0.1);
        end;

        if p1145 - u1142.relLocal > math_max_ret2 + 0.1 and release.k <= 0 then
            return false;
        end;
    end;

    return true;
end;

function u815.persistOut(p1209, p1210) -- Line: 3705
    local attached = p1209.attached;

    if not attached or #attached == 0 then
        return;
    end;

    local v1211 = 0;

    for _, v in ipairs(attached) do
        local Descendants = v:GetDescendants();
        table.insert(Descendants, 1, v);

        for _, v2 in ipairs(Descendants) do
            if v2:IsA("ParticleEmitter") then
                local TimeScale = v2.TimeScale;

                if v2.Enabled or TimeScale <= 0.001 then
                    return;
                end;

                local v1212 = v2.Lifetime.Max / TimeScale;

                if v1211 < v1212 then
                    v1211 = v1212;
                end;
            end;
        end;
    end;

    local task_delay = task.delay;
    local v1213 = tonumber(p1210);
    task_delay(math.max(v1211 * 1.05 + 0.5, ((v1213 == nil or not v1213) and 0 or v1213) + 1.5), function() -- Line: 3721
        -- upvalues: attached (copy)
        for _, v in ipairs(attached) do
            pcall(function() -- Line: 3723
                -- upvalues: v (copy)
                v:Destroy();
            end);
        end;
    end);
end;

function u815.destroy(u1214) -- Line: 3728
    -- upvalues: RunService (copy), u448 (copy)
    if u1214.ghost then
        return;
    end;

    if u1214.scrBind then
        pcall(function() -- Line: 3731
            -- upvalues: RunService (ref), u1214 (copy)
            RunService:UnbindFromRenderStep(u1214.scrBind);
        end);
        u1214.scrBind = nil;
    end;

    u448.dropPool(u1214.meshRT);

    if u1214.attached then
        for _, v in ipairs(u1214.attached) do
            pcall(function() -- Line: 3737
                -- upvalues: v (copy)
                v:Destroy();
            end);
        end;
    end;

    pcall(function() -- Line: 3740
        -- upvalues: u1214 (copy)
        u1214.model:Destroy();
    end);
end;

local u1215 = {
    Spark = true,
    Ember = true,
    Shape = true,
    Bullet = true,
    Suction = true,
    Interval = true
};
local u1216 = {
    Spark = true,
    Bullet = true,
    Interval = true,
    Ember = true,
    Shape = true,
    Suction = true
};

local function mbBirths(p1217) -- Line: 3755
    -- upvalues: u47 (copy)
    if p1217.name == "Interval" then
        local v1218 = tonumber(p1217.ivLength);
        local math_max_ret = math.max((v1218 == nil or not v1218) and 100 or v1218, 0);
        local v1219 = tonumber(p1217.ivSpacing);
        local math_max_ret2 = math.max((v1219 == nil or not v1219) and 10 or v1219, 0.5);
        local v1220 = tonumber(p1217.ivSpeed);
        local math_max_ret3 = math.max((v1220 == nil or not v1220) and 0 or v1220, 0);
        local v1221 = math.floor(math_max_ret / math_max_ret2 + 1e-6) + 1;
        local v1222 = {};

        for i = 1, math.clamp(v1221, 1, 100) do
            v1222[i] = math_max_ret3 > 0 and ((i - 1) * math_max_ret2 / math_max_ret3 or 0) or 0;
            local _ = i;
        end;

        return v1222;
    end;

    if p1217.mbEmit ~= "Rate" then
        return nil;
    end;

    local v1223 = tonumber(p1217.duration);
    local math_max_ret = math.max((v1223 == nil or not v1223) and 1 or v1223, 0.05);
    local v1224 = {};
    local mbRateTrack = p1217.mbRateTrack;

    if mbRateTrack and mbRateTrack.animated then
        local v1225 = {};

        for i = 0, 24 do
            local v1226 = math_max_ret * i / 24;
            local mbRateTrack2 = p1217.mbRateTrack;
            local v1227;

            if mbRateTrack2 and mbRateTrack2.animated then
                v1227 = u47.eval(mbRateTrack2, v1226);

                if v1227 == nil then
                    v1227 = p1217.mbRate;
                end;
            else
                v1227 = p1217.mbRate;
            end;

            local v1228 = tonumber(v1227);
            v1225[i + 1] = math.clamp((v1228 == nil or not v1228) and 10 or v1228, 0, 60);
            local _ = i;
        end;

        local v1229 = math_max_ret / 240;
        local v1230 = 0;
        local v1231 = 0;

        while v1230 < math_max_ret and #v1224 < 60 do
            local v1232 = v1230 / math_max_ret * 24;
            local v1233 = math.floor(v1232) + 1;
            local math_clamp_ret = math.clamp(v1233, 1, 25);
            local math_min_ret = math.min(math_clamp_ret + 1, 25);
            v1231 = v1231 + (v1225[math_clamp_ret] + (v1225[math_min_ret] - v1225[math_clamp_ret]) * math.clamp(v1232 - (math_clamp_ret - 1), 0, 1)) * v1229;

            while v1231 >= 1 and #v1224 < 60 do
                v1224[#v1224 + 1] = v1230;
                v1231 = v1231 - 1;
            end;

            v1230 = v1230 + v1229;
        end;

        if #v1224 == 0 then
            v1224[1] = 0;

            return v1224;
        end;
    else
        local v1234 = tonumber(p1217.mbRate);
        local math_clamp_ret = math.clamp((v1234 == nil or not v1234) and 10 or v1234, 0.1, 60);
        local math_floor_ret = math.floor(math_max_ret * math_clamp_ret + 0.0001);

        for i = 1, math.clamp(math_floor_ret, 1, 60) do
            v1224[i] = (i - 1) / math_clamp_ret;
            local _ = i;
        end;
    end;

    return v1224;
end;

local function multiCount(p1235) -- Line: 3801
    -- upvalues: u1215 (copy), mbBirths (copy)
    if not u1215[p1235.name] then
        return nil, nil;
    end;

    local v1236 = mbBirths(p1235);

    if v1236 then
        return #v1236, v1236;
    end;

    if p1235.name == "Spark" then
        local v1237 = tonumber(p1235.mpCount);
        local math_floor_ret = math.floor((v1237 == nil or not v1237) and 5 or v1237);

        return math.clamp(math_floor_ret, 1, 20), nil;
    end;

    if p1235.name == "Bullet" then
        local v1238 = tonumber(p1235.buCount);
        local math_floor_ret = math.floor((v1238 == nil or not v1238) and 1 or v1238);

        return math.clamp(math_floor_ret, 1, 30), nil;
    end;

    if p1235.name == "Ember" then
        local v1239 = tonumber(p1235.emCount);
        local math_floor_ret = math.floor((v1239 == nil or not v1239) and 10 or v1239);

        return math.clamp(math_floor_ret, 1, 30), nil;
    end;

    if p1235.name == "Shape" then
        local v1240 = tonumber(p1235.shCount);
        local math_floor_ret = math.floor((v1240 == nil or not v1240) and 10 or v1240);

        return math.clamp(math_floor_ret, 1, 30), nil;
    end;

    if p1235.name ~= "Suction" then
        return nil, nil;
    end;

    local v1241 = tonumber(p1235.suCount);
    local math_floor_ret = math.floor((v1241 == nil or not v1241) and 12 or v1241);

    return math.clamp(math_floor_ret, 1, 30), nil;
end;

local function spiralBake(p1242, p1243) -- Line: 3825
    -- upvalues: u47 (copy)
    p1243.anchorCache = p1243.anchorCache or {};
    local v1244 = p1243.anchorCache[p1242];

    if v1244 then
        return v1244;
    end;

    local v1245 = tonumber(p1242.duration);
    local math_max_ret = math.max((v1245 == nil or not v1245) and 1 or v1245, 0.001);
    local v1246 = tonumber(p1242.moRevolutions);
    local v1247 = (v1246 == nil or not v1246) and 2 or v1246;
    local v1248 = p1242.moClockwise == false and 1 or -1;
    local v1249;

    if (p1242.moMode or "speed") == "revolutions" then
        v1249 = {
            mode = "revolutions",
            revs = v1247,
            dur = math_max_ret,
            sign = v1248
        };
    else
        local math_ceil_ret = math.ceil(math_max_ret * 60);
        local math_max_ret2 = math.max(math_ceil_ret, 1);
        local v1250 = math_max_ret / math_max_ret2;
        local v1251 = 0;
        local v1252 = { 0 };

        for i = 1, math_max_ret2 do
            local v1253 = (i - 0.5) * v1250;
            local moSpeedTrack = p1242.moSpeedTrack;
            local v1254;

            if moSpeedTrack and moSpeedTrack.animated then
                v1254 = u47.eval(moSpeedTrack, v1253);

                if v1254 == nil then
                    v1254 = p1242.moSpeed;
                end;
            else
                v1254 = p1242.moSpeed;
            end;

            local v1255 = tonumber(v1254);
            local moRadiusTrack = p1242.moRadiusTrack;
            local v1256;

            if moRadiusTrack and moRadiusTrack.animated then
                v1256 = u47.eval(moRadiusTrack, v1253);

                if v1256 == nil then
                    v1256 = p1242.moRadius;
                end;
            else
                v1256 = p1242.moRadius;
            end;

            local v1257 = tonumber(p1242.moRadiusStart);
            local v1258 = (v1257 == nil or not v1257) and 4 or v1257;
            local v1259 = tonumber(v1256);

            if v1259 == nil or not v1259 then
                v1259 = v1258;
            end;

            v1251 = v1251 + ((v1255 == nil or not v1255) and 10 or v1255) / math.max(v1259, 0.05) * v1250;
            v1252[i] = v1251;
            local _ = i;
        end;

        v1249 = {
            mode = "speed",
            angles = v1252,
            steps = math_max_ret2,
            h = v1250,
            dur = math_max_ret,
            sign = v1248
        };
    end;

    p1243.anchorCache[p1242] = v1249;

    return v1249;
end;

local function spiralAngleAt(p1260, p1261) -- Line: 3854
    if p1260.mode == "revolutions" then
        return p1261 * p1260.revs * 3.141592653589793 * 2 * p1260.sign;
    end;

    local v1262 = math.clamp(p1261, 0, 1) * p1260.dur / p1260.h;
    local math_floor_ret = math.floor(v1262);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, p1260.steps);
    local math_clamp_ret2 = math.clamp(math_clamp_ret + 1, 0, p1260.steps);

    return ((p1260.angles[math_clamp_ret] or 0) + ((p1260.angles[math_clamp_ret2] or (p1260.angles[math_clamp_ret] or 0)) - (p1260.angles[math_clamp_ret] or 0)) * (v1262 - math_clamp_ret)) * p1260.sign;
end;

u147 = function(u1263, p1264, u1265, p1266, p1267) -- Line: 3869
    -- upvalues: blockWorldCF (copy), u1216 (copy), u148 (ref), spiralBake (copy), u47 (copy), spiralAngleAt (copy)
    local v1268 = tonumber(u1263.duration);
    local math_max_ret = math.max((v1268 == nil or not v1268) and 1 or v1268, 0.001);
    local v1269 = p1266 - (u1263.time or 0);
    local u1270 = blockWorldCF(u1263, p1264, u1265, (math.clamp(v1269, 0, math_max_ret)));
    local math_clamp_ret = math.clamp(v1269 / math_max_ret, 0, 1);

    if u1216[u1263.name] then
        local v1271 = u148 and u148(u1263, p1264, u1265);

        if v1271 then
            v1271 = v1271.paths;
        end;

        if v1271 and #v1271 > 0 then
            local v1272 = tonumber(p1267);
            local math_floor_ret = math.floor((v1272 == nil or not v1272) and 1 or v1272);
            local v1273 = v1271[(math.max(math_floor_ret, 1) - 1) % #v1271 + 1];

            if v1273 and v1273.live then
                return v1273.liveCF or v1273.pv;
            end;

            local v1274;

            if v1273 then
                v1274 = v1273.snaps;
            else
                v1274 = v1273;
            end;

            if v1274 and #v1274 > 0 then
                local v1275 = math.clamp(v1269 - (v1273.birth or 0), 0, (#v1274 - 1) / 60) * 60 + 1;
                local math_floor_ret2 = math.floor(v1275);
                local math_clamp_ret2 = math.clamp(math_floor_ret2, 1, #v1274);
                local math_min_ret = math.min(math_clamp_ret2 + 1, #v1274);

                return v1274[math_clamp_ret2]:Lerp(v1274[math_min_ret], (math.clamp(v1275 - math_clamp_ret2, 0, 1)));
            end;
        end;

        return u1270;
    end;

    if u1263.name ~= "Spiral" then
        return u1270;
    end;

    local u1276 = spiralBake(u1263, u1265);
    local v1277 = tonumber(u1263.moHeightGain);
    local u1278 = (v1277 == nil or not v1277) and 0 or v1277;

    local function posAt(p1279) -- Line: 3901
        -- upvalues: u1263 (copy), math_max_ret (copy), u47 (ref), u1265 (copy), u1278 (copy), spiralAngleAt (ref), u1276 (copy), u1270 (copy)
        local v1280 = u1263;
        local v1281 = p1279 * math_max_ret;
        local moRadiusTrack = v1280.moRadiusTrack;
        local v1282;

        if moRadiusTrack and moRadiusTrack.animated then
            v1282 = u47.eval(moRadiusTrack, v1281);

            if v1282 == nil then
                v1282 = v1280.moRadius;
            end;
        else
            v1282 = v1280.moRadius;
        end;

        local v1283 = tonumber(u1263.moRadiusStart);
        local v1284 = (v1283 == nil or not v1283) and 4 or v1283;
        local v1285 = tonumber(v1282);

        if v1285 == nil or not v1285 then
            v1285 = v1284;
        end;

        local v1286 = v1285 * (u1265.scale or 1);
        local v1287 = u1263;
        local v1288 = p1279 * math_max_ret;
        local moHeightGainTrack = v1287.moHeightGainTrack;
        local v1289;

        if moHeightGainTrack and moHeightGainTrack.animated then
            v1289 = u47.eval(moHeightGainTrack, v1288);

            if v1289 == nil then
                v1289 = v1287.moHeightGain;
            end;
        else
            v1289 = v1287.moHeightGain;
        end;

        local v1290 = u1278;
        local v1291 = tonumber(v1289);

        if v1291 ~= nil and v1291 then
            v1290 = v1291;
        end;

        local v1292 = v1290 * (u1265.scale or 1);
        local v1293 = spiralAngleAt(u1276, p1279);

        return (u1270 * CFrame.new(math.cos(v1293) * v1286, v1292 * p1279, math.sin(v1293) * v1286)).Position;
    end;

    local math_min_ret = math.min(math_clamp_ret + 0.01, 1);
    local v1294 = posAt(math_clamp_ret);
    local v1295 = posAt(math_min_ret) - v1294;

    if v1295.Magnitude > 0.001 then
        return CFrame.lookAt(v1294, v1294 + v1295.Unit);
    end;

    return CFrame.new(v1294) * (u1270 - u1270.Position);
end;

local function srMuted(p1296, p1297) -- Line: 3926
    local v1298;

    if type(p1296) == "table" then
        v1298 = p1296.hiddenSubRows;
    else
        v1298 = false;
    end;

    if type(v1298) ~= "table" then
        return false;
    end;

    local v1299 = tonumber(p1297.subRow) or 0;

    return v1298[v1299] == true and true or v1298[tostring(v1299)] == true;
end;

local function expandEvents(p1300, u1301, u1302) -- Line: 3933
    -- upvalues: u1215 (copy), u1216 (copy), warnOnce (copy), multiCount (copy), deepCopy (copy)
    local u1303 = nil;

    local function u1309(p1304, p1305) -- Line: 3935
        -- upvalues: u1215 (ref), u1216 (ref), warnOnce (ref), u1301 (copy), multiCount (ref), u1303 (ref)
        if p1305 > 3 then
            return;
        end;

        if type(p1304.events) ~= "table" then
            return;
        end;

        if p1304.name == "FlyingRocks" or p1304.name == "RockTrail" then
            return;
        end;

        if not u1215[p1304.name] then
            u1303(p1304, p1305, nil, nil, nil);

            return;
        end;

        if not u1216[p1304.name] then
            warnOnce(u1301, "multi:" .. tostring(p1304.name), ("\'%s\' multi-anchor motion events not supported yet - skipped"):format((tostring(p1304.name))));

            return;
        end;

        local v1306, v1307 = multiCount(p1304);
        local v1308 = tonumber(v1306);
        local math_floor_ret = math.floor((v1308 == nil or not v1308) and 1 or v1308);
        local math_max_ret = math.max(math_floor_ret, 1);

        for i = 1, math_max_ret do
            u1303(p1304, p1305, i, v1307, math_max_ret);
            local _ = i;
        end;
    end;

    u1303 = function(p1310, p1311, p1312, p1313, p1314) -- Line: 3957
        -- upvalues: u1301 (copy), deepCopy (ref), u1302 (copy), u1309 (ref)
        local v1315 = p1310.category == "Motion";
        local v1316 = p1310.name == "Random";
        local v1317 = p1312 and ("~" .. tostring(p1312) or "") or "";
        local v1318 = p1313 and (p1313[p1312] or 0) or 0;
        local v1319 = (p1310.mbPre or "Hidden") == "Hidden";

        for i, v in pairs(p1310.events) do
            if type(v) == "table" and (type(v.layers) == "table" and (i ~= "contact" or p1312 ~= nil and p1310.mbDetect == true)) then
                local v1320 = (p1310.time or 0) + ((v1319 or i == "contact") and v1318 and v1318 or 0);
                local v1321 = (p1310.time or 0) + (p1310.duration or 0);
                local v1322 = i == "end" and v1321 and v1321 or v1320;
                local layers = v.layers;
                local v1323;

                if v1316 or v.randomMode == true then
                    v1323 = i;
                    local v1324 = v;
                    local u1325 = {};

                    for _, v2 in ipairs(v.layers) do
                        if v2.visible ~= false and (#(v2.blocks or {}) > 0 or v1324.randomMode == true) then
                            u1325[#u1325 + 1] = v2;
                        end;
                    end;

                    local v1326 = tonumber(v1316 and p1310.rnCount or v1324.rnCount);
                    local math_floor_ret = math.floor((v1326 == nil or not v1326) and 1 or v1326);
                    local math_max_ret = math.max(#u1325, 1);
                    local math_clamp_ret = math.clamp(math_floor_ret, 1, math_max_ret);
                    layers = (function() -- Line: 3984
                        -- upvalues: u1325 (copy), math_clamp_ret (copy), u1301 (ref)
                        local v1327 = {};

                        if #u1325 == 0 then
                            return v1327;
                        end;

                        local v1328 = {};

                        for _, v2 in ipairs(u1325) do
                            v1328[#v1328 + 1] = v2;
                        end;

                        for i2 = 1, math.min(math_clamp_ret, #v1328) do
                            local _ = i2;
                            local v1329 = 0;

                            for _, v2 in ipairs(v1328) do
                                local v1330 = tonumber(v2.weight);
                                v1329 = v1329 + math.max((v1330 == nil or not v1330) and 1 or v1330, 0);
                            end;

                            local v1331;

                            if v1329 <= 0 then
                                v1331 = u1301.rng:NextInteger(1, #v1328);
                            else
                                local v1332 = u1301.rng:NextNumber() * v1329;
                                v1331 = #v1328;
                                local v1333 = 0;

                                for i3 = 1, #v1328 do
                                    local v1334 = tonumber(v1328[i3].weight);
                                    v1333 = v1333 + math.max((v1334 == nil or not v1334) and 1 or v1334, 0);

                                    if v1332 <= v1333 then
                                        v1331 = i3;
                                        break;
                                    end;

                                    local _ = i3;
                                end;
                            end;

                            v1327[#v1327 + 1] = v1328[v1331];
                            table.remove(v1328, v1331);
                        end;

                        return v1327;
                    end)();
                else
                    v1323 = i;
                end;

                if p1312 and (p1313 and p1310.mbPersist ~= false) then
                    local v1335 = p1310.time or 0;
                    local v1336 = tonumber(p1310.duration);
                    v1321 = v1335 + math.max((v1336 == nil or not v1336) and 1 or v1336, 0.05) + 30;
                end;

                local v1337;

                if p1312 then
                    local v1338 = 600 / math.max(p1314 or 1, 1);
                    local math_floor_ret = math.floor(v1338);
                    local math_max_ret = math.max(1, math_floor_ret);
                    v1337 = math.min(100, math_max_ret) or 100;
                else
                    v1337 = 100;
                end;

                local v1339 = 0;
                local v1340 = 1;

                if v1323 == "active" then
                    for _, v2 in ipairs(layers) do
                        if v2.visible ~= false then
                            for _, v3 in ipairs(v2.blocks or {}) do
                                local v1341 = (v3.time or 0) + (v3.duration or 0);

                                if v1339 < v1341 then
                                    v1339 = v1341;
                                end;
                            end;
                        end;
                    end;

                    if v1339 > 0.016 then
                        local math_ceil_ret = math.ceil((v1321 - v1320) / v1339);
                        v1340 = math.clamp(math_ceil_ret, 1, v1337);
                    end;
                end;

                for i2 = 0, v1340 - 1 do
                    local v1342 = i2;

                    for _, v2 in ipairs(layers) do
                        if v2.visible ~= false then
                            for _, v3 in ipairs(v2.blocks or {}) do
                                if not (v3.name == "Wait" or v3.category == "Sound" and v1342 > 0 or v3.category == "Sound" and (p1312 and p1312 > 1)) then
                                    local v1343 = v1322 + v1342 * v1339 + (v3.time or 0);
                                    local v1344;

                                    if v1323 == "active" and (v3.time or 0) <= 0.001 then
                                        v1344 = (v3.time or 0) + (v3.duration or 0) >= v1339 - 0.001;
                                    else
                                        v1344 = false;
                                    end;

                                    local v1345;

                                    if v1344 then
                                        v1345 = v1342 == 0;
                                    elseif v1323 == "active" then
                                        v1345 = v1343 < v1321;
                                    else
                                        v1345 = v1342 == 0;
                                    end;

                                    if v1345 then
                                        local v1346 = deepCopy(v3);
                                        v1346.time = v1343;

                                        if v1323 == "active" then
                                            local v1347 = v1321 - v1343;

                                            if v1344 then
                                                v1346.duration = math.max(v1347, 0.01);
                                            elseif v1347 < (v1346.duration or 0) then
                                                v1346.duration = v1347;
                                            end;
                                        end;

                                        if v1342 > 0 then
                                            v1346.id = tostring(v3.id) .. "#" .. v1342;
                                        end;

                                        v1346.id = tostring(v1346.id) .. "&" .. tostring(p1310.id) .. v1317;

                                        if v1315 then
                                            v1346.__evOwner = p1310;
                                            v1346.__evAnchorIndex = p1312;
                                        else
                                            if type(v1346.referenceTarget) == "table" and v1346.referenceTarget.path == "__anchor__" then
                                                local v1348;

                                                if p1310.referenceTarget then
                                                    v1348 = deepCopy(p1310.referenceTarget) or nil;
                                                else
                                                    v1348 = nil;
                                                end;

                                                v1346.referenceTarget = v1348;
                                            end;

                                            v1346.__evOwner = p1310.__evOwner;
                                            v1346.__evAnchorIndex = p1310.__evAnchorIndex;
                                        end;

                                        v1346.__evSlot = v1323;
                                        u1302(v1346);
                                        u1301.evKids = u1301.evKids or {};
                                        local v1349 = u1301.evKids[p1310];

                                        if not v1349 then
                                            v1349 = {};
                                            u1301.evKids[p1310] = v1349;
                                        end;

                                        v1349[#v1349 + 1] = v1346;

                                        if p1312 then
                                            u1301.retime = u1301.retime or {};
                                            local v1350 = u1301.retime[p1310];

                                            if not v1350 then
                                                v1350 = {};
                                                u1301.retime[p1310] = v1350;
                                            end;

                                            v1350[#v1350 + 1] = {
                                                block = v1346,
                                                slot = v1323,
                                                inst = p1312,
                                                off = v1343 - v1322,
                                                fullSpan = v1344,
                                                sound = v3.category == "Sound"
                                            };
                                        end;

                                        if type(v1346.events) == "table" then
                                            u1309(v1346, p1311 + 1);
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

    for _, v in ipairs(p1300) do
        if v.visible ~= false then
            local v1351 = v;

            for _, v2 in ipairs(v.blocks or {}) do
                local v1352;

                if type(v1351) == "table" then
                    v1352 = v1351.hiddenSubRows;
                else
                    v1352 = false;
                end;

                local v1353;

                if type(v1352) == "table" then
                    local v1354 = tonumber(v2.subRow) or 0;
                    v1353 = v1352[v1354] == true and true or v1352[tostring(v1354)] == true;
                else
                    v1353 = false;
                end;

                if not v1353 then
                    u1309(v2, 0);
                end;
            end;
        end;
    end;
end;

local u1355 = {};

local function bcNum(p1356, p1357, p1358, p1359) -- Line: 4123
    -- upvalues: u47 (copy)
    local v1360 = p1356[p1357 .. "Track"];
    local v1361;

    if v1360 and v1360.animated then
        v1361 = u47.eval(v1360, p1358);

        if v1361 == nil then
            v1361 = p1356[p1357];
        end;
    else
        v1361 = p1356[p1357];
    end;

    local v1362 = tonumber(v1361);

    if v1362 ~= nil and v1362 then
        p1359 = v1362;
    end;

    return p1359;
end;

local function bcLineAtts(u1363, p1364, p1365, p1366, p1367, p1368, p1369, u1370) -- Line: 4127
    local v1371 = tonumber(p1364) or 10;
    local math_max_ret = math.max(0, v1371);
    local v1372 = tonumber(p1365) or 0;
    local LookVector = CFrame.Angles(0, -p1367, 0).LookVector;
    local u1373 = LookVector:Cross(Vector3.new(0, 1, 0));
    local v1374 = p1366 == "Center" and (LookVector * (-math_max_ret / 2) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local v1375 = LookVector * (math_max_ret / 3) + Vector3.new(0, 1, 0) * (4 * v1372 / 3);
    local v1376 = LookVector * (math_max_ret / 3) - Vector3.new(0, 1, 0) * (4 * v1372 / 3);

    local function put(p1377, p1378, p1379, p1380) -- Line: 4136
        -- upvalues: LookVector (copy), u1373 (copy), u1363 (copy), u1370 (copy)
        local v1381 = p1379.Magnitude > 1e-6 and p1379.Unit or LookVector;
        local v1382 = u1373:Cross(v1381);
        u1363[p1377].CFrame = CFrame.fromMatrix(p1378 + (u1370 and Vector3.new(0, 1, 0) * p1380 or Vector3.new(0, 0, 0)), v1381, v1382, u1373);
    end;

    local v1383;

    if v1375.Magnitude > 1e-6 then
        v1383 = v1375.Unit or LookVector;
    else
        v1383 = LookVector;
    end;

    local v1384 = u1373:Cross(v1383);
    u1363[1].CFrame = CFrame.fromMatrix(v1374 + (u1370 and Vector3.new(0, 1, 0) * (p1368 / 2) or Vector3.new(0, 0, 0)), v1383, v1384, u1373);
    local v1385 = v1374 + LookVector * math_max_ret;

    if v1376.Magnitude > 1e-6 then
        LookVector = v1376.Unit or LookVector;
    end;

    local v1386 = u1373:Cross(LookVector);
    u1363[2].CFrame = CFrame.fromMatrix(v1385 + (u1370 and Vector3.new(0, 1, 0) * (p1369 / 2) or Vector3.new(0, 0, 0)), LookVector, v1386, u1373);

    return v1375.Magnitude, math_max_ret > 0.01;
end;

local function bcMakeRing(p1387, p1388) -- Line: 4146
    local Part = Instance.new("Part");
    Part.Name = "VFXCoreBeamCircle";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 1);
    local v1389 = p1387.name == "Beam Line" and 2 or 3;
    local v1390 = {};

    for i = 1, v1389 do
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "BC" .. i;
        Attachment.Parent = Part;
        v1390[i] = Attachment;
        local _ = i;
    end;

    local v1391 = {};

    for i = 1, v1389 - 1 do
        local Beam = Instance.new("Beam");
        Beam.Name = "BCBeam" .. i;
        Beam.Attachment0 = v1390[i];
        Beam.Attachment1 = v1390[i + 1];
        local v1392 = tonumber(p1387.bcSegments);
        local math_floor_ret = math.floor((v1392 == nil or not v1392) and 20 or v1392);
        Beam.Segments = math.clamp(math_floor_ret, 2, 60);
        Beam.FaceCamera = p1387.bcFaceCamera == true;
        Beam.Parent = Part;
        v1391[i] = Beam;
        local _ = i;
    end;

    Part.Parent = p1388;

    return {
        part = Part,
        atts = v1390,
        beams = v1391
    };
end;

local function bcApplyRing(p1393, p1394, p1395, u1396, p1397, p1398) -- Line: 4179
    -- upvalues: u47 (copy), blockWorldCF (copy), bcLineAtts (copy)
    local bcArcTrack = p1393.bcArcTrack;
    local v1399;

    if bcArcTrack and bcArcTrack.animated then
        v1399 = u47.eval(bcArcTrack, p1397);

        if v1399 == nil then
            v1399 = p1393.bcArc;
        end;
    else
        v1399 = p1393.bcArc;
    end;

    local v1400 = tonumber(v1399);
    local math_clamp_ret = math.clamp((v1400 == nil or not v1400) and 360 or v1400, 0, 360);
    local v1401 = p1395.scale or 1;
    local bcRadiusTrack = p1393.bcRadiusTrack;
    local v1402;

    if bcRadiusTrack and bcRadiusTrack.animated then
        v1402 = u47.eval(bcRadiusTrack, p1397);

        if v1402 == nil then
            v1402 = p1393.bcRadius;
        end;
    else
        v1402 = p1393.bcRadius;
    end;

    local v1403 = tonumber(v1402);
    local u1404 = math.max(0.05, (v1403 == nil or not v1403) and 10 or v1403) * v1401;
    local v1405 = tonumber(p1393.bcWidth);
    local v1406 = (v1405 == nil or not v1405) and 3 or v1405;
    local bcWidth0Track = p1393.bcWidth0Track;
    local v1407;

    if bcWidth0Track and bcWidth0Track.animated then
        v1407 = u47.eval(bcWidth0Track, p1397);

        if v1407 == nil then
            v1407 = p1393.bcWidth0;
        end;
    else
        v1407 = p1393.bcWidth0;
    end;

    local v1408 = tonumber(v1407);
    local v1409;

    if v1408 == nil then
        v1409 = v1406;
    else
        v1409 = v1408 or v1406;
    end;

    local v1410 = math.max(0.01, v1409) * v1401;
    local bcWidth1Track = p1393.bcWidth1Track;
    local v1411;

    if bcWidth1Track and bcWidth1Track.animated then
        v1411 = u47.eval(bcWidth1Track, p1397);

        if v1411 == nil then
            v1411 = p1393.bcWidth1;
        end;
    else
        v1411 = p1393.bcWidth1;
    end;

    local v1412 = tonumber(v1411);

    if v1412 ~= nil then
        v1406 = v1412 or v1406;
    end;

    local v1413 = math.max(0.01, v1406) * v1401;
    local v1414 = blockWorldCF(p1393, p1394, p1395, p1397);

    if p1393.positionType == "Ground" then
        v1414 = v1414 * CFrame.new(0, 0.05, 0);
    end;

    u1396.part.CFrame = v1414;
    local bcRotSpeedTrack = p1393.bcRotSpeedTrack;
    local v1415;

    if bcRotSpeedTrack and bcRotSpeedTrack.animated then
        v1415 = u47.eval(bcRotSpeedTrack, p1397);

        if v1415 == nil then
            v1415 = p1393.bcRotSpeed;
        end;
    else
        v1415 = p1393.bcRotSpeed;
    end;

    local v1416 = tonumber(v1415);
    local v1417 = math.rad((v1416 == nil and 0 or (v1416 or 0)) * p1397) + p1398;
    local v1418 = math.rad(math_clamp_ret) / 2;
    local v1419 = math.tan(v1418 / 4) * 1.3333333333333333 * u1404;
    local v1420 = math_clamp_ret > 0.5;
    local u1421 = p1393.positionType == "Ground";

    if p1393.name == "Beam Line" then
        local atts = u1396.atts;
        local blLengthTrack = p1393.blLengthTrack;
        local v1422;

        if blLengthTrack and blLengthTrack.animated then
            v1422 = u47.eval(blLengthTrack, p1397);

            if v1422 == nil then
                v1422 = p1393.blLength;
            end;
        else
            v1422 = p1393.blLength;
        end;

        local v1423 = tonumber(v1422);
        local blBendTrack = p1393.blBendTrack;
        local v1424;

        if blBendTrack and blBendTrack.animated then
            v1424 = u47.eval(blBendTrack, p1397);

            if v1424 == nil then
                v1424 = p1393.blBend;
            end;
        else
            v1424 = p1393.blBend;
        end;

        local v1425 = tonumber(v1424);
        v1419, v1420 = bcLineAtts(atts, ((v1423 == nil or not v1423) and 10 or v1423) * v1401, (v1425 == nil and 0 or (v1425 or 0)) * v1401, p1393.blGrow, v1417, v1410, v1413, u1421);
    else
        local u1426 = (not u1421 or v1419 <= 0.0001) and 0 or (v1413 - v1410) / (12 * v1419);

        local function att(p1427, p1428, p1429) -- Line: 4204
            -- upvalues: u1421 (copy), u1404 (copy), u1426 (ref), u1396 (copy)
            local v1430 = math.cos(p1428) * u1404;
            local v1431 = math.sin(p1428) * u1404;
            local Vector3_new_ret = Vector3.new(v1430, u1421 and p1429 and p1429 or 0, v1431);
            local v1432 = -math.sin(p1428);
            local math_cos_ret = math.cos(p1428);
            local Unit = Vector3.new(v1432, u1426, math_cos_ret).Unit;
            local v1433 = Unit:Cross(Vector3.new(0, 1, 0));
            local Unit2 = (v1433.Magnitude < 0.0001 and Vector3.new(1, 0, 0) or v1433).Unit;
            local v1434 = Unit2:Cross(Unit);
            u1396.atts[p1427].CFrame = CFrame.fromMatrix(Vector3_new_ret, Unit, v1434, Unit2);
        end;

        att(1, v1417, v1410 / 2);
        att(2, v1417 + v1418, (v1410 + v1413) / 4);
        att(3, v1417 + v1418 * 2, v1413 / 2);
    end;

    local v1435 = p1393.name == "Beam Line" and p1393.bcFaceCamera ~= false and true or p1393.bcFaceCamera == true;
    local bcColorTrack = p1393.bcColorTrack;
    local v1436;

    if bcColorTrack and bcColorTrack.animated then
        v1436 = u47.eval(bcColorTrack, p1397);

        if v1436 == nil then
            v1436 = p1393.bcColor;
        end;
    else
        v1436 = p1393.bcColor;
    end;

    local v1437 = type(v1436) == "table" and (v1436 or {}) or {};
    local Color3_new = Color3.new;
    local v1438 = tonumber(v1437.x);
    local math_max_ret = math.max(0, (v1438 == nil and 255 or (v1438 or 255)) / 255);
    local v1439 = tonumber(v1437.y);
    local math_max_ret2 = math.max(0, (v1439 == nil and 255 or (v1439 or 255)) / 255);
    local v1440 = tonumber(v1437.z);
    local v1441 = Color3_new(math_max_ret, math_max_ret2, (math.max(0, (v1440 == nil and 255 or (v1440 or 255)) / 255)));
    local bcTransparencyTrack = p1393.bcTransparencyTrack;
    local v1442;

    if bcTransparencyTrack and bcTransparencyTrack.animated then
        v1442 = u47.eval(bcTransparencyTrack, p1397);

        if v1442 == nil then
            v1442 = p1393.bcTransparency;
        end;
    else
        v1442 = p1393.bcTransparency;
    end;

    local v1443 = tonumber(v1442);
    local math_clamp_ret2 = math.clamp((v1443 == nil or not v1443) and 0 or v1443, 0, 1);

    if u1396.relK then
        math_clamp_ret2 = 1 - (1 - math_clamp_ret2) * u1396.relK;
    end;

    local v1444, v1445;

    if u1396.seqTr == math_clamp_ret2 and u1396.seqN == #u1396.beams then
        v1444 = u1396.seq1;
        v1445 = u1396.seq2;
    elseif type(p1393.bcTranspSeq) == "table" and #p1393.bcTranspSeq >= 2 then
        local u1446 = {};

        for _, v in ipairs(p1393.bcTranspSeq) do
            local v1447 = {};
            local v1448 = tonumber(v.t);
            v1447.t = math.clamp((v1448 == nil or not v1448) and 0 or v1448, 0, 1);
            local v1449 = tonumber(v.v);
            v1447.v = math.clamp((v1449 == nil or not v1449) and 0 or v1449, 0, 1);
            u1446[#u1446 + 1] = v1447;
        end;

        table.sort(u1446, function(p1450, p1451) -- Line: 4240
            return p1450.t < p1451.t;
        end);

        local function sampleAt(p1452) -- Line: 4241
            -- upvalues: u1446 (copy)
            if p1452 <= u1446[1].t then
                return u1446[1].v;
            end;

            for i = 1, #u1446 - 1 do
                local v1453 = u1446[i];
                local v1454 = u1446[i + 1];

                if p1452 <= v1454.t then
                    local v1455 = v1454.t - v1453.t;

                    return v1453.v + (v1454.v - v1453.v) * (v1455 > 1e-6 and ((p1452 - v1453.t) / v1455 or 0) or 0);
                end;

                local _ = i;
            end;

            return u1446[#u1446].v;
        end;

        local function half(p1456, p1457) -- Line: 4253
            -- upvalues: sampleAt (copy), u1446 (copy), math_clamp_ret2 (ref)
            local v1458 = {
                {
                    t = 0,
                    v = sampleAt(p1456)
                }
            };

            for _, v in ipairs(u1446) do
                if v.t > p1456 + 0.002 and v.t < p1457 - 0.002 then
                    v1458[#v1458 + 1] = {
                        t = (v.t - p1456) / (p1457 - p1456),
                        v = v.v
                    };
                end;
            end;

            v1458[#v1458 + 1] = {
                t = 1,
                v = sampleAt(p1457)
            };
            local v1459 = {};
            local v1460 = -1;

            for _, v in ipairs(v1458) do
                if #v1459 == 0 or v.t > v1460 + 0.001 then
                    v1459[#v1459 + 1] = NumberSequenceKeypoint.new(v.t, math.clamp(v.v + (1 - v.v) * math_clamp_ret2, 0, 1), 0);
                    v1460 = v.t;
                end;
            end;

            return NumberSequence.new(v1459);
        end;

        if #u1396.beams == 1 then
            v1444 = half(0, 1);
            v1445 = v1444;
        else
            v1444 = half(0, 0.5);
            v1445 = half(0.5, 1);
        end;
    else
        v1444 = NumberSequence.new(math_clamp_ret2);
        v1445 = v1444;
    end;

    local v1461 = #u1396.beams;
    u1396.seqTr = math_clamp_ret2;
    u1396.seqN = v1461;
    u1396.seq1 = v1444;
    u1396.seq2 = v1445;
    local v1462 = tostring(p1393.bcTexture or "14277090047"):match("(%d+)");
    local v1463 = v1462 and "rbxassetid://" .. v1462 or "";
    local v1464 = (v1410 + v1413) / 2;
    local u1465 = nil;

    if p1393.bcGroundOn == true then
        local u1466 = nil;
        pcall(function() -- Line: 4291
            -- upvalues: u1466 (ref), u1396 (copy)
            u1466 = u1396.beams[1].Attachment0.WorldPosition;
        end);

        if u1466 then
            local rp = u1396.rp;

            if not (rp and (u1396.rpC == p1395.container and u1396.rpCh == p1394.character)) then
                rp = RaycastParams.new();
                rp.FilterType = Enum.RaycastFilterType.Exclude;
                local v1467 = { p1395.container };

                if p1394.character then
                    v1467[#v1467 + 1] = p1394.character;
                end;

                rp.FilterDescendantsInstances = v1467;
                local container = p1395.container;
                local character = p1394.character;
                u1396.rp = rp;
                u1396.rpC = container;
                u1396.rpCh = character;
            end;

            local l_workspace = workspace;
            local v1468 = math.max(v1401, 1) * -60;
            local u1469 = l_workspace:Raycast(u1466 + Vector3.new(0, 2, 0), Vector3.new(0, v1468, 0), rp);

            if u1469 then
                if u1469.Instance == workspace.Terrain then
                    pcall(function() -- Line: 4305
                        -- upvalues: u1465 (ref), u1469 (copy)
                        u1465 = workspace.Terrain:GetMaterialColor(u1469.Material);
                    end);
                else
                    u1465 = u1469.Instance.Color;
                end;
            end;
        end;
    end;

    local v1470 = tonumber(p1393.bcGroundPct);
    local math_clamp_ret3 = math.clamp(((v1470 == nil or not v1470) and 50 or v1470) / 100, 0, 1);

    if u1465 and math_clamp_ret3 > 0.001 then
        v1441 = v1441:Lerp(u1465, math_clamp_ret3);
    end;

    local colSeq = u1396.colSeq;

    if u1396.colC3 ~= v1441 or not colSeq then
        colSeq = ColorSequence.new(v1441);
        u1396.colC3 = v1441;
        u1396.colSeq = colSeq;
    end;

    local bcTexSpeedTrack = p1393.bcTexSpeedTrack;
    local v1471;

    if bcTexSpeedTrack and bcTexSpeedTrack.animated then
        v1471 = u47.eval(bcTexSpeedTrack, p1397);

        if v1471 == nil then
            v1471 = p1393.bcTexSpeed;
        end;
    else
        v1471 = p1393.bcTexSpeed;
    end;

    local v1472 = tonumber(v1471);
    local v1473 = ((v1472 == nil or not v1472) and 1 or v1472) * (p1395.paused and 0 or p1395.speed * (p1395.freeze or 1));
    local bcTexLengthTrack = p1393.bcTexLengthTrack;
    local v1474;

    if bcTexLengthTrack and bcTexLengthTrack.animated then
        v1474 = u47.eval(bcTexLengthTrack, p1397);

        if v1474 == nil then
            v1474 = p1393.bcTexLength;
        end;
    else
        v1474 = p1393.bcTexLength;
    end;

    local v1475 = tonumber(v1474);
    local math_max_ret3 = math.max(0.01, (v1475 == nil or not v1475) and 1 or v1475);
    u1396.bw = u1396.bw or {};

    for i, v in ipairs(u1396.beams) do
        local v1476 = u1396.bw[i];

        if not v1476 then
            v1476 = {};
            u1396.bw[i] = v1476;
        end;

        if v1476.en ~= v1420 then
            v1476.en = v1420;
            v.Enabled = v1420;
        end;

        if v.FaceCamera ~= v1435 then
            v.FaceCamera = v1435;
        end;

        if v1476.k ~= v1419 then
            v1476.k = v1419;
            v.CurveSize0 = v1419;
            v.CurveSize1 = v1419;
        end;

        local v1477 = i == 1 and v1410 and v1410 or v1464;

        if v1476.w0 ~= v1477 then
            v1476.w0 = v1477;
            v.Width0 = v1477;
        end;

        local v1478;

        if i == 1 and (#u1396.beams > 1 and v1464) then
            v1478 = v1464;
        else
            v1478 = v1413;
        end;

        if v1476.w1 ~= v1478 then
            v1476.w1 = v1478;
            v.Width1 = v1478;
        end;

        if v1476.col ~= colSeq then
            v1476.col = colSeq;
            v.Color = colSeq;
        end;

        local v1479 = i == 1 and v1444 and v1444 or v1445;

        if v1479 and v1476.sq ~= v1479 then
            v1476.sq = v1479;
            v.Transparency = v1479;
        end;

        if v1476.ts ~= v1473 then
            v1476.ts = v1473;
            v.TextureSpeed = v1473;
        end;

        if v1476.tl ~= math_max_ret3 then
            v1476.tl = math_max_ret3;
            v.TextureLength = math_max_ret3;
        end;

        if v.Texture ~= v1463 then
            v.Texture = v1463;
        end;
    end;
end;

local function bcIsMulti(p1480) -- Line: 4356
    local v1481;

    if p1480.bcEmit == "Rate" then
        local v1482 = tonumber(p1480.bcRate);
        v1481 = math.clamp((v1482 == nil or not v1482) and 0 or v1482, 0, 60) > 0;
    else
        v1481 = false;
    end;

    return v1481;
end;

function u1355.windowEnd(p1483) -- Line: 4360
    local v1484 = tonumber(p1483.duration);
    local math_max_ret = math.max((v1484 == nil or not v1484) and 1 or v1484, 0.05);
    local v1485;

    if p1483.bcEmit == "Rate" then
        local v1486 = tonumber(p1483.bcRate);
        v1485 = math.clamp((v1486 == nil or not v1486) and 0 or v1486, 0, 60) > 0;
    else
        v1485 = false;
    end;

    if not v1485 or p1483.bcPersist == false then
        return math_max_ret;
    end;

    local v1487 = tonumber(p1483.bcLife);

    return math_max_ret + math.max(0.05, (v1487 == nil or not v1487) and 1 or v1487);
end;

function u1355.start(p1488, p1489, p1490) -- Line: 4368
    local v1491 = {
        entry = nil,
        block = p1488
    };
    local v1492;

    if p1488.bcEmit == "Rate" then
        local v1493 = tonumber(p1488.bcRate);
        v1492 = math.clamp((v1493 == nil or not v1493) and 0 or v1493, 0, 60) > 0;
    else
        v1492 = false;
    end;

    v1491.multi = v1492;
    v1491.rings = {};
    local v1494 = tonumber(p1488.duration);
    v1491.dur = math.max((v1494 == nil or not v1494) and 1 or v1494, 0.05);

    return v1491;
end;

function u1355.frame(p1495, p1496, p1497, p1498) -- Line: 4378
    -- upvalues: u1355 (copy), bcMakeRing (copy), bcApplyRing (copy)
    local block = p1495.block;

    if u1355.windowEnd(block) < p1498 then
        return false;
    end;

    local release = p1497.release;

    if release then
        if release.k <= 0 then
            return false;
        end;

        p1495.relLocal = p1495.relLocal or p1498;
    end;

    if not p1495.multi then
        if not p1495.entry then
            p1495.entry = bcMakeRing(block, p1497.container);
        end;

        p1495.entry.relK = release and release.k or nil;
        bcApplyRing(block, p1496, p1497, p1495.entry, p1498, 0);

        return true;
    end;

    local v1499 = tonumber(block.bcRate);
    local math_clamp_ret = math.clamp((v1499 == nil or not v1499) and 0 or v1499, 0.05, 60);
    local v1500 = tonumber(block.bcLife);
    local math_max_ret = math.max(0.05, (v1500 == nil or not v1500) and 1 or v1500);
    local v1501 = 1 / math_clamp_ret;
    local v1502 = p1495.relLocal and math.min(p1495.dur, p1495.relLocal) or p1495.dur;
    local v1503 = math.min(p1498, v1502) / v1501 + 1e-6;
    local math_floor_ret = math.floor(v1503);
    local math_ceil_ret = math.ceil((p1498 - math_max_ret) / v1501 - 1e-6);
    local v1504 = {};
    local v1505 = 0;

    for i = math_floor_ret, math.max(0, math_ceil_ret), -1 do
        local v1506 = p1498 - i * v1501;
        local v1507;

        if v1506 >= 0 and v1506 < math_max_ret then
            v1505 = v1505 + 1;

            if v1505 > 24 then
                break;
            end;

            v1504[i] = true;
            local v1508 = p1495.rings[i];

            if not v1508 then
                v1508 = bcMakeRing(block, p1497.container);
                p1495.rings[i] = v1508;
            end;

            local v1509;

            if release then
                v1509 = release.k or nil;
            else
                v1509 = nil;
            end;

            v1508.relK = v1509;
            bcApplyRing(block, p1496, p1497, v1508, v1506, i * 2.399963);
            v1507 = i;
        else
            v1507 = i;
        end;
    end;

    for i, v in pairs(p1495.rings) do
        if not v1504[i] then
            v.part:Destroy();
            p1495.rings[i] = nil;
        end;
    end;

    return true;
end;

function u1355.destroy(u1510) -- Line: 4427
    if u1510.entry then
        pcall(function() -- Line: 4428
            -- upvalues: u1510 (copy)
            u1510.entry.part:Destroy();
        end);
    end;

    for _, v in pairs(u1510.rings) do
        pcall(function() -- Line: 4430
            -- upvalues: v (copy)
            v.part:Destroy();
        end);
    end;

    u1510.rings = {};
end;

local u1511 = {};
local u1512 = {
    Lighting = true,
    ColorCorrection = true,
    Blur = true,
    DepthOfField = true,
    Bloom = true
};

local function lgSpatialW(p1513, p1514, p1515, p1516) -- Line: 4446
    -- upvalues: blockWorldCF (copy)
    if p1513.lgSpatial ~= true then
        return 1;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return 1;
    end;

    local v1517 = blockWorldCF(p1513, p1514, p1515, p1516).Position - workspace_CurrentCamera.CFrame.Position;
    local Magnitude = v1517.Magnitude;
    local v1518 = tonumber(p1513.lgMaxDist);
    local v1519 = Magnitude / (math.max((v1518 == nil or not v1518) and 100 or v1518, 1) * (p1515 and p1515.scale or 1));
    local math_clamp_ret = math.clamp(1 - v1519, 0, 1);

    if math_clamp_ret <= 0 then
        return 0;
    end;

    if p1513.lgUseLook == true and (v1519 > 0.15 and Magnitude > 0.001) then
        local v1520 = workspace_CurrentCamera.CFrame.LookVector:Dot(v1517.Unit);

        if v1520 < 0 then
            return 0;
        end;

        local v1521 = tonumber(p1513.lgLookSens);
        local math_clamp_ret2 = math.clamp((v1521 == nil or not v1521) and 0.5 or v1521, 0.05, 1);
        math_clamp_ret = math_clamp_ret * math.clamp((v1520 - (1 - math_clamp_ret2)) / math_clamp_ret2, 0, 1);
    end;

    return math_clamp_ret;
end;

function u1511.start(p1522, p1523, p1524) -- Line: 4466
    local v1525 = {
        block = p1522
    };
    local v1526 = tonumber(p1522.duration);
    v1525.dur = math.max((v1526 == nil or not v1526) and 1 or v1526, 0.05);

    return v1525;
end;

function u1511.frame(p1527, p1528, p1529, u1530) -- Line: 4470
    -- upvalues: u47 (copy), lgSpatialW (copy)
    local block = p1527.block;
    local Lighting = game:GetService("Lighting");

    if p1527.dur < u1530 then
        return false;
    end;

    local release = p1529.release;

    if release and release.k <= 0 then
        return false;
    end;

    local lgIntensityTrack = block.lgIntensityTrack;
    local v1531;

    if lgIntensityTrack and lgIntensityTrack.animated then
        v1531 = u47.eval(lgIntensityTrack, u1530);

        if v1531 == nil then
            v1531 = block.lgIntensity;
        end;
    else
        v1531 = block.lgIntensity;
    end;

    local v1532 = tonumber(v1531);
    local u1533 = math.clamp((v1532 == nil or not v1532) and 1 or v1532, 0, 1) * lgSpatialW(block, p1528, p1529, u1530) * (release and release.k or 1);
    local name = block.name;

    local function v3c(p1534, p1535) -- Line: 4480
        local v1536 = type(p1534) == "table" and p1534 and p1534 or {};
        local Color3_fromRGB = Color3.fromRGB;
        local v1537 = tonumber(v1536.x);

        if v1537 == nil or not v1537 then
            v1537 = p1535;
        end;

        local math_clamp_ret = math.clamp(v1537, 0, 255);
        local v1538 = tonumber(v1536.y);

        if v1538 == nil or not v1538 then
            v1538 = p1535;
        end;

        local math_clamp_ret2 = math.clamp(v1538, 0, 255);
        local v1539 = tonumber(v1536.z);

        if v1539 ~= nil and v1539 then
            p1535 = v1539;
        end;

        return Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp(p1535, 0, 255)));
    end;

    if name == "Lighting" then
        if not p1527.orig then
            p1527.orig = {
                amb = Lighting.Ambient,
                oamb = Lighting.OutdoorAmbient,
                bri = Lighting.Brightness,
                exp = Lighting.ExposureCompensation
            };
        end;

        local orig = p1527.orig;
        pcall(function() -- Line: 4495
            -- upvalues: Lighting (copy), orig (copy), v3c (copy), block (copy), u1530 (copy), u47 (ref), u1533 (copy)
            local amb = orig.amb;
            local v1540 = block;
            local v1541 = u1530;
            local lgAmbientTrack = v1540.lgAmbientTrack;
            local v1542;

            if lgAmbientTrack and lgAmbientTrack.animated then
                v1542 = u47.eval(lgAmbientTrack, v1541);

                if v1542 == nil then
                    v1542 = v1540.lgAmbient;
                end;
            else
                v1542 = v1540.lgAmbient;
            end;

            Lighting.Ambient = amb:Lerp(v3c(v1542, 70), u1533);
            local oamb = orig.oamb;
            local v1543 = block;
            local v1544 = u1530;
            local lgOutAmbientTrack = v1543.lgOutAmbientTrack;
            local v1545;

            if lgOutAmbientTrack and lgOutAmbientTrack.animated then
                v1545 = u47.eval(lgOutAmbientTrack, v1544);

                if v1545 == nil then
                    v1545 = v1543.lgOutAmbient;
                end;
            else
                v1545 = v1543.lgOutAmbient;
            end;

            Lighting.OutdoorAmbient = oamb:Lerp(v3c(v1545, 70), u1533);
            local bri = orig.bri;
            local v1546 = block;
            local v1547 = u1530;
            local lgLBrightnessTrack = v1546.lgLBrightnessTrack;
            local v1548;

            if lgLBrightnessTrack and lgLBrightnessTrack.animated then
                v1548 = u47.eval(lgLBrightnessTrack, v1547);

                if v1548 == nil then
                    v1548 = v1546.lgLBrightness;
                end;
            else
                v1548 = v1546.lgLBrightness;
            end;

            local bri2 = orig.bri;
            local v1549 = tonumber(v1548);

            if v1549 ~= nil and v1549 then
                bri2 = v1549;
            end;

            Lighting.Brightness = bri + (bri2 - orig.bri) * u1533;
            local exp = orig.exp;
            local v1550 = block;
            local v1551 = u1530;
            local lgExposureTrack = v1550.lgExposureTrack;
            local v1552;

            if lgExposureTrack and lgExposureTrack.animated then
                v1552 = u47.eval(lgExposureTrack, v1551);

                if v1552 == nil then
                    v1552 = v1550.lgExposure;
                end;
            else
                v1552 = v1550.lgExposure;
            end;

            local v1553 = tonumber(v1552);
            Lighting.ExposureCompensation = exp + (((v1553 == nil or not v1553) and 0 or v1553) - orig.exp) * u1533;
        end);

        return true;
    end;

    local v1554 = name == "ColorCorrection" and "ColorCorrectionEffect" or (name == "Blur" and "BlurEffect" or (name == "DepthOfField" and "DepthOfFieldEffect" or (name == "Bloom" and "BloomEffect" or false)));

    if not v1554 then
        return false;
    end;

    if not (p1527.inst and p1527.inst.Parent) then
        local Instance_new_ret = Instance.new(v1554);
        Instance_new_ret.Name = "VFXCoreLg_" .. tostring(block.id or ""):sub(1, 6);
        Instance_new_ret.Parent = Lighting;
        p1527.inst = Instance_new_ret;
        p1527.lv = {};
    end;

    local inst = p1527.inst;
    local lv = p1527.lv;

    local function set(p1555, p1556) -- Line: 4517
        -- upvalues: lv (copy), inst (copy)
        if lv[p1555] ~= p1556 then
            inst[p1555] = p1556;
            lv[p1555] = p1556;
        end;
    end;

    pcall(function() -- Line: 4523
        -- upvalues: name (copy), block (copy), u1530 (copy), u47 (ref), u1533 (copy), lv (copy), inst (copy), v3c (copy)
        if name == "ColorCorrection" then
            local v1557 = block;
            local v1558 = u1530;
            local lgBrightnessTrack = v1557.lgBrightnessTrack;
            local v1559;

            if lgBrightnessTrack and lgBrightnessTrack.animated then
                v1559 = u47.eval(lgBrightnessTrack, v1558);

                if v1559 == nil then
                    v1559 = v1557.lgBrightness;
                end;
            else
                v1559 = v1557.lgBrightness;
            end;

            local v1560 = tonumber(v1559);
            local v1561 = ((v1560 == nil or not v1560) and 0 or v1560) * u1533;

            if lv.Brightness ~= v1561 then
                inst.Brightness = v1561;
                lv.Brightness = v1561;
            end;

            local v1562 = block;
            local v1563 = u1530;
            local lgContrastTrack = v1562.lgContrastTrack;
            local v1564;

            if lgContrastTrack and lgContrastTrack.animated then
                v1564 = u47.eval(lgContrastTrack, v1563);

                if v1564 == nil then
                    v1564 = v1562.lgContrast;
                end;
            else
                v1564 = v1562.lgContrast;
            end;

            local v1565 = tonumber(v1564);
            local v1566 = ((v1565 == nil or not v1565) and 0 or v1565) * u1533;

            if lv.Contrast ~= v1566 then
                inst.Contrast = v1566;
                lv.Contrast = v1566;
            end;

            local v1567 = block;
            local v1568 = u1530;
            local lgSaturationTrack = v1567.lgSaturationTrack;
            local v1569;

            if lgSaturationTrack and lgSaturationTrack.animated then
                v1569 = u47.eval(lgSaturationTrack, v1568);

                if v1569 == nil then
                    v1569 = v1567.lgSaturation;
                end;
            else
                v1569 = v1567.lgSaturation;
            end;

            local v1570 = tonumber(v1569);
            local v1571 = ((v1570 == nil or not v1570) and 0 or v1570) * u1533;

            if lv.Saturation ~= v1571 then
                inst.Saturation = v1571;
                lv.Saturation = v1571;
            end;

            local Color3_new_ret = Color3.new(1, 1, 1);
            local v1572 = block;
            local v1573 = u1530;
            local lgTintTrack = v1572.lgTintTrack;
            local v1574;

            if lgTintTrack and lgTintTrack.animated then
                v1574 = u47.eval(lgTintTrack, v1573);

                if v1574 == nil then
                    v1574 = v1572.lgTint;
                end;
            else
                v1574 = v1572.lgTint;
            end;

            local v1575 = Color3_new_ret:Lerp(v3c(v1574, 255), u1533);

            if lv.TintColor ~= v1575 then
                inst.TintColor = v1575;
                lv.TintColor = v1575;
            end;
        elseif name == "Blur" then
            local v1576 = block;
            local v1577 = u1530;
            local lgBlurSizeTrack = v1576.lgBlurSizeTrack;
            local v1578;

            if lgBlurSizeTrack and lgBlurSizeTrack.animated then
                v1578 = u47.eval(lgBlurSizeTrack, v1577);

                if v1578 == nil then
                    v1578 = v1576.lgBlurSize;
                end;
            else
                v1578 = v1576.lgBlurSize;
            end;

            local v1579 = tonumber(v1578);
            local v1580 = ((v1579 == nil or not v1579) and 12 or v1579) * u1533;

            if lv.Size ~= v1580 then
                inst.Size = v1580;
                lv.Size = v1580;
            end;
        elseif name == "DepthOfField" then
            local v1581 = block;
            local v1582 = u1530;
            local lgFarIntTrack = v1581.lgFarIntTrack;
            local v1583;

            if lgFarIntTrack and lgFarIntTrack.animated then
                v1583 = u47.eval(lgFarIntTrack, v1582);

                if v1583 == nil then
                    v1583 = v1581.lgFarInt;
                end;
            else
                v1583 = v1581.lgFarInt;
            end;

            local v1584 = tonumber(v1583);
            local v1585 = ((v1584 == nil or not v1584) and 0.75 or v1584) * u1533;

            if lv.FarIntensity ~= v1585 then
                inst.FarIntensity = v1585;
                lv.FarIntensity = v1585;
            end;

            local v1586 = block;
            local v1587 = u1530;
            local lgNearIntTrack = v1586.lgNearIntTrack;
            local v1588;

            if lgNearIntTrack and lgNearIntTrack.animated then
                v1588 = u47.eval(lgNearIntTrack, v1587);

                if v1588 == nil then
                    v1588 = v1586.lgNearInt;
                end;
            else
                v1588 = v1586.lgNearInt;
            end;

            local v1589 = tonumber(v1588);
            local v1590 = ((v1589 == nil or not v1589) and 0.3 or v1589) * u1533;

            if lv.NearIntensity ~= v1590 then
                inst.NearIntensity = v1590;
                lv.NearIntensity = v1590;
            end;

            local v1591 = block;
            local v1592 = u1530;
            local lgFocusDistTrack = v1591.lgFocusDistTrack;
            local v1593;

            if lgFocusDistTrack and lgFocusDistTrack.animated then
                v1593 = u47.eval(lgFocusDistTrack, v1592);

                if v1593 == nil then
                    v1593 = v1591.lgFocusDist;
                end;
            else
                v1593 = v1591.lgFocusDist;
            end;

            local v1594 = tonumber(v1593);
            local v1595 = (v1594 == nil or not v1594) and 20 or v1594;

            if lv.FocusDistance ~= v1595 then
                inst.FocusDistance = v1595;
                lv.FocusDistance = v1595;
            end;

            local v1596 = block;
            local v1597 = u1530;
            local lgInFocusTrack = v1596.lgInFocusTrack;
            local v1598;

            if lgInFocusTrack and lgInFocusTrack.animated then
                v1598 = u47.eval(lgInFocusTrack, v1597);

                if v1598 == nil then
                    v1598 = v1596.lgInFocus;
                end;
            else
                v1598 = v1596.lgInFocus;
            end;

            local v1599 = tonumber(v1598);
            local v1600 = (v1599 == nil or not v1599) and 10 or v1599;

            if lv.InFocusRadius ~= v1600 then
                inst.InFocusRadius = v1600;
                lv.InFocusRadius = v1600;
            end;
        elseif name == "Bloom" then
            local v1601 = block;
            local v1602 = u1530;
            local lgBloomIntTrack = v1601.lgBloomIntTrack;
            local v1603;

            if lgBloomIntTrack and lgBloomIntTrack.animated then
                v1603 = u47.eval(lgBloomIntTrack, v1602);

                if v1603 == nil then
                    v1603 = v1601.lgBloomInt;
                end;
            else
                v1603 = v1601.lgBloomInt;
            end;

            local v1604 = tonumber(v1603);
            local v1605 = ((v1604 == nil or not v1604) and 1 or v1604) * u1533;

            if lv.Intensity ~= v1605 then
                inst.Intensity = v1605;
                lv.Intensity = v1605;
            end;

            local v1606 = block;
            local v1607 = u1530;
            local lgBloomSizeTrack = v1606.lgBloomSizeTrack;
            local v1608;

            if lgBloomSizeTrack and lgBloomSizeTrack.animated then
                v1608 = u47.eval(lgBloomSizeTrack, v1607);

                if v1608 == nil then
                    v1608 = v1606.lgBloomSize;
                end;
            else
                v1608 = v1606.lgBloomSize;
            end;

            local v1609 = tonumber(v1608);
            local v1610 = ((v1609 == nil or not v1609) and 24 or v1609) * u1533;

            if lv.Size ~= v1610 then
                inst.Size = v1610;
                lv.Size = v1610;
            end;

            local v1611 = block;
            local v1612 = u1530;
            local lgBloomThreshTrack = v1611.lgBloomThreshTrack;
            local v1613;

            if lgBloomThreshTrack and lgBloomThreshTrack.animated then
                v1613 = u47.eval(lgBloomThreshTrack, v1612);

                if v1613 == nil then
                    v1613 = v1611.lgBloomThresh;
                end;
            else
                v1613 = v1611.lgBloomThresh;
            end;

            local v1614 = tonumber(v1613);
            local v1615 = 1 + (((v1614 == nil or not v1614) and 0.85 or v1614) - 1) * u1533;

            if lv.Threshold ~= v1615 then
                inst.Threshold = v1615;
                lv.Threshold = v1615;
            end;
        end;
    end);

    return true;
end;

function u1511.destroy(u1616) -- Line: 4545
    if u1616.inst then
        pcall(function() -- Line: 4546
            -- upvalues: u1616 (copy)
            u1616.inst:Destroy();
        end);
    end;

    if u1616.orig then
        local Lighting = game:GetService("Lighting");
        pcall(function() -- Line: 4549
            -- upvalues: Lighting (copy), u1616 (copy)
            Lighting.Ambient = u1616.orig.amb;
            Lighting.OutdoorAmbient = u1616.orig.oamb;
            Lighting.Brightness = u1616.orig.bri;
            Lighting.ExposureCompensation = u1616.orig.exp;
        end);
    end;
end;

local u1617 = {};

local function debrisParent(p1618) -- Line: 4581
    return workspace:FindFirstChild("Effects") or (workspace:FindFirstChild("Thrown") or p1618 and p1618.container or workspace);
end;

local function moduleFor(p1619, p1620) -- Line: 4588
    p1619.mods = p1619.mods or {};
    local v1621 = p1619.mods[p1620];

    if v1621 ~= nil then
        return v1621 or nil;
    end;

    local v1622 = p1619.data and p1619.data.modules and p1619.data.modules[p1620];
    local v1623 = nil;

    if type(v1622) ~= "table" then
        if type(v1622) == "string" and (#v1622 > 0 and type(loadstring) == "function") then
            local v1624 = loadstring(v1622, "=VFXCoreMod:" .. tostring(p1620));

            if v1624 then
                local v1625;
                v1625, v1622 = pcall(v1624);

                if v1625 then
                    if type(v1622) ~= "table" then
                        v1622 = v1623;
                    end;
                else
                    v1622 = v1623;
                end;
            else
                v1622 = v1623;
            end;
        else
            v1622 = v1623;
        end;
    end;

    p1619.mods[p1620] = v1622 or false;

    return v1622;
end;

local function blockSeedRT(p1626) -- Line: 4610
    return Random.new():NextInteger(1, 2000000000);
end;

local function blockSeedAuthored(p1627) -- Line: 4620
    local v1628 = tostring(p1627.id or (p1627.name or "x"));
    local v1629 = 0;

    for i = 1, #v1628 do
        v1629 = (v1629 * 31 + string.byte(v1628, i)) % 2147483647;
        local _ = i;
    end;

    local v1630 = tonumber(p1627.simSalt);

    return (v1629 + 1 + ((v1630 == nil or not v1630) and 0 or v1630)) % 2147483647 + 1;
end;

u108 = function(p1631, p1632, p1633) -- Line: 4637, Name: resolveWhitelist
    -- upvalues: u3 (copy), warnOnce (copy)
    if (type(p1631) ~= "table" or #p1631 == 0) and (p1633 and p1633.fileWhitelist) then
        p1631 = p1633.fileWhitelist;
    end;

    local u1634;

    if p1632 then
        u1634 = p1632.whitelist;
    else
        u1634 = p1632;
    end;

    if type(u1634) ~= "table" or #u1634 <= 0 then
        u1634 = u3.DefaultWhitelist;

        if type(u1634) ~= "table" or #u1634 <= 0 then
            u1634 = nil;
        end;
    end;

    if u1634 then
        local v1635;

        if p1632 and p1632.whitelistOverride ~= nil then
            v1635 = p1632.whitelistOverride == true;
        else
            v1635 = u3.WhitelistOverride == true;
        end;

        if v1635 then
            local v1636 = {};

            for _, v in ipairs(u1634) do
                if typeof(v) == "Instance" then
                    v1636[#v1636 + 1] = v;
                end;
            end;

            if #v1636 > 0 then
                return v1636;
            end;
        end;
    end;

    local u1637 = {};
    local u1638 = nil;

    if type(p1631) == "table" then
        for _, v in ipairs(p1631) do
            if type(v) == "table" and (type(v.path) == "string" and v.path ~= "") then
                local l_game = game;
                local v1639 = v;
                local v1640 = true;

                for i in string.gmatch(v.path, "[^%.]+") do
                    if l_game == game and i == "Workspace" then
                        l_game = workspace;
                    else
                        local v1641 = l_game:FindFirstChild(i);

                        if not v1641 then
                            v1640 = false;
                            break;
                        end;

                        l_game = v1641;
                    end;
                end;

                if v1640 and (l_game and l_game ~= game) then
                    table.insert(u1637, l_game);
                else
                    u1638 = u1638 or {};
                    u1638[#u1638 + 1] = v1639.path;
                end;
            end;
        end;
    end;

    if u1638 and p1633 then
        warnOnce(p1633, "wl:" .. table.concat(u1638, ","), function() -- Line: 4677
            -- upvalues: u1638 (ref), u1637 (copy), u1634 (copy)
            return ("whitelist path(s) %s not found in this place - %s"):format(table.concat(u1638, ", "), #u1637 > 0 and "using only the ones that resolved" or (u1634 and "falling back to the runtime whitelist" or "no whitelist, raycasting against everything"));
        end);
    end;

    if #u1637 == 0 and u1634 then
        for _, v in ipairs(u1634) do
            if typeof(v) == "Instance" then
                table.insert(u1637, v);
            end;
        end;
    end;

    if #u1637 == 0 then
        return nil;
    end;

    return u1637;
end;

u148 = function(u1642, u1643, u1644) -- Line: 4712
    -- upvalues: multiCount (copy), u108 (ref), blockWorldCF (copy), blockSeedAuthored (copy)
    u1644.sparkCache = u1644.sparkCache or {};
    local v1645 = u1644.sparkCache[u1642];

    if v1645 then
        return v1645;
    end;

    if u1644._sparkBaking == u1642 then
        return nil;
    end;

    u1644._sparkBaking = u1642;

    local function crawlPath(p1646, p1647, p1648, p1649, p1650, p1651, p1652, u1653) -- Line: 4721
        local v1654 = 0.5 * u1653;
        local v1655 = 2 * u1653;

        local function flat(p1656, p1657) -- Line: 4725
            local v1658 = p1656 - p1657 * p1656:Dot(p1657);

            if v1658.Magnitude < 0.0001 then
                return nil;
            end;

            return v1658.Unit;
        end;

        local function fold(p1659, p1660, p1661) -- Line: 4730
            local v1662 = p1660:Cross(p1661);

            if v1662.Magnitude < 0.0001 then
                local v1663 = p1659 - p1661 * p1659:Dot(p1661);

                if v1663.Magnitude < 0.0001 then
                    return nil;
                end;

                return v1663.Unit;
            end;

            local Unit = v1662.Unit;
            local v1664 = Unit * p1659:Dot(Unit) + Unit:Cross(p1661) * p1659:Dot(Unit:Cross(p1660));

            if v1664.Magnitude >= 0.0001 then
                return v1664.Unit;
            end;

            local v1665 = p1659 - p1661 * p1659:Dot(p1661);

            if v1665.Magnitude < 0.0001 then
                return nil;
            end;

            return v1665.Unit;
        end;

        local Position = p1646.Position;
        local v1666 = workspace:Raycast(p1646.Position + Vector3.new(0, 1, 0) * v1654, Vector3.new(-0, -1, -0) * (v1654 + 50 * u1653), p1652);
        local u1667;

        if v1666 then
            Position = v1666.Position;
            u1667 = v1666.Normal;
        else
            u1667 = Vector3.new(0, 1, 0);
        end;

        local v1668 = u1667;
        local v1669 = p1647 - v1668 * p1647:Dot(v1668);
        local u1670;

        if v1669.Magnitude < 0.0001 then
            u1670 = nil;
        else
            u1670 = v1669.Unit;
        end;

        if not u1670 then
            local LookVector = p1646.LookVector;
            local v1671 = u1667;
            local v1672 = LookVector - v1671 * LookVector:Dot(v1671);

            if v1672.Magnitude < 0.0001 then
                u1670 = nil;
            else
                u1670 = v1672.Unit;
            end;

            if not u1670 then
                local v1673 = u1667;
                local v1674 = Vector3.new(1, 0, 0) - v1673 * (Vector3.new(1, 0, 0)):Dot(v1673);
                local v1675;

                if v1674.Magnitude < 0.0001 then
                    v1675 = nil;
                else
                    v1675 = v1674.Unit;
                end;

                u1670 = v1675 or Vector3.new(0, 0, 1);
            end;
        end;

        local v1677 = { (function() -- Line: 4742, Name: snap
                -- upvalues: Position (ref), u1667 (ref), u1653 (copy), u1670 (ref)
                local v1676 = Position + u1667 * (0.05 * u1653);

                return CFrame.lookAt(v1676, v1676 + u1670, u1667);
            end)() };
        local v1678 = 2 * u1653;
        local v1679 = 0;
        local v1680 = nil;
        local v1681 = false;
        local v1682 = 0;

        while true do
            if v1679 >= p1650 then
                v1679 = v1680;
                break;
            end;

            local v1683 = p1648 * p1651;
            local math_ceil_ret = math.ceil(v1683 / v1678);
            local math_max_ret = math.max(1, math_ceil_ret);
            local v1684 = v1683 / math_max_ret;

            for i = 1, math_max_ret do
                local v1685 = Position;
                local v1686 = u1667;
                local v1687 = u1670;
                local v1688 = workspace:Raycast(Position + u1667 * v1654, u1670 * (v1684 + v1654), p1652);

                if v1688 and v1688.Normal:Dot(u1667) < 0.7 then
                    local v1689 = fold(u1670, u1667, v1688.Normal);

                    if not v1689 then
                        local v1690 = u1667;
                        local Normal = v1688.Normal;
                        local v1691 = v1690 - Normal * v1690:Dot(Normal);

                        if v1691.Magnitude < 0.0001 then
                            v1689 = nil;
                        else
                            v1689 = v1691.Unit;
                        end;
                    end;

                    v1682 = v1682 + (v1688.Position - (Position + u1667 * v1654)).Magnitude;
                    Position = v1688.Position;
                    u1667 = v1688.Normal;

                    if v1689 then
                        u1670 = v1689;
                    end;
                else
                    local v1692 = Position + u1670 * v1684;
                    local v1693 = v1654 + v1684;
                    local v1694 = workspace:Raycast(v1692 + u1667 * v1693, -u1667 * (v1693 + v1655), p1652);

                    if v1694 and v1694.Normal:Dot(u1667) > 0.2 then
                        Position = v1694.Position;
                        u1670 = fold(u1670, u1667, v1694.Normal) or u1670;
                        u1667 = v1694.Normal;
                    else
                        local v1695 = workspace:Raycast(v1692 - u1667 * v1654, -u1670 * (v1684 + v1654 * 2), p1652);

                        if v1695 then
                            local v1696 = fold(u1670, u1667, v1695.Normal);

                            if not v1696 then
                                local v1697 = -u1667;
                                local Normal = v1695.Normal;
                                local v1698 = v1697 - Normal * v1697:Dot(Normal);

                                if v1698.Magnitude < 0.0001 then
                                    v1696 = nil;
                                else
                                    v1696 = v1698.Unit;
                                end;
                            end;

                            Position = v1695.Position;
                            u1667 = v1695.Normal;

                            if v1696 then
                                u1670 = v1696;
                            end;
                        else
                            Position = v1692;
                        end;
                    end;

                    v1682 = v1682 + v1684;
                end;

                if u1667.Y < -0.5 then
                    Position = v1685;
                    u1667 = v1686;
                    u1670 = v1687;
                    v1681 = true;
                    break;
                end;

                if p1649 <= v1682 then
                    break;
                end;

                local _ = i;
            end;

            v1679 = v1679 + p1651;
            local v1699 = Position + u1667 * (0.05 * u1653);
            v1677[#v1677 + 1] = CFrame.lookAt(v1699, v1699 + u1670, u1667);

            if p1649 <= v1682 or v1681 then
                break;
            end;
        end;

        return v1677, v1679, v1681;
    end;

    if u1642.name == "Interval" then
        local v1700 = u1644.scale or 1;
        local v1701, v1702 = multiCount(u1642);
        local v1703 = tonumber(v1701);
        local math_floor_ret = math.floor(v1703 == nil and 1 or (v1703 or 1));
        local math_max_ret = math.max(math_floor_ret, 1);
        local v1704 = tonumber(u1642.ivLength);
        local v1705 = math.max(v1704 == nil and 100 or (v1704 or 100), 0) * v1700;
        local v1706 = tonumber(u1642.ivSpacing);
        local v1707 = math.max((v1706 == nil or not v1706) and 10 or v1706, 0.5) * v1700;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.IgnoreWater = true;
        local v1708 = u108(u1642.mbWhitelist, u1643, u1644);

        if v1708 then
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = v1708;
        else
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            local v1709 = {};

            if u1644.container then
                v1709[#v1709 + 1] = u1644.container;
            end;

            if u1643.character then
                v1709[#v1709 + 1] = u1643.character;
            end;

            local Effects = workspace:FindFirstChild("Effects");

            if Effects then
                v1709[#v1709 + 1] = Effects;
            end;

            local Thrown = workspace:FindFirstChild("Thrown");

            if Thrown then
                v1709[#v1709 + 1] = Thrown;
            end;

            if workspace.CurrentCamera then
                v1709[#v1709 + 1] = workspace.CurrentCamera;
            end;

            RaycastParams_new_ret.FilterDescendantsInstances = v1709;
        end;

        local v1710 = nil;
        local v1711 = nil;
        local v1712 = false;
        local __ivPath = u1642.__ivPath;
        local u1713;

        if type(__ivPath) == "table" and #__ivPath >= 2 then
            u1713 = {};

            for i = 1, #__ivPath - 1 do
                local v1714 = __ivPath[i];
                local v1715 = __ivPath[i + 1];
                local Vector3_new_ret = Vector3.new(v1715.X - v1714.X, 0, v1715.Z - v1714.Z);
                local v1716;

                if Vector3_new_ret.Magnitude > 0.001 then
                    local Unit = Vector3_new_ret.Unit;
                    u1713[#u1713 + 1] = CFrame.lookAt(v1714, v1714 + Unit);
                    u1713[#u1713 + 1] = CFrame.lookAt(v1715, v1715 + Unit);
                    v1716 = i;
                else
                    v1716 = i;
                end;
            end;

            if #u1713 > 0 then
                v1711 = u1713[1];
                v1710 = true;
                v1712 = true;
            else
                u1713 = nil;
            end;
        else
            u1713 = nil;
        end;

        if not u1713 then
            local v1717;
            v1717, v1711 = pcall(blockWorldCF, u1642, u1643, u1644, 0);

            if not (v1717 and v1711) then
                u1644._sparkBaking = nil;

                return nil;
            end;

            local v1718 = 60 * v1700;
            local v1719 = (math_max_ret - 1) * v1707;
            local math_min_ret = math.min(v1705, v1719 + 2 * v1707);
            local math_max_ret2 = math.max(math_min_ret, 0.01);
            local v1720, v1721;
            v1720, v1721, v1710 = crawlPath(v1711, v1711.LookVector, v1718, math_max_ret2, math.min(math_max_ret2 / v1718 + 2, 300), 0.016666666666666666, RaycastParams_new_ret, v1700);
            u1713 = v1720;
            local v1722 = 0;

            for i = 2, #u1713 do
                v1722 = v1722 + (u1713[i].Position - u1713[i - 1].Position).Magnitude;
                local _ = i;
            end;

            if not (v1710 or (math_max_ret2 >= v1705 or v1722 >= v1719)) then
                local v1723;
                u1713, v1723, v1710 = crawlPath(v1711, v1711.LookVector, v1718, math.max(v1705, 0.01), math.min(v1705 / v1718 + 2, 300), 0.016666666666666666, RaycastParams_new_ret, v1700);
            end;
        end;

        local u1724 = { 0 };

        for i = 2, #u1713 do
            u1724[i] = u1724[i - 1] + (u1713[i].Position - u1713[i - 1].Position).Magnitude;
            local _ = i;
        end;

        local function frameAt(p1725) -- Line: 4871
            -- upvalues: u1713 (ref), u1724 (copy)
            local v1726 = #u1713;

            if p1725 <= 0 or v1726 == 1 then
                return u1713[1];
            end;

            if u1724[v1726] <= p1725 then
                return u1713[v1726];
            end;

            local v1727 = 1;

            while v1726 - v1727 > 1 do
                local v1728 = (v1727 + v1726) // 2;

                if u1724[v1728] <= p1725 then
                    v1727 = v1728;
                    v1728 = v1726;
                end;

                v1726 = v1728;
            end;

            local v1729 = u1724[v1726] - u1724[v1727];

            return u1713[v1727]:Lerp(u1713[v1726], v1729 > 0 and (p1725 - u1724[v1727]) / v1729 or 0);
        end;

        local v1730;

        if v1712 then
            v1730 = RaycastParams.new();
            v1730.IgnoreWater = true;
            v1730.RespectCanCollide = true;
            v1730.FilterType = RaycastParams_new_ret.FilterType;
            v1730.FilterDescendantsInstances = RaycastParams_new_ret.FilterDescendantsInstances;
        else
            v1730 = nil;
        end;

        local v1731 = {};

        for i = 1, math_max_ret do
            local v1732 = frameAt((i - 1) * v1707);

            if v1712 then
                local v1733 = workspace:Spherecast(v1732.Position + Vector3.new(0, 6 * v1700, 0), v1700, Vector3.new(0, -40 * v1700, 0), v1730);

                if v1733 then
                    v1732 = v1732.Rotation + Vector3.new(v1732.X, v1733.Position.Y, v1732.Z);
                end;
            end;

            v1731[i] = {
                snaps = { v1732 },
                birth = v1702 and (v1702[i] or 0) or 0,
                pv = v1711,
                dead = v1710 and (i - 1) * v1707 > u1724[#u1724] + 0.5 and true or nil
            };
            local _ = i;
        end;

        local v1734 = {
            paths = v1731,
            count = math_max_ret,
            births = v1702
        };
        u1644.sparkCache[u1642] = v1734;
        u1644._sparkBaking = nil;

        return v1734;
    end;

    if u1642.name == "Bullet" then
        if u1642.__live then
            local success, result = pcall(blockWorldCF, u1642, u1643, u1644, 0);
            local v1735 = u1644.liveBulletCF or (success and result and result or CFrame.new());
            local v1736 = {
                birth = 0,
                live = true,
                snaps = { v1735 },
                pv = v1735,
                liveCF = v1735
            };
            u1644.liveRecs = u1644.liveRecs or {};
            u1644.liveRecs[u1642] = v1736;
            local v1737 = {
                count = 1,
                paths = { v1736 }
            };
            u1644.sparkCache[u1642] = v1737;
            u1644._sparkBaking = nil;

            return v1737;
        end;

        local v1738 = u1644.scale or 1;
        local v1739 = tonumber(u1642.duration);
        local math_max_ret = math.max(v1739 == nil and 1 or (v1739 or 1), 0.05);
        local v1740, v1741 = multiCount(u1642);
        local v1742 = tonumber(v1740);
        local math_floor_ret = math.floor((v1742 == nil or not v1742) and 1 or v1742);
        local math_max_ret2 = math.max(math_floor_ret, 1);
        local v1743 = tonumber(u1642.buSpeedMin);
        local v1744 = (v1743 == nil and 80 or (v1743 or 80)) * v1738;
        local v1745 = tonumber(u1642.buSpeedMax);
        local v1746 = ((v1745 == nil or not v1745) and 80 or v1745) * v1738;
        local v1747 = tonumber(u1642.buSpread);
        local v1748 = (v1747 == nil or not v1747) and 0 or v1747;
        local v1749 = tonumber(u1642.buGravity);
        local v1750 = ((v1749 == nil or not v1749) and 15 or v1749) * v1738;
        local v1751 = tonumber(u1642.buMaxDist);
        local v1752 = math.max((v1751 == nil or not v1751) and 100 or v1751, 1) * v1738;
        local v1753 = u1642.mbDetect == true;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.IgnoreWater = true;
        local v1754 = u108(u1642.mbWhitelist, u1643, u1644);

        if v1754 then
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = v1754;
        else
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            local v1755 = {};

            if u1644.container then
                v1755[#v1755 + 1] = u1644.container;
            end;

            if u1643.character then
                v1755[#v1755 + 1] = u1643.character;
            end;

            local Effects = workspace:FindFirstChild("Effects");

            if Effects then
                v1755[#v1755 + 1] = Effects;
            end;

            if workspace.CurrentCamera then
                v1755[#v1755 + 1] = workspace.CurrentCamera;
            end;

            RaycastParams_new_ret.FilterDescendantsInstances = v1755;
        end;

        local success, result = pcall(blockWorldCF, u1642, u1643, u1644, 0);
        local v1756 = success and result and result or nil;

        if not v1756 then
            u1644._sparkBaking = nil;

            return nil;
        end;

        local Random_new_ret = Random.new((blockSeedAuthored(u1642)));
        local v1757 = {};

        for i = 1, math_max_ret2 do
            local v1758 = v1741 and (v1741[i] or 0) or 0;
            local v1759;

            if v1741 then
                local math_clamp_ret = math.clamp(v1758, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1642, u1643, u1644, math_clamp_ret);

                if success2 then
                    v1759 = result2 or v1756;
                else
                    v1759 = v1756;
                end;
            else
                v1759 = v1756;
            end;

            local v1760 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v1761 = Random_new_ret:NextNumber(0, (math.max(v1748, 0)));
            local math_rad_ret = math.rad(v1761);
            local v1762 = CFrame.new(Vector3.new(0, 0, 0), v1759.LookVector) * CFrame.Angles(math_rad_ret * math.sin(v1760), math_rad_ret * math.cos(v1760), 0);
            local v1763 = Random_new_ret:NextNumber(math.min(v1744, v1746), (math.max(v1744, v1746)));
            local v1764 = v1762.LookVector * v1763;
            local Position = v1759.Position;
            local v1765 = { CFrame.new(Position, Position + v1762.LookVector) };
            local v1766 = 0;
            local v1767 = 0;
            local v1768 = nil;
            local v1769 = nil;
            local v1770 = nil;
            local v1771 = v1752 / math.max(v1763, 1);
            local v1772 = math.max(v1771, math_max_ret) + 2;
            local math_min_ret = math.min(v1772, 60);

            if v1741 and u1642.mbPersist == false then
                math_min_ret = math.max(math_max_ret - v1758, 0.05);
            end;

            local v1773, v1774;

            if u1642.buCrawl == true then
                v1765, v1768 = crawlPath(v1759, v1762.LookVector, v1763, v1752, math_min_ret, 0.016666666666666666, RaycastParams_new_ret, v1738);
                v1773 = i;
                v1774 = math_min_ret;
            else
                v1773 = i;
                v1774 = math_min_ret;
                math_min_ret = v1766;
            end;

            while math_min_ret < v1774 do
                v1764 = v1764 - Vector3.new(0, v1750 * 0.016666666666666666, 0);
                local v1775 = v1764 * 0.016666666666666666;
                local v1776;

                if v1753 then
                    v1776 = workspace:Raycast(Position, v1775, RaycastParams_new_ret) or nil;
                else
                    v1776 = nil;
                end;

                if v1776 then
                    Position = v1776.Position + v1776.Normal * 0.05;
                    local Normal = v1776.Normal;
                    local v1777 = v1764 - Normal * v1764:Dot(Normal);

                    if v1777.Magnitude < 0.0001 then
                        v1777 = v1759.LookVector - Normal * v1759.LookVector:Dot(Normal);
                    end;

                    if v1777.Magnitude < 0.0001 then
                        v1770 = CFrame.new(v1776.Position);
                    else
                        v1770 = CFrame.lookAt(v1776.Position, v1776.Position + v1777.Unit, Normal);
                    end;

                    v1769 = math_min_ret;
                    v1768 = v1769;
                    local v1778 = v1769;
                    v1769 = v1768;
                    v1778 = v1768;
                else
                    Position = Position + v1775;
                    v1767 = v1767 + v1775.Magnitude;

                    if v1752 <= v1767 then
                        v1768 = math_min_ret;
                    end;
                end;

                math_min_ret = math_min_ret + 0.016666666666666666;
                v1765[#v1765 + 1] = CFrame.lookAt(Position, Position + (v1764.Magnitude > 0.05 and v1764.Unit or (v1765[#v1765] and v1765[#v1765].LookVector or v1759.LookVector)));

                if v1768 then
                    break;
                end;
            end;

            v1757[v1773] = {
                snaps = v1765,
                settleT = v1768,
                birth = v1758,
                pv = v1759,
                contactT = v1769,
                contactCF = v1770
            };
        end;

        local v1779 = {
            paths = v1757,
            count = math_max_ret2,
            births = v1741
        };
        u1644.sparkCache[u1642] = v1779;
        u1644._sparkBaking = nil;

        return v1779;
    end;

    if u1642.name ~= "Ember" and (u1642.name ~= "Shape" and u1642.name ~= "Suction") then
        local v1780 = tonumber(u1642.duration);
        local math_max_ret = math.max((v1780 == nil or not v1780) and 1 or v1780, 0.05);
        local v1781, v1782 = multiCount(u1642);
        local v1783 = tonumber(v1781);
        local math_floor_ret = math.floor(v1783 == nil and 5 or (v1783 or 5));
        local math_max_ret2 = math.max(math_floor_ret, 1);
        local v1784 = tonumber(u1642.mpSpeedMin);
        local v1785 = (v1784 == nil and 20 or (v1784 or 20)) * (u1644.scale or 1);
        local v1786 = tonumber(u1642.mpSpeedMax);
        local v1787 = (v1786 == nil and 40 or (v1786 or 40)) * (u1644.scale or 1);
        local v1788 = tonumber(u1642.mpSpread);
        local v1789 = v1788 == nil and 30 or (v1788 or 30);
        local v1790 = tonumber(u1642.mpBounce);
        local math_clamp_ret = math.clamp(v1790 == nil and 0.4 or (v1790 or 0.4), 0, 1);
        local v1791 = tonumber(u1642.mpMaxBounces);
        local math_floor_ret2 = math.floor((v1791 == nil or not v1791) and 5 or v1791);
        local math_max_ret3 = math.max(0, math_floor_ret2);
        local v1792 = u1642.mpPersist == true;
        local v1793;

        if v1782 == nil then
            v1793 = false;
        else
            v1793 = u1642.mbPersist ~= false;
        end;

        local v1794;

        if v1792 then
            v1794 = math.min(math_max_ret + 30, 120) or math_max_ret;
        else
            v1794 = math_max_ret;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.IgnoreWater = true;
        local v1795 = u108(u1642.mpWhitelist, u1643, u1644);

        if v1795 then
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = v1795;
        else
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            local v1796 = {};

            if u1644.container then
                v1796[#v1796 + 1] = u1644.container;
            end;

            if u1643.character then
                v1796[#v1796 + 1] = u1643.character;
            end;

            local Effects = workspace:FindFirstChild("Effects");

            if Effects then
                v1796[#v1796 + 1] = Effects;
            end;

            RaycastParams_new_ret.FilterDescendantsInstances = v1796;
        end;

        local success, result = pcall(blockWorldCF, u1642, u1643, u1644, 0);
        local v1797 = success and result and result or nil;

        if not v1797 then
            u1644._sparkBaking = nil;

            return nil;
        end;

        local Random_new_ret = Random.new((blockSeedAuthored(u1642)));
        local v1798 = workspace.Gravity * (u1644.scale or 1);
        local v1799 = {};

        for i = 1, math_max_ret2 do
            local v1800 = v1782 and (v1782[i] or 0) or 0;
            local v1801;

            if v1782 then
                local math_clamp_ret2 = math.clamp(v1800, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1642, u1643, u1644, math_clamp_ret2);

                if success2 then
                    v1801 = result2 or v1797;
                else
                    v1801 = v1797;
                end;
            else
                v1801 = v1797;
            end;

            local v1802;

            if v1782 then
                v1802 = (v1792 or v1793) and 30 or math.max(math_max_ret - v1800, 0.05);
            else
                v1802 = v1794;
            end;

            local v1803 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v1804 = Random_new_ret:NextNumber(0, (math.max(v1789, 0)));
            local math_rad_ret = math.rad(v1804);
            local v1805 = CFrame.new(Vector3.new(0, 0, 0), v1801.LookVector) * CFrame.Angles(math_rad_ret * math.sin(v1803), math_rad_ret * math.cos(v1803), 0);
            local v1806 = v1805.LookVector * Random_new_ret:NextNumber(math.min(v1785, v1787), (math.max(v1785, v1787)));
            local Position = v1801.Position;
            local v1807 = { CFrame.new(Position, Position + v1805.LookVector) };
            local v1808 = nil;
            local v1809 = nil;
            local v1810 = 0;
            local v1811 = nil;
            local v1812 = 0;

            while v1810 < v1802 do
                v1806 = v1806 - Vector3.new(0, v1798 * 0.016666666666666666, 0);
                local v1813 = v1806 * 0.016666666666666666;
                local v1814 = workspace:Raycast(Position, v1813, RaycastParams_new_ret);

                if v1814 then
                    if not v1811 then
                        local Normal = v1814.Normal;
                        local v1815 = v1806 - Normal * v1806:Dot(Normal);

                        if v1815.Magnitude < 0.0001 then
                            v1815 = v1801.LookVector - Normal * v1801.LookVector:Dot(Normal);
                        end;

                        v1809 = v1815.Magnitude > 0.0001 and CFrame.lookAt(v1814.Position, v1814.Position + v1815.Unit, Normal) or CFrame.new(v1814.Position);
                        v1811 = v1810;
                    end;

                    Position = v1814.Position + v1814.Normal * 0.05;
                    v1812 = v1812 + 1;

                    if math_max_ret3 < v1812 then
                        v1806 = Vector3.new(0, 0, 0);

                        if not v1808 then
                            v1808 = v1810;
                        end;
                    else
                        v1806 = (v1806 - 2 * v1806:Dot(v1814.Normal) * v1814.Normal) * math_clamp_ret;
                    end;
                else
                    Position = Position + v1813;
                end;

                v1810 = v1810 + 0.016666666666666666;
                v1807[#v1807 + 1] = CFrame.lookAt(Position, Position + (v1806.Magnitude > 0.05 and v1806.Unit or (v1807[#v1807] and v1807[#v1807].LookVector or v1801.LookVector)));

                if v1808 then
                    break;
                end;
            end;

            v1799[i] = {
                snaps = v1807,
                settleT = v1808,
                birth = v1800,
                pv = v1801,
                contactT = v1811,
                contactCF = v1809
            };
        end;

        local v1816 = {
            paths = v1799,
            count = math_max_ret2,
            births = v1782
        };
        u1644.sparkCache[u1642] = v1816;
        u1644._sparkBaking = nil;

        return v1816;
    end;

    local v1817 = u1644.scale or 1;
    local v1818 = tonumber(u1642.duration);
    local math_max_ret = math.max((v1818 == nil or not v1818) and 1 or v1818, 0.05);
    local v1819, v1820 = multiCount(u1642);
    local v1821 = tonumber(v1819);
    local math_floor_ret = math.floor(v1821 == nil and 1 or (v1821 or 1));
    local math_max_ret2 = math.max(math_floor_ret, 1);
    local v1822 = u1642.mbPersist ~= false;
    local success, result = pcall(blockWorldCF, u1642, u1643, u1644, 0);
    local u1823 = success and result or nil;

    if not u1823 then
        u1644._sparkBaking = nil;

        return nil;
    end;

    local function pivotAtM(p1824) -- Line: 5037
        -- upvalues: blockWorldCF (ref), u1642 (copy), u1643 (copy), u1644 (copy), math_max_ret (copy), u1823 (ref)
        local math_clamp_ret = math.clamp(p1824, 0, math_max_ret);
        local success2, result2 = pcall(blockWorldCF, u1642, u1643, u1644, math_clamp_ret);

        return success2 and result2 and result2 or u1823;
    end;

    local v1825;

    if u1642.mbDetect == true and u1642.name ~= "Suction" then
        v1825 = RaycastParams.new();
        v1825.IgnoreWater = true;
        local v1826 = u108(u1642.mbWhitelist, u1643, u1644);

        if v1826 then
            v1825.FilterType = Enum.RaycastFilterType.Include;
            v1825.FilterDescendantsInstances = v1826;
        else
            v1825.FilterType = Enum.RaycastFilterType.Exclude;
            local v1827 = {};

            if u1644.container then
                v1827[#v1827 + 1] = u1644.container;
            end;

            if u1643.character then
                v1827[#v1827 + 1] = u1643.character;
            end;

            local Effects = workspace:FindFirstChild("Effects");

            if Effects then
                v1827[#v1827 + 1] = Effects;
            end;

            if workspace.CurrentCamera then
                v1827[#v1827 + 1] = workspace.CurrentCamera;
            end;

            v1825.FilterDescendantsInstances = v1827;
        end;
    else
        v1825 = nil;
    end;

    local function contactAt(p1828, p1829) -- Line: 5060
        local Normal = p1828.Normal;
        local v1830 = p1829 - Normal * p1829:Dot(Normal);

        return v1830.Magnitude > 0.0001 and CFrame.lookAt(p1828.Position, p1828.Position + v1830.Unit, Normal) or CFrame.new(p1828.Position);
    end;

    local Random_new_ret = Random.new((blockSeedAuthored(u1642)));
    local v1831 = {};

    if u1642.name == "Ember" then
        local v1832 = tonumber(u1642.emSpeedMin);
        local v1833 = ((v1832 == nil or not v1832) and 180 or v1832) * v1817;
        local v1834 = tonumber(u1642.emSpeedMax);
        local v1835 = ((v1834 == nil or not v1834) and 180 or v1834) * v1817;
        local v1836 = tonumber(u1642.emSpread);
        local v1837 = (v1836 == nil or not v1836) and 45 or v1836;
        local v1838 = tonumber(u1642.emDrag);
        local math_max_ret3 = math.max((v1838 == nil or not v1838) and 2 or v1838, 0);
        local v1839 = tonumber(u1642.emTurb);
        local v1840 = ((v1839 == nil or not v1839) and 450 or v1839) * v1817;
        local v1841 = tonumber(u1642.emTurbSpeed);
        local v1842 = (v1841 == nil or not v1841) and 3 or v1841;
        local v1843 = u1642.emLinkTurb ~= false;
        local v1844 = tonumber(u1642.emSpin);
        local v1845 = (v1844 == nil or not v1844) and 0 or v1844;
        local v1846 = tonumber(u1642.emGravityY);
        local v1847 = ((v1846 == nil or not v1846) and -5 or v1846) * v1817;
        local v1848 = tonumber(u1642.emStop);
        local v1849 = math.max((v1848 == nil or not v1848) and 0.5 or v1848, 0) * v1817;
        local v1850 = tonumber(u1642.emLifeMin);
        local math_max_ret4 = math.max((v1850 == nil or not v1850) and 0.5 or v1850, 0.05);
        local v1851 = tonumber(u1642.emLifeMax);
        local math_max_ret5 = math.max((v1851 == nil or not v1851) and 1.5 or v1851, math_max_ret4);
        local v1852 = (u1642.emLifeMode or "Dynamic") ~= "Manual";

        for i = 1, math_max_ret2 do
            local v1853 = v1820 and (v1820[i] or 0) or 0;
            local v1854;

            if v1820 then
                local math_clamp_ret = math.clamp(v1853, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1642, u1643, u1644, math_clamp_ret);
                v1854 = success2 and result2 and result2 or u1823 or u1823;
            else
                v1854 = u1823;
            end;

            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v1854.UpVector);
            local v1855 = (Random_new_ret:NextNumber() - 0.5) * v1837;
            local math_rad_ret = math.rad(v1855);
            local v1856 = (Random_new_ret:NextNumber() - 0.5) * v1837;
            local math_rad_ret2 = math.rad(v1856);
            local LookVector = (CFrame_lookAt_ret * CFrame.Angles(math_rad_ret, math_rad_ret2, 0)).LookVector;
            local v1857 = Random_new_ret:NextNumber(math.min(v1833, v1835), (math.max(v1833, v1835)));
            local v1858 = LookVector * v1857;
            local Position = v1854.Position;
            local v1859 = Random_new_ret:NextNumber() * 10000;
            local v1860 = Random_new_ret:NextNumber() * 10000;
            local v1861 = Random_new_ret:NextNumber() * 10000;
            local v1862 = Random_new_ret:NextNumber() * 10000;
            local Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), LookVector).Rotation;
            local v1863 = { CFrame.new(Position) * Rotation };
            local v1864;

            if v1852 then
                local math_min_ret = math.min(v1833, v1835);
                local math_max_ret6 = math.max(v1833, v1835);

                if math_max_ret6 - math_min_ret > 0.001 * v1817 then
                    v1864 = math_max_ret4 + (math_max_ret5 - math_max_ret4) * ((v1857 - math_min_ret) / (math_max_ret6 - math_min_ret));
                else
                    v1864 = Random_new_ret:NextNumber(math_max_ret4, math_max_ret5);
                end;
            else
                v1864 = Random_new_ret:NextNumber(math_max_ret4, math_max_ret5);
            end;

            if v1820 then
                if not (v1822 and v1864) then
                    local math_max_ret6 = math.max(math_max_ret - v1853, 0.05);
                    v1864 = math.min(v1864, math_max_ret6);
                end;
            else
                v1864 = math.min(v1864, math_max_ret);
            end;

            local v1865 = 0;
            local v1866 = nil;
            local v1867 = nil;

            while v1865 < v1864 do
                local v1868 = (v1858 + Vector3.new(0, v1847 * 0.016666666666666666, 0)) * math.clamp(1 - math_max_ret3 * 0.016666666666666666, 0, 1);
                v1858 = v1868.Magnitude < v1849 and Vector3.new(0, 0, 0) or v1868;
                local v1869 = v1858.Magnitude / math.max(v1857, 0.001);
                local math_clamp_ret = math.clamp(v1869, 0, 1);
                local v1870;

                if v1843 then
                    v1870 = v1840 * math_clamp_ret or v1840;
                else
                    v1870 = v1840;
                end;

                local v1871 = v1865 * v1842;
                local math_noise_ret = math.noise(v1871, v1859);
                local math_noise_ret2 = math.noise(v1871, v1860);
                local Vector3_new_ret = Vector3.new(math_noise_ret, math_noise_ret2, math.noise(v1871, v1861));
                local v1872 = Position + v1858 * 0.016666666666666666 + Vector3_new_ret * v1870 * 0.016666666666666666;

                if v1825 and (not v1866 and (v1872 - Position).Magnitude > 0.0001) then
                    local v1873 = workspace:Raycast(Position, v1872 - Position, v1825);

                    if v1873 then
                        v1867 = contactAt(v1873, v1858);
                        v1866 = v1865;
                    end;
                end;

                local v1874;

                if v1843 then
                    v1874 = v1845 * math_clamp_ret or v1845;
                else
                    v1874 = v1845;
                end;

                if v1874 > 0.01 then
                    local CFrame_Angles = CFrame.Angles;
                    local v1875 = math.noise(v1865, v1862) * v1874 * 10;
                    local math_rad_ret3 = math.rad(v1875);
                    local v1876 = math.noise(v1865, v1862 + 10) * v1874 * 10;
                    local math_rad_ret4 = math.rad(v1876);
                    local v1877 = math.noise(v1865, v1862 + 20) * v1874 * 10;
                    Rotation = Rotation * CFrame_Angles(math_rad_ret3, math_rad_ret4, (math.rad(v1877)));
                elseif v1858.Magnitude > 0.05 then
                    Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), v1858.Unit).Rotation;
                end;

                v1865 = v1865 + 0.016666666666666666;
                v1863[#v1863 + 1] = CFrame.new(v1872) * Rotation;
                Position = v1872;
            end;

            v1831[i] = {
                snaps = v1863,
                settleT = v1864,
                birth = v1853,
                pv = v1854,
                contactT = v1866,
                contactCF = v1867
            };
        end;
    elseif u1642.name == "Shape" then
        local v1878 = u1642.shKind or "Block";
        local v1879 = u1642.shFill or "Volume";
        local v1880 = tonumber(u1642.shArc);
        local math_clamp_ret = math.clamp((v1880 == nil or not v1880) and 360 or v1880, 1, 360);
        local v1881 = tonumber(u1642.shSizeX);
        local v1882 = math.max((v1881 == nil or not v1881) and 8 or v1881, 0) * v1817;
        local v1883 = tonumber(u1642.shSizeY);
        local v1884 = math.max((v1883 == nil or not v1883) and 2 or v1883, 0) * v1817;
        local v1885 = tonumber(u1642.shSizeZ);
        local v1886 = math.max((v1885 == nil or not v1885) and 8 or v1885, 0) * v1817;
        local v1887 = tonumber(u1642.shSpeedMin);
        local v1888 = ((v1887 == nil or not v1887) and 10 or v1887) * v1817;
        local v1889 = tonumber(u1642.shSpeedMax);
        local v1890 = ((v1889 == nil or not v1889) and 20 or v1889) * v1817;
        local v1891 = tonumber(u1642.shSpread);
        local v1892 = (v1891 == nil or not v1891) and 0 or v1891;
        local v1893 = tonumber(u1642.shLifeMin);
        local math_max_ret3 = math.max((v1893 == nil or not v1893) and 0.5 or v1893, 0.05);
        local v1894 = tonumber(u1642.shLifeMax);
        local math_max_ret4 = math.max((v1894 == nil or not v1894) and 1.5 or v1894, math_max_ret3);
        local v1895 = u1642.shLifeMode or "Block";
        local v1896 = tonumber(u1642.shOffX);
        local v1897 = tonumber(u1642.shOffY);
        local v1898 = tonumber(u1642.shOffZ);
        local v1899 = Vector3.new((v1896 == nil or not v1896) and 0 or v1896, (v1897 == nil or not v1897) and 0 or v1897, (v1898 == nil or not v1898) and 0 or v1898) * v1817;

        for i = 1, math_max_ret2 do
            local v1900;

            if v1879 == "Outline" then
                if v1878 == "Cylinder" then
                    local v1901 = Random_new_ret:NextNumber() * math.rad(math_clamp_ret);
                    local v1902 = math.cos(v1901) * v1882;
                    local v1903 = (Random_new_ret:NextNumber() - 0.5) * v1884;
                    local v1904 = math.sin(v1901) * v1882;
                    v1900 = Vector3.new(v1902, v1903, v1904);
                elseif v1878 == "Triangle" then
                    local v1905 = v1882 * 0.5;
                    local math_sqrt_ret = math.sqrt(v1905 * v1905 + v1886 * v1886);
                    local v1906 = Random_new_ret:NextNumber() * (math_sqrt_ret * 2 + v1882) * (math_clamp_ret / 360);
                    local v1907, v1908;

                    if v1906 < math_sqrt_ret then
                        local v1909 = v1906 / math.max(math_sqrt_ret, 1e-6);
                        v1907 = -v1905 * v1909;
                        v1908 = -v1886 * v1909;
                    elseif v1906 < math_sqrt_ret * 2 then
                        local v1910 = (v1906 - math_sqrt_ret) / math.max(math_sqrt_ret, 1e-6);
                        v1907 = v1905 * v1910;
                        v1908 = -v1886 * v1910;
                    else
                        local v1911 = (v1906 - math_sqrt_ret * 2) / math.max(v1882, 1e-6);
                        v1907 = -v1905 + v1882 * v1911;
                        v1908 = -v1886;
                    end;

                    local v1912 = (Random_new_ret:NextNumber() - 0.5) * v1884;
                    v1900 = Vector3.new(v1907, v1912, v1908);
                else
                    local math_max_ret5 = math.max((v1882 + v1886) * 2, 1e-6);
                    local v1913 = Random_new_ret:NextNumber() * math_max_ret5 * (math_clamp_ret / 360);
                    local v1914, v1915;

                    if v1913 < v1882 then
                        v1914 = v1913 - v1882 * 0.5;
                        v1915 = -v1886 * 0.5;
                    elseif v1913 < v1882 * 2 then
                        v1914 = v1913 - v1882 - v1882 * 0.5;
                        v1915 = v1886 * 0.5;
                    elseif v1913 < v1882 * 2 + v1886 then
                        v1914 = -v1882 * 0.5;
                        v1915 = v1913 - v1882 * 2 - v1886 * 0.5;
                    else
                        v1914 = v1882 * 0.5;
                        v1915 = v1913 - v1882 * 2 - v1886 - v1886 * 0.5;
                    end;

                    local v1916 = (Random_new_ret:NextNumber() - 0.5) * v1884;
                    v1900 = Vector3.new(v1914, v1916, v1915);
                end;
            elseif v1878 == "Cylinder" then
                local v1917 = Random_new_ret:NextNumber();
                local v1918 = v1882 * math.sqrt(v1917);
                local v1919 = Random_new_ret:NextNumber() * 3.141592653589793 * 2;
                local v1920 = math.cos(v1919) * v1918;
                local v1921 = (Random_new_ret:NextNumber() - 0.5) * v1884;
                local v1922 = math.sin(v1919) * v1918;
                v1900 = Vector3.new(v1920, v1921, v1922);
            elseif v1878 == "Triangle" then
                local v1923 = Random_new_ret:NextNumber();
                local math_sqrt_ret = math.sqrt(v1923);
                local v1924 = (Random_new_ret:NextNumber() * 2 - 1) * (0.5 * v1882 * math_sqrt_ret);
                local v1925 = (Random_new_ret:NextNumber() - 0.5) * v1884;
                v1900 = Vector3.new(v1924, v1925, -math_sqrt_ret * v1886);
            else
                local v1926 = (Random_new_ret:NextNumber() - 0.5) * v1882;
                local v1927 = (Random_new_ret:NextNumber() - 0.5) * v1884;
                local v1928 = (Random_new_ret:NextNumber() - 0.5) * v1886;
                v1900 = Vector3.new(v1926, v1927, v1928);
            end;

            local v1929 = v1820 and (v1820[i] or 0) or 0;
            local v1930;

            if v1820 then
                local math_clamp_ret2 = math.clamp(v1929, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1642, u1643, u1644, math_clamp_ret2);
                v1930 = success2 and result2 and result2 or u1823 or u1823;
            else
                v1930 = u1823;
            end;

            local Position = (v1930 * CFrame.new(v1900 + v1899)).Position;
            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v1930.UpVector);
            local v1931 = (Random_new_ret:NextNumber() - 0.5) * v1892;
            local math_rad_ret = math.rad(v1931);
            local v1932 = (Random_new_ret:NextNumber() - 0.5) * v1892;
            local math_rad_ret2 = math.rad(v1932);
            local LookVector = (CFrame_lookAt_ret * CFrame.Angles(math_rad_ret, math_rad_ret2, 0)).LookVector;
            local v1933 = Random_new_ret:NextNumber(math.min(v1888, v1890), (math.max(v1888, v1890)));
            local v1934;

            if v1895 == "Random" then
                v1934 = Random_new_ret:NextNumber(math_max_ret3, math_max_ret4);
            elseif v1895 == "Dynamic" then
                local math_min_ret = math.min(v1888, v1890);
                local math_max_ret5 = math.max(v1888, v1890);

                if math_max_ret5 - math_min_ret > 0.001 * v1817 then
                    v1934 = math_max_ret3 + (math_max_ret4 - math_max_ret3) * ((v1933 - math_min_ret) / (math_max_ret5 - math_min_ret));
                else
                    v1934 = Random_new_ret:NextNumber(math_max_ret3, math_max_ret4);
                end;
            else
                v1934 = math_max_ret;
            end;

            if v1820 then
                if v1895 == "Block" then
                    v1934 = math.max(math_max_ret - v1929, 0.05);
                elseif not v1822 then
                    local math_max_ret5 = math.max(math_max_ret - v1929, 0.05);
                    v1934 = math.min(v1934, math_max_ret5);
                end;
            else
                v1934 = math.min(v1934, math_max_ret);
            end;

            local v1935 = nil;
            local v1936 = nil;

            if v1825 then
                local v1937 = workspace:Raycast(Position, LookVector * v1933 * v1934, v1825);

                if v1937 then
                    v1935 = (v1937.Position - Position).Magnitude / math.max(v1933, 0.001);
                    v1936 = contactAt(v1937, LookVector);
                end;
            end;

            local Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), LookVector).Rotation;
            local v1938 = math.ceil(v1934 * 60) + 1;
            local v1939 = {};

            for i2 = 1, math.max(2, v1938) do
                v1939[i2] = CFrame.new(Position + LookVector * v1933 * ((i2 - 1) / 60)) * Rotation;
                local _ = i2;
            end;

            v1831[i] = {
                snaps = v1939,
                settleT = v1934,
                birth = v1929,
                pv = v1930,
                contactT = v1935,
                contactCF = v1936
            };
        end;
    else
        local v1940 = tonumber(u1642.suInnerR);
        local v1941 = math.max((v1940 == nil or not v1940) and 6 or v1940, 0) * v1817;
        local v1942 = tonumber(u1642.suOuterR);
        local math_max_ret3 = math.max(((v1942 == nil or not v1942) and 20 or v1942) * v1817, v1941 + 0.05 * v1817);
        local v1943 = tonumber(u1642.suPull);
        local v1944 = math.max((v1943 == nil or not v1943) and 60 or v1943, 0) * v1817;
        local v1945 = tonumber(u1642.suSwirl);
        local v1946 = (v1945 == nil or not v1945) and 90 or v1945;
        local v1947 = tonumber(u1642.suDrag);
        local math_max_ret4 = math.max((v1947 == nil or not v1947) and 0.5 or v1947, 0);
        local v1948 = tonumber(u1642.suHeight);
        local v1949 = math.max((v1948 == nil or not v1948) and 0 or v1948, 0) * v1817;
        local v1950 = tonumber(u1642.suKillR);
        local v1951 = math.max((v1950 == nil or not v1950) and 1.5 or v1950, 0.1) * v1817;

        for i = 1, math_max_ret2 do
            local v1952 = v1820 and (v1820[i] or 0) or 0;
            local v1953;

            if v1820 then
                local math_clamp_ret = math.clamp(v1952, 0, math_max_ret);
                local success2, result2 = pcall(blockWorldCF, u1642, u1643, u1644, math_clamp_ret);
                v1953 = success2 and result2 and result2 or u1823 or u1823;
            else
                v1953 = u1823;
            end;

            local Position = v1953.Position;
            local v1954 = Random_new_ret:NextNumber() * 3.141592653589793 * 2;
            local v1955 = Random_new_ret:NextNumber(v1941 * v1941, math_max_ret3 * math_max_ret3);
            local math_sqrt_ret = math.sqrt(v1955);
            local v1956 = v1953.RightVector * math.cos(v1954) + v1953.LookVector * math.sin(v1954);
            local v1957 = Position + v1956 * math_sqrt_ret + v1953.UpVector * (Random_new_ret:NextNumber() * v1949);
            local v1958 = v1953.UpVector:Cross(v1956) * (math.rad(v1946) * math_sqrt_ret);
            local Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), v1958.Magnitude > 0.0001 and v1958.Unit or -v1956).Rotation;
            local v1959 = { CFrame.new(v1957) * Rotation };
            local v1960;

            if v1820 and not (v1822 and math_max_ret) then
                v1960 = math.max(math_max_ret - v1952, 0.05) or math_max_ret;
            else
                v1960 = math_max_ret;
            end;

            local v1961 = v1960;
            local v1962 = 0;

            while true do
                if v1962 >= v1960 then
                    v1962 = v1961;
                    break;
                end;

                local v1963 = Position - v1957;

                if v1963.Magnitude <= v1951 then
                    break;
                end;

                v1958 = (v1958 + v1963.Unit * v1944 * 0.016666666666666666) * math.clamp(1 - math_max_ret4 * 0.016666666666666666, 0, 1);
                v1957 = v1957 + v1958 * 0.016666666666666666;

                if v1958.Magnitude > 0.05 then
                    Rotation = CFrame.lookAt(Vector3.new(0, 0, 0), v1958.Unit).Rotation;
                end;

                v1962 = v1962 + 0.016666666666666666;
                v1959[#v1959 + 1] = CFrame.new(v1957) * Rotation;
            end;

            v1831[i] = {
                snaps = v1959,
                settleT = v1962,
                birth = v1952,
                pv = v1953
            };
        end;
    end;

    local v1964 = {
        paths = v1831,
        count = math_max_ret2,
        births = v1820
    };
    u1644.sparkCache[u1642] = v1964;
    u1644._sparkBaking = nil;

    return v1964;
end;

local function castIgnore(p1965, p1966) -- Line: 5422
    local v1967 = {};

    if p1966 and p1966.container then
        v1967[#v1967 + 1] = p1966.container;
    end;

    if p1965 and p1965.character then
        v1967[#v1967 + 1] = p1965.character;
    end;

    if workspace.CurrentCamera then
        v1967[#v1967 + 1] = workspace.CurrentCamera;
    end;

    for _, v in ipairs({ "Live", "Thrown" }) do
        local v1968 = workspace:FindFirstChild(v);

        if v1968 then
            v1967[#v1967 + 1] = v1968;
        end;
    end;

    return v1967;
end;

local function bakeOriginPath(p1969, p1970, p1971, p1972, p1973) -- Line: 5437
    -- upvalues: blockWorldCF (copy)
    local math_max_ret = math.max(0.08, p1972 / (p1973 or 40));
    local v1974 = 0;
    local v1975 = {};

    while v1974 <= p1972 + 0.001 do
        local success, result = pcall(blockWorldCF, p1969, p1970, p1971, v1974);

        if success and result then
            v1975[#v1975 + 1] = {
                t = v1974,
                pos = result.Position,
                look = result.LookVector,
                up = result.UpVector
            };
        end;

        v1974 = v1974 + math_max_ret;
    end;

    return v1975;
end;

local function glowColorOf(p1976, p1977) -- Line: 5451
    if p1976[p1977 .. "GlowStart"] ~= true and p1976.glowStart ~= true then
        return nil;
    end;

    local v1978 = p1976[p1977 .. "GlowColorG"] or (p1976.glowColorG or 64);
    local v1979 = p1976[p1977 .. "GlowColorB"] or (p1976.glowColorB or 32);
    local Color3_fromRGB = Color3.fromRGB;
    local v1980 = tonumber(p1976[p1977 .. "GlowColorR"] or (p1976.glowColorR or 255));
    local math_clamp_ret = math.clamp((v1980 == nil or not v1980) and 255 or v1980, 0, 255);
    local v1981 = tonumber(v1978);
    local math_clamp_ret2 = math.clamp((v1981 == nil or not v1981) and 64 or v1981, 0, 255);
    local v1982 = tonumber(v1979);

    return Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v1982 == nil or not v1982) and 32 or v1982, 0, 255)));
end;

local function buildModuleConfig(u1983, p1984, u1985, u1986, p1987) -- Line: 5460
    -- upvalues: blockWorldCF (copy), u108 (ref), castIgnore (copy), u47 (copy), bakeOriginPath (copy), emitCount (copy), glowColorOf (copy), u80 (copy), warnOnce (copy)
    local v1988 = p1984 and (p1984.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local name = u1983.name;
    local v1989 = u1986.scale or 1;
    local __evOwner = u1983.__evOwner;
    local referenceTarget = u1983.referenceTarget;
    local v1990 = type(__evOwner) == "table" and (__evOwner.name == "Bullet" and __evOwner.buCrawl == true or __evOwner.name == "Interval") and (referenceTarget == nil or type(referenceTarget) == "table" and referenceTarget.path == "__anchor__") and true or nil;

    local function probeLift(p1991, p1992) -- Line: 5470
        -- upvalues: u1986 (copy), blockWorldCF (ref), u1983 (copy), u1985 (copy)
        local v1993 = u1986.scale or 1;

        if v1993 <= 1 or (typeof(p1991) ~= "CFrame" or p1992 == nil) then
            return p1991;
        end;

        u1986.scale = 1;
        local success, result = pcall(blockWorldCF, u1983, u1985, u1986, p1992);
        u1986.scale = v1993;

        if success and (typeof(result) == "CFrame" and result.Position.Y > p1991.Position.Y) then
            return p1991 + Vector3.new(0, result.Position.Y - p1991.Position.Y, 0);
        end;

        return p1991;
    end;

    if name == "FlyingRocks" then
        local v1994;

        if u1983.frUseAmountRange == true then
            v1994 = nil;
        else
            local v1995 = tonumber(u1983.frAmount);
            v1994 = (v1995 == nil or not v1995) and 6 or v1995;
        end;

        local v1996 = {
            Origin = p1984 or CFrame.new(v1988),
            Direction = u1983.frDirection or "Up",
            Amount = v1994
        };
        local v1997;

        if u1983.frUseAmountRange == true then
            local v1998 = tonumber(u1983.frAmountMin);
            v1997 = v1998 == nil and 2 or (v1998 or 2) or nil;
        else
            v1997 = nil;
        end;

        v1996.AmountMin = v1997;
        local v1999;

        if u1983.frUseAmountRange == true then
            local v2000 = tonumber(u1983.frAmountMax);
            v1999 = v2000 == nil and 4 or (v2000 or 4) or nil;
        else
            v1999 = nil;
        end;

        v1996.AmountMax = v1999;
        local v2001 = tonumber(u1983.frMinSize);
        v1996.MinSize = v2001 == nil and 0.5 or (v2001 or 0.5);
        local v2002 = tonumber(u1983.frMaxSize);
        v1996.MaxSize = v2002 == nil and 1 or (v2002 or 1);
        v1996.ShapeMode = u1983.frShapeMode or "Random";
        local v2003 = tonumber(u1983.frSpeedMin);
        v1996.SpeedMin = v2003 == nil and 30 or (v2003 or 30);
        local v2004 = tonumber(u1983.frSpeedMax);
        v1996.SpeedMax = v2004 == nil and 60 or (v2004 or 60);
        local v2005 = tonumber(u1983.frVelYMin);
        v1996.VelocityYMin = v2005 == nil and 0 or (v2005 or 0);
        local frVelYMax = u1983.frVelYMax;
        local v2006 = tonumber(u1983.frVelYMin);
        local v2007 = v2006 == nil and 0 or (v2006 or 0);
        local v2008 = tonumber(frVelYMax);

        if v2008 ~= nil and v2008 then
            v2007 = v2008;
        end;

        v1996.VelocityYMax = v2007;
        local v2009 = tonumber(u1983.frSpreadAngle);
        v1996.SpreadAngle = v2009 == nil and 45 or (v2009 or 45);
        local v2010 = tonumber(u1983.frLifetime);
        v1996.Lifetime = v2010 == nil and 1 or (v2010 or 1);
        local v2011 = tonumber(u1983.frFadeTime);
        v1996.FadeTime = v2011 == nil and 0.35 or (v2011 or 0.35);
        local v2012 = tonumber(u1983.frGravity);
        v1996.Gravity = (v2012 == nil and 0 or (v2012 or 0)) > 0 and u1983.frGravity or workspace.Gravity;
        local v2013 = tonumber(u1983.frDrag);
        v1996.Drag = v2013 == nil and 0.2 or (v2013 or 0.2);
        local v2014 = tonumber(u1983.frBounciness);
        v1996.Bounciness = v2014 == nil and 0.25 or (v2014 or 0.25);
        local v2015 = tonumber(u1983.frFriction);
        v1996.Friction = v2015 == nil and 0.2 or (v2015 or 0.2);
        local v2016 = tonumber(u1983.frMaxBounces);
        v1996.MaxBounces = v2016 == nil and 5 or (v2016 or 5);
        local v2017 = tonumber(u1983.frMinSpeed);
        v1996.MinSpeed = v2017 == nil and 1.2 or (v2017 or 1.2);
        v1996.LandSide = u1983.frLandSide or "right";
        v1996.Whitelist = u108(u1983.frWhitelist, u1985, u1986);
        v1996.Ignore = castIgnore(u1985, u1986);
        v1996.GlowStart = u1983.frGlowStart == true;
        local v2018;

        if u1983.frGlowStart == true then
            local Color3_fromRGB = Color3.fromRGB;
            local v2019 = tonumber(u1983.frGlowColorR);
            local math_clamp_ret = math.clamp(v2019 == nil and 255 or (v2019 or 255), 0, 255);
            local v2020 = tonumber(u1983.frGlowColorG);
            local math_clamp_ret2 = math.clamp((v2020 == nil or not v2020) and 64 or v2020, 0, 255);
            local v2021 = tonumber(u1983.frGlowColorB);
            v2018 = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2021 == nil or not v2021) and 32 or v2021, 0, 255))) or nil;
        else
            v2018 = nil;
        end;

        v1996.GlowColor = v2018;
        local v2022 = tonumber(u1983.frGlowTweenMin);
        v1996.GlowTweenMin = v2022 == nil and 1.2 or (v2022 or 1.2);
        local v2023 = tonumber(u1983.frGlowTweenMax);
        v1996.GlowTweenMax = v2023 == nil and 1.5 or (v2023 or 1.5);
        v1996.Ash = u1983.frAsh == true;
        v1996.GlowOverlay = u1983.frGlowOverlay == true;
        v1996.Parent = u1986.container;
        v1996.DestroyOnLand = u1983.frDestroyOnLand == true;
        v1996.CastShadow = u1983.mdShadows == true;
        v1996.Seed = Random.new():NextInteger(1, 2000000000);
        v1996.SurfaceMode = v1990;
        local frGravityTrack = u1983.frGravityTrack;
        local v2024;

        if type(frGravityTrack) == "table" and frGravityTrack.animated == true then
            v2024 = u47.sorted(frGravityTrack) or nil;
        else
            v2024 = nil;
        end;

        if v2024 then
            local v2025 = tonumber(v2024[#v2024].t);
            local math_max_ret = math.max(0, (v2025 == nil or not v2025) and 0 or v2025);
            local math_max_ret2 = math.max(0.03333333333333333, math_max_ret / 600);
            local v2026 = 0;
            local v2027 = {};

            while true do
                local v2028 = tonumber(u47.eval(frGravityTrack, v2026));

                if v2028 then
                    v2027[#v2027 + 1] = {
                        t = v2026,
                        g = v2028
                    };
                end;

                if math_max_ret <= v2026 then
                    break;
                end;

                v2026 = math.min(v2026 + math_max_ret2, math_max_ret);
            end;

            if #v2027 > 0 then
                v1996.GravityPath = v2027;
            end;
        end;

        if u1983.frContinuous == true then
            v1996.Continuous = true;
            local v2029 = tonumber(u1983.duration);
            v1996.Duration = v2029 == nil and 1 or (v2029 or 1);
            local v2030 = tonumber(u1983.frRate);
            v1996.EmitRate = v2030 == nil and 10 or (v2030 or 10);
            local v2031 = tonumber(u1983.frPerTick);
            local math_floor_ret = math.floor((v2031 == nil or not v2031) and 2 or v2031);
            v1996.PerTick = math.max(1, math_floor_ret);
            v1996.OriginPath = bakeOriginPath(u1983, u1985, u1986, v1996.Duration);
        end;

        if v1989 ~= 1 then
            v1996.MinSize = v1996.MinSize * v1989;
            v1996.MaxSize = v1996.MaxSize * v1989;
            v1996.SpeedMin = v1996.SpeedMin * v1989;
            v1996.SpeedMax = v1996.SpeedMax * v1989;
            v1996.VelocityYMin = v1996.VelocityYMin * v1989;
            v1996.VelocityYMax = v1996.VelocityYMax * v1989;
            local workspace_Gravity = workspace.Gravity;
            local v2032 = tonumber(v1996.Gravity);

            if v2032 ~= nil then
                workspace_Gravity = v2032 or workspace_Gravity;
            end;

            v1996.Gravity = workspace_Gravity * v1989;

            if v1996.GravityPath then
                for _, v in ipairs(v1996.GravityPath) do
                    v.g = v.g * v1989;
                end;
            end;

            v1996.MinSpeed = v1996.MinSpeed * v1989;

            if v1989 > 1 and p1987 ~= nil then
                v1996.Origin = probeLift(v1996.Origin, p1987);

                if v1996.OriginPath then
                    u1986.scale = 1;
                    local success, result = pcall(bakeOriginPath, u1983, u1985, u1986, v1996.Duration);
                    u1986.scale = v1989;

                    if success and type(result) == "table" then
                        for i, v in ipairs(v1996.OriginPath) do
                            local v2033 = result[i];

                            if v2033 and (v2033.t == v.t and v2033.pos.Y > v.pos.Y) then
                                v.pos = Vector3.new(v.pos.X, v2033.pos.Y, v.pos.Z);
                            end;
                        end;
                    end;
                end;
            end;
        end;

        for _, v in ipairs({ "Amount", "AmountMin", "AmountMax", "PerTick" }) do
            if v1996[v] then
                v1996[v] = emitCount(v1996[v], u1986);
            end;
        end;

        return v1996;
    end;

    if name == "Crater" then
        local v2034 = {
            nosound = true,
            refPos = v1988,
            refUp = p1984 and (p1984.UpVector or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0)
        };
        local v2035 = tonumber(u1983.rayDistance);
        v2034.rayDistance = v2035 == nil and 14 or (v2035 or 14);
        v2034.refCF = p1984;
        v2034.arc = u1983.craterArc;
        v2034.arcRotation = u1983.craterArcRot;
        v2034.tiltMin = u1983.craterTiltMin;
        v2034.tiltMax = u1983.craterTiltMax;
        v2034.amount = u1983.amount;
        v2034.size = u1983.size;
        v2034.sizemult = u1983.sizemult;
        v2034.riseSpeed = u1983.riseSpeed;
        v2034.debrisLifetime = u1983.debrisLifetime;
        v2034.glowStart = u1983.glowStart == true;
        v2034.glowColor = glowColorOf(u1983, "");
        local v2036 = tonumber(u1983.glowTweenMin);
        v2034.glowTweenMin = v2036 == nil and 1.2 or (v2036 or 1.2);
        local v2037 = tonumber(u1983.glowTweenMax);
        v2034.glowTweenMax = v2037 == nil and 1.5 or (v2037 or 1.5);
        v2034.ash = u1983.ash == true;
        v2034.glowOverlay = u1983.glowOverlay == true;
        v2034.Whitelist = u108(u1983.craterWhitelist, u1985, u1986);
        v2034.Ignore = castIgnore(u1985, u1986);
        v2034.castShadow = u1983.mdShadows == true;
        v2034.Seed = Random.new():NextInteger(1, 2000000000);

        if v1989 ~= 1 then
            v2034.rayDistance = v2034.rayDistance * math.max(v1989, 1);
            local v2038 = tonumber(u1983.sizemult);
            v2034.sizemult = (v2038 == nil and 2.75 or (v2038 or 2.75)) * v1989;
            v2034.castScale = v1989;

            if v1989 > 1 and (p1987 ~= nil and p1984) then
                v2034.refPos = probeLift(p1984, p1987).Position;
            end;
        end;

        return v2034;
    end;

    if name == "Split Rocks" then
        local v2039 = {
            refCF = p1984,
            refPos = v1988
        };
        local v2040 = tonumber(u1983.rayDistance);
        v2039.rayDistance = v2040 == nil and 15 or (v2040 or 15);
        v2039.between = u1983.srBetween;
        v2039.distance = u1983.srDistance;
        v2039.sideInc = u1983.srSideInc;
        v2039.inc = u1983.srInc;
        v2039.angle = u1983.srAngle;
        v2039.angleRnd = u1983.srAngleRnd;
        v2039.iterInc = u1983.srIterInc;
        v2039.iterMax = u1983.srIterMax;
        v2039.maxScale = u1983.srMaxScale;
        v2039.wave = u1983.srWave ~= false;
        v2039.waveStep = u1983.srWaveStep;
        v2039.Crawl = u1983.srCrawl == true and true or nil;
        v2039.scale = u1983.size;
        local v2041 = tonumber(u1983.debrisLifetime);
        v2039.time = v2041 == nil and 4 or (v2041 or 4);
        v2039.riseSpeed = u1983.riseSpeed;
        v2039.glowStart = u1983.glowStart == true;
        v2039.glowColor = glowColorOf(u1983, "");
        local v2042 = tonumber(u1983.glowTweenMin);
        v2039.glowTweenMin = v2042 == nil and 1.2 or (v2042 or 1.2);
        local v2043 = tonumber(u1983.glowTweenMax);
        v2039.glowTweenMax = v2043 == nil and 1.5 or (v2043 or 1.5);
        v2039.ash = u1983.ash == true;
        v2039.glowOverlay = u1983.glowOverlay == true;
        v2039.Whitelist = u108(u1983.craterWhitelist, u1985, u1986);
        v2039.Ignore = castIgnore(u1985, u1986);
        v2039.Seed = Random.new():NextInteger(1, 2000000000);
        v2039.SurfaceMode = v1990;
        v2039.castShadow = u1983.mdShadows == true;

        if v1989 ~= 1 then
            v2039.rayDistance = v2039.rayDistance * math.max(v1989, 1);
            local v2044 = tonumber(u1983.srBetween);
            v2039.between = (v2044 == nil and 3 or (v2044 or 3)) * v1989;
            local v2045 = tonumber(u1983.srSideInc);
            v2039.sideInc = (v2045 == nil and 0.1 or (v2045 or 0.1)) * v1989;
            local v2046 = tonumber(u1983.size);
            v2039.scale = (v2046 == nil and 1 or (v2046 or 1)) * v1989;
            local v2047 = tonumber(u1983.srMaxScale);
            v2039.maxScale = (v2047 == nil and 4 or (v2047 or 4)) * v1989;
            local v2048 = tonumber(u1983.srAngleRnd);
            v2039.angleRnd = (v2048 == nil and 2.5 or (v2048 or 2.5)) / v1989;
            v2039.castScale = v1989;

            if v1989 > 1 and (p1987 ~= nil and p1984) then
                local v2049 = probeLift(p1984, p1987);
                v2039.refCF = v2049;
                v2039.refPos = v2049.Position;
            end;
        end;

        return v2039;
    end;

    if name ~= "RockTrail" then
        if name == "CameraShake" then
            local v2050 = {};
            local v2051 = tonumber(u1983.duration);
            v2050.Duration = v2051 == nil and 1 or (v2051 or 1);
            local v2052 = tonumber(u1983.csIntensity);
            v2050.Intensity = v2052 == nil and 0.5 or (v2052 or 0.5);
            v2050.Decay = u1983.csDecay ~= false;
            v2050.Seed = Random.new():NextInteger(1, 2000000000);

            if u1983.csPositional == true then
                v2050.Origin = v1988;
                local v2053 = tonumber(u1983.csMaxDist);
                v2050.MaxDistance = math.max(v2053 == nil and 60 or (v2053 or 60), 1);

                if v1989 ~= 1 then
                    v2050.MaxDistance = v2050.MaxDistance * v1989;
                end;
            end;

            if u1983.csTargets == "self" and true or u1983.csPositional ~= true then
                local v2054 = u80.resolve(u1983, u1985, u1986);

                if typeof(v2054) ~= "Instance" then
                    v2054 = u1985.character;
                end;

                if typeof(v2054) == "Instance" and not v2054:IsA("Model") then
                    v2054 = v2054:FindFirstAncestorOfClass("Model") or v2054;
                end;

                if typeof(v2054) == "Instance" then
                    v2050.Targets = { v2054 };

                    return v2050;
                end;

                warnOnce(u1986, "cs:noref:" .. tostring(u1983.id), "CameraShake set to Self but its Reference resolved to nothing - shaking everyone");
            end;

            return v2050;
        end;

        if name ~= "Sparks" then
            local v2055 = {
                refPos = v1988,
                refUp = p1984 and p1984.UpVector or Vector3.new(0, 1, 0),
                Seed = Random.new():NextInteger(1, 2000000000)
            };

            if v1989 ~= 1 then
                v2055.castScale = v1989;
            end;

            return v2055;
        end;

        local v2056 = {};

        if type(u1983.spRaycastIgnore) == "table" then
            for _, v in ipairs(u1983.spRaycastIgnore) do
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
                        v2056[#v2056 + 1] = l_game;
                    end;
                end;
            end;
        end;

        if #v2056 == 0 then
            v2056 = castIgnore(u1985, u1986);

            for _, v in ipairs({ "Effects", "Thrown" }) do
                local v2057 = workspace:FindFirstChild(v);

                if v2057 then
                    v2056[#v2056 + 1] = v2057;
                end;
            end;
        end;

        local v2058 = u1983.spUseAmountRange == true;
        local v2059 = {
            Direction = "Front",
            Origin = p1984 or CFrame.new(v1988),
            TemplateName = u1983.spTemplateName or "SparkTemplate"
        };
        local v2060;

        if v2058 then
            v2060 = nil;
        else
            local v2061 = tonumber(u1983.spAmount);
            v2060 = v2061 == nil and 30 or (v2061 or 30) or nil;
        end;

        v2059.Amount = v2060;
        local v2062;

        if v2058 then
            local v2063 = tonumber(u1983.spAmountMin);
            v2062 = v2063 == nil and 20 or (v2063 or 20) or nil;
        else
            v2062 = nil;
        end;

        v2059.AmountMin = v2062;
        local v2064;

        if v2058 then
            local v2065 = tonumber(u1983.spAmountMax);
            v2064 = v2065 == nil and 50 or (v2065 or 50) or nil;
        else
            v2064 = nil;
        end;

        v2059.AmountMax = v2064;
        local workspace_Gravity = workspace.Gravity;
        local v2066 = tonumber(u1983.spGravity);

        if v2066 ~= nil then
            workspace_Gravity = v2066 or workspace_Gravity;
        end;

        v2059.Gravity = workspace_Gravity;
        local v2067 = tonumber(u1983.spDrag);
        v2059.Drag = v2067 == nil and 0.2 or (v2067 or 0.2);
        local v2068 = tonumber(u1983.spBounciness);
        v2059.Bounciness = v2068 == nil and 1.3 or (v2068 or 1.3);
        local v2069 = tonumber(u1983.spFriction);
        v2059.Friction = v2069 == nil and 0.1 or (v2069 or 0.1);
        local v2070 = tonumber(u1983.spMaxBounces);
        v2059.MaxBounces = v2070 == nil and 5 or (v2070 or 5);
        local v2071 = tonumber(u1983.spLifetime);
        v2059.Lifetime = v2071 == nil and 1.5 or (v2071 or 1.5);
        local v2072 = tonumber(u1983.spFadeTime);
        v2059.FadeTime = v2072 == nil and 0.12 or (v2072 or 0.12);
        local v2073 = tonumber(u1983.spSpreadAngle);
        v2059.SpreadAngle = v2073 == nil and 25 or (v2073 or 25);
        local v2074 = tonumber(u1983.spSpeedMin);
        v2059.SpeedMin = v2074 == nil and 30 or (v2074 or 30);
        local v2075 = tonumber(u1983.spSpeedMax);
        v2059.SpeedMax = v2075 == nil and 100 or (v2075 or 100);
        local v2076 = tonumber(u1983.spScale);
        v2059.Scale = v2076 == nil and 1 or (v2076 or 1);
        local v2077;

        if u1983.spScaleRandom == true then
            local v2078 = tonumber(u1983.spScaleMin);
            v2077 = v2078 == nil and 0.5 or (v2078 or 0.5) or nil;
        else
            v2077 = nil;
        end;

        v2059.ScaleMin = v2077;
        local v2079;

        if u1983.spScaleRandom == true then
            local v2080 = tonumber(u1983.spScaleMax);
            v2079 = v2080 == nil and 1.5 or (v2080 or 1.5) or nil;
        else
            v2079 = nil;
        end;

        v2059.ScaleMax = v2079;
        v2059.RaycastIgnore = v2056;
        v2059.Whitelist = u108(u1983.spWhitelist, u1985, u1986);
        local v2081;

        if u1983.spUseCustomColor == true then
            local Color3_fromRGB = Color3.fromRGB;
            local v2082 = tonumber(u1983.spColorR);
            local math_clamp_ret = math.clamp((v2082 == nil or not v2082) and 255 or v2082, 0, 255);
            local v2083 = tonumber(u1983.spColorG);
            local math_clamp_ret2 = math.clamp((v2083 == nil or not v2083) and 220 or v2083, 0, 255);
            local v2084 = tonumber(u1983.spColorB);
            v2081 = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2084 == nil or not v2084) and 130 or v2084, 0, 255))) or nil;
        else
            v2081 = nil;
        end;

        v2059.Color = v2081;
        v2059.Parent = workspace:FindFirstChild("Effects") or workspace:FindFirstChild("Thrown") or (u1986 and u1986.container or workspace);
        v2059.Seed = Random.new():NextInteger(1, 2000000000);

        if v1989 ~= 1 then
            v2059.Gravity = v2059.Gravity * v1989;
            v2059.SpeedMin = v2059.SpeedMin * v1989;
            v2059.SpeedMax = v2059.SpeedMax * v1989;
            v2059.Scale = v2059.Scale * v1989;

            if v2059.ScaleMin then
                v2059.ScaleMin = v2059.ScaleMin * v1989;
            end;

            if v2059.ScaleMax then
                v2059.ScaleMax = v2059.ScaleMax * v1989;
            end;

            v2059.MinSpeed = 1.5 * v1989;
        end;

        for _, v in ipairs({ "Amount", "AmountMin", "AmountMax" }) do
            if v2059[v] then
                v2059[v] = emitCount(v2059[v], u1986);
            end;
        end;

        return v2059;
    end;

    local v2085 = tonumber(u1983.duration);
    local u2086 = (v2085 == nil or not v2085) and 1 or v2085;
    local math_max_ret = math.max(0.08, u2086 / 40);
    local v2087 = 0;
    local u2088 = {};

    while true do
        if v2087 > u2086 + 0.001 then
            local u2089 = {};

            for i, v in ipairs(u2088) do
                u2089[i] = {
                    rayDepth = v.rayDepth,
                    scatter = v.scatter,
                    sizeMin = v.sizeMin,
                    sizeMax = v.sizeMax,
                    smokeScale = v.smokeScale
                };
            end;

            local u2090 = 1;
            local u2091 = nil;

            local function syncProps() -- Line: 5697
                -- upvalues: u1986 (copy), u2090 (ref), u2088 (copy), u2089 (copy), u2091 (ref)
                local v2092 = u1986.scale or 1;

                if v2092 == u2090 then
                    return;
                end;

                u2090 = v2092;
                local math_max_ret2 = math.max(v2092, 1);

                for i, v in ipairs(u2088) do
                    local v2093 = u2089[i];
                    v.rayDepth = v2093.rayDepth * math_max_ret2;
                    v.scatter = v2093.scatter * v2092;
                    v.sizeMin = v2093.sizeMin * v2092;
                    v.sizeMax = v2093.sizeMax * v2092;
                    v.smokeScale = v2093.smokeScale * v2092;
                end;

                if u2091 then
                    if v2092 ~= 1 then
                        u2091.castScale = v2092;

                        return;
                    end;

                    u2091.castScale = nil;
                end;
            end;

            syncProps();
            local v2103 = {
                GetOrigin = function() -- Line: 5719, Name: GetOrigin
                    -- upvalues: u1983 (copy), u1986 (copy), u2086 (copy), probeLift (copy), blockWorldCF (ref), u1985 (copy)
                    local v2094 = u1983;
                    local v2095 = u1986;
                    local v2096;

                    if v2095.localOf then
                        v2096 = v2095.localOf(v2094);
                    else
                        v2096 = (v2095.clock or 0) - (v2094.time or 0);
                    end;

                    local math_clamp_ret = math.clamp(v2096, 0, u2086);

                    return probeLift(blockWorldCF(u1983, u1985, u1986, math_clamp_ret), math_clamp_ret);
                end,

                GetTime = function() -- Line: 5736, Name: GetTime
                    -- upvalues: syncProps (copy), u1986 (copy), u1983 (copy)
                    syncProps();

                    if u1986.stoppedAt then
                        local v2097 = u1983;
                        local v2098 = u1986;
                        local v2099;

                        if v2098.localOf then
                            v2099 = v2098.localOf(v2097);
                        else
                            v2099 = (v2098.clock or 0) - (v2097.time or 0);
                        end;

                        return math.max(v2099, 0) + (os.clock() - u1986.stoppedAt);
                    end;

                    local v2100 = u1983;
                    local v2101 = u1986;
                    local v2102;

                    if v2101.localOf then
                        v2102 = v2101.localOf(v2100);
                    else
                        v2102 = (v2101.clock or 0) - (v2100.time or 0);
                    end;

                    return math.max(v2102, 0);
                end,

                OriginPath = bakeOriginPath(u1983, u1985, u1986, u2086),
                PropsPath = u2088,
                Duration = u2086,
                SurfaceMode = v1990
            };
            local v2104 = tonumber(u1983.rtRate);
            v2103.Rate = (v2104 == nil or not v2104) and 60 or v2104;
            local v2105 = tonumber(u1983.rtRayDepth);
            v2103.RayDepth = (v2105 == nil or not v2105) and 7 or v2105;
            local v2106 = tonumber(u1983.rtScatter);
            v2103.Scatter = (v2106 == nil or not v2106) and 3 or v2106;
            local v2107 = tonumber(u1983.rtSizeMin);
            v2103.SizeMin = (v2107 == nil or not v2107) and 0.6 or v2107;
            local v2108 = tonumber(u1983.rtSizeMax);
            v2103.SizeMax = (v2108 == nil or not v2108) and 2 or v2108;
            local v2109 = tonumber(u1983.rtPopChance);
            v2103.PopChance = (v2109 == nil or not v2109) and 0.5 or v2109;
            local v2110 = tonumber(u1983.rtSmokeChance);
            v2103.SmokeChance = (v2110 == nil or not v2110) and 0.33 or v2110;
            local v2111 = tonumber(u1983.rtSmokeScale);
            v2103.SmokeScale = (v2111 == nil or not v2111) and 1 or v2111;
            local v2112 = tonumber(u1983.rtLingerMin);
            v2103.LingerMin = (v2112 == nil or not v2112) and 5 or v2112;
            local v2113 = tonumber(u1983.rtLingerMax);
            v2103.LingerMax = (v2113 == nil or not v2113) and 8 or v2113;
            v2103.Whitelist = u108(u1983.rtWhitelist, u1985, u1986);
            v2103.Ignore = castIgnore(u1985, u1986);
            v2103.CastShadow = u1983.mdShadows == true;
            v2103.Parent = workspace:FindFirstChild("Effects") or workspace:FindFirstChild("Thrown") or (u1986 and u1986.container or workspace);
            v2103.Seed = Random.new():NextInteger(1, 2000000000);
            u2091 = v2103;

            if v1989 ~= 1 then
                u2091.RayDepth = u2091.RayDepth * math.max(v1989, 1);
                u2091.Scatter = u2091.Scatter * v1989;
                u2091.SizeMin = u2091.SizeMin * v1989;
                u2091.SizeMax = u2091.SizeMax * v1989;
                u2091.SmokeScale = u2091.SmokeScale * v1989;
                u2091.castScale = v1989;
            end;

            return u2091;
        end;

        local v2114 = {
            t = v2087
        };
        local rtRateTrack = u1983.rtRateTrack;
        local v2115;

        if rtRateTrack and rtRateTrack.animated then
            v2115 = u47.eval(rtRateTrack, v2087);

            if v2115 == nil then
                v2115 = u1983.rtRate;
            end;
        else
            v2115 = u1983.rtRate;
        end;

        local v2116 = tonumber(v2115);
        v2114.rate = (v2116 == nil or not v2116) and 60 or v2116;
        local rtRayDepthTrack = u1983.rtRayDepthTrack;
        local v2117;

        if rtRayDepthTrack and rtRayDepthTrack.animated then
            v2117 = u47.eval(rtRayDepthTrack, v2087);

            if v2117 == nil then
                v2117 = u1983.rtRayDepth;
            end;
        else
            v2117 = u1983.rtRayDepth;
        end;

        local v2118 = tonumber(v2117);
        v2114.rayDepth = (v2118 == nil or not v2118) and 7 or v2118;
        local rtScatterTrack = u1983.rtScatterTrack;
        local v2119;

        if rtScatterTrack and rtScatterTrack.animated then
            v2119 = u47.eval(rtScatterTrack, v2087);

            if v2119 == nil then
                v2119 = u1983.rtScatter;
            end;
        else
            v2119 = u1983.rtScatter;
        end;

        local v2120 = tonumber(v2119);
        v2114.scatter = (v2120 == nil or not v2120) and 3 or v2120;
        local rtSizeMinTrack = u1983.rtSizeMinTrack;
        local v2121;

        if rtSizeMinTrack and rtSizeMinTrack.animated then
            v2121 = u47.eval(rtSizeMinTrack, v2087);

            if v2121 == nil then
                v2121 = u1983.rtSizeMin;
            end;
        else
            v2121 = u1983.rtSizeMin;
        end;

        local v2122 = tonumber(v2121);
        v2114.sizeMin = (v2122 == nil or not v2122) and 0.6 or v2122;
        local rtSizeMaxTrack = u1983.rtSizeMaxTrack;
        local v2123;

        if rtSizeMaxTrack and rtSizeMaxTrack.animated then
            v2123 = u47.eval(rtSizeMaxTrack, v2087);

            if v2123 == nil then
                v2123 = u1983.rtSizeMax;
            end;
        else
            v2123 = u1983.rtSizeMax;
        end;

        local v2124 = tonumber(v2123);
        v2114.sizeMax = (v2124 == nil or not v2124) and 2 or v2124;
        local rtPopChanceTrack = u1983.rtPopChanceTrack;
        local v2125;

        if rtPopChanceTrack and rtPopChanceTrack.animated then
            v2125 = u47.eval(rtPopChanceTrack, v2087);

            if v2125 == nil then
                v2125 = u1983.rtPopChance;
            end;
        else
            v2125 = u1983.rtPopChance;
        end;

        local v2126 = tonumber(v2125);
        v2114.popChance = (v2126 == nil or not v2126) and 0.5 or v2126;
        local rtSmokeChanceTrack = u1983.rtSmokeChanceTrack;
        local v2127;

        if rtSmokeChanceTrack and rtSmokeChanceTrack.animated then
            v2127 = u47.eval(rtSmokeChanceTrack, v2087);

            if v2127 == nil then
                v2127 = u1983.rtSmokeChance;
            end;
        else
            v2127 = u1983.rtSmokeChance;
        end;

        local v2128 = tonumber(v2127);
        v2114.smokeChance = (v2128 == nil or not v2128) and 0.33 or v2128;
        local rtSmokeScaleTrack = u1983.rtSmokeScaleTrack;
        local v2129;

        if rtSmokeScaleTrack and rtSmokeScaleTrack.animated then
            v2129 = u47.eval(rtSmokeScaleTrack, v2087);

            if v2129 == nil then
                v2129 = u1983.rtSmokeScale;
            end;
        else
            v2129 = u1983.rtSmokeScale;
        end;

        local v2130 = tonumber(v2129);
        v2114.smokeScale = (v2130 == nil or not v2130) and 1 or v2130;
        local rtLingerMinTrack = u1983.rtLingerMinTrack;
        local v2131;

        if rtLingerMinTrack and rtLingerMinTrack.animated then
            v2131 = u47.eval(rtLingerMinTrack, v2087);

            if v2131 == nil then
                v2131 = u1983.rtLingerMin;
            end;
        else
            v2131 = u1983.rtLingerMin;
        end;

        local v2132 = tonumber(v2131);
        v2114.lingerMin = (v2132 == nil or not v2132) and 5 or v2132;
        local rtLingerMaxTrack = u1983.rtLingerMaxTrack;
        local v2133;

        if rtLingerMaxTrack and rtLingerMaxTrack.animated then
            v2133 = u47.eval(rtLingerMaxTrack, v2087);

            if v2133 == nil then
                v2133 = u1983.rtLingerMax;
            end;
        else
            v2133 = u1983.rtLingerMax;
        end;

        local v2134 = tonumber(v2133);
        v2114.lingerMax = (v2134 == nil or not v2134) and 8 or v2134;
        u2088[#u2088 + 1] = v2114;
        v2087 = v2087 + math_max_ret;
    end;
end;

local function fireContentAt(p2135, p2136, p2137, p2138) -- Line: 5917
    -- upvalues: moduleFor (copy), buildModuleConfig (copy), deepCopy (copy)
    if not (p2135 and p2136) then
        return;
    end;

    if (p2135.category or "Effects") ~= "Modules" then
        if p2138.addDynamicBlock then
            local v2139 = deepCopy(p2135);
            v2139.id = tostring(p2135.id) .. "@rock" .. tostring(p2138.rng:NextInteger(1, 1000000000));
            v2139.time = p2138.timelineTime and p2138.timelineTime() or (p2138.clock or 0);
            v2139.positionType = "Anchor";
            v2139.anchoredCFrame = { p2136:GetComponents() };
            v2139.__worldAnchored = true;
            v2139.__evOwner = nil;
            v2139.referenceTarget = nil;
            p2138.addDynamicBlock(v2139);
        end;

        return;
    end;

    local u2140 = moduleFor(p2138, p2135.name);

    if u2140 and type(u2140.Play) == "function" then
        local success, result = pcall(buildModuleConfig, p2135, p2136, p2137, p2138);
        local u2141 = (not success or type(result) ~= "table") and {
            refPos = p2136.Position,
            refUp = p2136.UpVector
        } or result;
        task.spawn(function() -- Line: 5924
            -- upvalues: u2140 (copy), u2141 (ref)
            pcall(u2140.Play, u2141);
        end);
    end;
end;

function u1617.windowEnd(p2142) -- Line: 5942
    local v2143 = tonumber(p2142.duration);
    local math_max_ret = math.max((v2143 == nil or not v2143) and 1 or v2143, 0.05);
    local v2144 = tonumber(p2142.debrisLifetime);
    local v2145 = tonumber(p2142.frLifetime);
    local v2146 = tonumber(p2142.rtLingerMax);

    return math_max_ret + math.max((v2144 == nil or not v2144) and 0 or v2144, (v2145 == nil or not v2145) and 0 or v2145, (v2146 == nil or not v2146) and 0 or v2146, 4);
end;

function u1617.start(u2147, u2148, u2149) -- Line: 5951
    -- upvalues: moduleFor (copy), warnOnce (copy), blockWorldCF (copy), buildModuleConfig (copy), fireContentAt (copy)
    if u2147.name == "CameraShake" and (u2149.seekT and (u2147.time or 0) < u2149.seekT - 0.001) then
        return nil;
    end;

    local u2150 = moduleFor(u2149, u2147.name);

    if not u2150 then
        warnOnce(u2149, "mod:" .. tostring(u2147.name), ("library module \'%s\' missing from skill data - block skipped"):format((tostring(u2147.name))));

        return nil;
    end;

    local u2151 = {
        block = u2147
    };
    local v2152 = tonumber(u2147.duration);
    u2151.dur = math.max((v2152 == nil or not v2152) and 1 or v2152, 0.05);
    local v2153 = blockWorldCF(u2147, u2148, u2149, 0);
    local success, result = pcall(buildModuleConfig, u2147, v2153, u2148, u2149, 0);
    local u2154 = (not success or type(result) ~= "table") and {
        refPos = v2153.Position,
        refUp = v2153.UpVector,
        Seed = Random.new():NextInteger(1, 2000000000)
    } or result;

    if (u2149.scale or 1) ~= 1 and u2150.CastScale ~= true then
        if u2147.name == "Crater" then
            u2154.sizemult = u2147.sizemult;
            warnOnce(u2149, "castscale:Crater", "module \'Crater\' in this skill predates cast scale, so its craters keep their authored size; re-export the skill to scale them");
        elseif u2147.name == "RockTrail" or u2147.name == "Split Rocks" then
            warnOnce(u2149, "castscale:" .. u2147.name, ("module \'%s\' in this skill predates cast scale and only partly scales; re-export the skill"):format(u2147.name));
        end;
    end;

    local function slotFirer(p2155) -- Line: 5977
        -- upvalues: u2147 (copy), fireContentAt (ref), u2148 (copy), u2149 (copy)
        local u2156 = u2147.events and u2147.events[p2155];

        return type(u2156) == "table" and type(u2156.layers) == "table" and function(u2157) -- Line: 5980
            -- upvalues: u2156 (copy), fireContentAt (ref), u2148 (ref), u2149 (ref)
            if typeof(u2157) ~= "CFrame" then
                if typeof(u2157) ~= "Vector3" then
                    return;
                end;

                u2157 = CFrame.new(u2157);
            end;

            for _, v in ipairs(u2156.layers) do
                if v.visible ~= false then
                    for _, v2 in ipairs(v.blocks or {}) do
                        local math_max_ret = math.max(0, v2.time or 0);

                        if math_max_ret <= 0.001 then
                            fireContentAt(v2, u2157, u2148, u2149);
                        else
                            task.delay(math_max_ret, function() -- Line: 5991
                                -- upvalues: fireContentAt (ref), v2 (copy), u2157 (ref), u2148 (ref), u2149 (ref)
                                fireContentAt(v2, u2157, u2148, u2149);
                            end);
                        end;
                    end;
                end;
            end;
        end or nil;
    end;

    if u2147.name == "RockTrail" then
        local u2158 = u2147.events and u2147.events.onRock;
        u2154.OnRock = type(u2158) == "table" and type(u2158.layers) == "table" and function(u2159) -- Line: 5980
            -- upvalues: u2158 (copy), fireContentAt (ref), u2148 (copy), u2149 (copy)
            if typeof(u2159) ~= "CFrame" then
                if typeof(u2159) ~= "Vector3" then
                    return;
                end;

                u2159 = CFrame.new(u2159);
            end;

            for _, v in ipairs(u2158.layers) do
                if v.visible ~= false then
                    for _, v2 in ipairs(v.blocks or {}) do
                        local math_max_ret = math.max(0, v2.time or 0);

                        if math_max_ret <= 0.001 then
                            fireContentAt(v2, u2159, u2148, u2149);
                        else
                            task.delay(math_max_ret, function() -- Line: 5991
                                -- upvalues: fireContentAt (ref), v2 (copy), u2159 (ref), u2148 (ref), u2149 (ref)
                                fireContentAt(v2, u2159, u2148, u2149);
                            end);
                        end;
                    end;
                end;
            end;
        end or nil;
    elseif u2147.name == "FlyingRocks" then
        local u2160 = u2147.events and u2147.events.start;
        u2154.OnSpawn = type(u2160) == "table" and type(u2160.layers) == "table" and function(u2161) -- Line: 5980
            -- upvalues: u2160 (copy), fireContentAt (ref), u2148 (copy), u2149 (copy)
            if typeof(u2161) ~= "CFrame" then
                if typeof(u2161) ~= "Vector3" then
                    return;
                end;

                u2161 = CFrame.new(u2161);
            end;

            for _, v in ipairs(u2160.layers) do
                if v.visible ~= false then
                    for _, v2 in ipairs(v.blocks or {}) do
                        local math_max_ret = math.max(0, v2.time or 0);

                        if math_max_ret <= 0.001 then
                            fireContentAt(v2, u2161, u2148, u2149);
                        else
                            task.delay(math_max_ret, function() -- Line: 5991
                                -- upvalues: fireContentAt (ref), v2 (copy), u2161 (ref), u2148 (ref), u2149 (ref)
                                fireContentAt(v2, u2161, u2148, u2149);
                            end);
                        end;
                    end;
                end;
            end;
        end or nil;
        local u2162 = u2147.events and u2147.events["end"];
        u2154.OnLand = type(u2162) == "table" and type(u2162.layers) == "table" and function(u2163) -- Line: 5980
            -- upvalues: u2162 (copy), fireContentAt (ref), u2148 (copy), u2149 (copy)
            if typeof(u2163) ~= "CFrame" then
                if typeof(u2163) ~= "Vector3" then
                    return;
                end;

                u2163 = CFrame.new(u2163);
            end;

            for _, v in ipairs(u2162.layers) do
                if v.visible ~= false then
                    for _, v2 in ipairs(v.blocks or {}) do
                        local math_max_ret = math.max(0, v2.time or 0);

                        if math_max_ret <= 0.001 then
                            fireContentAt(v2, u2163, u2148, u2149);
                        else
                            task.delay(math_max_ret, function() -- Line: 5991
                                -- upvalues: fireContentAt (ref), v2 (copy), u2163 (ref), u2148 (ref), u2149 (ref)
                                fireContentAt(v2, u2163, u2148, u2149);
                            end);
                        end;
                    end;
                end;
            end;
        end or nil;
    end;

    local __evOwner = u2147.__evOwner;

    if u2147.name == "FlyingRocks" and (u2154.Continuous and (type(__evOwner) == "table" and __evOwner.__live)) then
        local v2164 = v2153 or CFrame.new();
        local v2165 = tonumber(u2154.Duration);
        local v2166 = 0;
        local v2167 = {};

        while v2166 <= ((v2165 == nil or not v2165) and 1 or v2165) + 0.001 do
            v2167[#v2167 + 1] = {
                t = v2166,
                pos = v2164.Position,
                look = v2164.LookVector,
                up = v2164.UpVector
            };
            v2166 = v2166 + 0.016666666666666666;
        end;

        u2154.OriginPath = v2167;
        local Folder = Instance.new("Folder");
        Folder.Name = "FlyingRocksLive";
        Folder.Parent = u2149.container;
        u2154.Parent = Folder;
        u2151.livePath = v2167;
        u2151.liveFolder = Folder;
    end;

    if u2147.name == "FlyingRocks" and type(u2150.CreateSim) == "function" then
        local success2, result2 = pcall(u2150.CreateSim, u2154);

        if success2 and (type(result2) == "table" and type(result2.Seek) == "function") then
            u2151.sim = result2;
            local v2168 = tonumber(result2.Length) or u2151.dur;
            local v2169 = tonumber(u2147.frFadeTime);
            u2151.simEnd = v2168 + ((v2169 == nil or not v2169) and 0.35 or v2169) + 1;

            return u2151;
        end;
    end;

    if u2147.name == "FlyingRocks" and (u2149.scale or 1) ~= 1 then
        warnOnce(u2149, "castscale:FlyingRocksPlay", "module \'FlyingRocks\' in this skill has no CreateSim, so its real-physics rocks cannot follow the cast scale; re-export the skill");
    end;

    if type(u2150.Play) == "function" then
        task.spawn(function() -- Line: 6039
            -- upvalues: u2150 (copy), u2154 (ref), warnOnce (ref), u2149 (copy), u2147 (copy), u2151 (copy)
            local shared___VFXCoreRockTrailActive = shared.__VFXCoreRockTrailActive;
            local v2170 = {};

            if type(shared___VFXCoreRockTrailActive) == "table" then
                for i in pairs(shared___VFXCoreRockTrailActive) do
                    v2170[i] = true;
                end;
            end;

            local success2, result2 = pcall(u2150.Play, u2154);

            if not success2 then
                warnOnce(u2149, "modplay:" .. tostring(u2147.name), ("module \'%s\' Play errored: %s"):format(tostring(u2147.name), (tostring(result2))));
            end;

            local shared___VFXCoreRockTrailActive2 = shared.__VFXCoreRockTrailActive;

            if type(shared___VFXCoreRockTrailActive2) == "table" then
                for i, v in pairs(shared___VFXCoreRockTrailActive2) do
                    if not (v2170[i] or (type(v) ~= "table" or type(v.stop) ~= "function")) then
                        u2151.modStop = v.stop;
                        local v2171;

                        if type(v.finish) == "function" then
                            v2171 = v.finish or nil;
                        else
                            v2171 = nil;
                        end;

                        u2151.modFinish = v2171;

                        return;
                    end;
                end;
            end;
        end);
    end;

    return u2151;
end;

function u1617.frame(u2172, p2173, p2174, u2175) -- Line: 6071
    -- upvalues: blockWorldCF (copy), u1617 (copy)
    if not u2172.sim then
        if p2174.release then
            return false;
        end;

        return u2175 <= u1617.windowEnd(u2172.block);
    end;

    if u2172.livePath and not u2172.liveStopped then
        local success, result = pcall(blockWorldCF, u2172.block, p2173, p2174, u2175);

        if success and typeof(result) == "CFrame" then
            for _, v in ipairs(u2172.livePath) do
                if v.t >= u2175 - 0.001 then
                    local LookVector = result.LookVector;
                    local UpVector = result.UpVector;
                    v.pos = result.Position;
                    v.look = LookVector;
                    v.up = UpVector;
                end;
            end;
        end;
    end;

    pcall(function() -- Line: 6085
        -- upvalues: u2172 (copy), u2175 (copy)
        u2172.sim:Seek((math.max(u2175, 0)));
    end);
    local v2176 = tonumber(u2172.sim.Length);

    if v2176 then
        local v2177 = tonumber(u2172.block.frFadeTime);
        u2172.simEnd = v2176 + ((v2177 == nil or not v2177) and 0.35 or v2177) + 1;
    end;

    local v2178 = u1617.windowEnd(u2172.block);

    return u2175 <= math.max(v2178, u2172.simEnd or 0);
end;

function u1617.destroy(u2179) -- Line: 6100
    if u2179.liveCon then
        u2179.liveCon:Disconnect();
        u2179.liveCon = nil;
    end;

    if u2179.sim then
        pcall(function() -- Line: 6105
            -- upvalues: u2179 (copy)
            u2179.sim:Destroy();
        end);
    end;

    if u2179.hardStop and u2179.modStop then
        pcall(u2179.modStop, true);

        return;
    end;

    if u2179.modFinish then
        pcall(u2179.modFinish);

        return;
    end;

    if u2179.modStop then
        pcall(u2179.modStop, false);
    end;
end;

local u2209 = {
    start = function(p2180, p2181, p2182) -- Line: 6137, Name: start
        -- upvalues: u80 (copy)
        local v2183 = tostring(p2180.soundId or "");

        if v2183 == "" then
            return nil;
        end;

        if not v2183:find("rbxassetid://", 1, true) then
            local v2184 = v2183:match("(%d+)");

            if not v2184 then
                return nil;
            end;

            v2183 = "rbxassetid://" .. v2184;
        end;

        local Sound = Instance.new("Sound");
        Sound.Name = "VFXCoreSound_" .. tostring(p2180.customName or p2180.name);
        Sound.SoundId = v2183;
        local v2185 = u80.resolve(p2180, p2181, p2182);

        if v2185 and v2185:IsA("BasePart") then
            local v2186 = p2182.scale or 1;

            if v2186 ~= 1 then
                Sound.RollOffMinDistance = Sound.RollOffMinDistance * v2186;
                Sound.RollOffMaxDistance = Sound.RollOffMaxDistance * v2186;
            end;

            Sound.Parent = v2185;
        else
            Sound.Parent = game:GetService("SoundService");
        end;

        local v2187 = {
            block = p2180,
            sound = Sound
        };
        local v2188 = tonumber(p2180.duration);
        v2187.dur = math.max((v2188 == nil or not v2188) and 1 or v2188, 0.05);
        local v2189;

        if p2180.volRandom == true then
            local v2190 = math.random() * 2 - 1;
            local v2191 = tonumber(p2180.volRandomAmt);
            v2189 = v2190 * ((v2191 == nil or not v2191) and 0 or v2191) or 0;
        else
            v2189 = 0;
        end;

        v2187.volJitter = v2189;
        local v2192;

        if p2180.spdRandom == true then
            local v2193 = math.random() * 2 - 1;
            local v2194 = tonumber(p2180.spdRandomAmt);
            v2192 = v2193 * ((v2194 == nil or not v2194) and 0 or v2194) or 0;
        else
            v2192 = 0;
        end;

        v2187.spdJitter = v2192;

        return v2187;
    end,

    frame = function(p2195, p2196, p2197, p2198) -- Line: 6169, Name: frame
        -- upvalues: u47 (copy)
        local block = p2195.block;

        if p2195.dur < p2198 then
            return false;
        end;

        local sound = p2195.sound;

        if not (sound and sound.Parent) then
            return false;
        end;

        local v2199 = p2197.freeze or 1;

        if p2197.paused or v2199 < 0.02 then
            if p2195.started and not p2195.pausedSnd then
                p2195.pausedSnd = true;
                pcall(function() -- Line: 6180
                    -- upvalues: sound (copy)
                    sound:Pause();
                end);
            end;

            return true;
        end;

        if p2195.pausedSnd then
            p2195.pausedSnd = nil;
            pcall(function() -- Line: 6185
                -- upvalues: sound (copy)
                sound:Resume();
            end);
        end;

        local volumeTrack = block.volumeTrack;
        local v2200;

        if volumeTrack and volumeTrack.animated then
            v2200 = u47.eval(volumeTrack, p2198);

            if v2200 == nil then
                v2200 = block.volume;
            end;
        else
            v2200 = block.volume;
        end;

        local v2201 = tonumber(v2200);
        local v2202 = ((v2201 == nil or not v2201) and 1 or v2201) + p2195.volJitter;
        local playbackSpeedTrack = block.playbackSpeedTrack;
        local v2203;

        if playbackSpeedTrack and playbackSpeedTrack.animated then
            v2203 = u47.eval(playbackSpeedTrack, p2198);

            if v2203 == nil then
                v2203 = block.playbackSpeed;
            end;
        else
            v2203 = block.playbackSpeed;
        end;

        local v2204 = tonumber(v2203);
        local v2205 = (((v2204 == nil or not v2204) and 1 or v2204) + p2195.spdJitter) * p2197.speed * v2199;
        local release = p2197.release;

        if release and block.looped == true then
            if release.k <= 0 then
                return false;
            end;

            v2202 = v2202 * release.k;
        end;

        sound.Volume = math.max(0, v2202);
        sound.PlaybackSpeed = math.max(0.05, v2205);
        sound.Looped = block.looped == true;

        if not p2195.started then
            p2195.started = true;
            local math_max_ret = math.max(p2198, 0);
            local v2206 = tonumber(block.playbackSpeed);
            local v2207 = math_max_ret * math.max((v2206 == nil or not v2206) and 1 or v2206, 0.05);

            if v2207 > 0.05 then
                if block.looped == true and (sound.TimeLength and sound.TimeLength > 0) then
                    v2207 = v2207 % sound.TimeLength;
                end;

                sound.TimePosition = v2207;
            end;

            sound:Play();
        end;

        return true;
    end,

    destroy = function(u2208) -- Line: 6215, Name: destroy
        if u2208.sound then
            pcall(function() -- Line: 6217
                -- upvalues: u2208 (copy)
                u2208.sound:Stop();
            end);
            pcall(function() -- Line: 6218
                -- upvalues: u2208 (copy)
                u2208.sound:Destroy();
            end);
        end;
    end
};

local function decodeSkill(p2210) -- Line: 6226
    -- upvalues: u3 (copy), HttpService (copy)
    if typeof(p2210) == "Instance" then
        p2210 = require(p2210);
    end;

    local v2211;

    if type(p2210) == "table" and type(p2210.data) == "string" then
        local modules = p2210.modules;
        u3._decoded = u3._decoded or setmetatable({}, {
            __mode = "k"
        });
        local v2212 = u3._decoded[p2210];

        if not v2212 or v2212.src ~= p2210.data then
            v2212 = {
                src = p2210.data,
                data = HttpService:JSONDecode(p2210.data)
            };
            u3._decoded[p2210] = v2212;
        end;

        v2211 = v2212.data;
        v2211.modules = modules;
    elseif type(p2210) == "string" then
        u3._decodedStr = u3._decodedStr or {};
        v2211 = u3._decodedStr[p2210];

        if v2211 == nil then
            v2211 = HttpService:JSONDecode(p2210);

            if type(v2211) == "table" then
                u3._decodedStrN = (u3._decodedStrN or 0) + 1;

                if u3._decodedStrN > 32 then
                    u3._decodedStr = {};
                    u3._decodedStrN = 1;
                end;

                u3._decodedStr[p2210] = v2211;
            end;
        end;
    else
        v2211 = p2210;
    end;

    local v2213 = type(v2211) == "table";
    assert(v2213, "VFXCore: bad skill data");

    return v2211;
end;

local u2314 = {
    start = function(u2214, u2215, u2216) -- Line: 6271, Name: start
        -- upvalues: u80 (copy), warnOnce (copy), u3 (copy), u47 (copy)
        if u2216.seekT and (u2214.time or 0) < u2216.seekT - 0.001 then
            return nil;
        end;

        local v2217 = u80.resolve(u2214, u2215, u2216);

        if v2217 and v2217:IsA("Model") then
            v2217 = v2217.PrimaryPart or v2217:FindFirstChild("HumanoidRootPart");
        end;

        if not (v2217 and v2217:IsA("BasePart")) then
            v2217 = u2215.character;

            if v2217 then
                v2217 = v2217.PrimaryPart or (v2217:FindFirstChild("HumanoidRootPart") or v2217:FindFirstChildWhichIsA("BasePart"));
            end;
        end;

        if not v2217 then
            warnOnce(u2216, "mv:noroot", "Movement block: no rig root to move");

            return nil;
        end;

        local RunService2 = game:GetService("RunService");
        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.Name = u3.UseGameMovementDriver == true and "Movement" or "VFXCoreMove";
        local Vector3_new_ret = Vector3.new(1, u2214.mvAffectY == true and 1 or 0, 1);
        local v2218 = tonumber(u2214.mvMaxForce);
        BodyVelocity.MaxForce = Vector3_new_ret * (((v2218 == nil or not v2218) and 10000 or v2218) * math.max(u2216.scale or 1, 1));

        local function at0(p2219, p2220) -- Line: 6300
            -- upvalues: u2214 (copy), u47 (ref)
            local v2221 = u2214;
            local v2222 = v2221[p2219 .. "Track"];
            local v2223;

            if v2222 and v2222.animated then
                v2223 = u47.eval(v2222, 0);

                if v2223 == nil then
                    v2223 = v2221[p2219];
                end;
            else
                v2223 = v2221[p2219];
            end;

            local v2224 = tonumber(v2223);

            if v2224 ~= nil and v2224 then
                p2220 = v2224;
            end;

            return p2220;
        end;

        local v2225 = u2216.scale or 1;
        local mvSpeedTrack = u2214.mvSpeedTrack;
        local v2226;

        if mvSpeedTrack and mvSpeedTrack.animated then
            v2226 = u47.eval(mvSpeedTrack, 0);

            if v2226 == nil then
                v2226 = u2214.mvSpeed;
            end;
        else
            v2226 = u2214.mvSpeed;
        end;

        local v2227 = tonumber(v2226);
        local v2228 = ((v2227 == nil or not v2227) and 60 or v2227) * v2225;
        BodyVelocity:SetAttribute("Speed", v2228);
        local mvFalloutTrack = u2214.mvFalloutTrack;
        local v2229;

        if mvFalloutTrack and mvFalloutTrack.animated then
            v2229 = u47.eval(mvFalloutTrack, 0);

            if v2229 == nil then
                v2229 = u2214.mvFallout;
            end;
        else
            v2229 = u2214.mvFallout;
        end;

        local v2230 = tonumber(v2229);
        BodyVelocity:SetAttribute("Fallout", (v2230 == nil or not v2230) and 0.9 or v2230);
        local mvEndTrack = u2214.mvEndTrack;
        local v2231;

        if mvEndTrack and mvEndTrack.animated then
            v2231 = u47.eval(mvEndTrack, 0);

            if v2231 == nil then
                v2231 = u2214.mvEnd;
            end;
        else
            v2231 = u2214.mvEnd;
        end;

        local v2232 = tonumber(v2231);
        BodyVelocity:SetAttribute("End", ((v2232 == nil or not v2232) and 26 or v2232) * v2225);
        local mvGotoTrack = u2214.mvGotoTrack;
        local v2233;

        if mvGotoTrack and mvGotoTrack.animated then
            v2233 = u47.eval(mvGotoTrack, 0);

            if v2233 == nil then
                v2233 = u2214.mvGoto;
            end;
        else
            v2233 = u2214.mvGoto;
        end;

        local v2234 = tonumber(v2233);

        if ((v2234 == nil or not v2234) and 0 or v2234) > 0 then
            local mvGotoTrack2 = u2214.mvGotoTrack;
            local v2235;

            if mvGotoTrack2 and mvGotoTrack2.animated then
                v2235 = u47.eval(mvGotoTrack2, 0);

                if v2235 == nil then
                    v2235 = u2214.mvGoto;
                end;
            else
                v2235 = u2214.mvGoto;
            end;

            local v2236 = tonumber(v2235);
            BodyVelocity:SetAttribute("Goto", ((v2236 == nil or not v2236) and 0 or v2236) * v2225);
        end;

        local mvGotoDownTrack = u2214.mvGotoDownTrack;
        local v2237;

        if mvGotoDownTrack and mvGotoDownTrack.animated then
            v2237 = u47.eval(mvGotoDownTrack, 0);

            if v2237 == nil then
                v2237 = u2214.mvGotoDown;
            end;
        else
            v2237 = u2214.mvGotoDown;
        end;

        local v2238 = tonumber(v2237);

        if ((v2238 == nil or not v2238) and 0 or v2238) > 0 then
            local mvGotoDownTrack2 = u2214.mvGotoDownTrack;
            local v2239;

            if mvGotoDownTrack2 and mvGotoDownTrack2.animated then
                v2239 = u47.eval(mvGotoDownTrack2, 0);

                if v2239 == nil then
                    v2239 = u2214.mvGotoDown;
                end;
            else
                v2239 = u2214.mvGotoDown;
            end;

            local v2240 = tonumber(v2239);
            BodyVelocity:SetAttribute("GotoDown", ((v2240 == nil or not v2240) and 0 or v2240) * v2225);
        end;

        local mvLimitTrack = u2214.mvLimitTrack;
        local v2241;

        if mvLimitTrack and mvLimitTrack.animated then
            v2241 = u47.eval(mvLimitTrack, 0);

            if v2241 == nil then
                v2241 = u2214.mvLimit;
            end;
        else
            v2241 = u2214.mvLimit;
        end;

        local v2242 = tonumber(v2241);

        if ((v2242 == nil or not v2242) and 0 or v2242) > 0 then
            local mvLimitTrack2 = u2214.mvLimitTrack;
            local v2243;

            if mvLimitTrack2 and mvLimitTrack2.animated then
                v2243 = u47.eval(mvLimitTrack2, 0);

                if v2243 == nil then
                    v2243 = u2214.mvLimit;
                end;
            else
                v2243 = u2214.mvLimit;
            end;

            local v2244 = tonumber(v2243);
            BodyVelocity:SetAttribute("Limit", ((v2244 == nil or not v2244) and 0 or v2244) * v2225);
        end;

        local mvSideTrack = u2214.mvSideTrack;
        local v2245;

        if mvSideTrack and mvSideTrack.animated then
            v2245 = u47.eval(mvSideTrack, 0);

            if v2245 == nil then
                v2245 = u2214.mvSide;
            end;
        else
            v2245 = u2214.mvSide;
        end;

        local v2246 = tonumber(v2245);

        if ((v2246 == nil or not v2246) and 0 or v2246) ~= 0 then
            local mvSideTrack2 = u2214.mvSideTrack;
            local v2247;

            if mvSideTrack2 and mvSideTrack2.animated then
                v2247 = u47.eval(mvSideTrack2, 0);

                if v2247 == nil then
                    v2247 = u2214.mvSide;
                end;
            else
                v2247 = u2214.mvSide;
            end;

            local v2248 = tonumber(v2247);
            BodyVelocity:SetAttribute("Side", ((v2248 == nil or not v2248) and 0 or v2248) * v2225);
            local mvSideFalloutTrack = u2214.mvSideFalloutTrack;
            local v2249;

            if mvSideFalloutTrack and mvSideFalloutTrack.animated then
                v2249 = u47.eval(mvSideFalloutTrack, 0);

                if v2249 == nil then
                    v2249 = u2214.mvSideFallout;
                end;
            else
                v2249 = u2214.mvSideFallout;
            end;

            local v2250 = tonumber(v2249);
            BodyVelocity:SetAttribute("SideFallout", (v2250 == nil or not v2250) and 0.9 or v2250);
        end;

        local mvAerialTrack = u2214.mvAerialTrack;
        local v2251;

        if mvAerialTrack and mvAerialTrack.animated then
            v2251 = u47.eval(mvAerialTrack, 0);

            if v2251 == nil then
                v2251 = u2214.mvAerial;
            end;
        else
            v2251 = u2214.mvAerial;
        end;

        local v2252 = tonumber(v2251);

        if ((v2252 == nil or not v2252) and 0 or v2252) ~= 0 then
            local mvAerialTrack2 = u2214.mvAerialTrack;
            local v2253;

            if mvAerialTrack2 and mvAerialTrack2.animated then
                v2253 = u47.eval(mvAerialTrack2, 0);

                if v2253 == nil then
                    v2253 = u2214.mvAerial;
                end;
            else
                v2253 = u2214.mvAerial;
            end;

            local v2254 = tonumber(v2253);
            BodyVelocity:SetAttribute("Aerial", ((v2254 == nil or not v2254) and 0 or v2254) * v2225);
            local v2255 = u2214.mvMonster == true and 0.975 or 1;
            local mvAerialDecTrack = u2214.mvAerialDecTrack;
            local v2256;

            if mvAerialDecTrack and mvAerialDecTrack.animated then
                v2256 = u47.eval(mvAerialDecTrack, 0);

                if v2256 == nil then
                    v2256 = u2214.mvAerialDec;
                end;
            else
                v2256 = u2214.mvAerialDec;
            end;

            local v2257 = tonumber(v2256);

            if v2257 ~= nil and v2257 then
                v2255 = v2257;
            end;

            BodyVelocity:SetAttribute("AerialDecrease", v2255 * (u2214.mvMonster == true and 1 or v2225));
        end;

        if u2214.mvMonster == true then
            BodyVelocity:SetAttribute("Monster", true);
        end;

        if u2214.mvYImmunity == true then
            BodyVelocity:SetAttribute("YForceImmunity", true);
        end;

        if u2214.mvInverted == true then
            BodyVelocity:SetAttribute("Inverted", true);
        end;

        if u2214.mvNoY == true then
            BodyVelocity:SetAttribute("NoY", true);
        end;

        if u2214.mvRayCheck ~= false then
            BodyVelocity:SetAttribute("RayCheck", true);
        end;

        BodyVelocity.Velocity = v2217.CFrame.LookVector * v2228;
        BodyVelocity.Parent = v2217;
        local u2258 = {
            alive = true,
            elapsed = 0,
            bv = BodyVelocity,
            root = v2217
        };

        local function applyAnimated(u2259, u2260) -- Line: 6332
            -- upvalues: u2216 (copy), u2214 (copy), u47 (ref)
            local u2261 = u2216.scale or 1;

            local function anim(p2262, p2263, p2264) -- Line: 6334
                -- upvalues: u2214 (ref), u2260 (copy), u47 (ref), u2261 (copy), u2259 (copy)
                local v2265 = u2214[p2262 .. "Track"];

                if v2265 and v2265.animated then
                    local v2266 = u2214;
                    local v2267 = u2260;
                    local v2268 = v2266[p2262 .. "Track"];
                    local v2269;

                    if v2268 and v2268.animated then
                        v2269 = u47.eval(v2268, v2267);

                        if v2269 == nil then
                            v2269 = v2266[p2262];
                        end;
                    else
                        v2269 = v2266[p2262];
                    end;

                    if v2269 ~= nil then
                        if p2264 and u2261 ~= 1 then
                            local v2270 = tonumber(v2269);

                            if v2270 then
                                v2269 = v2270 * u2261;
                            end;
                        end;

                        u2259:SetAttribute(p2263, v2269);
                    end;
                end;
            end;

            local mvFalloutTrack2 = u2214.mvFalloutTrack;

            if mvFalloutTrack2 and mvFalloutTrack2.animated then
                local v2271 = u2214;
                local mvFalloutTrack3 = v2271.mvFalloutTrack;
                local v2272;

                if mvFalloutTrack3 and mvFalloutTrack3.animated then
                    v2272 = u47.eval(mvFalloutTrack3, u2260);

                    if v2272 == nil then
                        v2272 = v2271.mvFallout;
                    end;
                else
                    v2272 = v2271.mvFallout;
                end;

                if v2272 ~= nil then
                    u2259:SetAttribute("Fallout", v2272);
                end;
            end;

            local mvGotoDownTrack2 = u2214.mvGotoDownTrack;

            if mvGotoDownTrack2 and mvGotoDownTrack2.animated then
                local v2273 = u2214;
                local mvGotoDownTrack3 = v2273.mvGotoDownTrack;
                local v2274;

                if mvGotoDownTrack3 and mvGotoDownTrack3.animated then
                    v2274 = u47.eval(mvGotoDownTrack3, u2260);

                    if v2274 == nil then
                        v2274 = v2273.mvGotoDown;
                    end;
                else
                    v2274 = v2273.mvGotoDown;
                end;

                if v2274 ~= nil then
                    if u2261 ~= 1 then
                        local v2275 = tonumber(v2274);

                        if v2275 then
                            v2274 = v2275 * u2261;
                        end;
                    end;

                    u2259:SetAttribute("GotoDown", v2274);
                end;
            end;

            local mvLimitTrack2 = u2214.mvLimitTrack;

            if mvLimitTrack2 and mvLimitTrack2.animated then
                local v2276 = u2214;
                local mvLimitTrack3 = v2276.mvLimitTrack;
                local v2277;

                if mvLimitTrack3 and mvLimitTrack3.animated then
                    v2277 = u47.eval(mvLimitTrack3, u2260);

                    if v2277 == nil then
                        v2277 = v2276.mvLimit;
                    end;
                else
                    v2277 = v2276.mvLimit;
                end;

                if v2277 ~= nil then
                    if u2261 ~= 1 then
                        local v2278 = tonumber(v2277);

                        if v2278 then
                            v2277 = v2278 * u2261;
                        end;
                    end;

                    u2259:SetAttribute("Limit", v2277);
                end;
            end;

            local mvSideFalloutTrack = u2214.mvSideFalloutTrack;

            if mvSideFalloutTrack and mvSideFalloutTrack.animated then
                local v2279 = u2214;
                local mvSideFalloutTrack2 = v2279.mvSideFalloutTrack;
                local v2280;

                if mvSideFalloutTrack2 and mvSideFalloutTrack2.animated then
                    v2280 = u47.eval(mvSideFalloutTrack2, u2260);

                    if v2280 == nil then
                        v2280 = v2279.mvSideFallout;
                    end;
                else
                    v2280 = v2279.mvSideFallout;
                end;

                if v2280 ~= nil then
                    u2259:SetAttribute("SideFallout", v2280);
                end;
            end;

            local v2281 = u2214.mvMonster ~= true;
            local mvAerialDecTrack = u2214.mvAerialDecTrack;

            if mvAerialDecTrack and mvAerialDecTrack.animated then
                local v2282 = u2214;
                local mvAerialDecTrack2 = v2282.mvAerialDecTrack;
                local v2283;

                if mvAerialDecTrack2 and mvAerialDecTrack2.animated then
                    v2283 = u47.eval(mvAerialDecTrack2, u2260);

                    if v2283 == nil then
                        v2283 = v2282.mvAerialDec;
                    end;
                else
                    v2283 = v2282.mvAerialDec;
                end;

                if v2283 ~= nil then
                    if v2281 and u2261 ~= 1 then
                        local v2284 = tonumber(v2283);

                        if v2284 then
                            v2283 = v2284 * u2261;
                        end;
                    end;

                    u2259:SetAttribute("AerialDecrease", v2283);
                end;
            end;

            local mvEndTrack2 = u2214.mvEndTrack;

            if mvEndTrack2 and mvEndTrack2.animated then
                local v2285 = u2214;
                local mvEndTrack3 = v2285.mvEndTrack;
                local v2286;

                if mvEndTrack3 and mvEndTrack3.animated then
                    v2286 = u47.eval(mvEndTrack3, u2260);

                    if v2286 == nil then
                        v2286 = v2285.mvEnd;
                    end;
                else
                    v2286 = v2285.mvEnd;
                end;

                if v2286 ~= nil then
                    if u2261 ~= 1 then
                        local v2287 = tonumber(v2286);

                        if v2287 then
                            v2286 = v2287 * u2261;
                        end;
                    end;

                    u2259:SetAttribute("End", v2286);
                end;
            end;

            if u2214.mvMaxForceTrack and u2214.mvMaxForceTrack.animated then
                local v2288 = u2214;
                local mvMaxForceTrack = v2288.mvMaxForceTrack;
                local v2289;

                if mvMaxForceTrack and mvMaxForceTrack.animated then
                    v2289 = u47.eval(mvMaxForceTrack, u2260);

                    if v2289 == nil then
                        v2289 = v2288.mvMaxForce;
                    end;
                else
                    v2289 = v2288.mvMaxForce;
                end;

                if v2289 ~= nil then
                    u2259.MaxForce = Vector3.new(1, u2214.mvAffectY == true and 1 or 0, 1) * (v2289 * math.max(u2216.scale or 1, 1));
                end;
            end;
        end;

        u2258.applyAnimated = applyAnimated;

        if u3.UseGameMovementDriver ~= true then
            u2258.conn = RunService2.Heartbeat:Connect(function(p2290) -- Line: 6364
                -- upvalues: u2258 (copy), u2216 (copy), applyAnimated (copy), u2215 (copy)
                if not u2258.alive then
                    if u2258.conn then
                        u2258.conn:Disconnect();
                        u2258.conn = nil;
                    end;

                    return;
                end;

                local bv = u2258.bv;
                local root = u2258.root;

                if not (bv and (bv.Parent and root.Parent)) then
                    u2258.alive = false;

                    return;
                end;

                local v2291 = u2216.freeze or 1;

                if u2216.paused or v2291 < 0.02 then
                    bv.Velocity = Vector3.new(0, 0, 0);

                    return;
                end;

                u2258.acc = (u2258.acc or 0) + math.min(p2290, 0.25) * v2291;

                while u2258.acc >= 0.016666666666666666 do
                    local v2292 = u2258;
                    v2292.acc = v2292.acc - 0.016666666666666666;
                    applyAnimated(bv, u2258.elapsed or 0);

                    if not bv:GetAttribute("BeganTick") then
                        bv:SetAttribute("BeganTick", tick());
                    end;

                    local v2293 = bv:GetAttribute("Fallout") or 0.9;
                    local Attribute = bv:GetAttribute("Speed");

                    if not Attribute then
                        bv:SetAttribute("Speed", bv.Velocity.Magnitude);
                        Attribute = bv.Velocity.Magnitude;
                    end;

                    local v2294 = Attribute * v2293;
                    local Attribute2 = bv:GetAttribute("Goto");

                    if Attribute2 then
                        if v2294 < Attribute2 then
                            v2294 = Attribute2;
                        end;
                    end;

                    local Attribute3 = bv:GetAttribute("GotoDown");

                    if Attribute3 and Attribute2 then
                        local v2295 = u2216.scale or 1;

                        if v2295 == 1 then
                            local v2296 = bv:GetAttribute("Goto") - 0.05;
                            bv:SetAttribute("Goto", (math.clamp(v2296, Attribute3, 100)));
                        else
                            local v2297 = bv:GetAttribute("Goto") - 0.05 * v2295;
                            local math_max_ret = math.max(100 * v2295, Attribute3);
                            bv:SetAttribute("Goto", (math.clamp(v2297, Attribute3, math_max_ret)));
                        end;
                    end;

                    if bv:GetAttribute("RayCheck") then
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        local v2298 = {};
                        local Live = workspace:FindFirstChild("Live");

                        if Live then
                            v2298[#v2298 + 1] = Live;
                        end;

                        local Thrown = workspace:FindFirstChild("Thrown");

                        if Thrown then
                            v2298[#v2298 + 1] = Thrown;
                        end;

                        local v2299 = root:FindFirstAncestorOfClass("Model");

                        if v2299 then
                            v2298[#v2298 + 1] = v2299;
                        end;

                        if u2215.character then
                            v2298[#v2298 + 1] = u2215.character;
                        end;

                        if u2216.container then
                            v2298[#v2298 + 1] = u2216.container;
                        end;

                        RaycastParams_new_ret.FilterDescendantsInstances = v2298;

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

                    local v2300;

                    if v2293 > 1 then
                        v2300 = bv:GetAttribute("Limit");

                        if v2300 then
                            if v2300 >= v2294 then
                                v2300 = v2294;
                            end;
                        else
                            v2300 = v2294;
                        end;
                    else
                        v2300 = v2294;
                    end;

                    local v2301 = root.CFrame.LookVector * v2300;

                    if bv:GetAttribute("Inverted") then
                        v2301 = -root.CFrame.LookVector * v2300;
                    end;

                    if bv:GetAttribute("NoY") then
                        v2301 = v2301 * Vector3.new(1, 0, 1);
                    end;

                    bv.Velocity = v2301;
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
                            local v2302 = not bv:GetAttribute("AerialDecrease") and 1 or bv:GetAttribute("AerialDecrease");
                            local v2303 = bv:GetAttribute("Aerial") - v2302;
                            local math_max_ret = math.max(0, v2303);
                            bv:SetAttribute("Aerial", math_max_ret);

                            if math_max_ret <= 0 and not bv:GetAttribute("YForceImmunity") then
                                bv:SetAttribute("Aerial", nil);
                                bv.MaxForce = Vector3.new(bv.MaxForce.X, 0, bv.MaxForce.Y);
                            end;
                        end;

                        if Attribute6 then
                            local Attribute7 = bv:GetAttribute("BeganTick");

                            if tick() - Attribute7 >= 0.1715 then
                                local v2304 = bv:GetAttribute("AerialDecrease") or 0.975;
                                bv:SetAttribute("Aerial", bv:GetAttribute("Aerial") * v2304);
                            end;
                        end;
                    end;

                    bv:SetAttribute("Speed", v2300);

                    if Attribute <= (bv:GetAttribute("End") or 26) or not bv.Parent then
                        u2258.alive = false;
                        pcall(function() -- Line: 6479
                            -- upvalues: bv (copy)
                            bv:Destroy();
                        end);

                        return;
                    end;

                    u2258.elapsed = (u2258.elapsed or 0) + 0.016666666666666666;
                end;
            end);

            return u2258;
        end;

        local v2305 = false;

        for _, v in ipairs({ "mvSpeed", "mvFallout", "mvGoto", "mvGotoDown", "mvLimit", "mvEnd", "mvSide", "mvSideFallout", "mvAerial", "mvAerialDec", "mvMaxForce" }) do
            if u2214[v .. "Track"] and u2214[v .. "Track"].animated then
                v2305 = true;
                break;
            end;
        end;

        if v2305 then
            u2258.conn = RunService2.Heartbeat:Connect(function(p2306) -- Line: 6495
                -- upvalues: u2258 (copy), u2216 (copy), applyAnimated (copy)
                if not u2258.alive then
                    if u2258.conn then
                        u2258.conn:Disconnect();
                        u2258.conn = nil;
                    end;

                    return;
                end;

                local bv = u2258.bv;

                if not (bv and bv.Parent) then
                    u2258.alive = false;

                    return;
                end;

                local v2307 = u2216.freeze or 1;

                if u2216.paused or v2307 < 0.02 then
                    return;
                end;

                u2258.acc = (u2258.acc or 0) + math.min(p2306, 0.25) * v2307;

                while u2258.acc >= 0.016666666666666666 do
                    local v2308 = u2258;
                    v2308.acc = v2308.acc - 0.016666666666666666;
                    applyAnimated(bv, u2258.elapsed or 0);
                    u2258.elapsed = (u2258.elapsed or 0) + 0.016666666666666666;
                end;
            end);
        end;

        return u2258;
    end,

    frame = function(p2309, p2310, p2311, p2312) -- Line: 6515, Name: frame
        return p2309.alive ~= false;
    end,

    destroy = function(u2313) -- Line: 6518, Name: destroy
        u2313.alive = false;

        if u2313.conn then
            pcall(function() -- Line: 6520
                -- upvalues: u2313 (copy)
                u2313.conn:Disconnect();
            end);
        end;

        if u2313.bv then
            pcall(function() -- Line: 6521
                -- upvalues: u2313 (copy)
                u2313.bv:Destroy();
            end);
        end;
    end
};
local u2323 = {
    windowEnd = function(p2315) -- Line: 6535, Name: windowEnd
        local v2316 = tonumber(p2315.duration);
        local math_max_ret = math.max((v2316 == nil or not v2316) and 1 or v2316, 0.05);
        local v2317 = tonumber(p2315.trLifetime);

        return math_max_ret + math.max((v2317 == nil or not v2317) and 0.5 or v2317, 0.05) + 0.1;
    end,

    start = function(p2318, p2319, p2320) -- Line: 6540, Name: start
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
        Part.Parent = p2320.container;
        local v2321 = {
            first = true,
            block = p2318,
            inst = Part,
            a0 = Attachment,
            a1 = Attachment2,
            trail = Trail
        };
        local v2322 = tonumber(p2318.duration);
        v2321.dur = math.max((v2322 == nil or not v2322) and 1 or v2322, 0.05);

        return v2321;
    end
};

function u2323.frame(p2324, p2325, p2326, p2327) -- Line: 6567
    -- upvalues: blockWorldCF (copy), u47 (copy), u2323 (copy)
    local block = p2324.block;
    local inst = p2324.inst;

    if not (inst and inst.Parent) then
        return false;
    end;

    local release = p2326.release;

    if release and release.k <= 0 then
        return false;
    end;

    local v2328 = release and (release.k or 1) or 1;

    if p2327 > p2324.dur then
        if p2324.finalized then
            if p2324.enLast ~= false then
                p2324.enLast = false;
                p2324.trail.Enabled = false;
            end;

            if release then
                local v2329 = 1 - (1 - (p2324.lastTr0 or 0.3)) * v2328;

                if p2324.trLast ~= v2329 then
                    p2324.trLast = v2329;
                    p2324.trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v2329), NumberSequenceKeypoint.new(1, 1) });
                end;
            end;

            return p2327 <= u2323.windowEnd(block);
        end;

        p2324.finalized = true;
        local v2330 = blockWorldCF(block, p2325, p2326, p2324.dur);

        if v2330 and (v2330.Position - inst.Position).Magnitude <= math.max(p2326.scale or 1, 1) * 12 then
            inst.CFrame = v2330;
        end;

        return true;
    end;

    local v2331 = blockWorldCF(block, p2325, p2326, p2327);

    if v2331 then
        if p2324.first or (v2331.Position - inst.Position).Magnitude > math.max(p2326.scale or 1, 1) * 12 then
            p2324.skipTick = true;
        end;

        p2324.first = nil;
        inst.CFrame = v2331;
    end;

    local trWidthTrack = block.trWidthTrack;
    local v2332;

    if trWidthTrack and trWidthTrack.animated then
        v2332 = u47.eval(trWidthTrack, p2327);

        if v2332 == nil then
            v2332 = block.trWidth;
        end;
    else
        v2332 = block.trWidth;
    end;

    local v2333 = tonumber(v2332);
    local v2334 = ((v2333 == nil or not v2333) and 3 or v2333) * (p2326.scale or 1);

    if p2324.wLast ~= v2334 then
        p2324.wLast = v2334;
        p2324.a0.Position = Vector3.new(0, v2334 * 0.5, 0);
        p2324.a1.Position = Vector3.new(0, -v2334 * 0.5, 0);
    end;

    local v2335 = tonumber(p2326.speed);
    local v2336 = 1 / math.clamp((v2335 == nil or not v2335) and 1 or v2335, 0.05, 4);
    local v2337 = tonumber(block.trLifetime);
    local v2338 = math.max((v2337 == nil or not v2337) and 0.5 or v2337, 0.05) * v2336;

    if p2324.lifeLast ~= v2338 then
        p2324.lifeLast = v2338;
        p2324.trail.Lifetime = v2338;
    end;

    local v2339 = block.trFaceCamera == true;

    if p2324.fcLast ~= v2339 then
        p2324.fcLast = v2339;
        p2324.trail.FaceCamera = v2339;
    end;

    local trTransparencyTrack = block.trTransparencyTrack;
    local v2340;

    if trTransparencyTrack and trTransparencyTrack.animated then
        v2340 = u47.eval(trTransparencyTrack, p2327);

        if v2340 == nil then
            v2340 = block.trTransparency;
        end;
    else
        v2340 = block.trTransparency;
    end;

    local v2341 = tonumber(v2340);
    local math_clamp_ret = math.clamp((v2341 == nil or not v2341) and 0.3 or v2341, 0, 1);
    p2324.lastTr0 = math_clamp_ret;
    local v2342 = 1 - (1 - math_clamp_ret) * v2328;

    if p2324.trLast ~= v2342 then
        p2324.trLast = v2342;
        p2324.trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v2342), NumberSequenceKeypoint.new(1, 1) });
    end;

    local v2343 = tonumber(block.trColorR);
    local math_clamp_ret2 = math.clamp((v2343 == nil or not v2343) and 255 or v2343, 0, 255);
    local v2344 = tonumber(block.trColorG);
    local math_clamp_ret3 = math.clamp((v2344 == nil or not v2344) and 255 or v2344, 0, 255);
    local v2345 = tonumber(block.trColorB);
    local math_clamp_ret4 = math.clamp((v2345 == nil or not v2345) and 255 or v2345, 0, 255);

    if p2324.cLastR ~= math_clamp_ret2 or (p2324.cLastG ~= math_clamp_ret3 or p2324.cLastB ~= math_clamp_ret4) then
        p2324.cLastR = math_clamp_ret2;
        p2324.cLastG = math_clamp_ret3;
        p2324.cLastB = math_clamp_ret4;
        p2324.trail.Color = ColorSequence.new(Color3.fromRGB(math_clamp_ret2, math_clamp_ret3, math_clamp_ret4));
    end;

    local v2346;

    if p2324.skipTick then
        p2324.skipTick = nil;
        v2346 = false;
    else
        v2346 = true;
    end;

    if p2324.enLast ~= v2346 then
        p2324.enLast = v2346;
        p2324.trail.Enabled = v2346;
    end;

    return true;
end;

function u2323.destroy(u2347) -- Line: 6662
    if u2347.inst then
        pcall(function() -- Line: 6663
            -- upvalues: u2347 (copy)
            u2347.inst:Destroy();
        end);
    end;

    u2347.inst = nil;
end;

local u2383 = {
    start = function(p2348, p2349, p2350) -- Line: 6683, Name: start
        local Part = Instance.new("Part");
        Part.Name = "VFXCorePointLight";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.5, 0.5, 0.5);
        local PointLight = Instance.new("PointLight");
        PointLight.Shadows = p2348.plShadows == true;
        PointLight.Brightness = 0;
        PointLight.Parent = Part;
        Part.Parent = p2350.container;
        local v2351 = {
            block = p2348,
            inst = Part,
            light = PointLight
        };
        local v2352 = tonumber(p2348.duration);
        v2351.dur = math.max((v2352 == nil or not v2352) and 1 or v2352, 0.01);

        return v2351;
    end,

    frame = function(p2353, p2354, p2355, p2356) -- Line: 6703, Name: frame
        -- upvalues: blockWorldCF (copy), u47 (copy)
        local block = p2353.block;

        if p2353.dur < p2356 then
            return false;
        end;

        if not (p2353.inst and p2353.inst.Parent) then
            return false;
        end;

        local v2357 = blockWorldCF(block, p2354, p2355, p2356);

        if v2357 and p2353.cfLast ~= v2357 then
            p2353.cfLast = v2357;
            p2353.inst.CFrame = v2357;
        end;

        local v2358 = tonumber(block.plTweenIn);
        local v2359 = (v2358 == nil or not v2358) and 0.25 or v2358;
        local v2360 = tonumber(block.plTweenOut);
        local v2361 = (v2360 == nil or not v2360) and 0.25 or v2360;
        local dur = p2353.dur;
        local v2362 = 1;

        if v2359 > 0 and p2356 < v2359 then
            v2362 = p2356 / v2359;
        elseif v2361 > 0 and dur - v2361 < p2356 then
            v2362 = math.max(0, (dur - p2356) / v2361);
        end;

        local plBrightnessTrack = block.plBrightnessTrack;
        local v2363;

        if plBrightnessTrack and plBrightnessTrack.animated then
            v2363 = u47.eval(plBrightnessTrack, p2356);

            if v2363 == nil then
                v2363 = block.plBrightness;
            end;
        else
            v2363 = block.plBrightness;
        end;

        local v2364 = tonumber(v2363);
        local v2365 = (v2364 == nil or not v2364) and 1 or v2364;

        if block.plType == "Pulse" then
            local v2366 = tonumber(block.plPulseRate);
            local v2367 = tonumber(block.plPulseMin);
            local math_clamp_ret = math.clamp((v2367 == nil or not v2367) and 0.2 or v2367, 0, 1);
            local v2368 = math.sin(p2356 * ((v2366 == nil or not v2366) and 2 or v2366) * 3.141592653589793 * 2) * 0.5 + 0.5;
            v2365 = v2365 * (math_clamp_ret + (1 - math_clamp_ret) * v2368);
        end;

        local release = p2355.release;

        if release then
            if release.k <= 0 then
                return false;
            end;

            v2362 = v2362 * release.k;
        end;

        local v2369 = v2365 * v2362;

        if p2353.brLast ~= v2369 then
            p2353.brLast = v2369;
            p2353.light.Brightness = v2369;
        end;

        local plRangeTrack = block.plRangeTrack;
        local v2370;

        if plRangeTrack and plRangeTrack.animated then
            v2370 = u47.eval(plRangeTrack, p2356);

            if v2370 == nil then
                v2370 = block.plRange;
            end;
        else
            v2370 = block.plRange;
        end;

        local v2371 = tonumber(v2370);
        local v2372 = ((v2371 == nil or not v2371) and 12 or v2371) * (p2355.scale or 1);

        if p2353.rgLast ~= v2372 then
            p2353.rgLast = v2372;
            p2353.light.Range = v2372;
        end;

        local plColorTrack = block.plColorTrack;
        local v2373;

        if plColorTrack and plColorTrack.animated then
            v2373 = u47.eval(plColorTrack, p2356);

            if v2373 == nil then
                v2373 = block.plColor;
            end;
        else
            v2373 = block.plColor;
        end;

        if type(v2373) == "table" then
            local Color3_fromRGB = Color3.fromRGB;
            local v2374 = tonumber(v2373.x);
            local math_clamp_ret = math.clamp((v2374 == nil or not v2374) and 255 or v2374, 0, 255);
            local v2375 = tonumber(v2373.y);
            local math_clamp_ret2 = math.clamp((v2375 == nil or not v2375) and 255 or v2375, 0, 255);
            local v2376 = tonumber(v2373.z);
            local v2377 = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2376 == nil or not v2376) and 255 or v2376, 0, 255)));

            if p2353.colLast ~= v2377 then
                p2353.colLast = v2377;
                p2353.light.Color = v2377;
            end;
        end;

        return true;
    end,

    persistOut = function(p2378, p2379) -- Line: 6764, Name: persistOut
        local light = p2378.light;

        if not (light and light.Parent) then
            return;
        end;

        local v2380 = tonumber(p2378.block.plTweenOut);
        local v2381 = tonumber(p2379);
        local math_max_ret = math.max((v2381 == nil or not v2381) and 0.25 or v2381, 0.05);
        local math_clamp_ret = math.clamp((v2380 == nil or not v2380) and 0.25 or v2380, 0.05, math_max_ret);
        pcall(function() -- Line: 6768
            -- upvalues: light (copy), math_clamp_ret (copy)
            game:GetService("TweenService"):Create(light, TweenInfo.new(math_clamp_ret, Enum.EasingStyle.Quad), {
                Brightness = 0
            }):Play();
        end);
    end,

    destroy = function(u2382) -- Line: 6774, Name: destroy
        if u2382.inst then
            pcall(function() -- Line: 6775
                -- upvalues: u2382 (copy)
                u2382.inst:Destroy();
            end);
        end;

        u2382.inst = nil;
        u2382.light = nil;
    end
};
local u2384 = {};

local function obExclude(p2385, p2386) -- Line: 6796
    local v2387 = {};

    if p2386.container then
        v2387[#v2387 + 1] = p2386.container;
    end;

    if p2385.character then
        v2387[#v2387 + 1] = p2385.character;
    end;

    local Effects = workspace:FindFirstChild("Effects");

    if Effects then
        v2387[#v2387 + 1] = Effects;
    end;

    return v2387;
end;

local function sparkInstEnd(p2388, p2389, p2390, p2391) -- Line: 6807
    -- upvalues: u148 (ref)
    local v2392 = u148(p2388, p2390, p2391);

    if v2392 then
        v2392 = v2392.paths;
    end;

    if not v2392 or #v2392 == 0 then
        return nil;
    end;

    local v2393 = tonumber(p2389);
    local math_floor_ret = math.floor((v2393 == nil or not v2393) and 1 or v2393);
    local v2394 = v2392[(math.max(math_floor_ret, 1) - 1) % #v2392 + 1];

    if not (v2394 and (v2394.snaps and #v2394.snaps ~= 0)) then
        return nil;
    end;

    if v2394.live then
        return v2394.endT or 1000000;
    end;

    local v2395 = (#v2394.snaps - 1) / 60;
    local v2396 = tonumber(p2388.duration);
    local math_max_ret = math.max((v2396 == nil or not v2396) and 1 or v2396, 0.05);

    if p2388.name == "Interval" then
        return (v2394.birth or 0) + math_max_ret;
    end;

    local v2397 = v2394.settleT and math.min(v2394.settleT + 0.034, v2395);
    local v2398 = v2394.birth or 0;

    if p2388.mpPersist == true or p2388.mbEmit == "Rate" and p2388.mbPersist ~= false then
        return v2398 + (v2397 or v2395);
    end;

    return math.min(v2398 + (v2397 or math_max_ret), math_max_ret);
end;

local function obPhysicsEnd(p2399, p2400, p2401) -- Line: 6828
    -- upvalues: u1216 (copy), sparkInstEnd (copy)
    local referenceTarget = p2399.referenceTarget;

    if type(referenceTarget) ~= "table" or referenceTarget.path ~= "__anchor__" then
        return nil;
    end;

    local __evOwner = p2399.__evOwner;

    if not __evOwner then
        return nil;
    end;

    local v2402 = __evOwner.time or 0;
    local v2403 = tonumber(__evOwner.duration);
    local v2404 = v2402 + math.max((v2403 == nil or not v2403) and 1 or v2403, 0.05);

    if u1216[__evOwner.name] then
        local success, result = pcall(sparkInstEnd, __evOwner, p2399.__evAnchorIndex or 1, p2400, p2401);

        if success and type(result) == "number" then
            v2404 = v2402 + result;
        end;
    end;

    return v2404;
end;

local function obSize(p2405, u2406) -- Line: 6842
    local v2407 = tonumber(p2405.obSizeMin);
    local u2408 = (v2407 == nil or not v2407) and 0.5 or v2407;
    local v2409 = tonumber(p2405.obSizeMax);
    local v2410 = (v2409 == nil or not v2409) and 1 or v2409;

    if v2410 < u2408 then
        v2410 = u2408;
    end;

    local u2411 = v2410 - u2408;

    local function r() -- Line: 6847
        -- upvalues: u2406 (copy), u2411 (copy), u2408 (copy)
        return u2406:NextNumber() * u2411 + u2408;
    end;

    local v2412 = p2405.obShape or "Random";

    if v2412 == "Cube" then
        local v2413 = u2406:NextNumber() * u2411 + u2408;

        return Vector3.new(v2413, v2413, v2413);
    end;

    if v2412 == "Chunks" then
        local v2414 = u2406:NextNumber() * u2411 + u2408;
        local v2415 = v2414 * (u2406:NextNumber() * 0.5 + 0.5);
        local v2416 = v2414 * (u2406:NextNumber() * 0.1 + 0.35);
        local v2417 = v2414 * (u2406:NextNumber() * 0.6 + 0.6);

        return Vector3.new(v2415, v2416, v2417);
    end;

    if v2412 ~= "Plates" then
        local v2418 = u2406:NextNumber() * u2411 + u2408;
        local v2419 = u2406:NextNumber() * u2411 + u2408;
        local v2420 = u2406:NextNumber() * u2411 + u2408;

        return Vector3.new(v2418, v2419, v2420);
    end;

    local v2421 = u2406:NextNumber() * u2411 + u2408;
    local v2422 = v2421 * (u2406:NextNumber() * 1.1 + 0.5);
    local v2423 = v2421 * (u2406:NextNumber() * 0.08 + 0.08);
    local v2424 = v2421 * (u2406:NextNumber() * 1.1 + 0.5);

    return Vector3.new(v2422, v2423, v2424);
end;

local function obParts(p2425) -- Line: 6868
    local v2426 = {};

    if p2425:IsA("BasePart") then
        v2426[1] = p2425;
    end;

    for _, descendant in ipairs(p2425:GetDescendants()) do
        if descendant:IsA("BasePart") then
            v2426[#v2426 + 1] = descendant;
        end;
    end;

    return v2426;
end;

local function obResolveSource(p2427, p2428) -- Line: 6881
    local obPath = p2427.obPath;

    if type(obPath) ~= "string" or obPath == "" then
        return nil;
    end;

    local l_game = game;
    local v2429 = nil;
    local v2430 = l_game;

    for i in string.gmatch(obPath, "[^%.]+") do
        if i == "game" then
            v2429 = i;
            l_game = v2430;
        else
            l_game = v2430:FindFirstChild(i);

            if not l_game and v2430 == game then
                pcall(function() -- Line: 6890
                    -- upvalues: l_game (ref), i (copy)
                    l_game = game:GetService(i);
                end);
            end;

            if not l_game then
                v2429 = i;
                v2430 = nil;
                break;
            end;

            v2429 = i;
        end;

        v2430 = l_game;
    end;

    if v2430 and v2430 ~= game then
        return v2430;
    end;

    return v2429 and (p2428.assets and p2428.assets:FindFirstChild(v2429)) or nil;
end;

local function obBuild(u2431, p2432, p2433, p2434) -- Line: 6903
    -- upvalues: blockSeedAuthored (copy), obResolveSource (copy), warnOnce (copy), obParts (copy), obSize (copy), obExclude (copy)
    local Random_new_ret = Random.new(blockSeedAuthored(u2431) + ((u2431.__evAnchorIndex or 1) - 1) * 7919);
    local v2435 = p2434.container or workspace;
    local v2436 = {
        kind = u2431.obKind or "Debris",
        rot0 = CFrame.fromEulerAnglesXYZ(Random_new_ret:NextNumber() * 3.141592653589793 * 2, Random_new_ret:NextNumber() * 3.141592653589793 * 2, Random_new_ret:NextNumber() * 3.141592653589793 * 2)
    };
    local v2437 = Random_new_ret:NextNumber() - 0.5;
    local v2438 = Random_new_ret:NextNumber() - 0.5;
    local v2439 = Random_new_ret:NextNumber() - 0.5;
    local Vector3_new_ret = Vector3.new(v2437, v2438, v2439);
    v2436.axis = Vector3_new_ret.Magnitude > 0.0001 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
    v2436.dropRoll = { Random_new_ret:NextNumber(), Random_new_ret:NextNumber(), Random_new_ret:NextNumber() };

    if v2436.kind == "Custom" then
        local v2440 = obResolveSource(u2431, p2434);

        if not (v2440 and (v2440:IsA("BasePart") or v2440:IsA("Model"))) then
            warnOnce(p2434, "obPath:" .. tostring(u2431.obPath), ("Object source \'%s\' not found in this place - block skipped"):format((tostring(u2431.obPath))));

            return nil;
        end;

        local Archivable = v2440.Archivable;
        v2440.Archivable = true;
        local success, result = pcall(v2440.Clone, v2440);
        v2440.Archivable = Archivable;

        if not (success and result) then
            return nil;
        end;

        result.Name = "VFXCoreObject";
        local v2441 = tonumber(u2431.obScale);
        local v2442 = v2441 == nil and 1 or (v2441 or 1);

        if u2431.obScaleRandom == true then
            local v2443 = tonumber(u2431.obScaleMin);
            local v2444 = (v2443 == nil or not v2443) and 0.8 or v2443;
            local v2445 = tonumber(u2431.obScaleMax);
            local v2446 = (v2445 == nil or not v2445) and 1.2 or v2445;

            if v2446 < v2444 then
                v2446 = v2444;
            end;

            v2442 = Random_new_ret:NextNumber(v2444, v2446);
        end;

        local v2447 = v2442 * (p2434.scale or 1);

        if v2447 > 0 and v2447 ~= 1 then
            if result:IsA("Model") then
                pcall(result.ScaleTo, result, v2447);
            else
                result.Size = result.Size * v2447;
            end;
        end;

        v2436.parts = obParts(result);

        if #v2436.parts == 0 then
            result:Destroy();

            return nil;
        end;

        v2436.baseTrans = {};

        for i, v in ipairs(v2436.parts) do
            v.Anchored = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;
            v2436.baseTrans[i] = v.Transparency;
        end;

        if result:IsA("Model") then
            if not result.PrimaryPart then
                result.PrimaryPart = v2436.parts[1];
            end;

            local _, v2448 = result:GetBoundingBox();
            v2436.halfH = v2448.Y * 0.5;
        else
            v2436.halfH = result.Size.Y * 0.5;
        end;

        v2436.model = result;
        result.Parent = v2435;

        return v2436;
    end;

    local Part = Instance.new("Part");
    Part.Name = "VFXCoreObject";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Size = obSize(u2431, Random_new_ret) * (p2434.scale or 1);
    local Slate = Enum.Material.Slate;
    pcall(function() -- Line: 6973
        -- upvalues: Slate (ref), u2431 (copy)
        Slate = Enum.Material[u2431.obMaterial or "Slate"];
    end);
    Part.Material = Slate;
    local Color3_fromRGB = Color3.fromRGB;
    local v2449 = tonumber(u2431.obColorR);
    local math_clamp_ret = math.clamp((v2449 == nil or not v2449) and 100 or v2449, 0, 255);
    local v2450 = tonumber(u2431.obColorG);
    local math_clamp_ret2 = math.clamp((v2450 == nil or not v2450) and 100 or v2450, 0, 255);
    local v2451 = tonumber(u2431.obColorB);
    Part.Color = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp((v2451 == nil or not v2451) and 100 or v2451, 0, 255)));

    if u2431.obFloorSample ~= false and p2432 then
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.IgnoreWater = true;
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = obExclude(p2433, p2434);
        local l_workspace = workspace;
        local v2452 = p2432.Position + Vector3.new(0, 2, 0);
        local v2453 = math.max(p2434.scale or 1, 1) * -120;
        local u2454 = l_workspace:Raycast(v2452, Vector3.new(0, v2453, 0), RaycastParams_new_ret);

        if u2454 and u2454.Instance then
            if u2454.Instance:IsA("Terrain") then
                Part.Material = u2454.Material;
                local success, result = pcall(function() -- Line: 6988
                    -- upvalues: u2454 (copy)
                    return workspace.Terrain:GetMaterialColor(u2454.Material);
                end);

                if success and result then
                    Part.Color = result;
                end;
            elseif u2454.Instance:IsA("BasePart") then
                Part.Material = u2454.Instance.Material;
                Part.Color = u2454.Instance.Color;
            end;
        end;
    end;

    v2436.baseMat = Part.Material;
    v2436.baseColor = Part.Color;

    if u2431.obGlowStart == true then
        local v2455 = tonumber(u2431.obGlowTime);
        v2436.glowT = math.max((v2455 == nil or not v2455) and 1.2 or v2455, 0.05);
        local Color3_fromRGB2 = Color3.fromRGB;
        local v2456 = tonumber(u2431.obGlowR);
        local math_clamp_ret3 = math.clamp((v2456 == nil or not v2456) and 255 or v2456, 0, 255);
        local v2457 = tonumber(u2431.obGlowG);
        local math_clamp_ret4 = math.clamp((v2457 == nil or not v2457) and 0 or v2457, 0, 255);
        local v2458 = tonumber(u2431.obGlowB);
        v2436.glowColor = Color3_fromRGB2(math_clamp_ret3, math_clamp_ret4, (math.clamp((v2458 == nil or not v2458) and 0 or v2458, 0, 255)));
        v2436.glowOverlay = u2431.obGlowOverlay == true;

        if u2431.obAsh == true then
            v2436.baseMat = Enum.Material.Slate;
            v2436.baseColor = Color3.new(0, 0, 0);
        end;
    end;

    v2436.model = Part;
    v2436.parts = { Part };
    v2436.baseTrans = { 0 };
    v2436.halfH = Part.Size.Y * 0.5;
    Part.Parent = v2435;

    return v2436;
end;

local function obPlace(p2459, p2460) -- Line: 7021
    if p2459.model:IsA("Model") then
        p2459.model:PivotTo(p2460);

        return;
    end;

    p2459.model.CFrame = p2460;
end;

local function obRotation(p2461, p2462, p2463) -- Line: 7029
    if (p2462.obRotMode or "Absolute") == "Absolute" then
        return nil;
    end;

    local v2464 = tonumber(p2462.obSpin);
    local math_rad_ret = math.rad((v2464 == nil or not v2464) and 240 or v2464);

    return CFrame.fromAxisAngle(p2461.axis, math_rad_ret * p2463) * p2461.rot0;
end;

local function obFlatRot(p2465) -- Line: 7038
    local v2466 = -2;
    local v2467 = nil;

    for _, v in ipairs({
        p2465.XVector,
        p2465.YVector,
        p2465.ZVector,
        -p2465.XVector,
        -p2465.YVector,
        -p2465.ZVector
    }) do
        local v2468 = v:Dot(Vector3.new(0, 1, 0));

        if v2466 < v2468 then
            v2467 = v;
            v2466 = v2468;
        end;
    end;

    if not v2467 or v2466 > 0.9999 then
        return p2465;
    end;

    local v2469 = v2467:Cross(Vector3.new(0, 1, 0));

    if v2469.Magnitude < 0.00001 then
        return p2465;
    end;

    local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
    local Unit = v2469.Unit;
    local math_clamp_ret = math.clamp(v2466, -1, 1);

    return CFrame_fromAxisAngle(Unit, (math.acos(math_clamp_ret))) * p2465;
end;

local function obSetTrans(p2470, p2471) -- Line: 7051
    for i, v in ipairs(p2470.parts) do
        local v2472 = p2470.baseTrans[i] or 0;
        v.Transparency = v2472 + (1 - v2472) * p2471;
    end;
end;

local function obMakeGlowOverlay(u2473, p2474) -- Line: 7058
    local Archivable = u2473.Archivable;
    u2473.Archivable = true;
    local u2475 = u2473:Clone();
    u2473.Archivable = Archivable;

    if not u2475 then
        return nil;
    end;

    for _, child in ipairs(u2475:GetChildren()) do
        if not child:IsA("DataModelMesh") then
            child:Destroy();
        end;
    end;

    for i in pairs(u2475:GetAttributes()) do
        u2475:SetAttribute(i, nil);
    end;

    if u2475:IsA("MeshPart") then
        pcall(function() -- Line: 7069
            -- upvalues: u2475 (copy)
            u2475.TextureID = "";
        end);
    end;

    u2475.Name = "GlowOverlay";
    u2475.Archivable = false;
    u2475.Material = Enum.Material.Neon;
    u2475.Color = p2474 or Color3.new(1, 0, 0);
    u2475.Transparency = 0;
    u2475.Reflectance = 0;
    u2475.CastShadow = false;
    u2475.CanCollide = false;
    u2475.CanQuery = false;
    u2475.CanTouch = false;
    u2475.Massless = true;
    u2475.Anchored = false;
    u2475.Size = u2473.Size + Vector3.new(0.01, 0.01, 0.01);
    u2475.CFrame = u2473.CFrame;
    u2475.Parent = u2473;
    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = u2473;
    WeldConstraint.Part1 = u2475;
    WeldConstraint.Parent = u2475;
    local u2476 = u2473:GetPropertyChangedSignal("Size"):Connect(function() -- Line: 7089
        -- upvalues: u2475 (copy), u2473 (copy)
        if u2475.Parent then
            u2475.Size = u2473.Size + Vector3.new(0.01, 0.01, 0.01);
        end;
    end);
    u2475.Destroying:Connect(function() -- Line: 7092
        -- upvalues: u2476 (copy)
        u2476:Disconnect();
    end);

    return u2475;
end;

local function obGlow(p2477, p2478) -- Line: 7096
    -- upvalues: obMakeGlowOverlay (copy)
    local model = p2477.model;

    if not (p2477.glowT and model:IsA("BasePart")) then
        return;
    end;

    if p2477.glowOverlay then
        model.Material = p2477.baseMat;
        model.Color = p2477.baseColor;

        if p2478 >= 0 and (p2478 < p2477.glowT and model.Transparency < 1) then
            if not (p2477.ovl and p2477.ovl.Parent) then
                p2477.ovl = obMakeGlowOverlay(model, p2477.glowColor);
            end;

            if p2477.ovl then
                local ovl = p2477.ovl;
                local v2479 = 3.141592653589793 * math.clamp(p2478 / p2477.glowT, 0, 1);
                local v2480 = 0.5 - math.cos(v2479) * 0.5;
                ovl.Transparency = math.max(v2480, model.Transparency);

                return;
            end;
        elseif p2477.ovl then
            p2477.ovl:Destroy();
            p2477.ovl = nil;
        end;

        return;
    end;

    if p2478 < p2477.glowT then
        model.Material = p2478 < p2477.glowT * 0.4 and Enum.Material.Neon or p2477.baseMat;
        model.Color = p2477.glowColor:Lerp(p2477.baseColor, (math.clamp(p2478 / p2477.glowT, 0, 1)));

        return;
    end;

    model.Material = p2477.baseMat;
    model.Color = p2477.baseColor;
end;

local function obDropBuild(p2481, p2482, p2483, p2484, p2485, p2486) -- Line: 7123
    -- upvalues: obExclude (copy)
    local v2487 = p2486.scale or 1;
    local workspace_Gravity = workspace.Gravity;
    local v2488 = (workspace_Gravity <= 0 and 196.2 or workspace_Gravity) * v2487;
    local v2489 = tonumber(p2482.obDropBounce);
    local math_clamp_ret = math.clamp((v2489 == nil or not v2489) and 0.4 or v2489, 0, 0.95);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = obExclude(p2485, p2486);
    local l_workspace = workspace;
    local v2490 = math.max(v2487, 1) * -300;
    local v2491 = l_workspace:Raycast(p2483 + Vector3.new(0, 1, 0), Vector3.new(0, v2490, 0), RaycastParams_new_ret);
    local v2492 = v2491 and v2491.Position.Y + p2481.halfH or p2483.Y - 60 * v2487;
    local v2493 = {};
    local v2494 = 0;

    for i = 1, 8 do
        local v2495 = p2484.Y * p2484.Y + 2 * v2488 * math.max(p2483.Y - v2492, 0);
        local math_sqrt_ret = math.sqrt(v2495);
        local math_max_ret = math.max((p2484.Y + math_sqrt_ret) / v2488, 0.001);
        v2493[#v2493 + 1] = {
            t0 = v2494,
            p = p2483,
            v = p2484
        };
        local v2496 = p2484.Y - v2488 * math_max_ret;
        p2483 = Vector3.new(p2483.X + p2484.X * math_max_ret, v2492, p2483.Z + p2484.Z * math_max_ret);
        v2494 = v2494 + math_max_ret;
        p2484 = Vector3.new(p2484.X * 0.6, -v2496 * math_clamp_ret, p2484.Z * 0.6);

        if p2484.Y < 3 * v2487 then
            break;
        end;

        local _ = i;
    end;

    p2481.drop = {
        segs = v2493,
        restT = v2494,
        restP = p2483,
        g = v2488
    };
end;

local function obDropPos(p2497, p2498) -- Line: 7149
    if p2497.restT <= p2498 then
        return p2497.restP;
    end;

    local v2499 = p2497.segs[1];

    for i = #p2497.segs, 1, -1 do
        if p2497.segs[i].t0 <= p2498 then
            v2499 = p2497.segs[i];
            break;
        end;

        local _ = i;
    end;

    local v2500 = p2498 - v2499.t0;

    return Vector3.new(v2499.p.X + v2499.v.X * v2500, v2499.p.Y + v2499.v.Y * v2500 - 0.5 * p2497.g * v2500 * v2500, v2499.p.Z + v2499.v.Z * v2500);
end;

local function obRetire(u2501) -- Line: 7165
    if not (u2501 and u2501.Parent) then
        return;
    end;

    local Descendants = u2501:GetDescendants();
    table.insert(Descendants, u2501);
    local u2502 = 0;

    for _, v in ipairs(Descendants) do
        if v:IsA("ParticleEmitter") then
            pcall(function() -- Line: 7172
                -- upvalues: u2502 (ref), v (copy)
                u2502 = math.max(u2502, v.Lifetime.Max);
            end);
            pcall(function() -- Line: 7173
                -- upvalues: v (copy)
                v.Enabled = false;
            end);
        elseif v:IsA("Trail") then
            pcall(function() -- Line: 7175
                -- upvalues: u2502 (ref), v (copy)
                u2502 = math.max(u2502, v.Lifetime);
            end);
            pcall(function() -- Line: 7176
                -- upvalues: v (copy)
                v.Enabled = false;
            end);
        elseif v:IsA("Beam") then
            pcall(function() -- Line: 7178
                -- upvalues: v (copy)
                v.Enabled = false;
            end);
        elseif v:IsA("PointLight") or (v:IsA("SpotLight") or (v:IsA("SurfaceLight") or v:IsA("Highlight"))) then
            pcall(function() -- Line: 7180
                -- upvalues: v (copy)
                v.Enabled = false;
            end);
        elseif v:IsA("BasePart") then
            pcall(function() -- Line: 7182
                -- upvalues: v (copy)
                v.Transparency = 1;
                v.Anchored = true;
            end);
        elseif v:IsA("Decal") or v:IsA("Texture") then
            pcall(function() -- Line: 7187
                -- upvalues: v (copy)
                v.Transparency = 1;
            end);
        end;
    end;

    if u2502 <= 0 then
        u2501:Destroy();
    else
        local u2503 = workspace:FindFirstChild("Effects") or (workspace:FindFirstChild("Thrown") or workspace);
        pcall(function() -- Line: 7196
            -- upvalues: u2501 (copy), u2503 (copy)
            u2501.Parent = u2503;
        end);
        game:GetService("Debris"):AddItem(u2501, u2502 + 0.25);
    end;
end;

function u2384.windowEnd(p2504) -- Line: 7201
    local v2505 = tonumber(p2504.duration);
    local math_max_ret = math.max((v2505 == nil or not v2505) and 1 or v2505, 0.05);

    if p2504.obLife == "Physics" then
        local __evOwner = p2504.__evOwner;

        if __evOwner then
            local v2506 = tonumber(__evOwner.duration);
            local math_max_ret2 = math.max((v2506 == nil or not v2506) and 1 or v2506, 0.05);

            if __evOwner.mpPersist == true or __evOwner.mbEmit == "Rate" and __evOwner.mbPersist ~= false then
                math_max_ret2 = math_max_ret2 + 30;
            end;

            math_max_ret = math.max((__evOwner.time or 0) + math_max_ret2 - (p2504.time or 0), 0.05);
        end;
    end;

    local v2507 = p2504.obEnd or "Destroy";
    local v2508 = 0;
    local v2509;

    if v2507 == "Fade" then
        local v2510 = tonumber(p2504.obFadeTime);
        v2509 = math.max((v2510 == nil or not v2510) and 0.3 or v2510, 0);
    else
        v2509 = v2507 == "Drop" and 12 or v2508;
    end;

    return math_max_ret + v2509 + 0.1;
end;

function u2384.start(p2511, p2512, p2513) -- Line: 7226
    -- upvalues: obPhysicsEnd (copy)
    local v2514 = {
        block = p2511
    };
    local v2515 = tonumber(p2511.duration);
    local math_max_ret = math.max((v2515 == nil or not v2515) and 1 or v2515, 0.05);

    if p2511.obLife == "Physics" then
        local v2516 = obPhysicsEnd(p2511, p2512, p2513);

        if v2516 then
            local v2517 = tonumber(p2511.obEndPct);
            local v2518 = math.clamp((v2517 == nil or not v2517) and 100 or v2517, 1, 100) / 100;
            math_max_ret = math.max((v2516 - (p2511.time or 0)) * v2518, 0.05);

            if p2511.obFlat ~= false and (p2511.obRotMode or "Absolute") == "Tumble" then
                v2514.settleRel = v2516 - (p2511.time or 0) - 0.05;
            end;
        end;
    end;

    v2514.endLocal = math_max_ret;

    return v2514;
end;

function u2384.frame(u2519, u2520, u2521, p2522) -- Line: 7246
    -- upvalues: blockWorldCF (copy), obFlatRot (copy), obBuild (copy), obGlow (copy), obSetTrans (copy), obRetire (copy), obDropBuild (copy), obDropPos (copy)
    local block = u2519.block;
    local v2523 = block.obEnd or "Destroy";
    local v2524 = tonumber(block.obFadeTime);
    local math_max_ret = math.max((v2524 == nil or not v2524) and 0.3 or v2524, 0);
    local v2525 = tonumber(block.obLinger);
    local math_max_ret2 = math.max((v2525 == nil or not v2525) and 3 or v2525, 0);

    local function pose(p2526) -- Line: 7252
        -- upvalues: blockWorldCF (ref), block (copy), u2520 (copy), u2521 (copy), u2519 (copy), obFlatRot (ref)
        local v2527 = blockWorldCF(block, u2520, u2521, p2526);

        if not v2527 then
            return nil;
        end;

        local entry = u2519.entry;
        local v2528, v2529;

        if u2519.settleRel and u2519.settleRel < p2526 then
            v2528 = u2519.settleRel;
            v2529 = math.clamp((p2526 - u2519.settleRel) / 0.25, 0, 1);
        else
            v2528 = p2526;
            v2529 = 0;
        end;

        local v2530 = block;
        local v2531;

        if (v2530.obRotMode or "Absolute") == "Absolute" then
            v2531 = nil;
        else
            local v2532 = tonumber(v2530.obSpin);
            local math_rad_ret = math.rad((v2532 == nil or not v2532) and 240 or v2532);
            v2531 = CFrame.fromAxisAngle(entry.axis, math_rad_ret * v2528) * entry.rot0;
        end;

        if v2531 and v2529 > 0 then
            v2531 = v2531:Lerp(obFlatRot(v2531), v2529);
        end;

        local v2533;

        if v2531 then
            v2533 = CFrame.new(v2527.Position) * v2531 or v2527;
        else
            v2533 = v2527;
        end;

        if entry.model:IsA("Model") then
            entry.model:PivotTo(v2533);
        else
            entry.model.CFrame = v2533;
        end;

        u2519.lastSpinT = v2528;

        return v2527;
    end;

    if p2522 <= u2519.endLocal then
        if not u2519.entry then
            local v2534 = blockWorldCF(block, u2520, u2521, p2522);

            if not v2534 then
                return true;
            end;

            u2519.entry = obBuild(block, v2534, u2520, u2521);

            if not u2519.entry then
                return false;
            end;

            u2519.model = u2519.entry.model;
        end;

        local v2535 = pose(p2522);
        obGlow(u2519.entry, p2522);
        obSetTrans(u2519.entry, 0);

        if v2535 then
            local v2536;

            if u2519.lastT then
                v2536 = p2522 - u2519.lastT or nil;
            else
                v2536 = nil;
            end;

            if v2536 and (v2536 > 0 and (v2536 <= 0.25 and u2519.lastPos)) then
                u2519.entry.vel = (v2535.Position - u2519.lastPos) / v2536;
            end;

            u2519.lastPos = v2535.Position;
            u2519.lastT = p2522;
        end;

        return true;
    end;

    local entry = u2519.entry;

    if not entry then
        return false;
    end;

    local v2537 = p2522 - u2519.endLocal;
    local v2538 = 0;
    local v2539;

    if v2523 == "Fade" then
        v2539 = math_max_ret;
    else
        v2539 = v2523 == "Drop" and (entry.drop and (entry.drop.restT + math_max_ret2 + math_max_ret or 12) or 12) or v2538;
    end;

    if v2539 + (v2523 == "Destroy" and 0.001 or 0.05) >= v2537 then
        local v2540 = u2519.lastSpinT or u2519.endLocal;

        if v2523 == "Fade" then
            pose(p2522);
            obSetTrans(entry, math_max_ret > 0 and math.clamp(v2537 / math_max_ret, 0, 1) or 1);
        elseif v2523 == "Drop" then
            if not entry.drop then
                local v2541 = u2519.lastPos or entry.model:GetPivot().Position;
                local v2542 = entry.vel or Vector3.new(0, 0, 0);
                local v2543 = u2521.scale or 1;

                if v2542.Magnitude > 150 * v2543 then
                    v2542 = v2542.Unit * (150 * v2543);
                end;

                local v2544 = tonumber(block.obDropKick);
                local v2545 = math.max((v2544 == nil or not v2544) and 0 or v2544, 0) * v2543;
                obDropBuild(entry, block, v2541, v2542 + Vector3.new((entry.dropRoll[1] - 0.5) * v2545 * 0.6, v2545, (entry.dropRoll[3] - 0.5) * v2545 * 0.6), u2520, u2521);
            end;

            local drop = entry.drop;
            local v2546 = obDropPos(drop, v2537);
            local v2547 = v2540 + math.min(v2537, drop.restT);
            local v2548;

            if (block.obRotMode or "Absolute") == "Absolute" then
                v2548 = nil;
            else
                local v2549 = tonumber(block.obSpin);
                local math_rad_ret = math.rad((v2549 == nil or not v2549) and 240 or v2549);
                v2548 = CFrame.fromAxisAngle(entry.axis, math_rad_ret * v2547) * entry.rot0;
            end;

            if v2548 and (block.obFlat ~= false and drop.restT < v2537) then
                v2548 = v2548:Lerp(obFlatRot(v2548), (math.clamp((v2537 - drop.restT) / 0.25, 0, 1)));
            end;

            local v2550 = v2548 and CFrame.new(v2546) * v2548 or CFrame.new(v2546) * entry.model:GetPivot().Rotation;

            if entry.model:IsA("Model") then
                entry.model:PivotTo(v2550);
            else
                entry.model.CFrame = v2550;
            end;

            obGlow(entry, v2540 + v2537);
            local v2551 = drop.restT + math_max_ret2;
            local v2552 = v2551 < v2537 and (math_max_ret > 0 and math.clamp((v2537 - v2551) / math_max_ret, 0, 1) or 1) or 0;
            local v2553 = v2552 * v2552;
            obSetTrans(entry, v2553);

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
                local v2554 = math.max(1 - v2553, 0.001) * (entry.fadeBaseScale or 1);
                pcall(ScaleTo, model, v2554);
            else
                for i, v in ipairs(entry.parts) do
                    local v2555 = entry.fadeBaseSizes[i];

                    if v2555 then
                        v.Size = v2555 * math.max(1 - v2553, 0);
                    end;
                end;
            end;
        end;

        return true;
    end;

    obRetire(entry.model);
    u2519.entry = nil;
    u2519.model = nil;

    return false;
end;

function u2384.destroy(p2556) -- Line: 7364
    -- upvalues: obRetire (copy)
    if p2556.entry and p2556.entry.model then
        pcall(obRetire, p2556.entry.model);
    end;

    p2556.entry = nil;
    p2556.model = nil;
end;

local u2557 = {};

local function shiftSubtree(p2558, p2559, p2560) -- Line: 7387
    -- upvalues: shiftSubtree (copy)
    p2559.time = (p2559.time or 0) + p2560;

    if p2558.bumpEndTime then
        local bumpEndTime = p2558.bumpEndTime;
        local v2561 = p2559.time or 0;
        local v2562 = tonumber(p2559.duration);
        bumpEndTime(v2561 + math.max((v2562 == nil or not v2562) and 1 or v2562, 0.05));
    end;

    local v2563 = p2558.evKids and p2558.evKids[p2559];

    if v2563 then
        for _, v in ipairs(v2563) do
            shiftSubtree(p2558, v, p2560);
        end;
    end;
end;

local function cancelSubtree(p2564, p2565) -- Line: 7398
    -- upvalues: cancelSubtree (copy)
    if p2564.cancelBlock then
        p2564.cancelBlock(p2565);
    end;

    local v2566 = p2564.evKids and p2564.evKids[p2565];

    if v2566 then
        for _, v in ipairs(v2566) do
            cancelSubtree(p2564, v);
        end;
    end;
end;

local function parkSubtree(p2567, p2568, p2569) -- Line: 7406
    -- upvalues: parkSubtree (copy)
    p2568.time = (p2568.time or 0) + p2569;
    local v2570 = p2567.evKids and p2567.evKids[p2568];

    if v2570 then
        for _, v in ipairs(v2570) do
            parkSubtree(p2567, v, p2569);
        end;
    end;
end;

local function retimeRiders(p2571, p2572, p2573) -- Line: 7414
    -- upvalues: u148 (ref), parkSubtree (copy), sparkInstEnd (copy), cancelSubtree (copy), shiftSubtree (copy)
    local v2574 = p2573.retime and p2573.retime[p2571];

    if not v2574 then
        return;
    end;

    p2573.retime[p2571] = nil;
    local v2575 = p2571.time or 0;
    local v2576 = tonumber(p2571.duration);
    local math_max_ret = math.max((v2576 == nil or not v2576) and 1 or v2576, 0.05);
    local v2577 = {};
    local success, result = pcall(u148, p2571, p2572, p2573);
    local u2578;

    if success and type(result) == "table" then
        u2578 = result.paths or nil;
    else
        u2578 = nil;
    end;

    local v2579;

    if u2578 and (u2578[1] and u2578[1].live) then
        v2579 = u2578[1] or nil;
    else
        v2579 = nil;
    end;

    if v2579 then
        local v2580 = {
            contact = {},
            ["end"] = {},
            clip = {}
        };

        for _, v in ipairs(v2574) do
            if v.slot == "contact" or v.slot == "end" then
                parkSubtree(p2573, v.block, 1000000);
                table.insert(v2580[v.slot], v);
            elseif not v.sound then
                table.insert(v2580.clip, v.block);
            end;
        end;

        v2579.pend = v2580;

        return;
    end;

    local function recOf(p2581) -- Line: 7437
        -- upvalues: u2578 (copy)
        if not u2578 or #u2578 == 0 then
            return nil;
        end;

        local v2582 = tonumber(p2581);
        local math_floor_ret = math.floor((v2582 == nil or not v2582) and 1 or v2582);

        return u2578[(math.max(math_floor_ret, 1) - 1) % #u2578 + 1];
    end;

    local v2583 = nil;

    for _, v in ipairs(v2574) do
        local v2584 = v.inst or 1;

        if v2577[v2584] == nil then
            local success2, result2 = pcall(sparkInstEnd, p2571, v2584, p2572, p2573);

            if not (success2 and (type(result2) == "number" and result2)) then
                result2 = math_max_ret;
            end;

            v2577[v2584] = result2;
        end;

        local v2585 = v2575 + v2577[v2584];
        local block = v.block;
        local v2586 = v.off or 0;
        local v2587;

        if u2578 and #u2578 ~= 0 then
            local v2588 = tonumber(v2584);
            local math_floor_ret = math.floor((v2588 == nil or not v2588) and 1 or v2588);
            v2587 = u2578[(math.max(math_floor_ret, 1) - 1) % #u2578 + 1];
        else
            v2587 = nil;
        end;

        if v2587 and v2587.dead then
            cancelSubtree(p2573, block);
        elseif v.slot == "contact" then
            local v2589;

            if u2578 and #u2578 ~= 0 then
                local v2590 = tonumber(v2584);
                local math_floor_ret = math.floor((v2590 == nil or not v2590) and 1 or v2590);
                v2589 = u2578[(math.max(math_floor_ret, 1) - 1) % #u2578 + 1];
            else
                v2589 = nil;
            end;

            if v2589 and v2589.contactT then
                shiftSubtree(p2573, block, v2575 + (v2589.birth or 0) + v2589.contactT + v2586 - (block.time or 0));
            else
                cancelSubtree(p2573, block);
            end;
        elseif v.slot == "end" then
            local v2591;

            if u2578 and #u2578 ~= 0 then
                local v2592 = tonumber(v2584);
                local math_floor_ret = math.floor((v2592 == nil or not v2592) and 1 or v2592);
                v2591 = u2578[(math.max(math_floor_ret, 1) - 1) % #u2578 + 1];
            else
                v2591 = nil;
            end;

            if p2571.mbDetect == true and (v2591 and v2591.contactT) then
                cancelSubtree(p2573, block);
            else
                if v.sound then
                    if v2583 == nil then
                        for i = 1, math.max(u2578 and (#u2578 or 1) or 1, 1) do
                            local success2, result2 = pcall(sparkInstEnd, p2571, i, p2572, p2573);

                            if not (success2 and (type(result2) == "number" and result2)) then
                                result2 = math_max_ret;
                            end;

                            local v2593;

                            if v2583 == nil or result2 < v2583 then
                                v2583 = result2;
                                v2593 = i;
                            else
                                v2593 = i;
                            end;
                        end;
                    end;

                    v2585 = v2575 + v2583;
                end;

                shiftSubtree(p2573, block, v2585 + v2586 - (block.time or 0));
            end;
        elseif v.slot == "start" and (p2571.name ~= "Spark" and not v.sound) then
            local v2594 = v2585 - (block.time or 0);

            if v2594 > 0.01 and v2594 < (block.duration or 0) then
                block.duration = v2594;
            end;
        elseif v.slot == "active" then
            local v2595 = v2585 - (block.time or 0);

            if v2595 <= 0.01 then
                if p2573.cancelBlock then
                    p2573.cancelBlock(block);
                end;
            elseif v.fullSpan or v2595 < (block.duration or 0) then
                block.duration = v2595;

                if p2573.bumpEndTime then
                    p2573.bumpEndTime((block.time or 0) + v2595);
                end;
            end;
        end;
    end;
end;

function u2557.windowEnd(p2596) -- Line: 7499
    -- upvalues: mbBirths (copy)
    local v2597 = tonumber(p2596.duration);
    local math_max_ret = math.max((v2597 == nil or not v2597) and 1 or v2597, 0.05);

    if p2596.name == "Interval" then
        local v2598 = mbBirths(p2596);

        return math_max_ret + (v2598 and v2598[#v2598] or 0);
    end;

    if p2596.mpPersist == true or p2596.mbEmit == "Rate" and p2596.mbPersist ~= false then
        return math_max_ret + 30;
    end;

    return math_max_ret;
end;

function u2557.start(p2599, p2600, p2601) -- Line: 7511
    -- upvalues: u148 (ref), retimeRiders (copy)
    pcall(u148, p2599, p2600, p2601);
    pcall(retimeRiders, p2599, p2600, p2601);
    local livePendingResolve = p2601.livePendingResolve;

    if livePendingResolve and (p2601.liveRecs and (p2601.liveRecs[p2599] and p2601.resolveLive)) then
        p2601.livePendingResolve = nil;
        p2601.resolveLive(p2599, livePendingResolve.kind, livePendingResolve.cf);
    end;

    return {
        block = p2599
    };
end;

function u2557.frame(p2602, p2603, p2604, p2605) -- Line: 7525
    -- upvalues: u2557 (copy)
    if p2604.release then
        return false;
    end;

    local v2606 = p2604.liveRecs and p2604.liveRecs[p2602.block];

    if v2606 and not (v2606.resolved or (not p2604.resolveLive or u2557.windowEnd(p2602.block) - 0.05 > p2605)) then
        p2604.resolveLive(p2602.block, "end");
    end;

    return p2605 <= u2557.windowEnd(p2602.block);
end;

function u2557.destroy(p2607) -- Line: 7536
end;

local function categoryOf(p2608) -- Line: 7538
    return p2608.category or "Effects";
end;

local function driverFor(p2609) -- Line: 7544
    -- upvalues: u815 (copy), u1355 (copy), u2384 (copy), u2323 (copy), u2383 (copy), u1512 (copy), u1511 (copy), u2314 (copy), u1216 (copy), u2557 (copy), u1215 (copy), u1617 (copy), u2209 (copy)
    local v2610 = p2609.category or "Effects";

    if p2609.serverOwned then
        return nil, true;
    end;

    if v2610 == "Effects" then
        return u815;
    end;

    if p2609.name == "Beam Circle" or p2609.name == "Beam Line" then
        return u1355;
    end;

    if p2609.name == "Object" then
        return u2384;
    end;

    if p2609.name == "Trail" then
        return u2323;
    end;

    if p2609.name == "PointLight" then
        return u2383;
    end;

    if u1512[p2609.name] then
        return u1511;
    end;

    if p2609.name == "Reference Part" or (p2609.name == "Random" or p2609.name == "Wait") then
        return nil, true;
    end;

    if v2610 == "Motion" and p2609.name == "Movement" then
        return u2314;
    end;

    if v2610 == "Motion" and u1216[p2609.name] then
        return u2557;
    end;

    if v2610 == "Motion" and not u1215[p2609.name] then
        return nil, true;
    end;

    if p2609.name == "Freeze" then
        return nil, true;
    end;

    if v2610 == "Modules" then
        return u1617;
    end;

    if v2610 == "Sound" then
        return u2209;
    end;

    return nil, false;
end;

local u2611 = {};
local u2612 = {
    [u815] = true,
    [u2384] = true,
    [u1511] = true,
    [u2314] = true
};

function u3.play(p2613, p2614) -- Line: 7600
    -- upvalues: decodeSkill (copy), u3 (copy), deepCopy (copy), u2611 (copy), toCF (copy), driverFor (copy), warnOnce (copy), expandEvents (copy), u1617 (copy), cancelSubtree (copy), shiftSubtree (copy), u815 (copy), u47 (copy), RunService (copy), u2612 (copy), u2314 (copy), u448 (copy)
    local u2615 = p2614 or {};
    local v2616 = decodeSkill(p2613);
    local branch = u2615.branch;
    local v2617 = "Main";
    local v2618;

    if v2616.branches then
        branch = branch;
        local v2619;

        if branch then
            v2619 = v2616.branches[branch];
        else
            v2619 = branch;
        end;

        if v2619 then
            v2617 = tostring(branch);
        else
            if branch and u3.Warnings then
                warn("[VFXCore] branch \'" .. tostring(branch) .. "\' not in skill - falling back");
            end;

            local defaultBranch = v2616.defaultBranch;
            defaultBranch = defaultBranch;

            if defaultBranch then
                v2619 = v2616.branches[defaultBranch];
            else
                v2619 = defaultBranch;
            end;

            if v2619 then
                v2617 = tostring(defaultBranch);
            else
                v2619 = v2616.branches.Main;

                if v2619 then
                    v2617 = "Main";
                else
                    local v2620;
                    v2620, v2619 = next(v2616.branches);
                    v2617 = tostring(v2620 or "Main");
                end;
            end;
        end;

        v2618 = v2619 and (v2619.layers or (v2619 or {})) or {};
    else
        v2618 = v2616.layers or v2616;
    end;

    if u2615.intervalPath ~= nil or u2615.intervalSpeed ~= nil then
        v2618 = deepCopy(v2618);
        local u2621;

        if type(u2615.intervalPath) == "table" then
            u2621 = {};

            for _, v in ipairs(u2615.intervalPath) do
                local v2622 = typeof(v) == "Vector3" and v or (typeof(v) == "CFrame" and v.Position or nil);

                if v2622 then
                    u2621[#u2621 + 1] = v2622;
                end;
            end;

            if #u2621 < 2 then
                u2621 = nil;
            end;
        else
            u2621 = nil;
        end;

        local u2623 = tonumber(u2615.intervalSpeed);
        local u2624 = 0;

        if u2621 then
            for i = 2, #u2621 do
                u2624 = u2624 + (u2621[i] - u2621[i - 1]).Magnitude;
                local _ = i;
            end;
        end;

        local v2625 = u3._clampScale(u2615.scale) or 1;
        local u2626 = (u2624 + 0.5) / math.min(v2625, 1) + 0.001;

        local function patchIntervals(p2627, p2628) -- Line: 7653
            -- upvalues: u2621 (ref), u2624 (ref), u2626 (copy), u2623 (copy), patchIntervals (copy)
            if p2628 > 6 or type(p2627) ~= "table" then
                return;
            end;

            for _, v in ipairs(p2627) do
                for _, v2 in ipairs(type(v) == "table" and type(v.blocks) == "table" and (v.blocks or {}) or {}) do
                    if v2.name == "Interval" then
                        if u2621 then
                            v2.__ivPath = u2621;
                            local v2629 = tonumber(v2.ivLength);
                            local math_max_ret = math.max((v2629 == nil or not v2629) and 100 or v2629, u2624);
                            v2.ivLength = math.min(math_max_ret, u2626);
                        end;

                        if u2623 then
                            v2.ivSpeed = math.max(u2623, 0);
                        end;
                    end;

                    if type(v2.events) == "table" then
                        for _, v3 in pairs(v2.events) do
                            if type(v3) == "table" then
                                patchIntervals(v3.layers, p2628 + 1);
                            end;
                        end;
                    end;
                end;
            end;
        end;

        patchIntervals(v2618, 0);
    end;

    if u2615.liveBullet then
        v2618 = deepCopy(v2618);

        for _, v in ipairs(v2618) do
            for _, v2 in ipairs(type(v) == "table" and type(v.blocks) == "table" and (v.blocks or {}) or {}) do
                if v2.name == "Bullet" and (u2615.liveBullet == true or u2615.liveBullet == v2.customName) then
                    v2.__live = true;
                end;
            end;
        end;
    end;

    local u2630 = {
        container = nil,
        rng = Random.new()
    };
    local v2631 = tonumber(u2615.speed);
    u2630.speed = math.max(v2631 == nil and 1 or (v2631 or 1), 0.01);
    u2630.scale = u3._clampScale(u2615.scale) or 1;
    local v2632 = typeof(p2613) == "Instance" and p2613.Name;

    if not v2632 then
        local v2633 = type(p2613) == "table" and p2613.name or "?";
        v2632 = tostring(v2633);
    end;

    u2630.skillId = v2632;
    u2630.caster = u2615.character;
    u2630.branchName = v2617;
    local v2634;

    if type(v2616.defaultWhitelist) == "table" and #v2616.defaultWhitelist > 0 then
        v2634 = v2616.defaultWhitelist or nil;
    else
        v2634 = nil;
    end;

    u2630.fileWhitelist = v2634;
    u2611[u2630] = true;
    local v2635 = tonumber(u2615.emitScale);

    if v2635 == nil or (v2635 ~= v2635 or (v2635 < 0 or v2635 == (1 / 0))) then
        if u2615.emitScale ~= nil and u3.Warnings then
            warn(("[VFXCore] bindings.emitScale = %s is not a number >= 0 -- IGNORED, the cast uses VFXCorePlayer.EmitScale alone."):format((tostring(u2615.emitScale))));
        end;
    else
        u2630.emitScale = v2635;
    end;

    if u3.Warnings and (u2615.scale ~= nil and u3._clampScale(u2615.scale) == nil) then
        warn(("[VFXCore] bindings.scale = %s is not a positive number -- IGNORED, the cast plays at scale 1."):format((tostring(u2615.scale))));
    end;

    local v2636 = toCF(u2615.origin);

    if u3.Warnings and (u2615.origin ~= nil and not v2636) then
        warn(("[VFXCore] bindings.origin was given as a %s, which is not a CFrame, Vector3, BasePart, Attachment or Model -- IGNORED, so this cast will fall back to the world origin."):format((typeof(u2615.origin))));
    end;

    if v2636 then
        local v2637 = nil;
        local u2638;

        if type(v2616.origin) == "table" and #v2616.origin >= 12 then
            local v2639;
            v2639, u2638 = pcall(CFrame.new, unpack(v2616.origin, 1, 12));

            if not v2639 then
                u2638 = v2637;
            end;
        else
            u2638 = v2637;
        end;

        if not u2638 then
            local u2640 = nil;

            local function scan(p2641, p2642) -- Line: 7743
                -- upvalues: u2640 (ref), u2638 (ref), scan (copy)
                if p2642 > 5 or type(p2641) ~= "table" then
                    return;
                end;

                for _, v in ipairs(p2641) do
                    for _, v2 in ipairs(v.blocks or {}) do
                        local anchoredCFrame = v2.anchoredCFrame;

                        if (v2.positionType or "Weld") == "Anchor" and (type(anchoredCFrame) == "table" and #anchoredCFrame >= 12) then
                            local v2643 = tonumber(v2.time);
                            local v2644 = (v2643 == nil or not v2643) and 0 or v2643;

                            if u2640 == nil or v2644 < u2640 then
                                local success, result = pcall(CFrame.new, unpack(anchoredCFrame, 1, 12));

                                if success then
                                    u2640 = v2644;
                                    u2638 = result;
                                end;
                            end;
                        end;

                        if type(v2.events) == "table" then
                            for _, v3 in pairs(v2.events) do
                                if type(v3) == "table" and type(v3.layers) == "table" then
                                    scan(v3.layers, p2642 + 1);
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            scan(v2618, 0);
        end;

        if u2638 then
            local u2645 = v2636 * u2638:Inverse();
            local u2646 = {};
            u2630.rebaseByBlock = u2646;
            u2630.anchorOriginCF = u2638;

            function u2630.rebaseFor(p2647) -- Line: 7772
                -- upvalues: u2646 (copy), u2630 (copy), u2638 (ref), u2645 (copy)
                local v2648 = u2646[p2647];

                if v2648 == nil then
                    v2648 = u2630.resyncCF and u2630.resyncCF * u2638:Inverse() or u2645;
                    u2646[p2647] = v2648;
                end;

                return v2648;
            end;
        end;
    elseif type(v2616.origin) == "table" and (#v2616.origin >= 12 and u2615.character) then
        local success, result = pcall(CFrame.new, unpack(v2616.origin, 1, 12));

        if success then
            local function heading(p2649) -- Line: 7800
                local _, v2650 = p2649:ToOrientation();

                return CFrame.fromOrientation(0, v2650, 0);
            end;

            local v2651 = u2615.character.PrimaryPart or u2615.character:FindFirstChild("HumanoidRootPart");
            local u2652;

            if v2651 then
                local _, v2653 = v2651.CFrame:ToOrientation();
                u2652 = CFrame.fromOrientation(0, v2653, 0);
            else
                u2652 = nil;
            end;

            local u2654 = {};
            u2630.rebaseByBlock = u2654;
            u2630.anchorOriginCF = result;

            function u2630.rebaseFor(u2655) -- Line: 7813
                -- upvalues: u2654 (copy), u2615 (ref), u2630 (copy), result (copy), u3 (ref), u2652 (ref)
                local u2656 = u2654[u2655];

                if u2656 == nil then
                    local u2657 = u2615.character and (u2615.character.PrimaryPart or u2615.character:FindFirstChild("HumanoidRootPart"));

                    if u2630.resyncCF then
                        local CFrame_new_ret2 = CFrame.new(u2630.resyncCF.Position);
                        local _, v2658 = u2630.resyncCF:ToOrientation();
                        u2656 = CFrame_new_ret2 * CFrame.fromOrientation(0, v2658, 0) * result:Inverse();

                        if u3.Debug then
                            local _, v2659 = u2630.resyncCF:ToOrientation();
                            local l_print = print;
                            local v2660 = type(u2655.customName) == "string" and u2655.customName ~= "" and u2655.customName or u2655.name;
                            l_print(("[VFXCore] anchor \'%s\' fired at t=%.2f | pinned to the Resync frame (heading %.0f deg)"):format(tostring(v2660), tonumber(u2655.time) or 0, (math.deg(v2659))));
                        end;
                    elseif u2657 then
                        local v2661 = u2615.lockFacing == true and u2652;

                        if not v2661 then
                            local _, v2662 = u2657.CFrame:ToOrientation();
                            v2661 = CFrame.fromOrientation(0, v2662, 0);
                        end;

                        u2656 = CFrame.new(u2657.Position) * v2661 * result:Inverse();

                        if u3.Debug then
                            pcall(function() -- Line: 7835
                                -- upvalues: u2657 (copy), u2652 (ref), u2656 (ref), u2655 (copy), u2630 (ref), result (ref), u2615 (ref)
                                local v2663, v2664, v2665 = u2657.CFrame:ToOrientation();
                                local _, v2666 = (u2652 or CFrame.identity):ToOrientation();
                                local v2667 = u2656 * CFrame.new(unpack(u2655.anchoredCFrame, 1, 12));
                                local v2668 = u2630.scale or 1;

                                if v2668 ~= 1 then
                                    local v2669 = result:Inverse() * CFrame.new(unpack(u2655.anchoredCFrame, 1, 12));
                                    v2667 = u2656 * result * CFrame.new(v2669.Position * v2668) * v2669.Rotation;
                                end;

                                local CFrame_new_ret2 = CFrame.new(u2657.Position);
                                local _, v2670 = u2657.CFrame:ToOrientation();
                                local v2671 = (CFrame_new_ret2 * CFrame.fromOrientation(0, v2670, 0)):ToObjectSpace(CFrame.new(v2667.Position));
                                local Vector3_new_ret = Vector3.new(v2671.X, 0, v2671.Z);
                                local v2672;

                                if math.abs(v2671.Z) >= math.abs(v2671.X) then
                                    v2672 = v2671.Z < 0 and "in front of" or "behind";
                                else
                                    v2672 = v2671.X > 0 and "to the right of" or "to the left of";
                                end;

                                local l_print = print;
                                local v2673 = type(u2655.customName) == "string" and u2655.customName ~= "" and u2655.customName or u2655.name;
                                l_print(("[VFXCore] anchor \'%s\' fired at t=%.2f | heading at cast %.0f deg, now %.0f deg (turned %.0f) | tilt now pitch %.0f roll %.0f | rule=%s | lands %.1f studs %s the root"):format(tostring(v2673), tonumber(u2655.time) or 0, math.deg(v2666), math.deg(v2664), (math.deg(v2664 - v2666) + 540) % 360 - 180, math.deg(v2663), math.deg(v2665), u2615.lockFacing == true and "cast facing" or "facing when it fires", Vector3_new_ret.Magnitude, v2672) .. (v2668 == 1 and "" or ((" | scale x%.2f"):format(v2668) or "")));
                            end);
                        end;
                    else
                        u2656 = false;
                    end;

                    u2654[u2655] = u2656;
                end;

                return u2656 or nil;
            end;
        end;
    end;

    if u3.Debug then
        local function fmt(p2674) -- Line: 7874
            return not p2674 and "nil" or ("(%.1f, %.1f, %.1f)"):format(p2674.X, p2674.Y, p2674.Z);
        end;

        print(("[VFXCore] play \'%s\' branch \'%s\' | character=%s | origin=%s | anchorRebase=%s"):format(tostring(v2616.name or "?"), tostring(v2617), u2615.character and (u2615.character:GetFullName() or "nil") or "nil", not v2636 and "nil" or ("(%.1f, %.1f, %.1f)"):format(v2636.X, v2636.Y, v2636.Z), u2630.rebaseFor and "yes" or "NO") .. (u2630.scale == 1 and "" or ((" | scale x%.2f"):format(u2630.scale) or "")));
    end;

    local v2675 = u2615.parent or (workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace));

    local function ensureFolder(p2676, p2677) -- Line: 7895
        local v2678 = p2676:FindFirstChild(p2677);

        if not (v2678 and v2678:IsA("Folder")) then
            v2678 = Instance.new("Folder");
            v2678.Name = p2677;
            v2678.Parent = p2676;
        end;

        return v2678;
    end;

    local v2679 = tostring(v2616.name or "Skill");
    local u2680 = v2675:FindFirstChild(v2679);

    if not (u2680 and u2680:IsA("Folder")) then
        u2680 = Instance.new("Folder");
        u2680.Name = v2679;
        u2680.Parent = v2675;
    end;

    local u2681 = u2680:FindFirstChild(v2617);

    if not (u2681 and u2681:IsA("Folder")) then
        u2681 = Instance.new("Folder");
        u2681.Name = v2617;
        u2681.Parent = u2680;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "Cast";
    Folder.Parent = u2681;
    u2630.container = Folder;
    local assets = u2615.assets;

    if not assets then
        local script_Parent = script.Parent;
        assets = script_Parent and script_Parent:FindFirstChild("Assets");
    end;

    assert(assets, "VFXCore: Assets folder not found (pass bindings.assets)");
    u2630.assets = assets;
    u2630.data = v2616;
    local u2682 = {};
    local u2683 = {};
    local u2684 = {};
    local u2685 = {};
    local u2686 = {};
    local u2687 = {};
    local u2688 = {};
    local u2689 = 0;
    local u2690 = {};
    local u2691 = 0;

    local function addBlock(p2692) -- Line: 7932
        -- upvalues: u2630 (copy), driverFor (ref), u2683 (copy), u2684 (copy), u2689 (ref), u2690 (copy), warnOnce (ref), u2685 (copy), u2691 (ref)
        if p2692.id then
            u2630.blockById = u2630.blockById or {};
            u2630.blockById[tostring(p2692.id)] = p2692;
        end;

        local v2693, v2694 = driverFor(p2692);

        if v2693 then
            u2683[#u2683 + 1] = p2692;
            u2684[p2692] = v2693;
            local v2695 = v2693.windowEnd and v2693.windowEnd(p2692);

            if not v2695 then
                local v2696 = tonumber(p2692.duration);
                v2695 = math.max((v2696 == nil or not v2696) and 1 or v2696, 0.05);
            end;

            local v2697 = (p2692.time or 0) + v2695;

            if u2689 < v2697 then
                u2689 = v2697;
            end;

            if (u2690[p2692] or (-1 / 0)) < v2697 then
                u2690[p2692] = v2697;
            end;
        elseif not v2694 then
            warnOnce(u2630, "cat:" .. tostring(p2692.name), ("block type \'%s\' not supported by this engine version - skipped"):format((tostring(p2692.name))));
        end;

        if p2692.name == "Freeze" then
            u2685[#u2685 + 1] = p2692;
            local v2698 = p2692.time or 0;
            local v2699 = tonumber(p2692.duration);
            local v2700 = v2698 + math.max((v2699 == nil or not v2699) and 0.35 or v2699, 0);

            if u2689 < v2700 then
                u2689 = v2700;
            end;

            if u2691 < v2700 then
                u2691 = v2700;
            end;
        end;

        if p2692.category == "Motion" then
            local v2701 = p2692.time or 0;
            local v2702 = tonumber(p2692.duration);
            local v2703 = v2701 + math.max((v2702 == nil or not v2702) and 1 or v2702, 0.05);

            if u2689 < v2703 then
                u2689 = v2703;
            end;

            if v2693 then
                if (u2690[p2692] or (-1 / 0)) < v2703 then
                    u2690[p2692] = v2703;
                end;
            elseif u2691 < v2703 then
                u2691 = v2703;
            end;
        end;
    end;

    local function lowerEndTime() -- Line: 7974
        -- upvalues: u2691 (ref), u2690 (copy), u2686 (copy), u2689 (ref)
        local v2704 = u2691;

        for i, v in pairs(u2690) do
            if not u2686[i] and v2704 < v then
                v2704 = v;
            end;
        end;

        if v2704 < u2689 then
            u2689 = v2704;
        end;
    end;

    for _, v in ipairs(v2618) do
        if v.visible ~= false then
            local v2705 = v;

            for _, v2 in ipairs(v.blocks or {}) do
                local v2706;

                if type(v2705) == "table" then
                    v2706 = v2705.hiddenSubRows;
                else
                    v2706 = false;
                end;

                local v2707;

                if type(v2706) == "table" then
                    local v2708 = tonumber(v2.subRow) or 0;
                    v2707 = v2706[v2708] == true and true or v2706[tostring(v2708)] == true;
                else
                    v2707 = false;
                end;

                if v2707 then
                    if v2.id then
                        u2630.blockById = u2630.blockById or {};
                        u2630.blockById[tostring(v2.id)] = v2;
                    end;
                else
                    addBlock(v2);
                end;
            end;
        end;
    end;

    expandEvents(v2618, u2630, addBlock);

    function u2630.addDynamicBlock(p2709) -- Line: 7996
        -- upvalues: u2687 (copy), addBlock (copy)
        u2687[p2709] = true;
        addBlock(p2709);
    end;

    function u2630.cancelBlock(p2710) -- Line: 8003
        -- upvalues: u2686 (copy)
        u2686[p2710] = true;
    end;

    function u2630.bumpEndTime(p2711) -- Line: 8004
        -- upvalues: u2689 (ref), u2691 (ref)
        if type(p2711) == "number" and u2689 < p2711 then
            u2689 = p2711;
        end;

        if type(p2711) == "number" and u2691 < p2711 then
            u2691 = p2711;
        end;
    end;

    local u2712 = {
        Playing = true
    };
    local u2713 = {};
    u2712.Finished = {
        Connect = function(p2714, u2715) -- Line: 8013, Name: Connect
            -- upvalues: u2713 (copy)
            u2713[#u2713 + 1] = u2715;

            return {
                Disconnect = function() -- Line: 8015, Name: Disconnect
                    -- upvalues: u2713 (ref), u2715 (copy)
                    for i, v in ipairs(u2713) do
                        if v == u2715 then
                            table.remove(u2713, i);

                            return;
                        end;
                    end;
                end
            };
        end
    };
    local u2716 = 0;
    local u2717 = 0;
    local u2718 = {};

    local function offAt(p2719) -- Line: 8036
        -- upvalues: u2718 (ref)
        local v2720 = #u2718;

        if v2720 == 0 then
            return 0;
        end;

        if p2719 <= u2718[1][1] then
            return u2718[1][2];
        end;

        if u2718[v2720][1] <= p2719 then
            return u2718[v2720][2];
        end;

        local v2721 = 1;

        while v2720 - v2721 > 1 do
            local v2722 = (v2721 + v2720) // 2;

            if u2718[v2722][1] <= p2719 then
                v2721 = v2722;
                v2722 = v2720;
            end;

            v2720 = v2722;
        end;

        local v2723 = u2718[v2721];
        local v2724 = u2718[v2720];
        local v2725 = v2724[1] - v2723[1];

        if v2725 <= 1e-9 then
            return v2724[2];
        end;

        return v2723[2] + (v2724[2] - v2723[2]) * (p2719 - v2723[1]) / v2725;
    end;

    local function offOf(p2726) -- Line: 8051
        -- upvalues: u2717 (ref), u2716 (ref), offAt (copy)
        if u2717 == 0 then
            return 0;
        end;

        for i = 1, 8 do
            local __evOwner = p2726.__evOwner;

            if type(__evOwner) ~= "table" then
                break;
            end;

            p2726 = __evOwner;
            local _ = i;
        end;

        local v2727 = p2726.time or 0;

        if u2716 + u2717 <= v2727 then
            return u2717;
        end;

        return offAt(v2727);
    end;

    local function localOf(p2728) -- Line: 8063
        -- upvalues: u2716 (ref), offOf (copy)
        return u2716 + offOf(p2728) - (p2728.time or 0);
    end;

    u2630.fzOff = offOf;
    u2630.localOf = localOf;

    function u2630.timelineTime() -- Line: 8068
        -- upvalues: u2716 (ref), u2717 (ref)
        return u2716 + u2717;
    end;

    function u2630.resolveLive(p2729, p2730, p2731) -- Line: 8069
        -- upvalues: u2630 (copy), toCF (ref), u2716 (ref), offOf (copy), u2682 (ref), u2684 (copy), u1617 (ref), u2686 (copy), cancelSubtree (ref), shiftSubtree (ref)
        local v2732 = u2630.liveRecs and u2630.liveRecs[p2729];

        if not v2732 or v2732.resolved then
            return;
        end;

        v2732.resolved = true;
        local v2733 = toCF(p2731);

        if v2733 then
            v2732.liveCF = v2733;
        end;

        local v2734 = u2716 + offOf(p2729) - (p2729.time or 0);
        local math_max_ret = math.max(v2734, 0);
        v2732.endT = math_max_ret;
        v2732.settleT = math_max_ret;

        if p2730 == "contact" then
            v2732.contactT = math_max_ret;
            v2732.contactCF = v2732.liveCF;
        end;

        local pend = v2732.pend;

        if not pend then
            return;
        end;

        for _, v in ipairs(pend.clip) do
            local v2735 = u2716 + offOf(v) - (v.time or 0);

            if v2735 >= 0 then
                local v2736 = u2682[v];
                local v2737 = u2684[v];
                local v2738 = tonumber(v.duration);
                local math_max_ret2 = math.max(v2735, 0.01);
                v.duration = math.min((v2738 == nil or not v2738) and 1 or v2738, math_max_ret2);

                if v2736 then
                    if type(v2736.dur) == "number" then
                        v2736.dur = math.min(v2736.dur, v2735);
                    end;

                    if v2737 == u1617 then
                        if v2736.sim then
                            if v2736.liveFolder and not v2736.liveStopped then
                                v2736.liveStopped = true;
                                v2736.liveCon = v2736.liveFolder.ChildAdded:Connect(function(u2739) -- Line: 8096
                                    task.defer(function() -- Line: 8097
                                        -- upvalues: u2739 (copy)
                                        pcall(function() -- Line: 8098
                                            -- upvalues: u2739 (ref)
                                            u2739:Destroy();
                                        end);
                                    end);
                                end);
                            end;
                        else
                            pcall(v2737.destroy, v2736);
                            u2682[v] = nil;
                            u2686[v] = true;
                        end;
                    end;
                end;
            else
                cancelSubtree(u2630, v);
            end;
        end;

        local v2740 = p2730 == "contact" and pend["end"] or pend.contact;

        for _, v in ipairs(p2730 == "contact" and pend.contact or pend["end"]) do
            shiftSubtree(u2630, v.block, (p2729.time or 0) + math_max_ret + (v.off or 0) - (v.block.time or 0));
        end;

        for _, v in ipairs(v2740) do
            cancelSubtree(u2630, v.block);
        end;
    end;

    local u2741 = nil;

    function u2630.blockPersists(p2742) -- Line: 8134
        return p2742.persist ~= false;
    end;

    local function cleanup() -- Line: 8139
        -- upvalues: u2741 (ref), u2630 (copy), u815 (ref), u2682 (ref), u2684 (copy), Folder (copy), u2681 (copy), u2680 (copy)
        if u2741 then
            u2741:Disconnect();
            u2741 = nil;
        end;

        if u2630.preClone then
            for _, v in pairs(u2630.preClone) do
                u815.dropPrep(v);
            end;

            u2630.preClone = nil;
        end;

        for i, v in pairs(u2682) do
            local v2743 = u2684[i];

            if v2743 then
                if i.persist ~= false and not (u2630.release or u2630.killAll) then
                    local v2744 = v2743.windowEnd and select(2, pcall(v2743.windowEnd, i));

                    if type(v2744) ~= "number" then
                        local v2745 = tonumber(i.duration);
                        v2744 = ((v2745 == nil or not v2745) and 1 or v2745) + 4;
                    end;

                    local v2746 = u2630;
                    local v2747;

                    if v2746.localOf then
                        v2747 = v2746.localOf(i);
                    else
                        v2747 = (v2746.clock or 0) - (i.time or 0);
                    end;

                    local math_max_ret = math.max(v2744 - v2747, 0.5);
                    local u2748 = workspace:FindFirstChild("Effects") or (workspace:FindFirstChild("Thrown") or workspace);
                    local v2749 = v;

                    for _, v2 in ipairs({ "model", "inst" }) do
                        local u2750 = v2749[v2];

                        if typeof(u2750) == "Instance" and u2750.Parent then
                            pcall(function() -- Line: 8165
                                -- upvalues: u2750 (copy), u2748 (copy), math_max_ret (copy)
                                u2750.Parent = u2748;
                                game:GetService("Debris"):AddItem(u2750, math_max_ret + 1);
                            end);
                        end;
                    end;

                    if type(v2743.persistOut) == "function" then
                        pcall(v2743.persistOut, v2749, math_max_ret);
                    end;
                else
                    pcall(v2743.destroy, v);
                end;
            end;
        end;

        u2682 = {};
        task.delay(0.05, function() -- Line: 8178
            -- upvalues: Folder (ref), u2681 (ref), u2680 (ref)
            pcall(function() -- Line: 8179
                -- upvalues: Folder (ref)
                Folder:Destroy();
            end);
            task.defer(function() -- Line: 8184
                -- upvalues: u2681 (ref), u2680 (ref)
                pcall(function() -- Line: 8185
                    -- upvalues: u2681 (ref), u2680 (ref)
                    if u2681 and (u2681.Parent and #u2681:GetChildren() == 0) then
                        local Parent = u2681.Parent;
                        u2681:Destroy();

                        if Parent and (Parent == u2680 and (Parent.Parent and #Parent:GetChildren() == 0)) then
                            Parent:Destroy();
                        end;
                    end;
                end);
            end);
        end);
    end;

    local function finish() -- Line: 8198
        -- upvalues: u2712 (copy), u2611 (ref), u2630 (copy), u2716 (ref), cleanup (copy), u2713 (copy)
        if not u2712.Playing then
            return;
        end;

        u2712.Playing = false;
        u2611[u2630] = nil;

        if u2630.releaseMomentum then
            pcall(u2630.releaseMomentum);
        end;

        u2630.stoppedClock = u2716;
        u2630.stoppedAt = os.clock();
        cleanup();

        for _, v in ipairs(u2713) do
            task.spawn(v);
        end;
    end;

    local function govern(p2751, p2752) -- Line: 8225
        -- upvalues: u2630 (copy)
        if not p2751:IsA("ParticleEmitter") then
            return;
        end;

        if u2630.tsGoverned and u2630.tsGoverned[p2751] then
            return;
        end;

        local Attribute = p2751:GetAttribute("VFXCoreBaseTS");

        if Attribute == nil then
            Attribute = p2751.TimeScale;
            p2751:SetAttribute("VFXCoreBaseTS", Attribute);
        end;

        p2751.TimeScale = Attribute * p2752;
    end;

    local function applyParticleTimeScale() -- Line: 8236
        -- upvalues: u2630 (copy), Folder (copy), govern (copy), u2682 (ref)
        local v2753 = u2630.paused and 0 or u2630.speed * (u2630.freeze or 1);

        for _, descendant in ipairs(Folder:GetDescendants()) do
            govern(descendant, v2753);
        end;

        for _, v in pairs(u2682) do
            if v.attached then
                for _, v2 in ipairs(v.attached) do
                    govern(v2, v2753);
                end;
            end;
        end;
    end;

    u2630.applyParticleTimeScale = applyParticleTimeScale;
    local u2754 = {};

    local function freezeStep(p2755) -- Line: 8260
        -- upvalues: u2685 (copy), u2754 (copy), u2716 (ref), u47 (ref)
        if #u2685 == 0 then
            return 1, false, nil, 1, 1, 1;
        end;

        local v2756 = 1;
        local v2757 = 1;
        local v2758 = 1;
        local v2759 = nil;
        local v2760 = 1;
        local v2761 = false;

        for _, v in ipairs(u2685) do
            local v2762 = u2754[v];

            if not v2762 and u2716 >= (v.time or 0) then
                v2762 = {
                    age = 0
                };
                u2754[v] = v2762;
            end;

            if v2762 and not v2762.done then
                local v2763 = tonumber(v.duration);
                local math_max_ret = math.max((v2763 == nil or not v2763) and 0.35 or v2763, 0);
                local math_min_ret = math.min(v2762.age, math_max_ret);
                local fzScaleTrack = v.fzScaleTrack;
                local v2764;

                if fzScaleTrack and fzScaleTrack.animated then
                    v2764 = u47.eval(fzScaleTrack, math_min_ret);

                    if v2764 == nil then
                        v2764 = v.fzScale;
                    end;
                else
                    v2764 = v.fzScale;
                end;

                local v2765 = tonumber(v2764);
                local math_clamp_ret = math.clamp((v2765 == nil or not v2765) and 0 or v2765, 0, 4);
                local fzTarget = v.fzTarget;

                if v.fzMomentum ~= false then
                    v2760 = v2760 * math_clamp_ret;
                end;

                if fzTarget == nil or fzTarget == "Self" then
                    v2756 = v2756 * math_clamp_ret;

                    if v.fzAnim == false then
                        v2757 = v2757 * math_clamp_ret;
                    else
                        v2758 = v2758 * math_clamp_ret;
                        v2761 = true;
                    end;
                else
                    v2759 = v2759 or {};
                    local v2766 = v2759[fzTarget] or {
                        mul = 1,
                        anim = false,
                        mom = false
                    };
                    v2766.mul = v2766.mul * math_clamp_ret;

                    if v.fzAnim ~= false then
                        v2766.anim = true;
                    end;

                    if v.fzMomentum ~= false then
                        v2766.mom = true;
                    end;

                    v2759[fzTarget] = v2766;
                end;

                v2762.age = v2762.age + p2755;

                if math_max_ret < v2762.age then
                    v2762.done = true;
                end;
            end;
        end;

        return v2756, v2761, v2759, v2760, v2758, v2757;
    end;

    local u2767 = {};

    local function publishCross(p2768) -- Line: 8310
        -- upvalues: u2767 (copy), u2630 (copy), u2611 (ref)
        for i in pairs(u2767) do
            if i.extFreeze then
                i.extFreeze[u2630] = nil;
            end;

            u2767[i] = nil;
        end;

        if not p2768 then
            return;
        end;

        for i in pairs(u2611) do
            if i ~= u2630 and (i.skillId == u2630.skillId and i.caster == u2630.caster) then
                local v2769 = p2768[i.branchName];

                if v2769 then
                    i.extFreeze = i.extFreeze or {};
                    i.extFreeze[u2630] = v2769;
                    u2767[i] = true;
                end;
            end;
        end;
    end;

    local u2770 = setmetatable({}, {
        __mode = "k"
    });
    local u2771 = false;

    local function applyAnimFreeze(u2772) -- Line: 8333
        -- upvalues: u2771 (ref), u2615 (ref), u2770 (copy)
        local u2773 = u2772 < 0.999;

        if not (u2773 or u2771) then
            return;
        end;

        local character = u2615.character;

        if character then
            character = character:FindFirstChildOfClass("Humanoid");
        end;

        if character then
            character = character:FindFirstChildOfClass("Animator");
        end;

        if not character then
            u2771 = false;

            return;
        end;

        local success, result = pcall(function() -- Line: 8340
            -- upvalues: character (copy)
            return character:GetPlayingAnimationTracks();
        end);

        if not (success and result) then
            return;
        end;

        for _, v in ipairs(result) do
            if u2770[v] == nil then
                u2770[v] = v.Speed;
            end;

            local u2774 = u2770[v] or 1;
            pcall(function() -- Line: 8345
                -- upvalues: v (copy), u2773 (copy), u2774 (copy), u2772 (copy)
                v:AdjustSpeed(u2773 and u2774 * u2772 or u2774);
            end);
        end;

        u2771 = u2773;
    end;

    local u2775 = nil;

    local function collectChars() -- Line: 8357
        -- upvalues: u2615 (ref)
        local u2776 = {};
        local u2777 = {};

        local function v2780(p2778) -- Line: 8359
            -- upvalues: u2777 (copy), u2776 (copy)
            if typeof(p2778) ~= "Instance" then
                return;
            end;

            local v2779 = p2778:IsA("Model") and p2778 and p2778 or p2778:FindFirstAncestorOfClass("Model");

            if not v2779 or u2777[v2779] then
                return;
            end;

            if not v2779:FindFirstChildOfClass("Humanoid") then
                return;
            end;

            u2777[v2779] = true;
            u2776[#u2776 + 1] = v2779;
        end;

        v2780(u2615.character);

        if type(u2615.refs) == "table" then
            for _, v in pairs(u2615.refs) do
                v2780(v);
            end;
        end;

        return u2776;
    end;

    local u2781 = { "Speed", "Side", "Aerial" };
    local u2782 = { "Fallout", "SideFallout", "AerialDecrease" };

    local function liveBV(p2783) -- Line: 8385
        for _, child in ipairs(p2783:GetChildren()) do
            if child:IsA("BodyVelocity") then
                local Attribute = child:GetAttribute("Speed");
                local v2784 = child:GetAttribute("End") or 26;

                if child.Velocity.Magnitude > 1 or type(Attribute) == "number" and v2784 < Attribute then
                    return child;
                end;
            end;
        end;

        return nil;
    end;

    local function stretchBV(p2785, p2786, p2787) -- Line: 8399
        -- upvalues: u2782 (copy), u2781 (copy), u2630 (copy)
        p2785.bvBase = p2785.bvBase or {};
        local v2788 = p2785.bvBase[p2786];

        if not v2788 then
            v2788 = {
                mul = 1,
                attrs = {}
            };

            for _, v in ipairs(u2782) do
                v2788.attrs[v] = p2786:GetAttribute(v);
            end;

            v2788.endv = p2786:GetAttribute("End");
            p2785.bvBase[p2786] = v2788;
        end;

        if math.abs(p2787 - v2788.mul) < 0.02 then
            return;
        end;

        local v2789 = p2787 / math.max(v2788.mul, 0.0001);

        for _, v in ipairs(u2781) do
            local Attribute = p2786:GetAttribute(v);

            if type(Attribute) == "number" then
                p2786:SetAttribute(v, Attribute * v2789);
            end;
        end;

        for _, v in ipairs(u2782) do
            local v2790 = v2788.attrs[v];

            if type(v2790) == "number" then
                local v2791 = u2630.scale or 1;

                if v == "AerialDecrease" and (v2791 ~= 1 and p2786:GetAttribute("Monster") ~= true) then
                    p2786:SetAttribute(v, v2791 * (v2790 / v2791) ^ p2787);
                else
                    p2786:SetAttribute(v, v2790 ^ p2787);
                end;
            end;
        end;

        if type(v2788.endv) == "number" then
            p2786:SetAttribute("End", v2788.endv * p2787);
        end;

        v2788.mul = p2787;
    end;

    local function unstretchBV(p2792) -- Line: 8428
        -- upvalues: u2781 (copy), u2782 (copy)
        for i, v in pairs(p2792.bvBase or {}) do
            if i.Parent and v.mul ~= 1 then
                pcall(function() -- Line: 8431
                    -- upvalues: v (copy), u2781 (ref), i (copy), u2782 (ref)
                    local v2793 = 1 / math.max(v.mul, 0.0001);

                    for _, v2 in ipairs(u2781) do
                        local Attribute = i:GetAttribute(v2);

                        if type(Attribute) == "number" then
                            i:SetAttribute(v2, Attribute * v2793);
                        end;
                    end;

                    for _, v2 in ipairs(u2782) do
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

        p2792.bvBase = nil;
    end;

    local function applyMomentumFreeze(u2794, p2795) -- Line: 8446
        -- upvalues: u2775 (ref), unstretchBV (copy), collectChars (copy), liveBV (copy), stretchBV (copy)
        if not p2795 then
            if u2775 then
                for _, v in ipairs(u2775) do
                    unstretchBV(v);

                    if v.root and v.root.Parent then
                        pcall(function() -- Line: 8452
                            -- upvalues: v (copy)
                            v.root.Anchored = v.anch;

                            if v.anchVel then
                                v.root.AssemblyLinearVelocity = v.anchVel;
                            end;
                        end);
                    end;

                    if v.hum and v.hum.Parent then
                        pcall(function() -- Line: 8461
                            -- upvalues: v (copy)
                            v.hum.WalkSpeed = v.ws;
                            v.hum.JumpPower = v.jp;
                        end);
                    end;
                end;

                u2775 = nil;
            end;

            return;
        end;

        if not u2775 then
            u2775 = {};

            for _, v in ipairs((collectChars())) do
                local v2796 = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart");
                local v2797 = v:FindFirstChildOfClass("Humanoid");

                if v2796 and not game:GetService("Players"):GetPlayerFromCharacter(v) then
                    u2775[#u2775 + 1] = {
                        root = v2796,
                        hum = v2797,
                        vel = v2796.AssemblyLinearVelocity,
                        anch = v2796.Anchored,
                        ws = v2797 and (v2797.WalkSpeed or 16) or 16,
                        jp = v2797 and v2797.JumpPower or 50
                    };
                end;
            end;
        end;

        local v2798 = u2794 < 0.02;

        for _, v in ipairs(u2775) do
            if v.root and v.root.Parent then
                local u2799;

                if v2798 then
                    u2799 = nil;
                else
                    u2799 = liveBV(v.root) or nil;
                end;

                if u2799 then
                    pcall(function() -- Line: 8494
                        -- upvalues: v (copy), stretchBV (ref), u2799 (copy), u2794 (copy)
                        v.root.Anchored = v.anch;
                        stretchBV(v, u2799, u2794);
                    end);
                else
                    pcall(function() -- Line: 8502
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
                pcall(function() -- Line: 8511
                    -- upvalues: v (copy), u2794 (copy)
                    v.hum.WalkSpeed = v.ws * u2794;
                    v.hum.JumpPower = v.jp * u2794;
                end);
            end;
        end;
    end;

    function u2630.releaseMomentum() -- Line: 8517
        -- upvalues: applyMomentumFreeze (copy)
        applyMomentumFreeze(1, false);
    end;

    local function seekTo(p2800) -- Line: 8533
        -- upvalues: u2716 (ref), u2682 (ref), u2684 (copy), u2688 (ref), u2687 (copy), u2686 (copy), u2685 (copy), u2754 (copy), u2717 (ref), u2718 (ref), u2630 (copy)
        local v2801 = tonumber(p2800);
        local math_max_ret = math.max((v2801 == nil or not v2801) and 0 or v2801, 0);

        if math_max_ret < u2716 - 1e-6 then
            for i, v in pairs(u2682) do
                v.hardStop = true;
                local v2802 = u2684[i];

                if v2802 then
                    pcall(v2802.destroy, v);
                end;
            end;

            u2682 = {};
            u2688 = {};

            for i in pairs(u2687) do
                u2686[i] = true;
            end;
        end;

        for _, v in ipairs(u2685) do
            if (v.time or 0) < math_max_ret - 1e-6 then
                u2754[v] = {
                    age = (1 / 0),
                    done = true
                };
            else
                u2754[v] = nil;
            end;
        end;

        u2716 = math_max_ret;
        u2717 = 0;
        u2718 = {};
        u2630.clock = math_max_ret;
        u2630.seekT = math_max_ret;
    end;

    if u2615.startTime ~= nil then
        seekTo(u2615.startTime);
    end;

    local u2803 = 1;
    u2741 = RunService.Heartbeat:Connect(function(p2804) -- Line: 8561
        -- upvalues: freezeStep (copy), publishCross (copy), u2630 (copy), u2611 (ref), applyMomentumFreeze (copy), u2685 (copy), u2771 (ref), applyAnimFreeze (copy), u2803 (ref), u2716 (ref), u2717 (ref), u2718 (ref), u2683 (copy), u2686 (copy), u2684 (copy), offOf (copy), u2682 (ref), u2615 (ref), warnOnce (ref), u2612 (ref), u2688 (ref), finish (copy), u2689 (ref)
        local v2805, v2806, v2807, v2808, v2809, v2810 = freezeStep(p2804);
        publishCross(v2807);
        local v2811 = 1;
        local v2812 = false;
        local v2813 = 1;

        if u2630.extFreeze then
            for i, v in pairs(u2630.extFreeze) do
                if u2611[i] then
                    v2811 = v2811 * (v.mul or 1);
                    v2812 = v.anim and true or v2812;

                    if v.mom then
                        v2813 = v2813 * (v.mul or 1);
                    end;
                else
                    u2630.extFreeze[i] = nil;
                end;
            end;
        end;

        local v2814 = v2805 * v2811;
        u2630.freeze = v2814;
        local v2815 = v2808 * v2813;
        applyMomentumFreeze(v2815, v2815 < 0.999);

        if #u2685 > 0 or (v2811 ~= 1 or u2771) then
            applyAnimFreeze((v2806 or v2812) and (v2809 * v2811 or 1) or 1);

            if math.abs(v2814 - u2803) > 0.001 then
                u2803 = v2814;

                if u2630.applyParticleTimeScale then
                    pcall(u2630.applyParticleTimeScale);
                end;
            end;
        end;

        if not u2630.paused then
            local v2816 = p2804 * u2630.speed * v2809 * v2811;
            u2716 = u2716 + v2816 * v2810;

            if v2810 < 1 and v2816 > 0 then
                local v2817 = u2717;
                u2717 = u2717 + v2816 * (1 - v2810);
                local v2818 = u2716 + u2717;
                local v2819 = u2718[#u2718];

                if not v2819 or v2819[1] < v2818 - v2816 - 1e-9 then
                    u2718[#u2718 + 1] = { v2818 - v2816, v2817 };
                end;

                u2718[#u2718 + 1] = { v2818, u2717 };
            end;
        end;

        u2630.clock = u2716;
        local release = u2630.release;

        if release then
            local v2820;

            if release.fade > 0 then
                local v2821 = 1 - (os.clock() - release.t0) / release.fade;
                v2820 = math.clamp(v2821, 0, 1) or 0;
            else
                v2820 = 0;
            end;

            release.k = v2820;
        end;

        local v2822 = false;

        for _, v in ipairs(u2683) do
            if not u2686[v] then
                local v2823 = u2684[v];
                local v2824 = v.name == "Movement" and v.category == "Motion" and u2716 - (v.time or 0) or u2716 + offOf(v) - (v.time or 0);
                local v2825 = u2682[v];

                if v2825 then
                    local success, result = pcall(v2823.frame, v2825, u2615, u2630, v2824);

                    if not success then
                        warnOnce(u2630, "err:" .. tostring(v.name), tostring(v.name) .. " errored: " .. tostring(result));
                        result = false;
                    end;

                    if result then
                        v2822 = true;
                    else
                        pcall(v2823.destroy, v2825);
                        u2682[v] = nil;

                        if u2612[v2823] then
                            u2688[v] = true;
                        end;
                    end;
                elseif not u2688[v] then
                    if release then
                        u2686[v] = true;
                    else
                        local v2826 = v2823.windowEnd and v2823.windowEnd(v);

                        if not v2826 then
                            local v2827 = tonumber(v.duration);
                            v2826 = math.max((v2827 == nil or not v2827) and 1 or v2827, 0.05);
                        end;

                        if v2824 >= 0 and v2824 <= v2826 then
                            local success, result = pcall(v2823.start, v, u2615, u2630);

                            if success and result then
                                u2682[v] = result;
                                pcall(v2823.frame, result, u2615, u2630, v2824);
                                v2822 = true;
                            elseif not success then
                                warnOnce(u2630, "err:" .. tostring(v.name), tostring(v.name) .. " failed to start: " .. tostring(result));
                                u2686[v] = true;
                            end;
                        elseif v2824 < 0 then
                            v2822 = true;
                        end;
                    end;
                end;
            end;
        end;

        if release then
            if os.clock() >= release.deadline or not v2822 then
                finish();
            end;
        elseif not v2822 and u2689 < u2716 then
            finish();
        end;
    end);

    function u2712.Stop(p2828) -- Line: 8672
        -- upvalues: finish (copy)
        finish();
    end;

    function u2712.Destroy(p2829) -- Line: 8679
        -- upvalues: u2630 (copy), finish (copy)
        u2630.killAll = true;
        finish();
    end;

    function u2712.Release(p2830, p2831, p2832) -- Line: 8698
        -- upvalues: u2712 (copy), u2630 (copy), u2683 (copy), u2682 (ref), u2686 (copy), u2685 (copy), u2754 (copy), publishCross (copy), u2684 (copy), u2314 (ref)
        if not u2712.Playing then
            return u2712;
        end;

        local os_clock_ret = os.clock();
        local v2833 = tonumber(p2831);

        if u2630.release then
            if v2833 then
                local release = u2630.release;
                local deadline = u2630.release.deadline;
                local v2834 = os_clock_ret + math.max(v2833, 0);
                release.deadline = math.min(deadline, v2834);
            end;

            return u2712;
        end;

        local v2835 = tonumber(p2832);
        local math_max_ret = math.max((v2835 == nil or not v2835) and 0.25 or v2835, 0);
        u2630.release = {
            t0 = os_clock_ret,
            fade = math_max_ret,
            k = math_max_ret > 0 and 1 or 0,
            deadline = os_clock_ret + (v2833 and math.max(v2833, 0) or math.max(10, math_max_ret))
        };
        u2712.Released = true;

        if u2630.paused then
            u2712:Resume();
        end;

        for _, v in ipairs(u2683) do
            if not u2682[v] then
                u2686[v] = true;
            end;
        end;

        for _, v in ipairs(u2685) do
            u2754[v] = {
                age = (1 / 0),
                done = true
            };
        end;

        pcall(publishCross, nil);

        if u2630.releaseMomentum then
            pcall(u2630.releaseMomentum);
        end;

        for i, v in pairs(u2682) do
            local v2836 = u2684[i];

            if v2836 and (v2836 == u2314 or i.persist == false) then
                pcall(v2836.destroy, v);
                u2682[i] = nil;
            end;
        end;

        return u2712;
    end;

    function u2712.Finish(p2837, p2838, p2839) -- Line: 8734
        -- upvalues: u2712 (copy)
        return u2712:Release(p2838, p2839);
    end;

    function u2712.Pause(p2840) -- Line: 8738
        -- upvalues: u2630 (copy), u2712 (copy), applyParticleTimeScale (copy)
        if u2630.paused or not u2712.Playing then
            return;
        end;

        u2630.paused = true;
        u2712.Paused = true;
        applyParticleTimeScale();
    end;

    function u2712.Resume(p2841) -- Line: 8745
        -- upvalues: u2630 (copy), u2712 (copy), applyParticleTimeScale (copy)
        if not u2630.paused then
            return;
        end;

        u2630.paused = false;
        u2712.Paused = false;
        applyParticleTimeScale();
    end;

    function u2712.SetSpeed(p2842, p2843) -- Line: 8754
        -- upvalues: u2630 (copy), applyParticleTimeScale (copy)
        local v2844 = tonumber(p2843);
        u2630.speed = math.max((v2844 == nil or not v2844) and 1 or v2844, 0.01);
        applyParticleTimeScale();
    end;

    function u2712.SetScale(p2845, p2846) -- Line: 8759
        -- upvalues: u3 (ref), warnOnce (ref), u2630 (copy), u2712 (copy), u2682 (ref), u2684 (copy), u2314 (ref), u2775 (ref)
        local u2847 = u3._clampScale(p2846);

        if not u2847 then
            warnOnce(u2630, "badScale", ("handle:SetScale(%s): the scale must be a positive number -- ignored"):format((tostring(p2846))));

            return u2712;
        end;

        local v2848 = u2630.scale or 1;

        if u2847 == v2848 then
            return u2712;
        end;

        u2630.scale = u2847;
        local u2849 = u2847 / v2848;
        local v2850 = {};

        for i, v in pairs(u2682) do
            local u2851;

            if u2684[i] == u2314 then
                u2851 = v.bv;
            else
                u2851 = false;
            end;

            if u2851 and u2851.Parent then
                local u2852 = u2851:GetAttribute("Monster") == true;
                pcall(function() -- Line: 8774
                    -- upvalues: u2851 (copy), u2849 (copy), u2847 (copy), u2852 (copy)
                    for _, v2 in ipairs({ "Speed", "Goto", "Side", "Aerial", "End", "GotoDown", "Limit" }) do
                        local Attribute = u2851:GetAttribute(v2);

                        if type(Attribute) == "number" then
                            u2851:SetAttribute(v2, Attribute * u2849);
                        end;
                    end;

                    if u2851:GetAttribute("End") == nil then
                        u2851:SetAttribute("End", 26 * u2847);
                    end;

                    if not u2852 then
                        local Attribute = u2851:GetAttribute("AerialDecrease");

                        if type(Attribute) == "number" then
                            u2851:SetAttribute("AerialDecrease", Attribute * u2849);
                        end;
                    end;

                    u2851.Velocity = u2851.Velocity * u2849;
                end);
                v2850[u2851] = u2852;
            end;
        end;

        if u2775 then
            for _, v in ipairs(u2775) do
                for i, v2 in pairs(v.bvBase or {}) do
                    if v2850[i] ~= nil then
                        if type(v2.endv) == "number" then
                            v2.endv = v2.endv * u2849;
                        end;

                        if v2850[i] == false and type(v2.attrs.AerialDecrease) == "number" then
                            v2.attrs.AerialDecrease = v2.attrs.AerialDecrease * u2849;
                        end;
                    end;
                end;
            end;
        end;

        return u2712;
    end;

    u2712.ScaleTo = u2712.SetScale;
    u2712.Scale = u2712.SetScale;

    function u2712.GetScale(p2853) -- Line: 8806
        -- upvalues: u2630 (copy)
        return u2630.scale or 1;
    end;

    function u2712.SetEmitScale(p2854, u2855) -- Line: 8810
        -- upvalues: u2630 (copy), warnOnce (ref), u2712 (copy)
        local v2856 = tonumber(u2855);

        if u2855 == nil then
            u2630.emitScale = nil;
        elseif v2856 == nil or (v2856 ~= v2856 or (v2856 < 0 or v2856 == (1 / 0))) then
            warnOnce(u2630, "badEmitScale", function() -- Line: 8817
                -- upvalues: u2855 (copy)
                return ("handle:SetEmitScale(%s): needs a number >= 0 -- ignored"):format((tostring(u2855)));
            end);
        else
            u2630.emitScale = v2856;
        end;

        return u2712;
    end;

    function u2712.GetEmitScale(p2857) -- Line: 8824
        -- upvalues: u2630 (copy)
        return u2630.emitScale or 1;
    end;

    function u2712.SetTime(p2858, p2859) -- Line: 8830
        -- upvalues: u2712 (copy), seekTo (copy)
        if not u2712.Playing then
            return false;
        end;

        seekTo(p2859);

        return true;
    end;

    function u2712.GetTime(p2860) -- Line: 8837
        -- upvalues: u2716 (ref), u2717 (ref)
        return u2716 + u2717;
    end;

    function u2712.SetRef(p2861, p2862, p2863) -- Line: 8845
        -- upvalues: u2615 (ref)
        u2615.refs = u2615.refs or {};
        u2615.refs[p2862] = p2863;
    end;

    function u2712.bind(p2864, p2865, p2866) -- Line: 8857
        -- upvalues: u2615 (ref), u2712 (copy)
        u2615.refs = u2615.refs or {};
        u2615.refs[p2865] = p2866;

        return u2712;
    end;

    function u2712.SetCharacter(p2867, p2868) -- Line: 8863
        -- upvalues: u2615 (ref)
        u2615.character = p2868;
    end;

    function u2712.SetWhitelist(p2869, p2870, p2871) -- Line: 8876
        -- upvalues: u2615 (ref), u2712 (copy)
        u2615.whitelist = p2870;

        if p2871 ~= nil then
            u2615.whitelistOverride = p2871 == true;
        end;

        return u2712;
    end;

    function u2712.Resync(p2872, p2873, p2874) -- Line: 8889
        -- upvalues: u2615 (ref), toCF (ref), u2712 (copy), u2630 (copy)
        if p2873 == nil and u2615.character then
            p2873 = u2615.character.PrimaryPart or u2615.character:FindFirstChild("HumanoidRootPart");
        end;

        local v2875 = toCF(p2873);

        if not v2875 then
            return u2712;
        end;

        u2630.resyncCF = v2875;
        local rebaseByBlock = u2630.rebaseByBlock;

        if p2874 and rebaseByBlock then
            local v2876;

            if type(p2874) == "table" then
                v2876 = {};

                for _, v in ipairs(p2874) do
                    v2876[v] = true;
                end;
            else
                v2876 = nil;
            end;

            for i in pairs(rebaseByBlock) do
                if not v2876 or v2876[type(i.customName) == "string" and i.customName ~= "" and i.customName or i.name] then
                    rebaseByBlock[i] = nil;
                end;
            end;
        end;

        return u2712;
    end;

    function u2712.SetBullet(p2877, p2878) -- Line: 8917
        -- upvalues: toCF (ref), u2712 (copy), u2630 (copy)
        local v2879 = toCF(p2878);

        if not v2879 then
            return u2712;
        end;

        u2630.liveBulletCF = v2879;

        for _, v in pairs(u2630.liveRecs or {}) do
            if not v.resolved then
                v.liveCF = v2879;
            end;
        end;

        return u2712;
    end;

    local function resolveAllLive(p2880, p2881) -- Line: 8927
        -- upvalues: u2712 (copy), u2630 (copy)
        if p2881 ~= nil then
            u2712:SetBullet(p2881);
        end;

        local v2882 = false;

        for i in pairs(u2630.liveRecs or {}) do
            u2630.resolveLive(i, p2880, p2881);
            v2882 = true;
        end;

        if not v2882 then
            u2630.livePendingResolve = {
                kind = p2880,
                cf = p2881
            };
        end;

        return u2712;
    end;

    function u2712.BulletContact(p2883, p2884) -- Line: 8940
        -- upvalues: resolveAllLive (copy)
        return resolveAllLive("contact", p2884);
    end;

    function u2712.BulletEnd(p2885, p2886) -- Line: 8944
        -- upvalues: resolveAllLive (copy)
        return resolveAllLive("end", p2886);
    end;

    function u2712.Cancel(p2887, p2888) -- Line: 8948
        -- upvalues: finish (copy), u2683 (copy), u2686 (copy), u2682 (ref), u2684 (copy), lowerEndTime (copy)
        if p2888 == nil then
            finish();

            return;
        end;

        for _, v in ipairs(u2683) do
            if v.customName == p2888 or v.name == p2888 and not v.customName then
                u2686[v] = true;
                local v2889 = u2682[v];

                if v2889 then
                    local v2890 = u2684[v];

                    if v2890 then
                        pcall(v2890.destroy, v2889);
                    end;

                    u2682[v] = nil;
                end;
            end;
        end;

        lowerEndTime();
    end;

    u2630.preClone = {};
    task.spawn(function() -- Line: 8969
        -- upvalues: u2712 (copy), u2630 (copy), u2683 (copy), u2684 (copy), u815 (ref), assets (ref), u448 (ref), u2682 (ref), u2686 (copy), u2716 (ref), offOf (copy)
        task.wait();
        pcall(function() -- Line: 8971
            -- upvalues: u2712 (ref), u2630 (ref), u2683 (ref), u2684 (ref), u815 (ref), assets (ref), u448 (ref), u2682 (ref), u2686 (ref), u2716 (ref), offOf (ref)
            local os_clock_ret = os.clock();

            local function alive() -- Line: 8973
                -- upvalues: u2712 (ref), u2630 (ref)
                return u2712.Playing and not u2630.release and u2630.preClone ~= nil;
            end;

            local function pace() -- Line: 8976
                -- upvalues: os_clock_ret (ref), u2712 (ref), u2630 (ref)
                if os.clock() - os_clock_ret > 0.002 then
                    task.wait();
                    os_clock_ret = os.clock();
                end;

                return u2712.Playing and not u2630.release and u2630.preClone ~= nil;
            end;

            local v2891 = {};
            local v2892 = {};

            for _, v in ipairs(u2683) do
                if u2684[v] == u815 then
                    v2891[#v2891 + 1] = v;
                end;
            end;

            table.sort(v2891, function(p2893, p2894) -- Line: 8987
                return (p2893.time or 0) < (p2894.time or 0);
            end);

            for _, v in ipairs(v2891) do
                local v2895 = v.assetKey or v.itemId and "item_" .. v.itemId;

                if v2895 then
                    v2895 = assets:FindFirstChild(v2895);
                end;

                if v2895 and not v2892[v2895] then
                    v2892[v2895] = true;

                    for _, descendant in ipairs(v2895:GetDescendants()) do
                        if descendant:IsA("BasePart") and descendant:GetAttribute("VFXCoreMeshSpec") == true then
                            u448.warm(descendant);

                            if os.clock() - os_clock_ret > 0.002 then
                                task.wait();
                                os_clock_ret = os.clock();
                            end;

                            if not (u2712.Playing and not u2630.release and u2630.preClone ~= nil) then
                                return;
                            end;
                        end;
                    end;
                end;
            end;

            for _, v in ipairs(v2891) do
                local v2896 = v;

                while true do
                    if not (u2712.Playing and not u2630.release and u2630.preClone ~= nil and (u2682[v2896] == nil and (not u2686[v2896] and u2716 + offOf(v2896) - (v2896.time or 0) < -0.5))) then
                        break;
                    end;

                    task.wait();
                    os_clock_ret = os.clock();
                end;

                if not (u2712.Playing and not u2630.release and u2630.preClone ~= nil) then
                    return;
                end;

                local v2897 = v2896.assetKey or v2896.itemId and "item_" .. v2896.itemId;

                if v2897 then
                    v2897 = assets:FindFirstChild(v2897);
                end;

                if v2897 and (u2682[v2896] == nil and not (u2686[v2896] or (u2630.preClone[v2896] or u2716 + offOf(v2896) - (v2896.time or 0) >= -0.05))) then
                    local v2898 = u815.prep(v2897, v2896, u2630);

                    if v2898 then
                        if u2712.Playing and not u2630.release and u2630.preClone ~= nil and (u2630.preClone and u2682[v2896] == nil) then
                            u2630.preClone[v2896] = v2898;
                        else
                            u815.dropPrep(v2898);
                        end;
                    end;

                    if os.clock() - os_clock_ret > 0.002 then
                        task.wait();
                        os_clock_ret = os.clock();
                    end;

                    if not (u2712.Playing and not u2630.release and u2630.preClone ~= nil) then
                        return;
                    end;
                end;
            end;
        end);
    end);

    return u2712;
end;

function u3.branches(p2899) -- Line: 9028
    -- upvalues: decodeSkill (copy)
    local v2900 = decodeSkill(p2899);
    local v2901 = {};

    if type(v2900.branches) == "table" then
        for i in pairs(v2900.branches) do
            v2901[#v2901 + 1] = tostring(i);
        end;
    end;

    table.sort(v2901);

    return v2901, v2900.defaultBranch;
end;

local function skillAssetKeys(p2902, u2903) -- Line: 9038
    local function u2907(p2904, p2905) -- Line: 9039
        -- upvalues: u2903 (copy), u2907 (copy)
        if p2905 > 6 or type(p2904) ~= "table" then
            return;
        end;

        for _, v in ipairs(p2904) do
            if type(v) == "table" and type(v.blocks) == "table" then
                for _, v2 in ipairs(v.blocks) do
                    if type(v2) == "table" then
                        local v2906 = v2.assetKey or v2.itemId and "item_" .. v2.itemId;

                        if v2906 and (not v2.serverOwned and (v2.category or "Effects") == "Effects") then
                            u2903[v2906] = true;
                        end;

                        if type(v2.events) == "table" then
                            for _, v3 in pairs(v2.events) do
                                if type(v3) == "table" then
                                    u2907(v3.layers, p2905 + 1);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if type(p2902.branches) == "table" then
        for _, v in pairs(p2902.branches) do
            if type(v) == "table" then
                u2907(v.layers or v, 0);
            end;
        end;

        return;
    end;

    u2907(p2902.layers or p2902, 0);
end;

function u3.warm(p2908, p2909, u2910) -- Line: 9066
    -- upvalues: decodeSkill (copy), skillAssetKeys (copy), queueReady (copy)
    local u2911 = {};

    if typeof(p2908) == "Instance" and not p2908:IsA("ModuleScript") then
        for _, child in ipairs(p2908:GetChildren()) do
            if child:IsA("ModuleScript") then
                u2911[#u2911 + 1] = child;
            end;
        end;
    elseif type(p2908) == "table" and p2908[1] ~= nil then
        u2911 = p2908;
    elseif p2908 ~= nil then
        u2911 = { p2908 };
    end;

    local u2912 = tonumber(p2909) or 0;
    task.spawn(function() -- Line: 9078
        -- upvalues: u2910 (copy), u2911 (ref), decodeSkill (ref), skillAssetKeys (ref), queueReady (ref), u2912 (copy)
        local v2913 = typeof(u2910) == "Instance" and u2910 or (u2910 == true and (script.Parent and script.Parent:FindFirstChild("Assets")) or nil);

        for i, v in ipairs(u2911) do
            local success, result = pcall(decodeSkill, v);
            local v2914;

            if v2913 and (success and type(result) == "table") then
                local v2915 = {};
                pcall(skillAssetKeys, result, v2915);
                v2914 = i;

                for i2 in pairs(v2915) do
                    local v2916 = v2913:FindFirstChild(i2);

                    if v2916 then
                        queueReady(v2916);
                    end;
                end;
            else
                v2914 = i;
            end;

            if v2914 < #u2911 then
                if u2912 > 0 then
                    task.wait(u2912);
                else
                    task.wait();
                end;
            end;
        end;
    end);

    return #u2911;
end;

function u3.preload(u2917) -- Line: 9100
    -- upvalues: u448 (copy)
    local ContentProvider = game:GetService("ContentProvider");
    task.spawn(function() -- Line: 9102
        -- upvalues: ContentProvider (copy), u2917 (copy)
        pcall(function() -- Line: 9103
            -- upvalues: ContentProvider (ref), u2917 (ref)
            ContentProvider:PreloadAsync({ u2917 });
        end);
    end);
    task.spawn(function() -- Line: 9105
        -- upvalues: u2917 (copy), u448 (ref)
        if typeof(u2917) ~= "Instance" then
            return;
        end;

        task.wait();
        local os_clock_ret = os.clock();

        for _, descendant in ipairs(u2917:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant:GetAttribute("VFXCoreMeshSpec") == true then
                pcall(u448.warm, descendant);

                if os.clock() - os_clock_ret > 0.002 then
                    task.wait();
                    os_clock_ret = os.clock();
                end;
            end;
        end;
    end);
end;

local u2918 = { "mpWhitelist", "frWhitelist", "craterWhitelist", "rtWhitelist", "srWhitelist", "groundWhitelist", "spWhitelist" };
local u2919 = {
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

function u3.checkWhitelists(p2920, p2921) -- Line: 9138
    -- upvalues: decodeSkill (copy), u2918 (copy), u2919 (copy), u3 (copy)
    local u2922 = decodeSkill(p2920);

    local function resolvePath(p2923) -- Line: 9140
        local l_game = game;

        for i in string.gmatch(tostring(p2923 or ""), "[^%.]+") do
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

    local u2924 = {};
    local u2925 = {};

    local function u2936(p2926, p2927, p2928) -- Line: 9156
        -- upvalues: u2925 (copy), u2918 (ref), resolvePath (copy), u2924 (copy), u2919 (ref), u2922 (copy), u2936 (copy)
        if p2928 > 6 or type(p2926) ~= "table" then
            return;
        end;

        for _, v in ipairs(p2926) do
            for _, v2 in ipairs(v.blocks or {}) do
                local v2929;

                if u2925[v2] then
                    v2929 = v2;
                else
                    u2925[v2] = true;
                    v2929 = v2;
                    local v2930 = false;

                    for _, v3 in ipairs(u2918) do
                        local v2931 = v2929[v3];

                        if type(v2931) == "table" and #v2931 > 0 then
                            local v2932 = v3;
                            v2930 = true;

                            for _, v4 in ipairs(v2931) do
                                local v2933 = resolvePath(v4.path);
                                u2924[#u2924 + 1] = {
                                    where = p2927,
                                    block = tostring(v2929.name),
                                    field = v2932,
                                    path = tostring(v4.path),
                                    ok = v2933 ~= nil,
                                    class = v2933 and v2933.ClassName or nil
                                };
                            end;
                        end;
                    end;

                    if not v2930 and u2919[v2929.name] then
                        local v2934 = type(u2922.defaultWhitelist) == "table" and (u2922.defaultWhitelist or {}) or {};

                        for _, v3 in ipairs(v2934) do
                            local v2935 = resolvePath(v3.path);
                            u2924[#u2924 + 1] = {
                                field = "(file default)",
                                where = p2927,
                                block = tostring(v2929.name),
                                path = tostring(v3.path),
                                ok = v2935 ~= nil,
                                class = v2935 and v2935.ClassName or nil
                            };
                        end;

                        if #v2934 == 0 then
                            u2924[#u2924 + 1] = {
                                field = "(not set)",
                                path = "-",
                                ok = false,
                                where = p2927,
                                block = tostring(v2929.name)
                            };
                        end;
                    end;
                end;

                if type(v2929.events) == "table" then
                    for i, v3 in pairs(v2929.events) do
                        if type(v3) == "table" and type(v3.layers) == "table" then
                            u2936(v3.layers, p2927 .. " > " .. tostring(v2929.name) .. ":" .. tostring(i), p2928 + 1);
                        end;
                    end;
                end;
            end;
        end;
    end;

    if type(u2922.branches) == "table" then
        for i, v in pairs(u2922.branches) do
            if p2921 == nil or tostring(i) == tostring(p2921) then
                u2936(v.layers or v, tostring(i), 0);
            end;
        end;
    else
        u2936(u2922.layers or u2922, "Main", 0);
    end;

    local v2937 = nil;

    if type(v2937) ~= "table" or #v2937 <= 0 then
        v2937 = u3.DefaultWhitelist;

        if type(v2937) ~= "table" or #v2937 <= 0 then
            v2937 = nil;
        end;
    end;

    print(("[VFXCore] whitelist check for \'%s\'%s"):format(tostring(u2922.name or "?"), p2921 and " branch \'" .. tostring(p2921) .. "\'" or ""));
    print(("  runtime list: %s   override=%s"):format(v2937 and #v2937 .. " instance(s)" or "(none set)", (tostring(u3.WhitelistOverride == true))));

    if #u2924 == 0 then
        print("  no whitelist-capable blocks found");
    end;

    for _, v in ipairs(u2924) do
        print(("  %-6s %-13s %-16s %-34s %s"):format(v.ok and "OK" or "MISS", v.block, v.field, v.path, v.ok and "(" .. tostring(v.class) .. ")  in " .. v.where or "in " .. v.where));
    end;

    return u2924;
end;

return u3;