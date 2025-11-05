modifier_centaur_immortal_custom_9 = class({})
function modifier_centaur_immortal_custom_9:IsHidden() return true end
function modifier_centaur_immortal_custom_9:IsPurgable() return false end
function modifier_centaur_immortal_custom_9:IsPurgeException() return false end
function modifier_centaur_immortal_custom_9:RemoveOnDeath() return false end
function modifier_centaur_immortal_custom_9:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS, 
    }
end

function modifier_centaur_immortal_custom_9:GetActivityTranslationModifiers()
    return "crownfall"
end