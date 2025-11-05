modifier_witch_doctor_head_ti8_immortal = class({})
function modifier_witch_doctor_head_ti8_immortal:IsHidden() return true end
function modifier_witch_doctor_head_ti8_immortal:IsPurgable() return false end
function modifier_witch_doctor_head_ti8_immortal:IsPurgeException() return false end
function modifier_witch_doctor_head_ti8_immortal:RemoveOnDeath() return false end
function modifier_witch_doctor_head_ti8_immortal:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
    }
end
function modifier_witch_doctor_head_ti8_immortal:GetActivityTranslationModifiers()
    return "bonkers_the_mad"
end
function modifier_witch_doctor_head_ti8_immortal:OnCreated()
    if not IsServer() then return end
    self.original_offset = self:GetParent():GetBaseHealthBarOffset()
    self:GetParent():SetHealthBarOffsetOverride(200)
end
function modifier_witch_doctor_head_ti8_immortal:OnDestroy()
    if not IsServer() then return end
    self:GetParent():SetHealthBarOffsetOverride(self.original_offset)
end