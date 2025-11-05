LinkLuaModifier( "modifier_witch_doctor_voodoo_restoration_custom_tracker", "abilities/witch_doctor/witch_doctor_voodoo_restoration_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_voodoo_restoration_custom", "abilities/witch_doctor/witch_doctor_voodoo_restoration_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_voodoo_restoration_custom_aura", "abilities/witch_doctor/witch_doctor_voodoo_restoration_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_voodoo_restoration_custom_legendary", "abilities/witch_doctor/witch_doctor_voodoo_restoration_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_voodoo_restoration_custom_health", "abilities/witch_doctor/witch_doctor_voodoo_restoration_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_voodoo_restoration_custom_shield", "abilities/witch_doctor/witch_doctor_voodoo_restoration_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_voodoo_restoration_custom_shield_cd", "abilities/witch_doctor/witch_doctor_voodoo_restoration_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_voodoo_restoration_custom_hex_timer", "abilities/witch_doctor/witch_doctor_voodoo_restoration_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_voodoo_restoration_custom_hex", "abilities/witch_doctor/witch_doctor_voodoo_restoration_custom", LUA_MODIFIER_MOTION_NONE )

witch_doctor_voodoo_restoration_custom = class({})
witch_doctor_voodoo_restoration_custom.talents = {}

function witch_doctor_voodoo_restoration_custom:CreateTalent()
local caster = self:GetCaster()
if self:GetToggleState() then
	self:ToggleAbility()
end
caster:AddNewModifier(caster, self, "modifier_witch_doctor_voodoo_restoration_custom", {})
end

function witch_doctor_voodoo_restoration_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_witchdoctor/witchdoctor_voodoo_restoration.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/voodoo_legendary_delay.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/voodoo_legendary_damage.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/voodoo_shield.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/voodoo_stack.vpcf", context )
PrecacheResource( "model", "models/items/hex/sheep_hex/sheep_hex.vmdl", context )
end

function witch_doctor_voodoo_restoration_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
	self.init = true

	self.talents =
	{
		damage_inc = 0,
		heal_inc = 0,

		mana_bonus = 0,
		str_bonus = 0,

		armor_bonus = 0,
		move_bonus = 0,

		has_health = 0,
		health_bonus = 0,
		health_damage = 0,
		health_max = caster:GetTalentValue("modifier_witch_doctor_voodoo_3", "max", true),
		health_duration = caster:GetTalentValue("modifier_witch_doctor_voodoo_3", "duration", true),
		health_duration_creeps = caster:GetTalentValue("modifier_witch_doctor_voodoo_3", "duration_creeps", true),

		has_hex = 0,
		hex_duration = caster:GetTalentValue("modifier_witch_doctor_voodoo_4", "hex", true),
		hex_timer_duration = caster:GetTalentValue("modifier_witch_doctor_voodoo_4", "duration", true),
		hex_timer = caster:GetTalentValue("modifier_witch_doctor_voodoo_4", "timer", true),
		hex_timer_max = caster:GetTalentValue("modifier_witch_doctor_voodoo_4", "timer_max", true),
		hex_chance = caster:GetTalentValue("modifier_witch_doctor_voodoo_4", "chance", true),
		hex_timer_max = caster:GetTalentValue("modifier_witch_doctor_voodoo_4", "timer_max", true),
		hex_slow = caster:GetTalentValue("modifier_witch_doctor_voodoo_4", "slow", true),

		has_shield = 0,
		heal_bonus = 0,
		shield_health = caster:GetTalentValue("modifier_witch_doctor_hero_6", "health", true),
		shield_cd = caster:GetTalentValue("modifier_witch_doctor_hero_6", "talent_cd", true),
		shield_amount = caster:GetTalentValue("modifier_witch_doctor_hero_6", "shield", true)/100,
		shield_duration = caster:GetTalentValue("modifier_witch_doctor_hero_6", "duration", true),

		has_legendary = 0,
		legendary_cd = caster:GetTalentValue("modifier_witch_doctor_voodoo_7", "talent_cd", true),
		legendary_mana = caster:GetTalentValue("modifier_witch_doctor_voodoo_7", "mana", true)/100,
		legendary_delay = caster:GetTalentValue("modifier_witch_doctor_voodoo_7", "delay", true),
		legendary_damage = caster:GetTalentValue("modifier_witch_doctor_voodoo_7", "damage", true)/100,
		legendary_heal = caster:GetTalentValue("modifier_witch_doctor_voodoo_7", "heal", true)/100,
		legendary_radius = caster:GetTalentValue("modifier_witch_doctor_voodoo_7", "radius", true),
		legendary_passive = caster:GetTalentValue("modifier_witch_doctor_voodoo_7", "passive", true)/100,
		legendary_mana_return = caster:GetTalentValue("modifier_witch_doctor_voodoo_7", "mana_return", true)/100,

		has_maledict_legendary = 0,
	}
