-- ModuleScript: Shake
-- Path: ReplicatedStorage/Resources/DomainExpansionV2/Modules/TextEffects/Shake

-- Decompiled with Potassium's decompiler.

return function(p1: userdata, p2: number, p3: any, p4: any) -- Line: 1
    local v5 = p3.Intensity or 1;
    local UDim2_fromOffset_ret = UDim2.fromOffset(math.random(-v5, v5) * (1 - p2), math.random(-v5, v5) * (1 - p2));
    p1.Position = p4.StartPos + UDim2_fromOffset_ret;
end;