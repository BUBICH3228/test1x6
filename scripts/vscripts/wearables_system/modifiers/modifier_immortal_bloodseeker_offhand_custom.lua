modifier_immortal_bloodseeker_offhand_custom = class({})
function modifier_immortal_bloodseeker_offhand_custom:IsHidden() return true end
function modifier_immortal_bloodseeker_offhand_custom:IsPurgable() return false end
function modifier_immortal_bloodseeker_offhand_custom:IsPurgeException() return false end
function modifier_immortal_bloodseeker_offhand_custom:RemoveOnDeath() return false end
function modifier_immortal_bloodseeker_offhand_custom:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS
    }
end
function modifier_immortal_bloodseeker_offhand_custom:GetActivityTranslationModifiers()
    return "eztzhok_off"
end