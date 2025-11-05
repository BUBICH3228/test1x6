LinkLuaModifier("modifier_searing_chains_custom_debuff", "abilities/ember_spirit/searing_chains", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_searing_chains_custom_tracker", "abilities/ember_spirit/searing_chains", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_searing_chains_custom_heal_reduce", "abilities/ember_spirit/searing_chains", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_searing_chains_custom_stun_cd", "abilities/ember_spirit/searing_chains", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_searing_chains_custom_legendary_effect", "abilities/ember_spirit/searing_chains", LUA_MODIFIER_MOTION_NONE)

ember_spirit_searing_chains_custom = class({})
ember_spirit_searing_chains_custom.talents = {}

function ember_spirit_searing_chains_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_weapon_blur_both.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_weapon_blur.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_weapon_blur_overhead.vpcf", context )

PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_searing_chains_cast.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_searing_chains_start.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_searing_chains_debuff.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_marci/marci_rebound_allymovespeed.vpcf", context )
PrecacheResource( "particle", "particles/ember_spirit/chains_proc_legendary.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_monkey_king/monkey_king_quad_tap_hit.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_monkey_king/monkey_king_quad_tap_hit.vpcf", context )
PrecacheResource( "particle", "particles/items2_fx/vindicators_axe_armor.vpcf", context )
PrecacheResource( "particle", "particles/jugg_parry.vpcf", context )
PrecacheResource( "particle", "particles/ember_spirit/chains_bkb.vpcf", context ) 
PrecacheResource( "particle", "particles/status_fx/status_effect_legion_commander_duel.vpcf", context )
PrecacheResource( "particle", "particles/ember_spirit/chains_stack.vpcf", context )
PrecacheResource( "particle", "particles/ember_spirit/chains_buff_ready.vpcf", context )
PrecacheResource( "particle", "particles/ember_spirit/chains_buff_ready_hands.vpcf", context )
end

function ember_spirit_searing_chains_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
	self.init = true
	self.talents =
	{
		damage_inc = 0,

		cd_inc = 0,

		has_agi = 0,
		agi_heal = 0,
		agi_inc = 0,
		agi_bonus = caster:GetTalentValue("modifier_ember_chain_3", "bonus", true),

		has_stun = 0,
		stun_duration = caster:GetTalentValue("modifier_ember_chain_4", "stun", true),
		stun_chance = caster:GetTalentValue("modifier_ember_chain_4", "chance", true),
		stun_cd = caster:GetTalentValue("modifier_ember_chain_4", "talent_cd", true),
		radius_inc = 0,
		stun_pull_duration = caster:GetTalentValue("modifier_ember_chain_4", "duration", true),
		stun_pull_distance = caster:GetTalentValue("modifier_ember_chain_4", "distance", true),

		has_heal = 0,
		heal_inc = caster:GetTalentValue("modifier_ember_hero_5", "heal", true)/100,
		heal_reduce = caster:GetTalentValue("modifier_ember_hero_5", "heal_reduce", true),
		heal_reduce_duration = caster:GetTalentValue("modifier_ember_hero_5", "duration", true),
		heal_bonus = caster:GetTalentValue("modifier_ember_hero_5", "bonus", true),

		has_legendary = 0,
		legendary_chance = caster:GetTalentValue("modifier_ember_chain_7", "chance", true),
		legendary_duration = caster:GetTalentValue("modifier_ember_chain_7", "duration", true),
		legendary_root = caster:GetTalentValue("modifier_ember_chain_7", "root", true),
		legendary_speed = caster:GetTalentValue("modifier_ember_chain_7", "speed", true),
	}
end

if caster:HasTalent("modifier_ember_chain_1") then
	self.talents.damage_inc = caster:GetTalentValue("modifier_ember_chain_1", "damage")/100
end

if caster:HasTalent("modifier_ember_chain_2") then
	self.talents.cd_inc = caster:GetTalentValue("modifier_ember_chain_2", "cd")
end

if caster:HasTalent("modifier_ember_chain_3") then
	self.talents.has_agi = 1
	self.talents.agi_inc = caster:GetTalentValue("modifier_ember_chain_3", "agi")/100
	self.talents.agi_health = caster:GetTalentValue("modifier_ember_chain_3", "health")
	caster:AddPercentStat({agi = self.talents.agi_inc}, self.tracker)
	caster:AddAttackEvent_out(self.tracker, true)

	if IsServer() then
		caster:CalculateStatBonus(true)
	end
end

