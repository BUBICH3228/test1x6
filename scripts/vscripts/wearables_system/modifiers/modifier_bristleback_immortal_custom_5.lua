modifier_bristleback_immortal_custom_5 = class({})
function modifier_bristleback_immortal_custom_5:IsHidden() return true end
function modifier_bristleback_immortal_custom_5:IsPurgable() return false end
function modifier_bristleback_immortal_custom_5:IsPurgeException() return false end
function modifier_bristleback_immortal_custom_5:RemoveOnDeath() return false end
function modifier_bristleback_immortal_custom_5:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS, 
    }
end

function modifier_bristleback_immortal_custom_5:GetActivityTranslationModifiers()
    return "bb_2022_arms"
end