modifier_queenofpain_ti_8_weapon_custom_purple = class({})
function modifier_queenofpain_ti_8_weapon_custom_purple:IsHidden() return true end
function modifier_queenofpain_ti_8_weapon_custom_purple:IsPurgable() return false end
function modifier_queenofpain_ti_8_weapon_custom_purple:IsPurgeException() return false end
function modifier_queenofpain_ti_8_weapon_custom_purple:RemoveOnDeath() return false end
function modifier_queenofpain_ti_8_weapon_custom_purple:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
        MODIFIER_PROPERTY_PROJECTILE_NAME
    }
end
function modifier_queenofpain_ti_8_weapon_custom_purple:GetActivityTranslationModifiers()
    return "ti8"
end
function modifier_queenofpain_ti_8_weapon_custom_purple:GetModifierProjectileName()
    return "particles/econ/items/queen_of_pain/qop_ti8_immortal/qop_ti8_base_attack_purple.vpcf"
end