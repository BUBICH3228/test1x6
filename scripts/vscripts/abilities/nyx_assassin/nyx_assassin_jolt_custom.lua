LinkLuaModifier( "modifier_nyx_assassin_jolt_custom_tracker", "abilities/nyx_assassin/nyx_assassin_jolt_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_jolt_custom_damage_count", "abilities/nyx_assassin/nyx_assassin_jolt_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_jolt_custom_legendary_toggle", "abilities/nyx_assassin/nyx_assassin_jolt_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_jolt_custom_legendary_mana", "abilities/nyx_assassin/nyx_assassin_jolt_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_jolt_custom_slow", "abilities/nyx_assassin/nyx_assassin_jolt_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_jolt_custom_cd", "abilities/nyx_assassin/nyx_assassin_jolt_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_jolt_custom_shield_cd", "abilities/nyx_assassin/nyx_assassin_jolt_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_jolt_custom_silence", "abilities/nyx_assassin/nyx_assassin_jolt_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_jolt_custom_silence_cd", "abilities/nyx_assassin/nyx_assassin_jolt_custom", LUA_MODIFIER_MOTION_NONE )

nyx_assassin_jolt_custom = class({})
nyx_assassin_jolt_custom.talents = {}

function nyx_assassin_jolt_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_nyx_assassin/nyx_assassin_mana_burn_start.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_nyx_assassin/nyx_assassin_mana_burn.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_nyx_assassin/nyx_assassin_jolt.vpcf", context )
PrecacheResource( "particle", "particles/nyx_assassin/mind_mana_burn.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_terrorblade/terrorblade_reflection_slow.vpcf", context )
PrecacheResource( "particle", "particles/nyx_assassin/mind_shield.vpcf", context )
PrecacheResource( "particle", "particles/nyx_assassin/mind_silence.vpcf", context )
end

function nyx_assassin_jolt_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
  self.talents =
  {
  	damage_inc = 0,

  	has_slow = 0,
  	range_inc = 0,
  	range_slow = 0,
  	slow_duration = caster:GetTalentValue("modifier_nyx_mind_2", "duration", true),

  	has_cd = 0,
  	heal_inc = 0,
  	cd_inc = 0,
  	cd_max = caster:GetTalentValue("modifier_nyx_mind_3", "max", true),

  	has_silence = 0,
  	silence_duration = caster:GetTalentValue("modifier_nyx_mind_4", "silence", true),
  	silence_thresh = caster:GetTalentValue("modifier_nyx_mind_4", "thresh", true),
  	silence_mana = caster:GetTalentValue("modifier_nyx_mind_4", "mana", true)/100,
  	silence_speed = caster:GetTalentValue("modifier_nyx_mind_4", "speed", true),
  	silence_cd = caster:GetTalentValue("modifier_nyx_mind_4", "talent_cd", true),

  	has_shield = 0,
  	status_inc = 0,
  	shield_cd = caster:GetTalentValue("modifier_nyx_hero_6", "talent_cd", true),
  	shield_duration = caster:GetTalentValue("modifier_nyx_hero_6", "duration", true),
  	shield_amount = caster:GetTalentValue("modifier_nyx_hero_6", "shield", true)/100,
  	shield_amount_nomana = caster:GetTalentValue("modifier_nyx_hero_6", "no_mana", true),

  	has_legendary = 0,
  	legendary_damage_min = caster:GetTalentValue("modifier_nyx_mind_7", "damage_min", true)/100,
  	legendary_damage_max = caster:GetTalentValue("modifier_nyx_mind_7", "damage_max", true)/100,
  	legendary_cd_inc = caster:GetTalentValue("modifier_nyx_mind_7", "cd_inc", true)/100,
  	legendary_mana = caster:GetTalentValue("modifier_nyx_mind_7", "mana", true)/100,
  	legendary_mana_damage = caster:GetTalentValue("modifier_nyx_mind_7", "mana_damage", true)/100,
  	legendary_heal = caster:GetTalentValue("modifier_nyx_mind_7", "heal", true)/100,
  	legendary_duration = caster:GetTalentValue("modifier_nyx_mind_7", "duration", true),
  }
end

if caster:HasTalent("modifier_nyx_mind_1") then
	self.talents.damage_inc = caster:GetTalentValue("modifier_nyx_mind_1", "damage")/100
end

