modifier_witch_doctor_ti8_bonkers = class({})
function modifier_witch_doctor_ti8_bonkers:IsHidden() return true end
function modifier_witch_doctor_ti8_bonkers:IsPurgable() return false end
function modifier_witch_doctor_ti8_bonkers:IsPurgeException() return false end
function modifier_witch_doctor_ti8_bonkers:RemoveOnDeath() return false end
function modifier_witch_doctor_ti8_bonkers:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
    }
end
function modifier_witch_doctor_ti8_bonkers:GetActivityTranslationModifiers()
    return "bonkers_the_mad"
end
function modifier_witch_doctor_ti8_bonkers:OnCreated()
    if not IsServer() then return end
    self.original_offset = self:GetParent():GetBaseHealthBarOffset()
    self:GetParent():SetHealthBarOffsetOverride(200)
end
function modifier_witch_doctor_ti8_bonkers:OnDestroy()
    if not IsServer() then return end
    self:GetParent():SetHealthBarOffsetOverride(self.original_offset)
end