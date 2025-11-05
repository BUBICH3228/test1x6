LinkLuaModifier("modifier_item_assault_custom", "abilities/items/item_assault_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_item_assault_custom_aura", "abilities/items/item_assault_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_item_assault_custom_aura_enemy", "abilities/items/item_assault_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_item_assault_custom_thinker_aura_enemy", "abilities/items/item_assault_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_item_assault_custom_buff", "abilities/items/item_assault_custom", LUA_MODIFIER_MOTION_NONE)

item_assault_custom = class({})

function item_assault_custom:GetIntrinsicModifierName()
return "modifier_item_assault_custom"
end

function item_assault_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle","particles/bristleback/armor_buff.vpcf", context )
end

modifier_item_assault_custom = class(mod_hidden)
function modifier_item_assault_custom:RemoveOnDeath() return false end
function modifier_item_assault_custom:OnCreated()

self.parent = self:GetParent()
self.ability = self:GetAbility()

self.bonus_attack_speed = self.ability:GetSpecialValueFor("bonus_attack_speed")
self.bonus_armor = self.ability:GetSpecialValueFor("bonus_armor")
self.radius = self.ability:GetSpecialValueFor("AbilityCastRange")
self.timer_count = 0
self.interval = 1

if not IsServer() then return end
--self:OnIntervalThink()
self:StartIntervalThink(self.interval)
end

function modifier_item_assault_custom:OnDestroy()
if not IsServer() then return end
if not IsValid(self.mod) then return end
self.mod:Destroy()
end

function modifier_item_assault_custom:OnIntervalThink()
if not IsServer() then return end

self.mod = self.parent:AddNewModifier(self.parent, self.ability, "modifier_item_assault_custom_thinker_aura_enemy", {})
if IsValid(self.mod) then
	self:StartIntervalThink(-1)
end

end

function modifier_item_assault_custom:DeclareFunctions()
return 
{
	MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT,
	MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS,
}
end

function modifier_item_assault_custom:GetModifierAttackSpeedBonus_Constant()
return self.bonus_attack_speed
end

function modifier_item_assault_custom:GetModifierPhysicalArmorBonus()
return self.bonus_armor
end

function modifier_item_assault_custom:GetAuraRadius() return self.radius end
function modifier_item_assault_custom:GetAuraSearchFlags() return  DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE + DOTA_UNIT_TARGET_FLAG_INVULNERABLE + DOTA_UNIT_TARGET_FLAG_OUT_OF_WORLD end
function modifier_item_assault_custom:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_FRIENDLY end
function modifier_item_assault_custom:GetAuraSearchType() return DOTA_UNIT_TARGET_HERO + DOTA_UNIT_TARGET_BASIC end
function modifier_item_assault_custom:GetModifierAura() return "modifier_item_assault_custom_aura" end
function modifier_item_assault_custom:IsAura() 
if not IsServer() then return end
return IsValid(self.parent) and self.parent:IsRealHero() and not self.parent:IsTempestDouble()
end


modifier_item_assault_custom_thinker_aura_enemy = class(mod_hidden)
function modifier_item_assault_custom_thinker_aura_enemy:RemoveOnDeath()	return false end
function modifier_item_assault_custom_thinker_aura_enemy:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.radius = self.ability:GetSpecialValueFor("AbilityCastRange")
end
function modifier_item_assault_custom_thinker_aura_enemy:GetAuraRadius() return self.radius end
function modifier_item_assault_custom_thinker_aura_enemy:GetAuraSearchFlags() return DOTA_UNIT_TARGET_FLAG_MAGIC_IMMUNE_ENEMIES + DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE + DOTA_UNIT_TARGET_FLAG_INVULNERABLE end
function modifier_item_assault_custom_thinker_aura_enemy:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_ENEMY end
function modifier_item_assault_custom_thinker_aura_enemy:GetAuraSearchType() return DOTA_UNIT_TARGET_HERO + DOTA_UNIT_TARGET_BASIC end
function modifier_item_assault_custom_thinker_aura_enemy:GetModifierAura() return "modifier_item_assault_custom_aura_enemy" end
function modifier_item_assault_custom_thinker_aura_enemy:IsAura() 
if not IsServer() then return end
return IsValid(self.parent) and self.parent:IsRealHero() and not self.parent:IsTempestDouble()
end



