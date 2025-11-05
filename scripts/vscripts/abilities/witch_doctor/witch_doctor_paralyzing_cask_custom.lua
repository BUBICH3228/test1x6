LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom_tracker", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom_legendary_cd", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom_legendary_speed", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom_poison", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom_poison_effect", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom_slow", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom_attack", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom_delay", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_paralyzing_cask_custom_auto_cd", "abilities/witch_doctor/witch_doctor_paralyzing_cask_custom", LUA_MODIFIER_MOTION_NONE )

witch_doctor_paralyzing_cask_custom = class({})
witch_doctor_paralyzing_cask_custom.talents = {}
witch_doctor_paralyzing_cask_custom.active_mods = {}

function witch_doctor_paralyzing_cask_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_witchdoctor/witchdoctor_cask.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_venomancer/venomancer_poison_debuff.vpcf", context )
PrecacheResource( "particle", "particles/void_spirit/remnant_hit.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/cask_delay.vpcf", context )
end

function witch_doctor_paralyzing_cask_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
	self.init = true

	self.talents =
	{
		has_attack = 0,
		attack_chance = 0,

		cd_inc = 0,

		has_slow = 0,
		slow_move = 0,
		slow_damage = 0,
		slow_max = caster:GetTalentValue("modifier_witch_doctor_hero_1", "max", true),
		slow_duration = caster:GetTalentValue("modifier_witch_doctor_hero_1", "duration", true),

		has_poison = 0,
		poison_duration = caster:GetTalentValue("modifier_witch_doctor_cask_3", "duration", true),
		poison_max = caster:GetTalentValue("modifier_witch_doctor_cask_3", "max", true),
		poison_heal = caster:GetTalentValue("modifier_witch_doctor_cask_3", "heal", true)/100,
		poison_interval = caster:GetTalentValue("modifier_witch_doctor_cask_3", "interval", true),
		poison_damage_type = caster:GetTalentValue("modifier_witch_doctor_cask_3", "damage_type", true),
		poison_damage = 0,

		has_delay = 0,
		delay_max = 0,
		delay_range = 0,
		delay_duration = caster:GetTalentValue("modifier_witch_doctor_cask_4", "delay", true),

		has_auto = 0,
		auto_status = 0,
		auto_radius = caster:GetTalentValue("modifier_witch_doctor_hero_5", "radius", true),
		auto_cd = caster:GetTalentValue("modifier_witch_doctor_hero_5", "talent_cd", true),
		auto_max = caster:GetTalentValue("modifier_witch_doctor_hero_5", "max", true),

		has_legendary = 0,
		legendary_chance = caster:GetTalentValue("modifier_witch_doctor_cask_7", "chance", true),
		legendary_bounces = caster:GetTalentValue("modifier_witch_doctor_cask_7", "count", true),
		legendary_cd = caster:GetTalentValue("modifier_witch_doctor_cask_7", "talent_cd", true),
		legendary_max = caster:GetTalentValue("modifier_witch_doctor_cask_7", "max", true),
		legendary_speed = caster:GetTalentValue("modifier_witch_doctor_cask_7", "speed", true),
		legendary_duration = caster:GetTalentValue("modifier_witch_doctor_cask_7", "duration", true),
		legendary_radius = caster:GetTalentValue("modifier_witch_doctor_cask_7", "radius", true),
		legendary_range = 0,
	}
end

if caster:HasTalent("modifier_witch_doctor_cask_1") then
  self.talents.has_attack = 1
  self.talents.attack_chance = caster:GetTalentValue("modifier_witch_doctor_cask_1", "chance")
end

if caster:HasTalent("modifier_witch_doctor_cask_2") then
  self.talents.cd_inc = caster:GetTalentValue("modifier_witch_doctor_cask_2", "cd")
end

if caster:HasTalent("modifier_witch_doctor_hero_1") then
  self.talents.has_slow = 1
  self.talents.slow_move = caster:GetTalentValue("modifier_witch_doctor_hero_1", "slow")/self.talents.slow_max
  self.talents.slow_damage = caster:GetTalentValue("modifier_witch_doctor_hero_1", "damage_reduce")/self.talents.slow_max
end

if caster:HasTalent("modifier_witch_doctor_cask_3") then
  self.talents.has_poison = 1
  self.talents.poison_damage = caster:GetTalentValue("modifier_witch_doctor_cask_3", "damage")
  caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_witch_doctor_cask_4") then
  self.talents.has_delay = 1
  self.talents.delay_max = caster:GetTalentValue("modifier_witch_doctor_cask_4", "max")
  self.talents.delay_range = caster:GetTalentValue("modifier_witch_doctor_cask_4", "range")