if caster:HasTalent("modifier_nyx_mind_2") then
	self.talents.has_slow = 1
	self.talents.range_inc = caster:GetTalentValue("modifier_nyx_mind_2", "range")
	self.talents.range_slow = caster:GetTalentValue("modifier_nyx_mind_2", "slow")
end

if caster:HasTalent("modifier_nyx_mind_3") then
	self.talents.has_cd = 1
	self.talents.heal_inc = caster:GetTalentValue("modifier_nyx_mind_3", "heal")/100
	self.talents.cd_inc = caster:GetTalentValue("modifier_nyx_mind_3", "cd_inc")
	if IsServer() and not caster:HasModifier("modifier_nyx_assassin_jolt_custom_cd") then
		caster:AddNewModifier(caster, self, "modifier_nyx_assassin_jolt_custom_cd", {})
	end
end

if caster:HasTalent("modifier_nyx_mind_4") then
	self.talents.has_silence = 1
end

if caster:HasTalent("modifier_nyx_hero_6") then
	self.talents.has_shield = 1
	self.talents.status_inc = caster:GetTalentValue("modifier_nyx_hero_6", "status")
	caster:AddSpellEvent(self.tracker, true)
end

if caster:HasTalent("modifier_nyx_mind_7") then
	self.talents.has_legendary = 1
end

end

function nyx_assassin_jolt_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_nyx_assassin_jolt_custom_tracker"
end

function nyx_assassin_jolt_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_nyx_assassin_jolt_custom_legendary_toggle") then
	return "nyx_assassin_mana_burn"
end
return "nyx_assassin_jolt"
end

function nyx_assassin_jolt_custom:GetBehavior()
local bonus = self.talents.has_legendary == 1 and DOTA_ABILITY_BEHAVIOR_AUTOCAST or 0
return DOTA_ABILITY_BEHAVIOR_UNIT_TARGET + DOTA_ABILITY_BEHAVIOR_AOE + DOTA_ABILITY_BEHAVIOR_IGNORE_BACKSWING + bonus
end

function nyx_assassin_jolt_custom:GetCd(level)
local cd_k = 1
local bonus = 0
local caster = self:GetCaster()
if caster:HasModifier("modifier_nyx_assassin_jolt_custom_legendary_toggle") then
	cd_k = 1 + self.talents.legendary_cd_inc
end
if caster:HasModifier("modifier_nyx_assassin_jolt_custom_cd") then
	bonus = self.talents.cd_inc*caster:GetUpgradeStack("modifier_nyx_assassin_jolt_custom_cd")
end
return (self.BaseClass.GetCooldown( self, level ) + bonus)*cd_k
end

function nyx_assassin_jolt_custom:GetCooldown(level)
return self:GetCd(level)
end

function nyx_assassin_jolt_custom:GetAOERadius()
return self.radius and self.radius or 0
end

function nyx_assassin_jolt_custom:OnSpellStart()
local caster = self:GetCaster()
local target = self:GetCursorTarget()
local legendary_mod = caster:HasModifier("modifier_nyx_assassin_jolt_custom_legendary_toggle")

local hit_effect = ParticleManager:CreateParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_mana_burn_start.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, caster)
ParticleManager:SetParticleControlEnt(hit_effect, 0, caster, PATTACH_POINT_FOLLOW, "attach_mouth", caster:GetAbsOrigin(), false) 
ParticleManager:ReleaseParticleIndex(hit_effect)

if not legendary_mod then
	local beam_effect = ParticleManager:CreateParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_jolt.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, caster)
	ParticleManager:SetParticleControlEnt(beam_effect, 0, caster, PATTACH_POINT_FOLLOW, "attach_mouth", caster:GetAbsOrigin(), false) 
	ParticleManager:SetParticleControlEnt(beam_effect, 1, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), false) 
	ParticleManager:ReleaseParticleIndex(beam_effect)
	
	caster:EmitSound("Hero_NyxAssassin.Jolt.Cast")
	target:EmitSound("Hero_NyxAssassin.Jolt.Target")
else
	caster:EmitSound("Hero_NyxAssassin.ManaBurn.Cast")
	target:EmitSound("Hero_NyxAssassin.ManaBurn.Target")
	target:EmitSound("Nyx.Mind_legendary_mana")
end

if target:TriggerSpellAbsorb(self) then return end

local damage = 0 
local no_mana = target:IsCreep() or target:GetMaxMana() <= 0

