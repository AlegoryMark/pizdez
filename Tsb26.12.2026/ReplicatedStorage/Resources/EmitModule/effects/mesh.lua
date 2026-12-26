-- ModuleScript: mesh
-- Path: ReplicatedStorage/Resources/EmitModule/effects/mesh

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local u1 = require("../mod/tween");
local u2 = require("../mod/utility");
local u3 = require("../mod/color/Oklab");
local u4 = require("../pkg/Promise");
local Random_new_ret = Random.new();

return {
    emit = function(u5: userdata, u6: userdata, p7: any, p8: number, p9: boolean?) -- Line: 14, Name: emit
        -- upvalues: u2 (copy), Random_new_ret (copy), u1 (copy), RunService (copy), u3 (copy), CollectionService (copy), u4 (copy)
        local Start = u5:FindFirstChild("Start");
        local End = u5:FindFirstChild("End");

        if not (Start and (End and (Start:IsA("BasePart") and (End:IsA("BasePart") and (not u5:GetAttribute("Enabled") or p9))))) then
            return;
        end;

        local Attribute = u2.getAttribute(u5, "Duration", 1, true);
        local RangeAttribute = u2.getRangeAttribute(u5, "EffectDuration", NumberRange.new(Attribute, Attribute), NumberRange.new(0, (1 / 0)));
        local v10 = Random_new_ret:NextNumber(RangeAttribute.Min, RangeAttribute.Max);
        local Attribute2 = u2.getAttribute(u5, "EmitDelay", 0);
        local Attribute3 = u2.getAttribute(u5, "EmitDuration", 0, true);
        local Attribute4 = u2.getAttribute(u5, "Flipbook", false, true);
        local Attribute5 = u2.getAttribute(u5, "FlipbookFadeOffset", 0, true);
        local v11 = (Attribute4 or not Start:FindFirstChildOfClass("Decal")) and "Mesh_" or "Decal_";
        local Attribute6 = u5:GetAttribute("StartTransparency");

        if Attribute6 ~= nil then
            u5:SetAttribute(v11 .. "StartTransparency", Attribute6);
            u5:SetAttribute("StartTransparency", nil);
        end;

        local Attribute7 = u5:GetAttribute("EndTransparency");

        if Attribute7 ~= nil then
            u5:SetAttribute(v11 .. "EndTransparency", Attribute7);
            u5:SetAttribute("EndTransparency", nil);
        end;

        local v12;

        if u5:GetAttribute("Enabled") == nil then
            v12 = false;
        else
            v12 = u5:HasTag(u2.ENABLED_VFX_TAG) and v10 > 0;
        end;

        local Attribute8 = u2.getAttribute(u5, "Decal_StartTransparency", 0, true);
        local Attribute9 = u2.getAttribute(u5, "Decal_EndTransparency", 1, true);
        local v13;

        if Start then
            v13 = Start:FindFirstChildOfClass("Decal");
        else
            v13 = Start;
        end;

        local v14 = v13 and 1 or 0;
        local Attribute10 = u2.getAttribute(u5, "Mesh_StartTransparency", v14, true);
        local Attribute11 = u2.getAttribute(u5, "Mesh_EndTransparency", v14, true);
        local Attribute12 = u2.getAttribute(u5, "SyncPosition", false);
        local Attribute13 = u2.getAttribute(u5, "Speed_Start", 1);
        local Attribute14 = u2.getAttribute(u5, "Speed_End", 1);
        local Attribute15 = u2.getAttribute(u5, "Part_Transparency_Start", Attribute10);
        local Attribute16 = u2.getAttribute(u5, "Part_Transparency_End", Attribute11);
        local Attribute17 = u2.getAttribute(u5, "SpreadAngle", Vector3.new(0, 0, 0));
        local RangeAttribute2 = u2.getRangeAttribute(u5, "Part_RotSpeed_Start", NumberRange.new(0, 0));
        local RangeAttribute3 = u2.getRangeAttribute(u5, "Part_RotSpeed_End", NumberRange.new(0, 0));
        local Attribute18 = u2.getAttribute(u5, "RotAroundOrigin", false);
        local Attribute19 = u2.getAttribute(u5, "MinInitRot", Vector3.new(0, 0, 0));
        local Attribute20 = u2.getAttribute(u5, "MaxInitRot", Vector3.new(0, 0, 0));
        local u15 = Random_new_ret:NextNumber(RangeAttribute2.Min, RangeAttribute2.Max);
        local u16 = Random_new_ret:NextNumber(RangeAttribute3.Min, RangeAttribute3.Max);
        local v17 = Random_new_ret:NextNumber(Attribute19.x, Attribute20.x);
        local v18 = Random_new_ret:NextNumber(Attribute19.y, Attribute20.y);
        local u19 = vector.create(v17, v18, Random_new_ret:NextNumber(Attribute19.z, Attribute20.z)) * u2.DEG_TO_RAD;
        task.wait(Attribute2);
        local Attribute21 = u5:GetAttribute("SpeedOverride");
        local AttributeChangedSignal = u5:GetAttributeChangedSignal("SpeedOverride");
        table.insert(p7, AttributeChangedSignal:Connect(function() -- Line: 125
            -- upvalues: Attribute21 (ref), u5 (copy)
            Attribute21 = u5:GetAttribute("SpeedOverride");
        end));

        if v12 and not p9 then
            u5:SetAttribute("Enabled", true);

            if Attribute13 ~= Attribute14 then
                u5:SetAttribute("SpeedTweening", true);
                local fromParams = u1.fromParams;
                local Attribute22 = u2.getAttribute(u5, "Speed_Curve", u2.default_bezier);
                local Attribute23 = u2.getAttribute(u5, "Speed_Duration", 0.1);
                table.insert(p7, fromParams(Attribute22, Attribute23, function(p20, p21) -- Line: 141
                    -- upvalues: u5 (copy), u2 (ref), Attribute13 (copy), Attribute14 (copy)
                    u5:SetAttribute("SpeedOverride", u2.lerp(Attribute13, Attribute14, p20));

                    return p21;
                end, nil, function() -- Line: 146
                    -- upvalues: u5 (copy)
                    u5:SetAttribute("SpeedTweening", nil);
                end));
            end;

            task.wait(Attribute3);
            u5:SetAttribute("Enabled", false);
            u5:SetAttribute("SpeedOverride", nil);

            return;
        end;

        local u22 = u5:FindFirstAncestorOfClass("Attachment") or Start;
        local u23;

        if typeof(u6) == "table" then
            u23 = u6._getReal() or u6;
        else
            u23 = u6;
        end;

        local function getOrigin() -- Line: 164
            -- upvalues: u22 (copy)
            return u22:IsA("Attachment") and u22.WorldCFrame or u22.CFrame;
        end;

        local u24 = u22:IsA("Attachment") and u22.WorldCFrame or u22.CFrame;
        local u25 = Start.CFrame:ToObjectSpace(End.CFrame);
        local u26 = Attribute13;
        local u27 = u15;
        local CFrame_fromOrientation_ret = CFrame.fromOrientation(u19.x, u19.y, u19.z);
        local CFrame_identity = CFrame.identity;
        local u28 = false;
        local CFrame_fromOrientation = CFrame.fromOrientation;
        local v29 = Random_new_ret:NextNumber(-Attribute17.x, Attribute17.x);
        local math_rad_ret = math.rad(v29);
        local v30 = Random_new_ret:NextNumber(-Attribute17.y, Attribute17.y);
        local u31 = CFrame_fromOrientation(math_rad_ret, math.rad(v30), 0);

        local function updatePos(p32: number) -- Line: 184
            -- upvalues: u28 (ref), Attribute12 (copy), u22 (copy), u24 (copy), u19 (copy), u27 (ref), CFrame_fromOrientation_ret (ref), Attribute18 (copy), u31 (copy), CFrame_identity (ref), u6 (copy)
            if u28 then
                return;
            end;

            local v33 = Attribute12 and (u22:IsA("Attachment") and u22.WorldCFrame or u22.CFrame) or u24;
            local v34 = u19:Sign() * u27 * p32;
            CFrame_fromOrientation_ret = CFrame_fromOrientation_ret * CFrame.fromOrientation(v34.x, v34.y, v34.z);
            local v35;

            if Attribute18 then
                v35 = v33 * u31 * CFrame_fromOrientation_ret * CFrame_identity;
            else
                v35 = v33 * u31 * CFrame_identity * CFrame_fromOrientation_ret;
            end;

            u6.CFrame = v35 * CFrame_fromOrientation_ret;
        end;

        updatePos(0);
        local RanomId = u2.getRanomId();
        RunService:BindToRenderStep(RanomId, u2.RENDER_PRIORITY + p7.depth, updatePos);
        table.insert(p7, function() -- Line: 213
            -- upvalues: RunService (ref), RanomId (copy)
            RunService:UnbindFromRenderStep(RanomId);
        end);
        local v36 = {};
        local EmitOnFinish = u6:FindFirstChild("EmitOnFinish");

        if EmitOnFinish then
            EmitOnFinish.Parent = nil;
            table.insert(p7, EmitOnFinish);
        end;

        if shared.vfx and #u6:GetChildren() ~= 0 then
            local Finished = shared.vfx.emit(u6).Finished;
            table.insert(v36, Finished);
        end;

        local u37;

        if Attribute13 == Attribute14 or Attribute21 then
            u37 = nil;
        else
            u37 = u1.fromParams(u2.getAttribute(u5, "Speed_Curve", u2.default_bezier), u2.getAttribute(u5, "Speed_Duration", 0.1), function(p38, p39) -- Line: 238
                -- upvalues: u26 (ref), u2 (ref), Attribute13 (copy), Attribute14 (copy)
                u26 = u2.lerp(Attribute13, Attribute14, p38);

                return p39;
            end);
            table.insert(p7, u37);
        end;

        if u25 ~= CFrame.identity then
            local fromParams = u1.fromParams;
            local Attribute22 = u2.getAttribute(u5, "Part_CFrame_Curve", u2.default_bezier);
            table.insert(p7, fromParams(Attribute22, v10, function(p40, p41) -- Line: 253
                -- upvalues: CFrame_identity (ref), u25 (copy), Attribute21 (ref), u26 (ref)
                CFrame_identity = CFrame.identity:Lerp(u25, p40);

                return p41 * (Attribute21 or u26);
            end, u37, function() -- Line: 258
                -- upvalues: u28 (ref)
                u28 = true;
            end));
        end;

        if u15 ~= u16 then
            local fromParams = u1.fromParams;
            local Attribute22 = u2.getAttribute(u5, "Part_RotSpeed_Curve", u2.default_bezier);
            table.insert(p7, fromParams(Attribute22, v10, function(p42, p43) -- Line: 274
                -- upvalues: u27 (ref), u2 (ref), u15 (copy), u16 (copy), Attribute21 (ref), u26 (ref)
                u27 = u2.lerp(u15, u16, p42);

                return p43 * (Attribute21 or u26);
            end, u37));
        end;

        if Attribute15 == Attribute16 then
            u6.Transparency = Attribute15;
        else
            local fromParams = u1.fromParams;
            local Attribute22 = u2.getAttribute(u5, "Part_Transparency_Curve", u2.default_bezier);
            table.insert(p7, fromParams(Attribute22, v10, function(p44, p45) -- Line: 289
                -- upvalues: u6 (copy), u2 (ref), Attribute15 (copy), Attribute16 (copy), Attribute21 (ref), u26 (ref)
                u6.Transparency = u2.lerp(Attribute15, Attribute16, p44);

                return p45 * (Attribute21 or u26);
            end, u37));
        end;

        local u46 = Start.Size * p8;
        local u47 = End.Size * p8;

        if u46 == u47 then
            u6.Size = u46;
        else
            local fromParams = u1.fromParams;
            local Attribute22 = u2.getAttribute(u5, "Part_Size_Curve", u2.default_bezier);
            table.insert(p7, fromParams(Attribute22, v10, function(p48, p49) -- Line: 308
                -- upvalues: u6 (copy), u46 (copy), u47 (copy), Attribute21 (ref), u26 (ref)
                u6.Size = u46:Lerp(u47, p48);

                return p49 * (Attribute21 or u26);
            end, u37));
        end;

        local v50 = Start:FindFirstChildOfClass("SpecialMesh");
        local v51 = End:FindFirstChildOfClass("SpecialMesh");
        local u52 = u6:FindFirstChildOfClass("SpecialMesh");

        if u52 then
            if v50 and v51 then
                local u53 = v50.Scale * p8;
                local u54 = v51.Scale * p8;

                if u53 ~= u54 then
                    local fromParams = u1.fromParams;
                    local Attribute22 = u2.getAttribute(u5, "Mesh_Scale_Curve", u2.default_bezier);
                    table.insert(p7, fromParams(Attribute22, v10, function(p55, p56) -- Line: 334
                        -- upvalues: u52 (copy), u2 (ref), u53 (copy), u54 (copy), Attribute21 (ref), u26 (ref)
                        u52.Scale = u2.lerp(u53, u54, p55);

                        return p56 * (Attribute21 or u26);
                    end, u37));
                end;
            else
                u52.Parent = nil;
                table.insert(p7, function() -- Line: 345
                    -- upvalues: u52 (copy), u23 (copy)
                    u52.Parent = u23;
                end);
            end;
        end;

        local MeshDecals, v57, v58 = u2.getMeshDecals(u5, u6);
        local v59 = 0;

        if Attribute4 then
            table.sort(MeshDecals, function(p60, p61) -- Line: 356
                local v62 = p60.Name:match("%d+") or 0;
                local v63 = p61.Name:match("%d+") or 0;

                return tonumber(v62) < tonumber(v63);
            end);
            local Decal = Instance.new("Decal");
            Decal.Parent = u23;
            table.insert(p7, Decal);

            if Attribute5 > 0 and Attribute8 ~= Attribute9 then
                table.insert(p7, u1.fromParams(u2.default_bezier, v10 + Attribute5, function(p64, p65) -- Line: 372
                    -- upvalues: Decal (copy), u2 (ref), Attribute8 (copy), Attribute9 (copy), Attribute21 (ref), u26 (ref)
                    Decal.Transparency = u2.lerp(Attribute8, Attribute9, p64);

                    return p65 * (Attribute21 or u26);
                end, u37));
            end;

            table.insert(p7, u1.fromParams(u2.default_bezier, v10, function(p66, p67) -- Line: 382
                -- upvalues: MeshDecals (copy), Decal (copy), Attribute5 (copy), u2 (ref), Attribute8 (copy), Attribute9 (copy), Attribute21 (ref), u26 (ref)
                local math_round_ret = math.round(#MeshDecals * p66);
                local v68 = MeshDecals[math.max(math_round_ret, 1)];
                Decal.Texture = v68.Texture;
                Decal.Color3 = v68.Color3;
                Decal.ZIndex = v68.ZIndex;

                if Attribute5 == 0 then
                    Decal.Transparency = u2.lerp(Attribute8, Attribute9, p66);
                    Decal.ZIndex = v68.ZIndex;
                end;

                return p67 * (Attribute21 or u26);
            end, u37));
        else
            for _, v in MeshDecals do
                local v69 = v58[v];
                local Attribute22 = u2.getAttribute(v, "Transparency_Start", Attribute8);
                local Attribute23 = u2.getAttribute(v, "Transparency_End", Attribute9);

                if Attribute22 == Attribute23 then
                    v.Transparency = Attribute22;
                else
                    local fromParams = u1.fromParams;
                    local Attribute24 = u2.getAttribute(v, "Transparency_Curve", u2.default_bezier);
                    table.insert(p7, fromParams(Attribute24, v10, function(p70, p71) -- Line: 413
                        -- upvalues: v (copy), u2 (ref), Attribute22 (copy), Attribute23 (copy), Attribute21 (ref), u26 (ref)
                        v.Transparency = u2.lerp(Attribute22, Attribute23, p70);

                        return p71 * (Attribute21 or u26);
                    end, u37));
                end;

                if v.Color3 ~= v69.Color3 then
                    local u72 = u3.fromSRGB(v.Color3);
                    local u73 = u3.fromSRGB(v69.Color3);
                    local fromParams = u1.fromParams;
                    local Attribute24 = u2.getAttribute(v, "Color_Curve", u2.default_bezier);
                    table.insert(p7, fromParams(Attribute24, v10, function(p74, p75) -- Line: 433
                        -- upvalues: v (copy), u3 (ref), u72 (copy), u73 (copy), Attribute21 (ref), u26 (ref)
                        v.Color3 = u3.toSRGB(u72:Lerp(u73, p74), true);

                        return p75 * (Attribute21 or u26);
                    end, u37));
                end;

                local v76 = v57[v];

                if v76 then
                    local Attribute24 = u2.getAttribute(v, "Flipbook_Change_Duration", v10);

                    if u2.getAttribute(v, "SyncDuration", false) then
                        Attribute24 = v10;
                    end;

                    if v59 < Attribute24 then
                        v59 = Attribute24;
                    end;

                    local v77 = false;
                    local u78;

                    if RunService:IsStudio() then
                        u78 = v;

                        for _, v2 in CollectionService:GetTags(v) do
                            if v2:match("^_local_flipbook_") then
                                v77 = true;
                                break;
                            end;
                        end;
                    else
                        u78 = v;
                    end;

                    local u79 = #v76;
                    local table_create_ret = table.create(u79);
                    local v80 = v77 and "rbxtemp://" or "rbxassetid://";

                    for i = 1, u79 do
                        table_create_ret[i] = v80 .. tostring(v76[i]);
                        local _ = i;
                    end;

                    local fromParams = u1.fromParams;
                    local Attribute25 = u2.getAttribute(u78, "Flipbook_Change_Curve", u2.linear_bezier);
                    table.insert(p7, fromParams(Attribute25, Attribute24, function(p81, p82) -- Line: 479
                        -- upvalues: u79 (copy), u78 (copy), table_create_ret (copy), Attribute21 (ref), u26 (ref)
                        local math_round_ret = math.round(u79 * p81);
                        u78.Texture = table_create_ret[math.max(math_round_ret, 1)];

                        return p82 * (Attribute21 or u26);
                    end, u37));
                end;
            end;
        end;

        u1.timer(math.max(v10, v59) + Attribute5, function(p83, p84) -- Line: 492
            -- upvalues: Attribute21 (ref), u26 (ref), u37 (ref), u5 (copy)
            local v85 = Attribute21 or u26;
            u26 = v85;

            if v85 > 0 then
                return p83 * v85;
            end;

            if p84 > 0 then
                local v86;

                if u37 then
                    v86 = u37.Connected;
                else
                    v86 = u5:GetAttribute("SpeedTweening");
                end;

                if v86 then
                    return p83 * v85;
                end;
            end;

            return nil;
        end, u37, p7);
        u4.all(v36):await();

        if EmitOnFinish then
            EmitOnFinish = EmitOnFinish:GetChildren();
        end;

        if EmitOnFinish and #EmitOnFinish ~= 0 then
            for _, v in EmitOnFinish do
                v.Parent = u23;
            end;

            shared.vfx.emit(table.unpack(EmitOnFinish)).Finished:await();
        end;
    end
};