end

if name == "modifier_witch_doctor_voodoo_1" or caster:HasTalent("modifier_witch_doctor_voodoo_1") then
 	self.talents.damage_inc = caster:GetTalentValue("modifier_witch_doctor_voodoo_1", "damage")/100
 	self.talents.heal_inc = caster:GetTalentValue("modifier_witch_doctor_voodoo_1", "heal")/100
end

if name == "modifier_witch_doctor_voodoo_2" or caster:HasTalent("modifier_witch_doctor_voodoo_2") then
 	self.talents.mana_bonus = caster:GetTalentValue("modifier_witch_doctor_voodoo_2", "mana")/100
 	self.talents.str_bonus = caster:GetTalentValue("modifier_witch_doctor_voodoo_2", "str")
 	if IsServer() then
 		caster:CalculateStatBonus(true)
 		caster:AddDamageEvent_out(self.tracker, true)
 	end
end
	
if name == "modifier_witch_doctor_hero_2" or caster:HasTalent("modifier_witch_doctor_hero_2") then
 	self.talents.armor_bonus = caster:GetTalentValue("modifier_witch_doctor_hero_2", "armor")
 	self.talents.move_bonus = caster:GetTalentValue("modifier_witch_doctor_hero_2", "move")
end

if name == "modifier_witch_doctor_voodoo_3" or caster:HasTalent("modifier_witch_doctor_voodoo_3") then
	self.talents.has_health = 1
 	self.talents.health_bonus = caster:GetTalentValue("modifier_witch_doctor_voodoo_3", "health")/self.talents.health_max
 	self.talents.health_damage = caster:GetTalentValue("modifier_witch_doctor_voodoo_3", "damage")/self.talents.health_max
end

if name == "modifier_witch_doctor_voodoo_4" or caster:HasTalent("modifier_witch_doctor_voodoo_4") then
 	self.talents.has_hex = 1
end

if name == "modifier_witch_doctor_hero_6" or caster:HasTalent("modifier_witch_doctor_hero_6") then
	self.talents.has_shield = 1
 	self.talents.heal_bonus = caster:GetTalentValue("modifier_witch_doctor_hero_6", "heal_amp")
end

if name == "modifier_witch_doctor_voodoo_7" or caster:HasTalent("modifier_witch_doctor_voodoo_7") then
 	self.talents.has_legendary = 1
end

if name == "modifier_witch_doctor_maledict_7" or caster:HasTalent("modifier_witch_doctor_maledict_7") then
 	self.talents.has_maledict_legendary = 1
end

end

function witch_doctor_voodoo_restoration_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_witch_doctor_voodoo_restoration_custom_tracker"
end

function witch_doctor_voodoo_restoration_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_witch_doctor_weapon_immortal_1") then
  return "witch_doctor/ti10_immortal_weapon/witch_doctor_voodoo_restoration_immortal_ti10"
end
if self:GetCaster():HasModifier("modifier_witch_doctor_weapon_immortal_2") then
  return "witch_doctor/ti10_immortal_weapon/witch_doctor_voodoo_restoration_immortal_ti10_gold"
end
if self:GetCaster():HasModifier("modifier_witch_doctor_weapon_immortal_3") then
  return "witch_doctor/ti10_immortal_weapon/witch_doctor_crimson_voodoo_restoration_immortal_ti10"
end
return "witch_doctor_voodoo_restoration"
end

function witch_doctor_voodoo_restoration_custom:GetBehavior()
local base = self.talents.has_legendary == 1 and DOTA_ABILITY_BEHAVIOR_NO_TARGET or DOTA_ABILITY_BEHAVIOR_TOGGLE
return base + DOTA_ABILITY_BEHAVIOR_IMMEDIATE + DOTA_ABILITY_BEHAVIOR_IGNORE_CHANNEL
end