modifier_item_assault_custom_aura = class(mod_visible)
function modifier_item_assault_custom_aura:IsHidden() return false end
function modifier_item_assault_custom_aura:IsPurgable() return false end
function modifier_item_assault_custom_aura:OnCreated()
self.caster = self:GetCaster()
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.aura_positive_armor = self.ability:GetSpecialValueFor("aura_positive_armor")
self.aura_attack_speed = self.ability:GetSpecialValueFor("aura_attack_speed")

self.bonus_aura_armor = self.ability:GetSpecialValueFor("bonus_aura_armor")
self.bonus_aura_speed = self.ability:GetSpecialValueFor("bonus_aura_speed")
end

function modifier_item_assault_custom_aura:DeclareFunctions()
return 
{
	MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS,
	MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT
}
end

function modifier_item_assault_custom_aura:GetModifierPhysicalArmorBonus()
return self.aura_positive_armor + self.caster:GetUpgradeStack("modifier_item_assault_custom_aura")*self.bonus_aura_armor
end

function modifier_item_assault_custom_aura:GetModifierAttackSpeedBonus_Constant()
return self.aura_attack_speed + self.caster:GetUpgradeStack("modifier_item_assault_custom_aura")*self.bonus_aura_speed
end




modifier_item_assault_custom_aura_enemy = class(mod_visible)
function modifier_item_assault_custom_aura_enemy:IsHidden() return false end
function modifier_item_assault_custom_aura_enemy:IsPurgable() return false end
function modifier_item_assault_custom_aura_enemy:OnCreated()
self.caster = self:GetCaster()
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.aura_negative_armor = self.ability:GetSpecialValueFor("aura_negative_armor")
self.radius = self.ability:GetSpecialValueFor("AbilityCastRange")
self.timer = self.ability:GetSpecialValueFor("timer")

if not IsServer() then return end
if not self.parent:IsRealHero() then return end

self.interval = 0.5
self:OnIntervalThink()
self:StartIntervalThink(self.interval)
end

function modifier_item_assault_custom_aura_enemy:OnIntervalThink()
if not IsServer() then return end

if IsValid(self.caster) and (self.caster:GetAbsOrigin() - self.parent:GetAbsOrigin()):Length2D() <= self.radius then
	self.caster:AddNewModifier(self.caster, self.ability, "modifier_item_assault_custom_buff", {duration = self.timer, target = self.parent:entindex()})
end

end

function modifier_item_assault_custom_aura_enemy:DeclareFunctions()
return 
{
	MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS,
}
end

function modifier_item_assault_custom_aura_enemy:GetModifierPhysicalArmorBonus()
return self.aura_negative_armor
end



modifier_item_assault_custom_buff = class(mod_hidden)
function modifier_item_assault_custom_buff:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.bonus_max = self.ability:GetSpecialValueFor("bonus_max")
self.radius = self.ability:GetSpecialValueFor("AbilityCastRange")
if not IsServer() then return end
self:UpdateTarget(table.target)
self:StartIntervalThink(1)
end

function modifier_item_assault_custom_buff:OnRefresh(table)
if not IsServer() then return end
self:UpdateTarget(table.target)
end

function modifier_item_assault_custom_buff:UpdateTarget(index)
if not IsServer() then return end
if IsValid(self.target) then return end

self.target = EntIndexToHScript(index)
end

function modifier_item_assault_custom_buff:OnIntervalThink()
if not IsServer() then return end

if not self.target or not IsValid(self.target) or not self.target:IsAlive() or (self.target:GetAbsOrigin() - self.parent:GetAbsOrigin()):Length2D() > self.radius then
	self.target = nil
	return
end

if self:GetStackCount() >= self.bonus_max then return end
self:IncrementStackCount()
if self:GetStackCount() >= self.bonus_max and not self.particle then
	self.parent:EmitSound("BB.Back_shield")
	self.particle = self.parent:GenericParticle("particles/bristleback/armor_buff.vpcf", self)
end

end

function modifier_item_assault_custom_buff:OnStackCountChanged(iStackCount)
if not IsServer() then return end
local mod = self.parent:FindModifierByName("modifier_item_assault_custom_aura")
if mod then
	mod:SetStackCount(self:GetStackCount())
end

end

function modifier_item_assault_custom_buff:OnDestroy()
if not IsServer() then return end
local mod = self.parent:FindModifierByName("modifier_item_assault_custom_aura")
if mod then
	mod:SetStackCount(0)
end

end