local damage_mod = target:FindModifierByName("modifier_nyx_assassin_jolt_custom_damage_count")
if damage_mod and damage_mod.damage_stack then
	damage = damage + damage_mod.damage_stack
	damage_mod:Destroy()
end

if no_mana then
	damage = damage + self.damage_creeps 
else
	damage = damage + target:GetMaxMana()*self.max_mana_as_damage_pct
end

if self.talents.has_legendary == 1 and not no_mana then
	damage = (self.talents.legendary_damage_min + (self.talents.legendary_damage_max - self.talents.legendary_damage_min)*(1 - target:GetManaPercent()/100))*target:GetMaxHealth()
end

damage = damage*(1 + self.talents.damage_inc)

local impale = caster:FindAbilityByName("nyx_assassin_impale_custom")
local damageTable = {attacker = caster, damage = damage, ability = self, damage_type = DAMAGE_TYPE_MAGICAL}

for _,aoe_target in pairs(caster:FindTargets(self.radius, target:GetAbsOrigin())) do
	aoe_target:GenericParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_mana_burn.vpcf")
	damageTable.victim = aoe_target

	if not legendary_mod then
		local real_damage = DoDamage(damageTable)
		if self.talents.has_legendary == 1 then
			aoe_target:SendNumber(24, real_damage)
		end
	else
		aoe_target:AddNewModifier(caster, self, "modifier_nyx_assassin_jolt_custom_legendary_mana", {duration = self.talents.legendary_duration + 0.1})
	end

	if impale then
		impale:AbilityHit(aoe_target)
	end

	if self.talents.has_silence == 1 then
		if aoe_target:GetManaPercent() <= self.talents.silence_thresh then
			if not aoe_target:HasModifier("modifier_nyx_assassin_jolt_custom_silence_cd") then
				aoe_target:EmitSound("Nyx.Mind_silence")
				aoe_target:AddNewModifier(caster, self, "modifier_nyx_assassin_jolt_custom_silence_cd", {duration = self.talents.silence_cd})
				aoe_target:AddNewModifier(caster, self, "modifier_nyx_assassin_jolt_custom_silence", {duration = self.talents.silence_duration*(1 - aoe_target:GetStatusResistance())})
			end
		else
			aoe_target:Script_ReduceMana(aoe_target:GetMaxMana()*self.talents.silence_mana, self)
		end
	end

	if self.talents.has_slow == 1 then
		aoe_target:AddNewModifier(caster, self, "modifier_nyx_assassin_jolt_custom_slow", {duration = self.talents.slow_duration})
	end
end

if self.talents.has_cd == 1 then
	caster:AddNewModifier(caster, self, "modifier_nyx_assassin_jolt_custom_cd", {target = target:entindex()})
end

self:EndCooldown()
self:StartCooldown(self:GetCd(self:GetLevel() - 1)*caster:GetCooldownReduction())
end



modifier_nyx_assassin_jolt_custom_tracker = class(mod_hidden)
function modifier_nyx_assassin_jolt_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.max_mana_as_damage_pct = self.ability:GetSpecialValueFor("max_mana_as_damage_pct")/100
self.ability.damage_echo_duration = self.ability:GetSpecialValueFor("damage_echo_duration")	
self.ability.damage_echo_pct = self.ability:GetSpecialValueFor("damage_echo_pct")/100
self.ability.no_max_mana = self.ability:GetSpecialValueFor("no_max_mana")	
self.ability.radius = self.ability:GetSpecialValueFor("radius")	
self.ability.damage_creeps = self.ability:GetSpecialValueFor("damage_creeps")	

self.parent:AddDamageEvent_out(self, true)
end

function modifier_nyx_assassin_jolt_custom_tracker:OnRefresh()
self.ability.max_mana_as_damage_pct = self.ability:GetSpecialValueFor("max_mana_as_damage_pct")/100	
self.ability.damage_creeps = self.ability:GetSpecialValueFor("damage_creeps")	
end

function modifier_nyx_assassin_jolt_custom_tracker:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_CAST_RANGE_BONUS_STACKING,
	MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING
}
end

function modifier_nyx_assassin_jolt_custom_tracker:GetModifierCastRangeBonusStacking()
return self.ability.talents.range_inc
end

function modifier_nyx_assassin_jolt_custom_tracker:GetModifierStatusResistanceStacking()
return self.ability.talents.status_inc
end

function modifier_nyx_assassin_jolt_custom_tracker:DamageEvent_out(params)
if not IsServer() then return end
if not params.unit:IsUnit() then return end