end

if caster:HasTalent("modifier_witch_doctor_hero_5") then
  self.talents.has_auto = 1
  self.talents.auto_status = caster:GetTalentValue("modifier_witch_doctor_hero_5", "status")
  caster:AddSpellEvent(self.tracker, true)
end

if caster:HasTalent("modifier_witch_doctor_cask_7") then
  self.talents.has_legendary = 1
  self.talents.legendary_range = caster:GetTalentValue("modifier_witch_doctor_cask_7", "range")
  caster:AddAttackStartEvent_out(self.tracker, true)
  self.tracker:UpdateUI()
end

end

function witch_doctor_paralyzing_cask_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_witch_doctor_ti8_bonkers") then
    return "witch_doctor/ti8_bonkers_of_awaleb/witch_doctor_paralyzing_cask_immortal"
end
if self:GetCaster():HasModifier("modifier_witch_doctor_bonkers_the_mad") then
    return "witch_doctor/bonkers_the_mad/witch_doctor_paralyzing_cask"
end
return "witch_doctor_paralyzing_cask"
end

function witch_doctor_paralyzing_cask_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_witch_doctor_paralyzing_cask_custom_tracker"
end

function witch_doctor_paralyzing_cask_custom:GetCooldown(level)
return self.BaseClass.GetCooldown( self, level ) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function witch_doctor_paralyzing_cask_custom:OnSpellStart(new_target, source, ward_unit)
local caster = self:GetCaster()
local target = new_target and new_target or self:GetCursorTarget()
local legendary = (source and source == "legendary") and 1 or 0
local auto = (source and source == "auto") and 1 or 0
local ward = nil
if ward_unit then
	ward = ward_unit
end

caster:AddNewModifier(caster, self, "modifier_witch_doctor_paralyzing_cask_custom", {target = target:entindex(), legendary = legendary, auto = auto, new_caster = ward})
end


function witch_doctor_paralyzing_cask_custom:OnProjectileHit_ExtraData(target, vLocation, table)
if not target then return end

local caster = self:GetCaster()
local mod = self.active_mods[table.mod_index]
if not IsValid(mod) then return end

local damage_ability = nil
if table.is_legendary == 1 then
	damage_ability = "modifier_witch_doctor_cask_7"
end

mod:NewTarget(target:GetAbsOrigin())

if caster:GetTeamNumber() ~= target:GetTeamNumber() then
	if table.is_first and table.is_first == 1 then
		if target:TriggerSpellAbsorb(self) then return end
	end

	local damage = self.base_damage + self.bounce_bonus_damage*table.stack
	if target:IsCreep() then
		damage = damage*self.creep_damage
	end
	local damageTable = {victim = target, damage = damage, ability = self, damage_type = DAMAGE_TYPE_MAGICAL, attacker = caster}
	DoDamage(damageTable, damage_ability)

	target:AddNewModifier(caster, self, "modifier_stunned", {duration = (1 - target:GetStatusResistance())*self.stun_duration})

	if self.talents.has_poison == 1 then
		target:AddNewModifier(caster, self, "modifier_witch_doctor_paralyzing_cask_custom_poison", {duration = self.talents.poison_duration})
	end

	if self.talents.has_slow == 1 then
		target:AddNewModifier(caster, self, "modifier_witch_doctor_paralyzing_cask_custom_slow", {duration = self.talents.slow_duration})
	end

	if target:IsRealHero() and caster:GetQuest() == "WitchDoctor.Quest_5" then
		caster:UpdateQuest(1)
	end

	if self.talents.has_attack == 1 and RollPseudoRandomPercentage(self.talents.attack_chance, 1853, caster) then
		caster:AddNewModifier(caster, self, "modifier_witch_doctor_paralyzing_cask_custom_attack", {duration = 0.1})
		caster:PerformAttack(target, true, true, true, true, false, false, true)
		caster:RemoveModifierByName("modifier_witch_doctor_paralyzing_cask_custom_attack")
		target:EmitSound("WD.Cask_attack")
		local hit_effect = ParticleManager:CreateParticle("particles/void_spirit/remnant_hit.vpcf", PATTACH_CUSTOMORIGIN, target)
		ParticleManager:SetParticleControlEnt(hit_effect, 0, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), false) 
		ParticleManager:SetParticleControlEnt(hit_effect, 1, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), false) 
		ParticleManager:ReleaseParticleIndex(hit_effect)
	end
