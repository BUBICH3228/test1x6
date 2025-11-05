LinkLuaModifier( "modifier_crystal_maiden_blueheart_custom", "abilities/crystal_maiden/crystal_maiden_innate_custom", LUA_MODIFIER_MOTION_NONE )

crystal_maiden_innate_custom = class({})

function crystal_maiden_innate_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end 
return "modifier_crystal_maiden_blueheart_custom"
end

function crystal_maiden_innate_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "soundfile", "soundevents/npc_dota_hero_crystal_maiden.vsndevts", context )
PrecacheResource( "soundfile", "soundevents/vo_custom/crystal_maiden_vo_custom.vsndevts", context ) 
end

modifier_crystal_maiden_blueheart_custom = class(mod_hidden)
function modifier_crystal_maiden_blueheart_custom:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.parent:AddPercentStat({int = self.ability:GetSpecialValueFor("int")/100}, self)
self.mana = self.ability:GetSpecialValueFor("mana")
end

function modifier_crystal_maiden_blueheart_custom:DeclareFunctions()
return
{
    MODIFIER_PROPERTY_MANA_REGEN_TOTAL_PERCENTAGE
}
end

function modifier_crystal_maiden_blueheart_custom:GetModifierTotalPercentageManaRegen()
return self.mana
end

function modifier_crystal_maiden_blueheart_custom:GetModifierSpellAmplify_Percentage()
return self.damage*(self.parent:GetIntellect(false)/self.int)
end