local unit = params.unit
local attacker_owner = params.attacker:FindOwner()
if attacker_owner ~= self.parent then return end

if self.ability.talents.has_cd == 1 and params.inflictor and params.inflictor == self.ability then
	local result = self.parent:CanLifesteal(unit)
	if result then
		self.parent:GenericHeal(result*params.damage*self.ability.talents.heal_inc, self.ability, true, "particles/generic/lifesteal_blue.vpcf", "modifier_nyx_mind_3")
	end
end

local damage = math.floor(params.damage*self.ability.damage_echo_pct)
if damage <= 0 then return end

unit:AddNewModifier(self.parent, self.ability, "modifier_nyx_assassin_jolt_custom_damage_count", {duration = self.ability.damage_echo_duration, damage = damage})
end

function modifier_nyx_assassin_jolt_custom_tracker:SpellEvent(params)
if not IsServer() then return end
if self.ability.talents.has_shield == 0 then return end

local unit = params.unit
if unit:GetTeamNumber() == self.parent:GetTeamNumber() then return end
if unit:IsCreep() then return end

if not params.target or self.parent ~= params.target then return end
if self.parent:PassivesDisabled() then return end
if self.parent:HasModifier("modifier_nyx_assassin_jolt_custom_shield_cd") then return end

local shield = unit:GetMaxMana() > 0 and unit:GetMaxMana()*self.ability.talents.shield_amount or self.ability.talents.shield_amount_nomana

self.parent:AddNewModifier(self.parent, self.ability, "modifier_nyx_assassin_jolt_custom_shield_cd", {duration = self.ability.talents.shield_cd})
local mod = self.parent:AddNewModifier(self.parent, self.ability, "modifier_generic_shield",
{
	max_shield = shield,
	start_full = 1,
	duration = self.ability.talents.shield_duration,
	shield_talent = "modifier_nyx_hero_6",
})

