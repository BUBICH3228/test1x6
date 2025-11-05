modifier_witch_doctor_bonkers_the_mad = class({})
function modifier_witch_doctor_bonkers_the_mad:IsHidden() return true end
function modifier_witch_doctor_bonkers_the_mad:IsPurgable() return false end
function modifier_witch_doctor_bonkers_the_mad:IsPurgeException() return false end
function modifier_witch_doctor_bonkers_the_mad:RemoveOnDeath() return false end
function modifier_witch_doctor_bonkers_the_mad:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
    }
end
function modifier_witch_doctor_bonkers_the_mad:GetActivityTranslationModifiers()
    return "bonkers_the_mad"
end
function modifier_witch_doctor_bonkers_the_mad:OnCreated()
    if not IsServer() then return end
    self.original_offset = self:GetParent():GetBaseHealthBarOffset()
    self:GetParent():SetHealthBarOffsetOverride(200)
end
function modifier_witch_doctor_bonkers_the_mad:OnDestroy()
    if not IsServer() then return end
    self:GetParent():SetHealthBarOffsetOverride(self.original_offset)
end