function witch_doctor_voodoo_restoration_custom:GetCooldown()
if self.talents.has_legendary == 0 then return end
return (self.talents.legendary_cd and self.talents.legendary_cd or 0)
end

function witch_doctor_voodoo_restoration_custom:GetManaCost(level)
if self.talents.has_legendary == 0 then 
	return self.mana_pct and (self.mana_per_second + self.mana_pct*self:GetCaster():GetMaxMana()) or 0 
end
return (self.talents.legendary_mana and self:GetCaster():GetMaxMana()*self.talents.legendary_mana or 0)
end

function witch_doctor_voodoo_restoration_custom:GetCastRange(vector, hTarget)
return (self.radius and self.radius or 0) - self:GetCaster():GetCastRangeBonus()
end

function witch_doctor_voodoo_restoration_custom:GetDamage(passive)
local result = self.damage + self:GetCaster():GetMaxHealth()*self.talents.damage_inc
if passive and self.talents.has_legendary == 1 then
	result = result*(1 + self.talents.legendary_passive)
end
return result
end

function witch_doctor_voodoo_restoration_custom:GetHeal(passive)
local result = self.heal + self:GetCaster():GetMaxHealth()*self.talents.heal_inc
if passive and self.talents.has_legendary == 1 then
	result = result*(1 + self.talents.legendary_passive)
end
return result
end

function witch_doctor_voodoo_restoration_custom:OnSpellStart()
local caster = self:GetCaster()
caster:StartGesture(ACT_DOTA_CAST_ABILITY_3_END)
caster:EmitSound("WD.Voodoo_legendary_cast")
caster:EmitSound("WD.Voodoo_legendary_cast2")
caster:AddNewModifier(caster, self, "modifier_witch_doctor_voodoo_restoration_custom_legendary", {duration = self.talents.legendary_delay})
end

function witch_doctor_voodoo_restoration_custom:OnToggle()
if self.talents.has_legendary == 1 then return end

local caster = self:GetCaster()
local mod = caster:FindModifierByName("modifier_witch_doctor_voodoo_restoration_custom")

if mod and not self:GetToggleState() then
	mod:Destroy()
elseif not mod and self:GetToggleState() then
	caster:AddNewModifier(caster, self, "modifier_witch_doctor_voodoo_restoration_custom", {})
end

end


modifier_witch_doctor_voodoo_restoration_custom = class(mod_hidden)
function modifier_witch_doctor_voodoo_restoration_custom:RemoveOnDeath() return false end
function modifier_witch_doctor_voodoo_restoration_custom:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.interval = self.ability.heal_interval
self.radius = self.ability.radius

if not IsServer() then return end
self.health_count = 0

local visual_radius = self.radius*0.9

local pfx_name = "particles/units/heroes/hero_witchdoctor/witchdoctor_voodoo_restoration.vpcf"
if self:GetCaster():HasModifier("modifier_witch_doctor_weapon_immortal_1") then
  pfx_name = "particles/econ/items/witch_doctor/wd_ti10_immortal_weapon/wd_ti10_immortal_voodoo.vpcf"
elseif self:GetCaster():HasModifier("modifier_witch_doctor_weapon_immortal_2") then
  pfx_name = "particles/econ/items/witch_doctor/wd_ti10_immortal_weapon_gold/wd_ti10_immortal_voodoo_gold.vpcf"
elseif self:GetCaster():HasModifier("modifier_witch_doctor_weapon_immortal_3") then
  pfx_name = "particles/econ/items/witch_doctor/wd_ti10_immortal_weapon/wd_ti10_immortal_voodoo_crimson.vpcf"
end
    
