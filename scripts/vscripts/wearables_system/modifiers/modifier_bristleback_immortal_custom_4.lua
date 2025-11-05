modifier_bristleback_immortal_custom_4 = class({})
function modifier_bristleback_immortal_custom_4:IsHidden() return true end
function modifier_bristleback_immortal_custom_4:IsPurgable() return false end
function modifier_bristleback_immortal_custom_4:IsPurgeException() return false end
function modifier_bristleback_immortal_custom_4:RemoveOnDeath() return false end
function modifier_bristleback_immortal_custom_4:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS, 
    }
end

function modifier_bristleback_immortal_custom_4:GetActivityTranslationModifiers()
    return "bb_2022"
end