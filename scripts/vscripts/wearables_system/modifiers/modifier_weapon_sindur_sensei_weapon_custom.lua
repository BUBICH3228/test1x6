modifier_weapon_sindur_sensei_weapon_custom = class({})
function modifier_weapon_sindur_sensei_weapon_custom:IsHidden() return true end
function modifier_weapon_sindur_sensei_weapon_custom:IsPurgable() return false end
function modifier_weapon_sindur_sensei_weapon_custom:IsPurgeException() return false end
function modifier_weapon_sindur_sensei_weapon_custom:RemoveOnDeath() return false end
function modifier_weapon_sindur_sensei_weapon_custom:OnCreated()
    self.parent = self:GetParent()
end
function modifier_weapon_sindur_sensei_weapon_custom:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
        MODIFIER_PROPERTY_TRANSLATE_ATTACK_SOUND
    }
end
function modifier_weapon_sindur_sensei_weapon_custom:GetActivityTranslationModifiers()
    return "ti9"
end
function modifier_weapon_sindur_sensei_weapon_custom:GetAttackSound()
    return "Hero_EmberSpirit.Attack.TI9"
end