modifier_centaur_immortal_custom_1 = class({})
function modifier_centaur_immortal_custom_1:IsHidden() return true end
function modifier_centaur_immortal_custom_1:IsPurgable() return false end
function modifier_centaur_immortal_custom_1:IsPurgeException() return false end
function modifier_centaur_immortal_custom_1:RemoveOnDeath() return false end
function modifier_centaur_immortal_custom_1:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS, 
    }
end

function modifier_centaur_immortal_custom_1:GetActivityTranslationModifiers()
    if self:GetParent():HasModifier("modifier_centaur_hoof_stomp_custom_charge") then return end
    return "ti9_weapon"
end