if mod then
	self.parent:EmitSound("Nyx.Mind_shield")
	self.cast_effect = ParticleManager:CreateParticle("particles/nyx_assassin/mind_shield.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, self.parent)
	ParticleManager:SetParticleControlEnt( self.cast_effect, 0,  self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc",  self.parent:GetAbsOrigin(), true )
	ParticleManager:SetParticleControl( self.cast_effect, 1, self.parent:GetAbsOrigin() )
	ParticleManager:SetParticleControlEnt( self.cast_effect, 2,  self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc",  self.parent:GetAbsOrigin(), true )
	mod:AddParticle( self.cast_effect, false, false, -1, false, false  )

	mod:SetHitFunction(function(damage)
		self.parent:GiveMana(damage)
		self.parent:SendNumber(11, damage)
		self.parent:GenericParticle("particles/generic/lifesteal_blue.vpcf")
	end)
end

local beam_effect = ParticleManager:CreateParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_jolt.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, unit)
ParticleManager:SetParticleControlEnt(beam_effect, 0, unit, PATTACH_POINT_FOLLOW, "attach_mouth", unit:GetAbsOrigin(), false) 
ParticleManager:SetParticleControlEnt(beam_effect, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), false) 
ParticleManager:ReleaseParticleIndex(beam_effect)

self.parent:EmitSound("Nyx.Mind_shield_burn")
self.parent:GenericParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_mana_burn.vpcf")
end



modifier_nyx_assassin_jolt_custom_damage_count = class(mod_hidden)
function modifier_nyx_assassin_jolt_custom_damage_count:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.duration = self.ability.damage_echo_duration
self.damage_stack = 0

if not IsServer() then return end
self:AddStack(table.damage)
end

function modifier_nyx_assassin_jolt_custom_damage_count:OnRefresh(table)
if not IsServer() then return end
self:AddStack(table.damage)
end

function modifier_nyx_assassin_jolt_custom_damage_count:AddStack(damage)
if not IsServer() then return end
local stack = damage
self.damage_stack = self.damage_stack + stack

Timers:CreateTimer(self.duration, function()
	if IsValid(self) then
		self.damage_stack = self.damage_stack - stack
	end
end)

end


modifier_nyx_assassin_jolt_custom_legendary_toggle = class(mod_hidden)
function modifier_nyx_assassin_jolt_custom_legendary_toggle:RemoveOnDeath() return false end
function modifier_nyx_assassin_jolt_custom_legendary_toggle:OnCreated()


end


modifier_nyx_assassin_jolt_custom_legendary_mana = class(mod_visible)
function modifier_nyx_assassin_jolt_custom_legendary_mana:GetTexture() return "nyx_assassin_mana_burn" end
function modifier_nyx_assassin_jolt_custom_legendary_mana:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.max = self.ability.talents.legendary_duration + 1
self.mana = self.ability.talents.legendary_mana/self.max
self.mana_damage = self.ability.talents.legendary_mana_damage

if not IsServer() then return end
self.count = 0
self.parent:GenericParticle("particles/nyx_assassin/mind_mana_burn.vpcf",self)

self.damageTable = {victim = self.parent, attacker = self.caster, ability = self.ability, damage_type = DAMAGE_TYPE_MAGICAL}

self:OnIntervalThink()
self:StartIntervalThink(1)
end

function modifier_nyx_assassin_jolt_custom_legendary_mana:OnRefresh()
if not IsServer() then return end
self.count = 0
end

function modifier_nyx_assassin_jolt_custom_legendary_mana:OnIntervalThink()
if not IsServer() then return end

local mana = self.mana*self.parent:GetMaxMana()
local real_mana = self.parent:Script_ReduceMana(mana, self.ability) 

if real_mana > 0 then
self.damageTable.damage = real_mana*self.mana_damage*(1 + self.ability.talents.damage_inc)
	DoDamage(self.damageTable, "modifier_nyx_mind_7")
end

self.count = self.count + 1
if self.count >= self.max then
	self:Destroy()
	return
end

end


modifier_nyx_assassin_jolt_custom_slow = class(mod_hidden)
function modifier_nyx_assassin_jolt_custom_slow:IsPurgable() return true end
function modifier_nyx_assassin_jolt_custom_slow:OnCreated()
self.slow = self:GetAbility().talents.range_slow
self:GetParent():GenericParticle("particles/units/heroes/hero_terrorblade/terrorblade_reflection_slow.vpcf", self)
end

function modifier_nyx_assassin_jolt_custom_slow:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_nyx_assassin_jolt_custom_slow:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end


modifier_nyx_assassin_jolt_custom_cd = class(mod_visible)
function modifier_nyx_assassin_jolt_custom_cd:GetTexture() return "buffs/nyx_assassin/mind_3" end
function modifier_nyx_assassin_jolt_custom_cd:RemoveOnDeath() return false end
function modifier_nyx_assassin_jolt_custom_cd:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.max = self.ability.talents.cd_max

if not IsServer() then return end
self.target = table.target
self:SetStackCount(1)
end

function modifier_nyx_assassin_jolt_custom_cd:OnRefresh(table)
if not IsServer() then return end

if table.target ~= self.target then
	self:OnCreated(table)
	return
elseif self:GetStackCount() < self.max then
	self:IncrementStackCount()
end

end

function modifier_nyx_assassin_jolt_custom_cd:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_TOOLTIP
}
end

function modifier_nyx_assassin_jolt_custom_cd:OnTooltip()
return self:GetStackCount()*self.ability.talents.cd_inc
end

modifier_nyx_assassin_jolt_custom_silence = class(mod_hidden)
function modifier_nyx_assassin_jolt_custom_silence:IsPurgable() return true end
function modifier_nyx_assassin_jolt_custom_silence:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.speed = self.ability.talents.silence_speed
self.parent:GenericParticle("particles/nyx_assassin/mind_silence.vpcf", self)
end

function modifier_nyx_assassin_jolt_custom_silence:CheckState()
return
{
	[MODIFIER_STATE_SILENCED] = true,
}
end

function modifier_nyx_assassin_jolt_custom_silence:GetEffectName() return "particles/generic_gameplay/generic_silenced.vpcf" end
function modifier_nyx_assassin_jolt_custom_silence:ShouldUseOverheadOffset() return true end
function modifier_nyx_assassin_jolt_custom_silence:GetEffectAttachType() return PATTACH_OVERHEAD_FOLLOW end
function modifier_nyx_assassin_jolt_custom_silence:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT
}
end

function modifier_nyx_assassin_jolt_custom_silence:GetModifierAttackSpeedBonus_Constant()
return self.speed
end


modifier_nyx_assassin_jolt_custom_shield_cd = class(mod_cd)
function modifier_nyx_assassin_jolt_custom_shield_cd:GetTexture() return "buffs/nyx_assassin/hero_6" end


modifier_nyx_assassin_jolt_custom_silence_cd = class(mod_hidden)