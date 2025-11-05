modifier_weapon_sindur_sensei_offhand_custom = class({})
function modifier_weapon_sindur_sensei_offhand_custom:IsHidden() return true end
function modifier_weapon_sindur_sensei_offhand_custom:IsPurgable() return false end
function modifier_weapon_sindur_sensei_offhand_custom:IsPurgeException() return false end
function modifier_weapon_sindur_sensei_offhand_custom:RemoveOnDeath() return false end
function modifier_weapon_sindur_sensei_offhand_custom:OnCreated()
    self.parent = self:GetParent()
end
function modifier_weapon_sindur_sensei_offhand_custom:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
        MODIFIER_PROPERTY_TRANSLATE_ATTACK_SOUND,
    }
end
function modifier_weapon_sindur_sensei_offhand_custom:GetActivityTranslationModifiers()
    return "ti9"
end
function modifier_weapon_sindur_sensei_offhand_custom:GetAttackSound()
    return "Hero_EmberSpirit.Attack.TI9"
end