modifier_centaur_immortal_custom_3 = class({})
function modifier_centaur_immortal_custom_3:IsHidden() return true end
function modifier_centaur_immortal_custom_3:IsPurgable() return false end
function modifier_centaur_immortal_custom_3:IsPurgeException() return false end
function modifier_centaur_immortal_custom_3:RemoveOnDeath() return false end
function modifier_centaur_immortal_custom_3:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS, 
    }
end

function modifier_centaur_immortal_custom_3:GetActivityTranslationModifiers()
    return "fur"
end