local mainParticle = ParticleManager:CreateParticle(pfx_name, PATTACH_POINT_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(mainParticle, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControl(mainParticle, 1, Vector( visual_radius, visual_radius, visual_radius ) )
ParticleManager:SetParticleControlEnt(mainParticle, 2, self.parent, PATTACH_POINT_FOLLOW, "attach_staff", self.parent:GetAbsOrigin(), true)
self:AddParticle(mainParticle, false, false, -1, true, false)

self.parent:EmitSound("Hero_WitchDoctor.Voodoo_Restoration")
self.parent:EmitSound("Hero_WitchDoctor.Voodoo_Restoration.Loop")

self:StartIntervalThink(self.interval)
end

function modifier_witch_doctor_voodoo_restoration_custom:OnIntervalThink()
if not IsServer() then return end
if not self.parent:IsAlive() then return end

if self.ability.talents.has_shield == 1 and self.parent:GetHealthPercent() <= self.ability.talents.shield_health 
	and not self.parent:PassivesDisabled() and not self.parent:HasModifier("modifier_witch_doctor_voodoo_restoration_custom_shield")
	and not self.parent:HasModifier("modifier_witch_doctor_voodoo_restoration_custom_shield_cd") then 

	self.parent:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_voodoo_restoration_custom_shield", {duration = self.ability.talents.shield_duration})
end

if self.ability.talents.has_health == 1 then
	self.health_count = self.health_count + self.interval
	if self.health_count >= 0.98 then
		self.health_count = 0
		local targets = self.parent:FindTargets(self.radius)
		local hit_type = 0
		for _,target in pairs(targets) do
			if target:IsHero() then
				hit_type = 2
			end
			if target:IsCreep() and hit_type <= 1 then
				hit_type = 1
			end
		end
		if hit_type ~= 0 then
			local duration = hit_type == 2 and self.ability.talents.health_duration or self.ability.talents.health_duration_creeps
			local mod = self.parent:FindModifierByName("modifier_witch_doctor_voodoo_restoration_custom_health")
			if mod then
				duration = math.max(mod:GetRemainingTime(), duration)
			end
			self.parent:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_voodoo_restoration_custom_health", {duration = duration})
		end
	end
end

if self.ability.talents.has_legendary == 1 then return end
local mana = self.ability:GetEffectiveManaCost(self.ability:GetLevel())*self.interval

if self.parent:GetMana() < mana then
  if self.ability:GetToggleState() then
    self.ability:ToggleAbility()
  end
  return
end

self.parent:Script_ReduceMana(mana, self.ability) 
end

function modifier_witch_doctor_voodoo_restoration_custom:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS,
	MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT
}
end

function modifier_witch_doctor_voodoo_restoration_custom:GetModifierMoveSpeedBonus_Constant()
return self.ability.talents.move_bonus
end

function modifier_witch_doctor_voodoo_restoration_custom:GetModifierPhysicalArmorBonus()
return self.ability.talents.armor_bonus
end

function modifier_witch_doctor_voodoo_restoration_custom:OnDestroy()
if not IsServer() then return end
self.parent:RemoveModifierByName("modifier_witch_doctor_voodoo_restoration_custom_shield")
self.parent:EmitSound("Hero_WitchDoctor.Voodoo_Restoration.Off")
self.parent:StopSound("Hero_WitchDoctor.Voodoo_Restoration.Loop")
end

function modifier_witch_doctor_voodoo_restoration_custom:IsAura() return true end
function modifier_witch_doctor_voodoo_restoration_custom:GetAuraDuration() return 0.2 end
function modifier_witch_doctor_voodoo_restoration_custom:GetAuraRadius() return self.radius end
function modifier_witch_doctor_voodoo_restoration_custom:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_BOTH end
function modifier_witch_doctor_voodoo_restoration_custom:GetAuraSearchType() return DOTA_UNIT_TARGET_BASIC + DOTA_UNIT_TARGET_HERO end
function modifier_witch_doctor_voodoo_restoration_custom:GetModifierAura() return "modifier_witch_doctor_voodoo_restoration_custom_aura" end


modifier_witch_doctor_voodoo_restoration_custom_aura = class(mod_visible)
function modifier_witch_doctor_voodoo_restoration_custom_aura:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.interval = self.ability.heal_interval
self.is_enemy = self.parent:GetTeamNumber() ~= self.caster:GetTeamNumber()

self.slow = (self.is_enemy and self.ability.talents.has_hex == 1) and self.ability.talents.hex_slow or 0

if not IsServer() then return end
self.damageTable = {attacker = self.caster, victim = self.parent, ability = self.ability, damage_type = DAMAGE_TYPE_MAGICAL}
self:StartIntervalThink(self.interval)
end

function modifier_witch_doctor_voodoo_restoration_custom_aura:OnIntervalThink()
if not IsServer() then return end

if self.is_enemy then
	local damage = self.ability:GetDamage(true)*self.interval
	self.damageTable.damage = damage
	DoDamage(self.damageTable)

	if self.ability.talents.has_hex == 1 and self.parent:IsHero() and not self.parent:HasModifier("modifier_witch_doctor_voodoo_restoration_custom_hex") then
		self.parent:AddNewModifier(self.caster, self.ability, "modifier_witch_doctor_voodoo_restoration_custom_hex_timer", {interval = self.interval, duration = self.ability.talents.hex_timer_duration})
	end
else
	local heal = self.ability:GetHeal(true)*self.interval
	local real_heal = self.parent:GenericHeal(heal, self.ability, false, "")

	if self.parent:GetQuest() == "WitchDoctor.Quest_6" and real_heal > 0 then
		self.parent:UpdateQuest(real_heal)
	end

	local mod = self.parent:FindModifierByName("modifier_witch_doctor_voodoo_restoration_custom_shield")
	if mod then
		mod:AddShield(heal)
	end
end

end

function modifier_witch_doctor_voodoo_restoration_custom_aura:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_witch_doctor_voodoo_restoration_custom_aura:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end

function modifier_witch_doctor_voodoo_restoration_custom_aura:StatusEffectPriority() return MODIFIER_PRIORITY_NORMAL end
function modifier_witch_doctor_voodoo_restoration_custom_aura:GetStatusEffectName()
if not self.is_enemy then return end
return "particles/status_fx/status_effect_enchantress_shard_debuff.vpcf" 
end


modifier_witch_doctor_voodoo_restoration_custom_tracker = class(mod_hidden)
function modifier_witch_doctor_voodoo_restoration_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.mana_per_second = self.ability:GetSpecialValueFor("mana_per_second")
self.ability.mana_pct = self.ability:GetSpecialValueFor("mana_pct")/100
self.ability.radius = self.ability:GetSpecialValueFor("radius")
self.ability.heal = self.ability:GetSpecialValueFor("heal")
self.ability.heal_interval = self.ability:GetSpecialValueFor("heal_interval")
self.ability.damage = self.ability:GetSpecialValueFor("damage")
end

function modifier_witch_doctor_voodoo_restoration_custom_tracker:OnRefresh()
self.ability.mana_per_second = self.ability:GetSpecialValueFor("mana_per_second")
self.ability.radius = self.ability:GetSpecialValueFor("radius")
self.ability.heal = self.ability:GetSpecialValueFor("heal")
self.ability.damage = self.ability:GetSpecialValueFor("damage")

if not IsServer() then return end
if self.ability.talents.has_legendary == 0 then return end
self.parent:RemoveModifierByName("modifier_witch_doctor_voodoo_restoration_custom")
self.parent:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_voodoo_restoration_custom", {})
end

function modifier_witch_doctor_voodoo_restoration_custom_tracker:DamageEvent_out(params)
if not IsServer() then return end
if params.attacker:FindOwner() ~= self.parent then return end
local result = self.parent:CheckLifesteal(params, nil, true)
if not result then return end
local mana = params.damage*self.ability.talents.mana_bonus*result
self.parent:GiveMana(mana)
end

function modifier_witch_doctor_voodoo_restoration_custom_tracker:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_STATS_STRENGTH_BONUS,
  MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET,
  MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE,
}
end