if caster:HasTalent("modifier_ember_chain_4") then
	self.talents.has_stun = 1
	self.talents.radius_inc = caster:GetTalentValue("modifier_ember_chain_4", "radius")
	caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_ember_hero_5") then
	self.talents.has_heal = 1
	caster:AddDamageEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_ember_chain_7") then
	self.talents.has_legendary = 1
	caster:AddAttackEvent_out(self.tracker, true) 
end

end

function ember_spirit_searing_chains_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_searing_chains_custom_tracker"
end

function ember_spirit_searing_chains_custom:GetBehavior()
return DOTA_ABILITY_BEHAVIOR_NO_TARGET
end

function ember_spirit_searing_chains_custom:GetCooldown(iLevel)
return self.BaseClass.GetCooldown(self, iLevel) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function ember_spirit_searing_chains_custom:GetManaCost(level)
return self.BaseClass.GetManaCost(self,level) 
end

function ember_spirit_searing_chains_custom:GetRadius()
return (self.radius and self.radius or 0) + (self.talents.radius_inc and self.talents.radius_inc or 0)
end

function ember_spirit_searing_chains_custom:GetCastRange(vLocation, hTarget)
return self:GetRadius() - self:GetCaster():GetCastRangeBonus() 
end

function ember_spirit_searing_chains_custom:GetDamage(target)
local damage = self.damage_per_second + self.talents.damage_inc*self:GetCaster():GetAverageTrueAttackDamage(nil)
if target:IsCreep() then
	damage = damage*(1 + self.creeps_damage)
end
return damage
end

function ember_spirit_searing_chains_custom:OnSpellStart()
local caster = self:GetCaster()
local caster_loc = caster:GetAbsOrigin()
local duration = self.duration

caster:EmitSound("Hero_EmberSpirit.SearingChains.Cast")

local cast_pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_ember_spirit/ember_spirit_searing_chains_cast.vpcf", PATTACH_ABSORIGIN, caster)
ParticleManager:SetParticleControl(cast_pfx, 0, caster_loc)
ParticleManager:SetParticleControl(cast_pfx, 1, Vector(radius, 1, 1))
ParticleManager:ReleaseParticleIndex(cast_pfx)

local targets = caster:FindTargets(self:GetRadius(), nil, nil, DOTA_UNIT_TARGET_FLAG_NO_INVIS + DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE)

for _,target in pairs(targets) do
	target:AddNewModifier(caster, self, "modifier_searing_chains_custom_debuff", {duration = self.duration * (1 - target:GetStatusResistance())})
	self:PlayEffect(target)

	if self.talents.has_stun == 1 and (caster:GetAbsOrigin() - target:GetAbsOrigin()):Length2D() > self.talents.stun_pull_distance then 
		local dir = (caster:GetAbsOrigin() -  target:GetAbsOrigin()):Normalized()
		local distance = (caster:GetAbsOrigin() - target:GetAbsOrigin()):Length2D()

		distance = math.max(0, distance - self.talents.stun_pull_distance)
		local point = target:GetAbsOrigin() + dir*distance

		local mod = target:AddNewModifier(caster,  caster:BkbAbility(self, true),  "modifier_generic_arc",  
		{
		  target_x = point.x,
		  target_y = point.y,
		  distance = distance,
		  duration = self.talents.stun_pull_duration,
		  height = 0,
		  fix_end = false,
		  isStun = false,
		  activity = ACT_DOTA_FLAIL,
		})
		if mod then
			target:GenericParticle("particles/units/heroes/hero_marci/marci_rebound_allymovespeed.vpcf", mod)
		end
	end
end

local fist_ability = caster:FindAbilityByName("ember_spirit_sleight_of_fist_custom")
if fist_ability then
	fist_ability:ProcAttack(targets)
end

if self.talents.has_legendary == 1 or self.talents.has_agi == 1 then
	caster:AddNewModifier(caster, self, "modifier_searing_chains_custom_legendary_effect", {})
end

end

function ember_spirit_searing_chains_custom:PlayEffect(target)
if not IsServer() then return end

local caster = self:GetCaster()
target:EmitSound("Hero_EmberSpirit.SearingChains.Target")
local impact_pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_ember_spirit/ember_spirit_searing_chains_start.vpcf", PATTACH_ABSORIGIN_FOLLOW, target)
ParticleManager:SetParticleControl(impact_pfx, 0, caster:GetAbsOrigin())
ParticleManager:SetParticleControlEnt(impact_pfx, 1, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true)
ParticleManager:ReleaseParticleIndex(impact_pfx)
end

function ember_spirit_searing_chains_custom:ProcStun(target)
if not IsServer() then return end
if not target:IsUnit() or target:HasModifier("modifier_searing_chains_custom_stun_cd") then return end
local caster = self:GetCaster()
target:EmitSound("Ember.Chains_stun")
target:AddNewModifier(caster, caster:BkbAbility(self, true), "modifier_bashed", {duration = (1 - target:GetStatusResistance())*self.talents.stun_duration})
target:AddNewModifier(target, nil, "modifier_searing_chains_custom_stun_cd", {duration = self.talents.stun_cd})
end



