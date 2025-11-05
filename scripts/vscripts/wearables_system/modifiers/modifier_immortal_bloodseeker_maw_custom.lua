modifier_immortal_bloodseeker_maw_custom = class({})
function modifier_immortal_bloodseeker_maw_custom:IsHidden() return true end
function modifier_immortal_bloodseeker_maw_custom:IsPurgable() return false end
function modifier_immortal_bloodseeker_maw_custom:IsPurgeException() return false end
function modifier_immortal_bloodseeker_maw_custom:RemoveOnDeath() return false end
function modifier_immortal_bloodseeker_maw_custom:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS
    }
end
function modifier_immortal_bloodseeker_maw_custom:GetActivityTranslationModifiers()
    return "ti7"
end