end

if self.talents.has_legendary == 1 then
	caster:AddNewModifier(caster, self, "modifier_witch_doctor_paralyzing_cask_custom_legendary_speed", {duration = self.talents.legendary_duration})
end

local bounce_sound = (caster:HasModifier("modifier_witch_doctor_ti8_bonkers") and "Hero_WitchDoctor.Paralyzing_Cask_Bounce.ti8") or (caster:HasModifier("modifier_witch_doctor_bonkers_the_mad") and "Hero_WitchDoctor.Paralyzing_Cask_Bounce.Bonkers") or "Hero_WitchDoctor.Paralyzing_Cask_Bounce"

target:EmitSound(bounce_sound)
end


function witch_doctor_paralyzing_cask_custom:SearchTarget(current_target, point)
local caster = self:GetCaster()
local radius = self.bounce_range + self.talents.delay_range
local ward_ability = caster:FindAbilityByName("witch_doctor_death_ward_custom")

local targets = caster:FindTargets(radius, point)

for index,target in pairs(targets) do
	if IsValid(current_target) and target == current_target then
		table.remove(targets, index)
	end
end

if #targets <= 0 and current_target:GetTeamNumber() ~= caster:GetTeamNumber() then
	if caster:IsAlive() and (caster:GetAbsOrigin() - point):Length2D() <= radius then
		table.insert(targets, caster)
	end

	if ward_ability and ward_ability.wards then
		for ward,_ in pairs(ward_ability.wards) do
			if (ward:GetAbsOrigin() - point):Length2D() <= radius then
				table.insert(targets, ward)
			end
		end
	end
end

return targets
end



modifier_witch_doctor_paralyzing_cask_custom = class(mod_hidden)
function modifier_witch_doctor_paralyzing_cask_custom:GetAttributes() return MODIFIER_ATTRIBUTE_MULTIPLE end
function modifier_witch_doctor_paralyzing_cask_custom:RemoveOnDeath() return false end
function modifier_witch_doctor_paralyzing_cask_custom:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.caster = self:GetCaster()

self.speed = self.ability.speed
self.interval = self.ability.bounce_delay
self.max = self.ability.bounces + self.ability.talents.delay_max
self.max_duration = 10
self.is_first = 1

if not IsServer() then return end
self.current_target = self.parent

self.is_legendary = table.legendary
self.is_auto = table.auto

if self.is_legendary == 1 then
	self.max = self.ability.talents.legendary_bounces
end

if self.is_auto == 1 then
	self.max = self.ability.talents.auto_max
end

if table.new_max then
	self.max = table.new_max
end

if table.new_caster then
	self.new_caster = EntIndexToHScript(table.new_caster)
	if IsValid(self.new_caster) then
		self.current_target = self.new_caster
	end
end

local cast_sound = "Hero_WitchDoctor.Paralyzing_Cask_Cast"
self.cast_fx = "particles/units/heroes/hero_witchdoctor/witchdoctor_cask.vpcf"
if self.caster:HasModifier("modifier_witch_doctor_ti8_bonkers") then
	cast_sound = "Hero_WitchDoctor.Paralyzing_Cask_Cast.Bonkers"
	self.cast_fx = "particles/econ/items/witch_doctor/wd_ti8_immortal_bonkers/wd_ti8_immortal_bonkers_cask.vpcf"
elseif self.caster:HasModifier("modifier_witch_doctor_bonkers_the_mad") then
	cast_sound = "Hero_WitchDoctor.Paralyzing_Cask_Cast.Bonkers"
	self.cast_fx = "particles/econ/items/witch_doctor/wd_monkey/witchdoctor_cask_monkey.vpcf"
end 

self.current_target:EmitSound(cast_sound)