modifier_searing_chains_custom_tracker = class(mod_hidden)
function modifier_searing_chains_custom_tracker:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.duration = self.ability:GetSpecialValueFor("duration")			
self.ability.damage_per_second = self.ability:GetSpecialValueFor("damage_per_second")
self.ability.radius = self.ability:GetSpecialValueFor("radius")			
self.ability.tick_interval = self.ability:GetSpecialValueFor("tick_interval")	
self.ability.creeps_damage = self.ability:GetSpecialValueFor("creeps_damage")/100

self.damageTable = {attacker = self.parent, ability = self.ability, damage_type = DAMAGE_TYPE_MAGICAL}
end

function modifier_searing_chains_custom_tracker:OnRefresh()
self.ability.duration = self.ability:GetSpecialValueFor("duration")			
self.ability.damage_per_second = self.ability:GetSpecialValueFor("damage_per_second")
end	

function modifier_searing_chains_custom_tracker:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE,
}
end

function modifier_searing_chains_custom_tracker:GetModifierExtraHealthPercentage()
if self.ability.talents.has_agi == 0 then return end
return self.ability.talents.agi_health*(self.parent:HasModifier("modifier_searing_chains_custom_legendary_effect") and self.ability.talents.agi_bonus or 1)
end

function modifier_searing_chains_custom_tracker:AttackEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
if not params.target:IsUnit() then return end

local target = params.target
local mod = self.parent:FindModifierByName("modifier_searing_chains_custom_legendary_effect")

if self.parent:HasModifier("modifier_searing_chains_custom_legendary_effect") or (self.record and params.record == self.record) then 
	local hit_effect = ParticleManager:CreateParticle("particles/units/heroes/hero_monkey_king/monkey_king_quad_tap_hit.vpcf", PATTACH_CUSTOMORIGIN, target)
	ParticleManager:SetParticleControlEnt(hit_effect, 0, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), false) 
	ParticleManager:SetParticleControlEnt(hit_effect, 1, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), false) 
	ParticleManager:ReleaseParticleIndex(hit_effect)
end 

if mod and not params.no_attack_cooldown then
	mod.time = self.ability.talents.legendary_duration
end

if not self.record or params.record ~= self.record then return end

if self.ability.talents.has_stun == 1 then
	self.ability:ProcStun(target)
end

if self.ability.talents.has_legendary == 1 and mod then
	target:EmitSound("Ember.Chains_legendary")
	self.ability:PlayEffect(target)
	local mod = target:FindModifierByName("modifier_searing_chains_custom_debuff")
	local duration = (1 - target:GetStatusResistance())*self.ability.talents.legendary_root
	if mod then
		duration = math.max(mod:GetRemainingTime(), duration)
	end
	target:AddNewModifier(self.parent, self.ability, "modifier_searing_chains_custom_debuff", {duration = duration})
end

end

function modifier_searing_chains_custom_tracker:DamageEvent_out(params)
if not IsServer() then return end
if self.ability.talents.has_heal == 0 then return end
if self.parent ~= params.attacker then return end
local target = params.unit 

if not target:IsUnit() then return end
target:AddNewModifier(self.parent, self.ability, "modifier_searing_chains_custom_heal_reduce", {duration = self.ability.talents.heal_reduce_duration})

local result = self.parent:CheckLifesteal(params)
if not result then return end

local effect = ""
local heal = params.damage*result*self.ability.talents.heal_inc
if target:HasModifier("modifier_searing_chains_custom_debuff") then
	heal = heal*self.ability.talents.heal_bonus
	effect = "particles/items3_fx/octarine_core_lifesteal.vpcf"
end

self.parent:GenericHeal(heal, self.ability, true, effect, "modifier_ember_hero_5")
end


modifier_searing_chains_custom_debuff = class({})
function modifier_searing_chains_custom_debuff:IsHidden() return false end
function modifier_searing_chains_custom_debuff:IsPurgable() return true end
function modifier_searing_chains_custom_debuff:GetTexture() return "ember_spirit_searing_chains" end
function modifier_searing_chains_custom_debuff:GetEffectName() return "particles/units/heroes/hero_ember_spirit/ember_spirit_searing_chains_debuff.vpcf" end
function modifier_searing_chains_custom_debuff:GetEffectAttachType() return PATTACH_ABSORIGIN_FOLLOW end
function modifier_searing_chains_custom_debuff:CheckState()
return 
{
	[MODIFIER_STATE_ROOTED] = true
}
end
function modifier_searing_chains_custom_debuff:OnCreated()
if not IsServer() then return end
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.tick_interval = self.ability.tick_interval
self.damageTable = {victim = self.parent, attacker = self.caster, ability = self.ability, damage_type = DAMAGE_TYPE_MAGICAL}

