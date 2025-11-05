modifier_immortal_bloodseeker_heart_custom = class({})
function modifier_immortal_bloodseeker_heart_custom:IsHidden() return true end
function modifier_immortal_bloodseeker_heart_custom:IsPurgable() return false end
function modifier_immortal_bloodseeker_heart_custom:IsPurgeException() return false end
function modifier_immortal_bloodseeker_heart_custom:RemoveOnDeath() return false end
function modifier_immortal_bloodseeker_heart_custom:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS
    }
end
function modifier_immortal_bloodseeker_heart_custom:GetActivityTranslationModifiers()
    return "2024_crownfall"
end