function modifier_witch_doctor_voodoo_restoration_custom_tracker:GetModifierBonusStats_Strength()
return self.ability.talents.str_bonus
end

function modifier_witch_doctor_voodoo_restoration_custom_tracker:GetModifierLifestealRegenAmplify_Percentage() 
return self.ability.talents.heal_bonus
end

function modifier_witch_doctor_voodoo_restoration_custom_tracker:GetModifierHealAmplify_PercentageTarget()
return self.ability.talents.heal_bonus
end

function modifier_witch_doctor_voodoo_restoration_custom_tracker:GetModifierHPRegenAmplify_Percentage() 
return self.ability.talents.heal_bonus
end



modifier_witch_doctor_voodoo_restoration_custom_legendary = class(mod_hidden)
function modifier_witch_doctor_voodoo_restoration_custom_legendary:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end
self.radius = self.ability.talents.legendary_radius
self.mana = self.ability.talents.legendary_mana_return*self.ability:GetEffectiveManaCost(self.ability:GetLevel())

self.effect_cast = ParticleManager:CreateParticle("particles/witch_doctor/voodoo_legendary_delay.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControl( self.effect_cast, 0, self.parent:GetOrigin() )
ParticleManager:SetParticleControl( self.effect_cast, 1, Vector( self.radius, 0, -self.radius/self:GetRemainingTime() ) )
ParticleManager:SetParticleControl( self.effect_cast, 2, Vector( self:GetRemainingTime(), 0, 0 ) )
self:AddParticle( self.effect_cast, false, false, -1, false, false )
end

function modifier_witch_doctor_voodoo_restoration_custom_legendary:OnDestroy()
if not IsServer() then return end
if not self.parent:IsAlive() then return end

local damage = self.ability:GetDamage()*self.ability.talents.legendary_damage
local damageTable = {attacker = self.parent, ability = self.ability, damage = damage, damage_type = DAMAGE_TYPE_MAGICAL}

local targets = self.parent:FindTargets(self.radius)
for _,target in pairs(targets) do
	damageTable.victim = target
	local real_damage = DoDamage(damageTable, "modifier_witch_doctor_voodoo_7")
	target:SendNumber(24, real_damage)
end

local particle = ParticleManager:CreateParticle("particles/witch_doctor/voodoo_legendary_damage.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControl(particle, 0, self.parent:GetAbsOrigin())
ParticleManager:SetParticleControl(particle, 1, Vector(self.radius, 1, 1))
ParticleManager:ReleaseParticleIndex(particle)

self.parent:EmitSound("WD.Voodoo_legendary_end")
self.parent:EmitSound("WD.Voodoo_legendary_end2")

if #targets > 0 then
	local heal = self.ability:GetHeal()*self.ability.talents.legendary_heal
	self.parent:GiveMana(self.mana)
	local real_heal = self.parent:GenericHeal(heal, self.ability, false, false, "modifier_witch_doctor_voodoo_7")

	if self.parent:GetQuest() == "WitchDoctor.Quest_6" and real_heal > 0 then
		self.parent:UpdateQuest(real_heal)
	end
end

end


modifier_witch_doctor_voodoo_restoration_custom_health = class(mod_visible)
function modifier_witch_doctor_voodoo_restoration_custom_health:GetTexture() return "buffs/witch_doctor/voodoo_3" end
function modifier_witch_doctor_voodoo_restoration_custom_health:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.health_max
self.health = self.ability.talents.health_bonus
self.spell = self.ability.talents.health_damage
self.model = 20/self.max

if not IsServer() then return end
self:SetStackCount(1)
end

function modifier_witch_doctor_voodoo_restoration_custom_health:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_witch_doctor_voodoo_restoration_custom_health:OnStackCountChanged()
if not IsServer() then return end
self.parent:CalculateStatBonus(true)
end

function modifier_witch_doctor_voodoo_restoration_custom_health:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
	MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE,
	MODIFIER_PROPERTY_MODEL_SCALE
}
end

function modifier_witch_doctor_voodoo_restoration_custom_health:GetModifierExtraHealthPercentage()
return self.health*self:GetStackCount()
end

function modifier_witch_doctor_voodoo_restoration_custom_health:GetModifierSpellAmplify_Percentage()
return self.spell*self:GetStackCount()
end

function modifier_witch_doctor_voodoo_restoration_custom_health:GetModifierModelScale()
return self.model*self:GetStackCount()
end



modifier_witch_doctor_voodoo_restoration_custom_shield = class(mod_visible)
function modifier_witch_doctor_voodoo_restoration_custom_shield:GetTexture() return "buffs/witch_doctor/hero_6" end
function modifier_witch_doctor_voodoo_restoration_custom_shield:DeclareFunctions()
return 
{
    MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT,
}
end

function modifier_witch_doctor_voodoo_restoration_custom_shield:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.shield_talent = "modifier_witch_doctor_hero_6"
self.max_shield = self.ability.talents.shield_amount*self.parent:GetMaxHealth()

if not IsServer() then return end
self.parent:EmitSound("WD.Voodoo_shield")
self.parent:GenericParticle("particles/witch_doctor/voodoo_shield.vpcf", self)
self:SetStackCount(self.max_shield)
end

function modifier_witch_doctor_voodoo_restoration_custom_shield:AddShield(shield)
if not IsServer() then return end
self:SetStackCount(math.min((self:GetStackCount() + shield), self.max_shield))
end

function modifier_witch_doctor_voodoo_restoration_custom_shield:GetModifierIncomingDamageConstant( params )
if self:GetStackCount() == 0 then return end

if IsClient() then 
  if params.report_max then 
    return self.max_shield
  else 
    return self:GetStackCount()
  end 
end

if not IsServer() then return end

local damage = math.min(params.damage, self:GetStackCount())
self.parent:AddShieldInfo({shield_mod = self, healing = damage, healing_type = "shield"})

self:SetStackCount(self:GetStackCount() - damage)
if self:GetStackCount() <= 0 then
  self:Destroy()
end

return -damage
end


function modifier_witch_doctor_voodoo_restoration_custom_shield:OnDestroy()
if not IsServer() then return end
self.parent:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_voodoo_restoration_custom_shield_cd", {duration = self.ability.talents.shield_cd})
end

modifier_witch_doctor_voodoo_restoration_custom_shield_cd = class(mod_cd)
function modifier_witch_doctor_voodoo_restoration_custom_shield_cd:GetTexture() return "buffs/witch_doctor/hero_6" end



modifier_witch_doctor_voodoo_restoration_custom_hex_timer = class(mod_hidden)
function modifier_witch_doctor_voodoo_restoration_custom_hex_timer:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.caster = self:GetCaster()

self.min = self.ability.talents.hex_timer
self.max = self.ability.talents.hex_timer_max
self.chance = self.ability.talents.hex_chance

if not IsServer() then return end
self.count = 0
self:AddStack(table.interval)
end

function modifier_witch_doctor_voodoo_restoration_custom_hex_timer:OnRefresh(table)
if not IsServer() then return end
self:AddStack(table.interval)
end

function modifier_witch_doctor_voodoo_restoration_custom_hex_timer:AddStack(interval)
if not IsServer() then return end
if self.parent:IsDebuffImmune() then return end

self.count = self.count + interval
if self.count < 0.98 then return end
self.count = 0
self:IncrementStackCount()

if self:GetStackCount() < self.min then return end
if self:GetStackCount() >= self.max or RollPseudoRandomPercentage(self.chance, 7914, self.parent) then
	self.parent:AddNewModifier(self.caster, self.ability, "modifier_witch_doctor_voodoo_restoration_custom_hex", {duration = (1 - self.parent:GetStatusResistance())*self.ability.talents.hex_duration})
	self:Destroy()
end

end

function modifier_witch_doctor_voodoo_restoration_custom_hex_timer:OnStackCountChanged()
if not IsServer() then return end
if self.ability.talents.has_maledict_legendary == 1 then return end

if not self.particle then 
	self.particle = self.parent:GenericParticle("particles/witch_doctor/voodoo_stack.vpcf", self, true)
end

if not self.particle then return end
ParticleManager:SetParticleControl(self.particle, 1, Vector(0, self:GetStackCount(), 0))
end





modifier_witch_doctor_voodoo_restoration_custom_hex = class(mod_hidden)
function modifier_witch_doctor_voodoo_restoration_custom_hex:OnCreated(data)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.slow = -100

if not IsServer() then return end
self.parent:NoDraw(self, true)

self.parent:EmitSound("WD.Voodoo_hex")
self.parent:EmitSound("WD.Voodoo_hex2")
self.parent:StartGesture(ACT_DOTA_SPAWN)
local mainParticle = ParticleManager:CreateParticle("particles/items_fx/item_sheepstick.vpcf", PATTACH_POINT_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(mainParticle, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:ReleaseParticleIndex(mainParticle)
end

function modifier_witch_doctor_voodoo_restoration_custom_hex:OnDestroy()
if not IsServer() then return end
self.parent:EndNoDraw(self)
end

function modifier_witch_doctor_voodoo_restoration_custom_hex:CheckState()
return 
{
  [MODIFIER_STATE_HEXED] = true,
  [MODIFIER_STATE_DISARMED] = true,
  [MODIFIER_STATE_SILENCED] = true,
  [MODIFIER_STATE_MUTED] = true,
}
end

function modifier_witch_doctor_voodoo_restoration_custom_hex:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
	MODIFIER_PROPERTY_MODEL_CHANGE
}
end

function modifier_witch_doctor_voodoo_restoration_custom_hex:GetModifierMoveSpeed_Absolute()
return self.slow
end

function modifier_witch_doctor_voodoo_restoration_custom_hex:GetModifierModelChange()
return "models/items/hex/sheep_hex/sheep_hex.vmdl"
end