self:StartIntervalThink(self.tick_interval - FrameTime())
end

function modifier_searing_chains_custom_debuff:OnIntervalThink()
if not IsServer() then return end

self.damageTable.damage = self.ability:GetDamage(self.parent)*self.tick_interval
DoDamage(self.damageTable)

if self.caster:GetQuest() == "Ember.Quest_5" and not self.caster:QuestCompleted() and self.parent:IsRealHero() then 
	self.caster:UpdateQuest(self.tick_interval)
end

end



modifier_searing_chains_custom_heal_reduce = class(mod_hidden)
function modifier_searing_chains_custom_heal_reduce:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.heal_reduce = self.ability.talents.heal_reduce
self.bonus = self.ability.talents.heal_bonus
end 

function modifier_searing_chains_custom_heal_reduce:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET,
  MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE,
	MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE,
}
end

function modifier_searing_chains_custom_heal_reduce:GetModifierLifestealRegenAmplify_Percentage() 
return self.heal_reduce*(self.parent:HasModifier("modifier_searing_chains_custom_debuff") and self.bonus or 1)
end

function modifier_searing_chains_custom_heal_reduce:GetModifierHealAmplify_PercentageTarget() 
return self.heal_reduce*(self.parent:HasModifier("modifier_searing_chains_custom_debuff") and self.bonus or 1)
end

function modifier_searing_chains_custom_heal_reduce:GetModifierHPRegenAmplify_Percentage()
return self.heal_reduce*(self.parent:HasModifier("modifier_searing_chains_custom_debuff") and self.bonus or 1)
end




modifier_searing_chains_custom_legendary_effect = class(mod_hidden)
function modifier_searing_chains_custom_legendary_effect:GetStatusEffectName() return "particles/status_fx/status_effect_legion_commander_duel.vpcf" end
function modifier_searing_chains_custom_legendary_effect:StatusEffectPriority()  return MODIFIER_PRIORITY_ULTRA  end
function modifier_searing_chains_custom_legendary_effect:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.speed = self.ability.talents.legendary_speed

if not IsServer() then return end
self.RemoveForDuel = true

self.parent:EmitSound("Ember.Chain_speed")
self.parent:EmitSound("Ember.Chain_speed2")
self.parent:GenericParticle("particles/ember_spirit/chains_bkb.vpcf", self)

if self.ability.talents.has_legendary == 1 then
	self.ability:EndCd()
	self.sword_effect = self.parent:GenericParticle("particles/ember_spirit/chains_buff_ready.vpcf", self, true)
end

if self.ability.talents.has_agi == 1 then
	self.parent:AddPercentStat({agi = self.ability.talents.agi_inc}, self)
end

self.interval = 0.1
self.max_time = self.ability.talents.legendary_duration
self.time = self.max_time + self.interval

self:OnIntervalThink()
self:StartIntervalThink(self.interval)
end

function modifier_searing_chains_custom_legendary_effect:OnIntervalThink()
if not IsServer() then return end
if self.ended then return end

if self.parent:HasModifier("modifier_ember_spirit_activate_fire_remnant_custom_caster") or self.parent:HasModifier("modifier_ember_spirit_sleight_of_fist_custom_caster") then return end

self.time = self.time - self.interval

if self.time <= 0 then
	self:Destroy()
	self:StartIntervalThink(-1)
else
	self.parent:UpdateUIshort({max_time = self.max_time, time = self.time, stack = self.time, use_zero = 1, style = "EmberChain"})
end

end

function modifier_searing_chains_custom_legendary_effect:OnDestroy()
if not IsServer() then return end
self.ended = true

self.parent:UpdateUIshort({hide = 1, hide_full = 1, style = "EmberChain"})
self.parent:CalculateStatBonus(true)

if self.ability.talents.has_legendary == 0 then return end
self.ability:StartCd()
end

function modifier_searing_chains_custom_legendary_effect:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT,
  MODIFIER_PROPERTY_MODEL_SCALE,
}
end

function modifier_searing_chains_custom_legendary_effect:GetModifierAttackSpeedBonus_Constant()
if self.ability.talents.has_legendary == 0 then return end
return self.speed
end

function modifier_searing_chains_custom_legendary_effect:GetModifierModelScale()
return 25
end



modifier_searing_chains_custom_stun_cd = class(mod_hidden)