self.mod_index = 1
if #self.ability.active_mods > 0 then
	for i = 1, (#self.ability.active_mods + 1) do
		if not IsValid(self.ability.active_mods[i]) then
			self.mod_index = i
			break
		end
	end
end

self.ability.active_mods[self.mod_index] = self

self.new_target = nil
local first_target = EntIndexToHScript(table.target)
self:Launch(first_target)
end

function modifier_witch_doctor_paralyzing_cask_custom:Launch(new_target)
if not IsServer() then return end
if not IsValid(new_target) then
	self:Destroy()
	return
end


self:SetDuration(self.max_duration, true)
local info = 
{
	Target = new_target,
	Source = self.current_target,
	Ability = self.ability,	
  iSourceAttachment = DOTA_PROJECTILE_ATTACHMENT_HITLOCATION, 
	EffectName = self.cast_fx,
	iMoveSpeed = self.speed,
	bDodgeable = false,                         
	bVisibleToEnemies = true,                   
	bProvidesVision = false,                     
	ExtraData = 
	{
		mod_index = self.mod_index,
		is_first = self.is_first,
		is_legendary = self.is_legendary,
		stack = self:GetStackCount(),
	}
}
ProjectileManager:CreateTrackingProjectile(info)

self.is_first = 0
self.current_target = new_target
end

function modifier_witch_doctor_paralyzing_cask_custom:NewTarget(point)
if not IsServer() then return end
local targets = self.ability:SearchTarget(self.current_target, point)

self:IncrementStackCount()
if self:GetStackCount() > self.max then
	self:Destroy()
	return
end

if #targets <= 0 then
	if self.ability.talents.has_delay == 1 and IsValid(self.current_target) then
		self.current_target:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_paralyzing_cask_custom_delay", {stack = (self.max - self:GetStackCount()), legendary = self.is_legendary, duration = self.ability.talents.delay_duration})
	end
	self:Destroy()
	return
end

self.new_target = targets[RandomInt(1, #targets)]
self:StartIntervalThink(self.interval)
end

function modifier_witch_doctor_paralyzing_cask_custom:OnIntervalThink()
if not IsServer() then return end
self:Launch(self.new_target)
self:StartIntervalThink(-1)
end

function modifier_witch_doctor_paralyzing_cask_custom:OnDestroy()
if not IsServer() then return end
self.ability.active_mods[self.mod_index] = nil
end




modifier_witch_doctor_paralyzing_cask_custom_tracker = class(mod_hidden)
function modifier_witch_doctor_paralyzing_cask_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.stun_duration = self.ability:GetSpecialValueFor("hero_duration")
self.ability.creep_damage = self.ability:GetSpecialValueFor("creep_damage")
self.ability.base_damage = self.ability:GetSpecialValueFor("base_damage")
self.ability.bounces = self.ability:GetSpecialValueFor("bounces")
self.ability.bounce_range = self.ability:GetSpecialValueFor("bounce_range")
self.ability.speed = self.ability:GetSpecialValueFor("speed")
self.ability.bounce_delay = self.ability:GetSpecialValueFor("bounce_delay")
self.ability.creep_damage_pct = self.ability:GetSpecialValueFor("creep_damage_pct")
self.ability.bounce_bonus_damage = self.ability:GetSpecialValueFor("bounce_bonus_damage")
end

function modifier_witch_doctor_paralyzing_cask_custom_tracker:OnRefresh()
self.ability.base_damage = self.ability:GetSpecialValueFor("base_damage")
self.ability.bounces = self.ability:GetSpecialValueFor("bounces")
end

function modifier_witch_doctor_paralyzing_cask_custom_tracker:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_ATTACK_RANGE_BONUS,
	MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING
}
end

function modifier_witch_doctor_paralyzing_cask_custom_tracker:GetModifierAttackRangeBonus()
return self.ability.talents.legendary_range
end

function modifier_witch_doctor_paralyzing_cask_custom_tracker:GetModifierStatusResistanceStacking()
return self.ability.talents.auto_status
end

function modifier_witch_doctor_paralyzing_cask_custom_tracker:SpellEvent(params)
if not IsServer() then return end
if self.ability.talents.has_auto == 0 then return end
if self.parent:HasModifier("modifier_witch_doctor_paralyzing_cask_custom_auto_cd") then return end 
if params.ability:IsItem() then return end

local unit = params.unit

if not unit:IsUnit() then return end
if self.parent:GetTeamNumber() == unit:GetTeamNumber() then return end
if (unit:GetAbsOrigin() - self.parent:GetAbsOrigin()):Length2D() > self.ability.talents.auto_radius then return end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_paralyzing_cask_custom_auto_cd", {duration = self.ability.talents.auto_cd})
self.ability:OnSpellStart(unit, "auto")
end

function modifier_witch_doctor_paralyzing_cask_custom_tracker:AttackStartEvent_out(params)
if not IsServer() then return end
if self.ability.talents.has_legendary == 0 then return end
if self.parent ~= params.attacker then return end
if not params.target:IsUnit() then return end
if params.no_attack_cooldown then return end
if not self.parent:IsAlive() then return end
if self.parent:HasModifier("modifier_witch_doctor_paralyzing_cask_custom_legendary_cd") then return end
if not RollPseudoRandomPercentage(self.ability.talents.legendary_chance, 1360, self.parent) then return end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_paralyzing_cask_custom_legendary_cd", {duration = self.ability.talents.legendary_cd})
self.ability:OnSpellStart(params.target, "legendary", params.ward_unit)
end

function modifier_witch_doctor_paralyzing_cask_custom_tracker:AttackEvent_out(params)
if not IsServer() then return end
if self.ability.talents.has_poison == 0 then return end
if self.parent ~= params.attacker then return end
if not params.target:IsUnit() then return end

params.target:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_paralyzing_cask_custom_poison", {duration = self.ability.talents.poison_duration})
end


function modifier_witch_doctor_paralyzing_cask_custom_tracker:UpdateUI()
if not IsServer() then return end
if not self.ability.talents.has_legendary == 0 then return end
local stack = 0
local mod = self.parent:FindModifierByName("modifier_witch_doctor_paralyzing_cask_custom_legendary_speed")

if mod then
  stack = mod:GetStackCount()
end

self.parent:UpdateUIlong({stack = stack, max = self.ability.talents.legendary_max, style = "WitchDoctorCask"})
end

modifier_witch_doctor_paralyzing_cask_custom_legendary_speed = class(mod_hidden)
function modifier_witch_doctor_paralyzing_cask_custom_legendary_speed:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.legendary_max
self.duration = self.ability.talents.legendary_duration
self.speed = self.ability.talents.legendary_speed
self.radius = self.ability.talents.legendary_radius

if not IsServer() then return end
self.mod = self.parent:FindModifierByName("modifier_witch_doctor_paralyzing_cask_custom_tracker")
self:SetStackCount(1)
self:StartIntervalThink(0.5)
end

function modifier_witch_doctor_paralyzing_cask_custom_legendary_speed:OnIntervalThink()
if not IsServer() then return end
local targets = FindUnitsInRadius( self.parent:GetTeamNumber(), self.parent:GetAbsOrigin(), nil, self.radius, DOTA_UNIT_TARGET_TEAM_ENEMY, DOTA_UNIT_TARGET_HERO, DOTA_UNIT_TARGET_FLAG_INVULNERABLE + DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE, FIND_CLOSEST, false )

if #targets > 0 then
  self:SetDuration(self.duration, true)
end

end

function modifier_witch_doctor_paralyzing_cask_custom_legendary_speed:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_witch_doctor_paralyzing_cask_custom_legendary_speed:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT
}
end

function modifier_witch_doctor_paralyzing_cask_custom_legendary_speed:GetModifierAttackSpeedBonus_Constant()
return self.speed*self:GetStackCount()
end

function modifier_witch_doctor_paralyzing_cask_custom_legendary_speed:OnStackCountChanged(iStackCount)
if not IsServer() then return end
if not self.mod then return end
self.mod:UpdateUI()
end

function modifier_witch_doctor_paralyzing_cask_custom_legendary_speed:OnDestroy()
if not IsServer() then return end
if not self.mod then return end
self.mod:UpdateUI()
end


modifier_witch_doctor_paralyzing_cask_custom_poison = class(mod_visible)
function modifier_witch_doctor_paralyzing_cask_custom_poison:GetTexture() return "buffs/witch_doctor/cask_3" end
function modifier_witch_doctor_paralyzing_cask_custom_poison:OnCreated(table)
self.ability = self:GetAbility()
self.parent = self:GetParent()
self.caster = self:GetCaster()

self.max = self.ability.talents.poison_max
self.heal = self.ability.talents.poison_heal
self.interval = self.ability.talents.poison_interval
self.damage = self.ability.talents.poison_damage*self.interval

self.damageTable = {victim = self.parent, attacker = self.caster, ability = self.ability, damage_type = self.ability.talents.poison_damage_type}

if not IsServer() then return end

for i = 1,2 do 
	self.parent:GenericParticle("particles/units/heroes/hero_venomancer/venomancer_poison_debuff.vpcf", self)
end 

self:SetStackCount(1)
self.parent:EmitSound("WD.Cask_poison")
self:StartIntervalThink(self.interval)
end

function modifier_witch_doctor_paralyzing_cask_custom_poison:OnRefresh(table)
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()

self.parent:EmitSound("WD.Cask_poison")

if self:GetStackCount() >= self.max then 
	self.parent:EmitSound("WD.Cask_poison_max")
	self.parent:AddNewModifier(self.caster, self.ability, "modifier_witch_doctor_paralyzing_cask_custom_poison_effect", {})
end 

end

function modifier_witch_doctor_paralyzing_cask_custom_poison:OnIntervalThink()
if not IsServer() then return end 

self.damageTable.damage = self:GetStackCount()*self.damage
local real_damage = DoDamage(self.damageTable, "modifier_witch_doctor_cask_3")
local heal_k = self.caster:CanLifesteal(self.parent)
if heal_k then
	self.caster:GenericHeal(heal_k*self.heal*real_damage, self.ability, true, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_witch_doctor_cask_3")
end

end 

function modifier_witch_doctor_paralyzing_cask_custom_poison:OnDestroy()
if not IsServer() then return end 
self.parent:RemoveModifierByName("modifier_witch_doctor_paralyzing_cask_custom_poison_effect")
end


modifier_witch_doctor_paralyzing_cask_custom_poison_effect = class(mod_hidden)
function modifier_witch_doctor_paralyzing_cask_custom_poison_effect:GetStatusEffectName()
return "particles/status_fx/status_effect_poison_venomancer.vpcf"
end

function modifier_witch_doctor_paralyzing_cask_custom_poison_effect:StatusEffectPriority()
return MODIFIER_PRIORITY_NORMAL
end



modifier_witch_doctor_paralyzing_cask_custom_slow = class(mod_visible)
function modifier_witch_doctor_paralyzing_cask_custom_slow:GetTexture() return "buffs/witch_doctor/hero_1" end
function modifier_witch_doctor_paralyzing_cask_custom_slow:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.caster = self:GetCaster()

self.damage_reduce = self.ability.talents.slow_damage
self.slow = self.ability.talents.slow_move
self.max = self.ability.talents.slow_max

if not IsServer() then return end
self:SetStackCount(1)
end

function modifier_witch_doctor_paralyzing_cask_custom_slow:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()

if self:GetStackCount() >= self.max then
	self.parent:GenericParticle("particles/items2_fx/sange_maim.vpcf", self)
end

end

function modifier_witch_doctor_paralyzing_cask_custom_slow:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
  MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
}
end

function modifier_witch_doctor_paralyzing_cask_custom_slow:GetModifierDamageOutgoing_Percentage()
return self.damage_reduce*self:GetStackCount()
end

function modifier_witch_doctor_paralyzing_cask_custom_slow:GetModifierSpellAmplify_Percentage()
return self.damage_reduce*self:GetStackCount()
end

function modifier_witch_doctor_paralyzing_cask_custom_slow:GetModifierMoveSpeedBonus_Percentage()
return self.slow*self:GetStackCount()
end

modifier_witch_doctor_paralyzing_cask_custom_attack = class(mod_hidden)



modifier_witch_doctor_paralyzing_cask_custom_delay = class(mod_hidden)
function modifier_witch_doctor_paralyzing_cask_custom_delay:GetAttributes() return MODIFIER_ATTRIBUTE_MULTIPLE end
function modifier_witch_doctor_paralyzing_cask_custom_delay:OnCreated(table)
self.ability = self:GetAbility()
self.caster = self:GetCaster()
self.parent = self:GetParent()

if not IsServer() then return end
self.stack = table.stack
self.legendary = table.legendary
self.parent:GenericParticle("particles/witch_doctor/cask_delay.vpcf", self)

self:StartIntervalThink(0.2)
end

function modifier_witch_doctor_paralyzing_cask_custom_delay:OnIntervalThink()
if not IsServer() then return end
if not self.caster:IsAlive() then
	self:Destroy()
	return
end

local targets = self.ability:SearchTarget(self.parent, self.parent:GetAbsOrigin())
if #targets <= 0 then return end

local target = targets[RandomInt(1, #targets)]
self.caster:AddNewModifier(self.caster, self.ability, "modifier_witch_doctor_paralyzing_cask_custom", {new_caster = self.parent:entindex(), target = target:entindex(), new_max = self.stack, legendary = self.legendary})
self:Destroy()
end

modifier_witch_doctor_paralyzing_cask_custom_legendary_cd = class(mod_cd)

modifier_witch_doctor_paralyzing_cask_custom_auto_cd = class(mod_cd)
function modifier_witch_doctor_paralyzing_cask_custom_auto_cd:GetTexture() return "buffs/witch_doctor/hero_5" end