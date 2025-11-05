LinkLuaModifier( "modifier_witch_doctor_death_ward_custom_tracker", "abilities/witch_doctor/witch_doctor_death_ward_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_death_ward_custom", "abilities/witch_doctor/witch_doctor_death_ward_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_death_ward_custom_caster", "abilities/witch_doctor/witch_doctor_death_ward_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_death_ward_custom_unit", "abilities/witch_doctor/witch_doctor_death_ward_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_death_ward_custom_damage_reduce", "abilities/witch_doctor/witch_doctor_death_ward_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_death_ward_custom_bkb_cd", "abilities/witch_doctor/witch_doctor_death_ward_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_death_ward_custom_root", "abilities/witch_doctor/witch_doctor_death_ward_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_death_ward_custom_root_cd", "abilities/witch_doctor/witch_doctor_death_ward_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_death_ward_custom_shard", "abilities/witch_doctor/witch_doctor_death_ward_custom", LUA_MODIFIER_MOTION_NONE )

witch_doctor_death_ward_custom = class({})
witch_doctor_death_ward_custom.talents = {}
witch_doctor_death_ward_custom.wards = {}

function witch_doctor_death_ward_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_witchdoctor/witchdoctor_ward_cast_staff_fire.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_witchdoctor/witchdoctor_ward_attack.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_witchdoctor/witchdoctor_ward_skull.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/ward_legendary_end.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/ward_damage_reduce.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/ward_root.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/ward_shard_cast.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/ward_shard_castb.vpcf", context )
end

function witch_doctor_death_ward_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
	self.init = true
	self.talents =
	{
		damage_inc = 0,

		cd_inc = 0,
		duration_inc = 0,
		linger_inc = 0,

		has_heal = 0,
		magic_bonus = 0,
		heal_bonus = 0,

		has_auto = 0,
		auto_range = 0,
		auto_damage = 0,
		auto_max = caster:GetTalentValue("modifier_witch_doctor_deathward_3", "max", true),
		auto_duration = caster:GetTalentValue("modifier_witch_doctor_deathward_3", "duration", true),
		auto_bva = caster:GetTalentValue("modifier_witch_doctor_deathward_3", "bva", true),

		has_root = 0,
		root_speed = 0,
		root_chance = caster:GetTalentValue("modifier_witch_doctor_deathward_4", "chance", true),
		root_vision = caster:GetTalentValue("modifier_witch_doctor_deathward_4", "vision", true),
		root_duration = caster:GetTalentValue("modifier_witch_doctor_deathward_4", "root", true),
		root_cd = caster:GetTalentValue("modifier_witch_doctor_deathward_4", "talent_cd", true),

		has_bkb = 0,
		bkb_duration = caster:GetTalentValue("modifier_witch_doctor_hero_8", "bkb", true),
		bkb_cd = caster:GetTalentValue("modifier_witch_doctor_hero_8", "bkb_cd", true),
		bkb_damage = caster:GetTalentValue("modifier_witch_doctor_hero_8", "damage_reduce", true),
		bkb_damage_duration = caster:GetTalentValue("modifier_witch_doctor_hero_8", "duration", true),

		has_legendary = 0,
		legendary_bva = caster:GetTalentValue("modifier_witch_doctor_deathward_7", "bva", true),
		legendary_health = caster:GetTalentValue("modifier_witch_doctor_deathward_7", "health", true)/100,
		legendary_magic = caster:GetTalentValue("modifier_witch_doctor_deathward_7", "magic", true),
		legendary_armor = caster:GetTalentValue("modifier_witch_doctor_deathward_7", "armor", true),

		has_cask_legendary = 0,
	}
end

if caster:HasTalent("modifier_witch_doctor_deathward_1") then
  self.talents.damage_inc = caster:GetTalentValue("modifier_witch_doctor_deathward_1", "damage")/100
end

if caster:HasTalent("modifier_witch_doctor_deathward_2") then
  self.talents.cd_inc = caster:GetTalentValue("modifier_witch_doctor_deathward_2", "cd")
  self.talents.duration_inc = caster:GetTalentValue("modifier_witch_doctor_deathward_2", "duration")
  self.talents.linger_inc = caster:GetTalentValue("modifier_witch_doctor_deathward_2", "linger")
end

if caster:HasTalent("modifier_witch_doctor_hero_4") then
	self.talents.has_heal = 1
  self.talents.heal_bonus = caster:GetTalentValue("modifier_witch_doctor_hero_4", "heal")/100
  self.talents.magic_bonus = caster:GetTalentValue("modifier_witch_doctor_hero_4", "magic")
end

if caster:HasTalent("modifier_witch_doctor_deathward_3") then
	self.talents.has_auto = 1
  self.talents.auto_range = caster:GetTalentValue("modifier_witch_doctor_deathward_3", "range")
  self.talents.auto_damage = caster:GetTalentValue("modifier_witch_doctor_deathward_3", "damage")/100
  caster:AddSpellEvent(self.tracker, true)
end

if caster:HasTalent("modifier_witch_doctor_deathward_4") then
	self.talents.has_root = 1
  self.talents.root_speed = caster:GetTalentValue("modifier_witch_doctor_deathward_4", "speed")/100
end

if caster:HasTalent("modifier_witch_doctor_hero_8") then
	self.talents.has_bkb = 1
end

if caster:HasTalent("modifier_witch_doctor_deathward_7") then
  self.talents.has_legendary = 1
end

if caster:HasTalent("modifier_witch_doctor_cask_7") then
  self.talents.has_cask_legendary = 1
end

end

function witch_doctor_death_ward_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_witch_doctor_ward_1") then
  return "witch_doctor/ribbitar_icon/witch_doctor_death_ward"
end
return "witch_doctor_death_ward"
end

function witch_doctor_death_ward_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_witch_doctor_death_ward_custom_tracker"
end

function witch_doctor_death_ward_custom:GetChannelTime()
return self.channel and self.channel or 0
end

function witch_doctor_death_ward_custom:GetCooldown(level)
return self.BaseClass.GetCooldown( self, level ) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function witch_doctor_death_ward_custom:OnSpellStart()
local caster = self:GetCaster()
local point = self:GetCursorPosition()
self.ward = self:CreateWard(point)
caster:AddNewModifier(caster, self, "modifier_witch_doctor_death_ward_custom_caster", {ward = self.ward:entindex(), duration = self:GetChannelTime()})

self:EndCd()
end

function witch_doctor_death_ward_custom:CreateWard(point, source)
local caster = self:GetCaster()
local duration = self.channel 

if self.talents.has_legendary == 1 then
	duration = duration + self.talents.duration_inc
else
	duration = duration + 0.3
end

if source and source == "auto" then
	duration = self.talents.auto_duration
end

if source and source == "shard" then
	local ability = caster:FindAbilityByName("witch_doctor_voodoo_switcheroo_custom")
	if ability then
		duration = ability:GetSpecialValueFor("duration")
	end
end

local ward = CreateUnitByName( "npc_dota_witch_doctor_death_ward_custom", point, true, caster, nil, caster:GetTeamNumber() )
local new_model_name = "models/heroes/witchdoctor/witchdoctor_ward.vmdl"
if caster:HasModifier("modifier_witch_doctor_ward_1") then
  new_model_name = "models/items/witchdoctor/wd_ward/ribbitar_ward/ribbitar_ward.vmdl"
elseif caster:HasModifier("modifier_witch_doctor_ward_2") then
  new_model_name = "models/items/witchdoctor/wd_ward/monke_monkes_puppet/monke_monkes_puppet.vmdl"
elseif caster:HasModifier("modifier_witch_doctor_ward_3") then
  new_model_name = "models/items/witchdoctor/wd_ward/record_holder_grower_ward/record_holder_grower_ward.vmdl"
elseif caster:HasModifier("modifier_witch_doctor_ward_4") then
  new_model_name = "models/items/witchdoctor/wd_ward/teller_of_the_auspice_ability/teller_of_the_auspice_ability.vmdl"
elseif caster:HasModifier("modifier_witch_doctor_ward_5") then
  new_model_name = "models/items/witchdoctor/wd_ward/wd_voodoo_harvest_ability/wd_voodoo_harvest_ability.vmdl"
elseif caster:HasModifier("modifier_witch_doctor_ward_6") then
  new_model_name = "models/items/witchdoctor/wd_ward/father_of_the_fungal_forest_death_ward/father_of_the_fungal_forest_death_ward.vmdl"
elseif caster:HasModifier("modifier_witch_doctor_ward_7") then
  new_model_name = "models/items/witchdoctor/wd_ward/ti8_wd_spore_gardener_spore_abomination_ti8/ti8_wd_spore_gardener_spore_abomination_ti8.vmdl"
elseif caster:HasModifier("modifier_witch_doctor_ward_8") then
  new_model_name = "models/items/witchdoctor/wd_ward/wd_voodoo_doc_ward/wd_voodoo_doc_ward.vmdl"
end
if new_model_name then
    ward:SetOriginalModel(new_model_name)
    --ward:SetModel(new_model_name)
end
ward:SetControllableByPlayer(caster:GetId(), false)
ward:SetOwner(caster)
FindClearSpaceForUnit(ward, point, false)
ward.owner = caster
ward.is_wd_ward = true
ward:AddNewModifier(caster, self, "modifier_witch_doctor_death_ward_custom", {source = source})
ward:AddNewModifier(caster, self, "modifier_witch_doctor_death_ward_custom_unit", {source = source})
ward:AddNewModifier(caster, self, "modifier_kill", {duration = duration})

return ward
end

function witch_doctor_death_ward_custom:OnChannelFinish(bInterrupted)
local caster = self:GetCaster()
self:StartCd()

caster:RemoveModifierByName("modifier_witch_doctor_death_ward_custom_caster")
if not IsValid(self.ward) then return end

if self.talents.linger_inc > 0 then
	local mod = self.ward:FindModifierByName("modifier_kill")
	if mod then
		mod:SetDuration(self.talents.linger_inc, true)
	end
else
	self.ward:RemoveModifierByName("modifier_witch_doctor_death_ward_custom")
	self.ward = nil
end

end

function witch_doctor_death_ward_custom:OnProjectileHit_ExtraData(target, location, table)
local caster = self:GetCaster()
local particle = table.particle
local ward = EntIndexToHScript(table.ward)

if particle then
  ParticleManager:DestroyParticle(particle, false)
  ParticleManager:ReleaseParticleIndex(particle)
end

if not target then return end
if not IsValid(ward) then return end

local no_miss = RollPseudoRandomPercentage(self.bonus_accuracy, 5194, ward)
local attacker = ward
local fake = true
if self.talents.has_legendary == 1 then
	attacker = caster
	fake = false
end

attacker.wd_ward_attack = ward
attacker:PerformAttack(target, true, true, true, false, false, fake, no_miss)
attacker.wd_ward_attack = nil
end

function witch_doctor_death_ward_custom:OnProjectileThink_ExtraData(vLocation, table)
local particle = table.particle
local target = EntIndexToHScript(table.target)
if not IsValid(target) or not particle then return end

ParticleManager:SetParticleControl(particle, 1, target:GetAttachmentOrigin(target:ScriptLookupAttachment("attach_hitloc")))
end

function witch_doctor_death_ward_custom:GetDamage()
return self.damage + self.talents.damage_inc*self:GetCaster():GetAverageTrueAttackDamage(nil)
end


modifier_witch_doctor_death_ward_custom = class(mod_hidden)
function modifier_witch_doctor_death_ward_custom:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.has_legendary = self.ability.talents.has_legendary
self.radius = self.ability.attack_range_tooltip + self.ability.talents.auto_range
self.bva = self.has_legendary == 1 and self.ability.talents.legendary_bva or self.ability.bva

if not IsServer() then return end
self.ability.wards[self.parent] = true

self.is_auto = false
if table.source then
	if table.source == "auto" then
		self.is_auto = true
		self.bva = self.ability.talents.auto_bva
	end
	if table.source == "shard" then
		self.is_shard = true
		local ability = self.caster:FindAbilityByName("witch_doctor_voodoo_switcheroo_custom")
		if ability then
			self.bva = ability:GetSpecialValueFor("bva")
		end
	end
end

self.attack_count = 0
self.forced_target = nil
self.speed = self.parent:GetProjectileSpeed() * (1 + self.ability.talents.root_speed)
self.source_attach = self.parent:GetAttachmentOrigin(self.parent:ScriptLookupAttachment("attach_attack1"))

local skull_fx_name = "particles/units/heroes/hero_witchdoctor/witchdoctor_ward_skull.vpcf"
if self.caster:HasModifier("modifier_witch_doctor_ward_1") then
  skull_fx_name = "particles/econ/items/witch_doctor/witch_doctor_ribbitar/witchdoctor_ribbitar_ward_skull.vpcf"
end
self.wardParticle = ParticleManager:CreateParticle(skull_fx_name, PATTACH_POINT_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(self.wardParticle, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControl(self.wardParticle, 2, self.parent:GetAbsOrigin())
self:AddParticle(self.wardParticle, false, false, -1, true, false)

if self.caster:HasModifier("modifier_witch_doctor_ward_6") then
  self.wardParticle_ambient_item = ParticleManager:CreateParticle("particles/econ/items/witch_doctor/wd_2021_cache/wd_2021_cache_death_ward.vpcf", PATTACH_POINT_FOLLOW, self.parent)
  ParticleManager:SetParticleControlEnt(self.wardParticle_ambient_item, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControlEnt(self.wardParticle_ambient_item, 7, self.parent, PATTACH_POINT_FOLLOW, "attach_candle_fx_01", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControlEnt(self.wardParticle_ambient_item, 8, self.parent, PATTACH_POINT_FOLLOW, "attach_candle_fx_02", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControlEnt(self.wardParticle_ambient_item, 9, self.parent, PATTACH_POINT_FOLLOW, "attach_candle_fx_03", self.parent:GetAbsOrigin(), true)
  self:AddParticle(self.wardParticle_ambient_item, false, false, -1, true, false)
elseif self.caster:HasModifier("modifier_witch_doctor_ward_8") then
  self.wardParticle_ambient_item = ParticleManager:CreateParticle("particles/econ/items/witch_doctor/wd_voodoo_doc/wd_voodoo_doc_summons_ambient.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
  ParticleManager:SetParticleControlEnt(self.wardParticle_ambient_item, 6, self.parent, PATTACH_POINT_FOLLOW, "attach_flute", self.parent:GetAbsOrigin(), true)
  self:AddParticle(self.wardParticle_ambient_item, false, false, -1, true, false)
end

self.attack_projectile_name = "particles/units/heroes/hero_witchdoctor/witchdoctor_ward_attack.vpcf"
if self.caster:HasModifier("modifier_witch_doctor_ward_1") then
  self.attack_projectile_name = "particles/econ/items/witch_doctor/witch_doctor_ribbitar/witch_doctor_ribbitar_ward_attack.vpcf"
end

self.cask_mod = self.caster:FindModifierByName("modifier_witch_doctor_paralyzing_cask_custom_tracker")

if self.has_legendary == 1 then
	self.parent:EmitSound("WD.Ward_legendary_loop")
	local health = self.caster:GetMaxHealth()*self.ability.talents.legendary_health
	self.parent:SetMaxHealth(health)
	self.parent:SetHealth(health)
	self.parent:SetPhysicalArmorBaseValue(self.ability.talents.legendary_armor)
	self.parent:SetBaseMagicalResistanceValue(self.ability.talents.legendary_magic)
end

self.info = 
{
	EffectName = "",
	Ability = self.ability,
	iMoveSpeed = self.speed,
	Source = self.parent,
	bDodgeable = true,
	iSourceAttachment = DOTA_PROJECTILE_ATTACHMENT_ATTACK_1, 
}

self:StartIntervalThink(0.1)
end

function modifier_witch_doctor_death_ward_custom:OnIntervalThink()
if not IsServer() then return end
local interval = 1/self.parent:GetAttacksPerSecond(true)
local target

if IsValid(self.forced_target) and self.forced_target:IsAlive() and not self.forced_target:IsInvulnerable() and not self.forced_target:IsOutOfGame()
 and self.caster:CanEntityBeSeenByMyTeam(self.forced_target) and not self.forced_target:IsAttackImmune() and (self.forced_target:GetAbsOrigin() - self.parent:GetAbsOrigin()):Length2D() <= self.radius then
	target = self.forced_target
else
	self.forced_target = nil
end

if not target then
	target = self.parent:RandomTarget(self.radius, nil, DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE + DOTA_UNIT_TARGET_FLAG_NOT_ATTACK_IMMUNE)
end

if target then
	local vec = (target:GetAbsOrigin() - self.parent:GetAbsOrigin()):Normalized()
	vec.z = 0
	local particle = ParticleManager:CreateParticle(self.attack_projectile_name, PATTACH_WORLDORIGIN, nil)
	ParticleManager:SetParticleControl( particle, 0, self.source_attach)
	ParticleManager:SetParticleControlForward( particle, 0, vec )
	ParticleManager:SetParticleControl(particle, 1, target:GetAttachmentOrigin(target:ScriptLookupAttachment("attach_hitloc")))
	ParticleManager:SetParticleControl(particle, 2, Vector(self.speed, 0, 0))

	self.info.Target = target
	self.info.ExtraData =
	{
		particle = particle,
		ward = self.parent:entindex(),
		target = target:entindex(),
	}
	ProjectileManager:CreateTrackingProjectile( self.info )

	if self.ability.talents.has_cask_legendary == 1 and self.cask_mod then
		self.cask_mod:AttackStartEvent_out({attacker = self.caster, ward_unit = self.parent:entindex(), target = target})
	end

	self.parent:EmitSound("Hero_WitchDoctor_Ward.Attack")
	if self.wardParticle then
		ParticleManager:SetParticleControlForward(self.wardParticle, 1, vec)
	end
	if target:IsHero() then
		self.forced_target = target
	end
	if target:IsRealHero() then
		AddFOWViewer(target:GetTeamNumber(), self.parent:GetAbsOrigin(), 50, 2, false)
	end
	if self.is_auto then
		self.attack_count = self.attack_count + 1
		if self.attack_count >= self.ability.talents.auto_max then
			self:Destroy()
			return
		end
	end
end

self:StartIntervalThink(interval)
end

function modifier_witch_doctor_death_ward_custom:SetTarget(target)
if not IsServer() then return end
if not IsValid(target) then return end
if not target:IsUnit() or target:GetTeamNumber() == self.caster:GetTeamNumber() then return end

local error = nil
if (target:GetAbsOrigin() - self.parent:GetAbsOrigin()):Length2D() > self.radius then
	error = "witch_doctor_range"
end

if target:IsAttackImmune() or target:IsInvulnerable() then
	error = "witch_doctor_ghost"
end

if error then
	CustomGameEventManager:Send_ServerToPlayer(PlayerResource:GetPlayer(self.caster:GetId()), 'CreateIngameErrorMessage', {message = error})
	return
end
self.forced_target = target
end

function modifier_witch_doctor_death_ward_custom:OnDestroy()
if not IsServer() then return end
self.ability.wards[self.parent] = nil

local mod = self.caster:FindModifierByName("modifier_witch_doctor_death_ward_custom_caster")
if mod and IsValid(mod.unit) and mod.unit == self.parent then
	self.caster:Interrupt()
end

if self.has_legendary == 1 then
	self.parent:StopSound("WD.Ward_legendary_loop")
end

self.parent:EmitSound("WD.Ward_legendary_end")
local effect = ParticleManager:CreateParticle("particles/witch_doctor/ward_legendary_end.vpcf", PATTACH_WORLDORIGIN, nil)
ParticleManager:SetParticleControl( effect, 0, self.parent:GetOrigin())
ParticleManager:ReleaseParticleIndex(effect)

self.parent:AddNoDraw()
self.parent:Kill(nil, nil)
end

function modifier_witch_doctor_death_ward_custom:CheckState()
local result =
{
	[MODIFIER_STATE_DISARMED] = true,
	[MODIFIER_STATE_ROOTED] = true,
	[MODIFIER_STATE_CANNOT_BE_MOTION_CONTROLLED] = true,
}
if self.has_legendary == 0 then
	result[MODIFIER_STATE_INVULNERABLE] = true
	result[MODIFIER_STATE_OUT_OF_GAME] = true
else
	result[MODIFIER_STATE_DEBUFF_IMMUNE] = true
end

if self.is_auto or self.is_shard or self.has_legendary == 0 then
	result[MODIFIER_STATE_NO_HEALTH_BAR] = true
	result[MODIFIER_STATE_UNTARGETABLE] = true
end

return result
end

function modifier_witch_doctor_death_ward_custom:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_DISABLE_TURNING,
	MODIFIER_PROPERTY_BASE_ATTACK_TIME_CONSTANT,
	MODIFIER_PROPERTY_ATTACK_RANGE_BONUS,
	MODIFIER_PROPERTY_BASEATTACK_BONUSDAMAGE,
	MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PHYSICAL,
	MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_MAGICAL,
	MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PURE,
  MODIFIER_PROPERTY_OVERRIDE_ANIMATION,
}
end

function modifier_witch_doctor_death_ward_custom:GetOverrideAnimation()
return ACT_DOTA_IDLE
end

function modifier_witch_doctor_death_ward_custom:GetAbsoluteNoDamagePhysical()
return (self.is_auto or self.is_shard) and 1 or 0
end

function modifier_witch_doctor_death_ward_custom:GetAbsoluteNoDamageMagical()
return (self.is_auto or self.is_shard) and 1 or 0
end

function modifier_witch_doctor_death_ward_custom:GetAbsoluteNoDamagePure()
return (self.is_auto or self.is_shard) and 1 or 0
end

function modifier_witch_doctor_death_ward_custom:GetModifierDisableTurning()
return 1
end

function modifier_witch_doctor_death_ward_custom:GetModifierAttackRangeBonus()
return self.radius
end

function modifier_witch_doctor_death_ward_custom:GetModifierBaseAttackTimeConstant()
return self.bva
end

modifier_witch_doctor_death_ward_custom_unit = class(mod_hidden)
function modifier_witch_doctor_death_ward_custom_unit:RemoveOnDeath() return false end
function modifier_witch_doctor_death_ward_custom_unit:OnCreated(table)
self.ability = self:GetAbility()

if not IsServer() then return end
self.damage_k = 1

if table.source then
	if table.source == "auto" then
		self.damage_k = self.ability.talents.auto_damage
		self.is_wd_ward_auto = true
	end
	if table.source == "shard" then
		self.is_wd_ward_shard = true
	end
end

end

function modifier_witch_doctor_death_ward_custom_unit:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_BASEATTACK_BONUSDAMAGE,
}
end

function modifier_witch_doctor_death_ward_custom_unit:GetModifierBaseAttack_BonusDamage(params)
return self.ability:GetDamage()*self.damage_k
end


modifier_witch_doctor_death_ward_custom_tracker = class(mod_hidden)
function modifier_witch_doctor_death_ward_custom_tracker:RemoveOnDeath() return false end
function modifier_witch_doctor_death_ward_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.legendary_ability = self.parent:FindAbilityByName("witch_doctor_death_ward_custom_legendary")
if self.legendary_ability then
	self.legendary_ability:UpdateTalents()
end

self.ability.damage = self.ability:GetSpecialValueFor("damage") 
self.ability.bva = self.ability:GetSpecialValueFor("bva")                           
self.ability.attack_range_tooltip = self.ability:GetSpecialValueFor("attack_range_tooltip")     
self.ability.bonus_accuracy = self.ability:GetSpecialValueFor("bonus_accuracy")   
self.ability.channel = self.ability:GetSpecialValueFor("channel")         

self.parent:AddAttackEvent_out(self, true)
end

function modifier_witch_doctor_death_ward_custom_tracker:OnRefresh()
self.ability.damage = self.ability:GetSpecialValueFor("damage")     
end

function modifier_witch_doctor_death_ward_custom_tracker:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_PHYSICAL,
	MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS,
	MODIFIER_PROPERTY_OVERRIDE_ATTACK_DAMAGE 
}
end

function modifier_witch_doctor_death_ward_custom_tracker:GetModifierMagicalResistanceBonus()
return self.ability.talents.magic_bonus
end

function modifier_witch_doctor_death_ward_custom_tracker:GetModifierOverrideAttackDamage()
if self.ability.talents.has_legendary == 0 then return end
if not self.parent.wd_ward_attack then return end
return self.parent.wd_ward_attack:GetAverageTrueAttackDamage(nil)
end

function modifier_witch_doctor_death_ward_custom_tracker:GetModifierProcAttack_BonusDamage_Physical(params)
if not IsServer() then return end
if self.ability.talents.has_legendary == 0 then return end
if not self.parent.wd_ward_attack then return end

self:DealDamage(params.target, self.parent.wd_ward_attack)
return -params.damage
end

function modifier_witch_doctor_death_ward_custom_tracker:AttackEvent_out(params)
if not IsServer() then return end
if self.ability.talents.has_legendary == 1 then return end
local attacker = params.attacker
local target = params.target

if not target:IsUnit() then return end
if not attacker.owner or attacker.owner ~= self.parent or not attacker:HasModifier("modifier_witch_doctor_death_ward_custom_unit") then return end

self:DealDamage(target, attacker)
end

function modifier_witch_doctor_death_ward_custom_tracker:DealDamage(target, attacker)
if not IsServer() then return end
local damage = attacker:GetAverageTrueAttackDamage(nil)

if self.ability.talents.has_legendary == 1 then
	local crit
	for _,mod in pairs(self.parent:FindAllModifiersByName("modifier_item_greater_crit_custom")) do
		crit = mod:GetModifierPreAttack_CriticalStrike({target = target})
		if crit then 
			target:EmitSound("DOTA_Item.Daedelus.Crit")
			break 
		end
	end
	if not crit then
		for _,mod in pairs(self.parent:FindAllModifiersByName("modifier_item_lesser_crit_custom")) do
			crit = mod:GetModifierPreAttack_CriticalStrike({target = target})
			if crit then break end
		end
	end
	if crit then
		damage = damage*crit
		target:SendNumber(2, damage)
	end
end

local damageTable = {victim = target, attacker = attacker, ability = nil, damage = damage, damage_type = DAMAGE_TYPE_PURE, damage_flags = DOTA_DAMAGE_FLAG_NO_SPELL_AMPLIFICATION + DOTA_DAMAGE_FLAG_MAGIC_AUTO_ATTACK}
local real_damage = DoDamage(damageTable)

if self.ability.talents.has_heal == 1 then
	local result = self.parent:CanLifesteal(target)
	if result then
		self.parent:GenericHeal(real_damage*self.ability.talents.heal_bonus*result, self.ability, true, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_witch_doctor_hero_4")
	end
end

if self.ability.talents.has_root == 1 then
	if target:IsRealHero() then
		target:AddNewModifier(self.parent, self.ability, "modifier_generic_vision", {duration = self.ability.talents.root_vision})
	end
	if not target:HasModifier("modifier_witch_doctor_death_ward_custom_root_cd") and not target:IsDebuffImmune() and RollPseudoRandomPercentage(self.ability.talents.root_chance, 1502, attacker) then
		target:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_death_ward_custom_root", {duration = (1 - target:GetStatusResistance())*self.ability.talents.root_duration})
		target:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_death_ward_custom_root_cd", {duration = self.ability.talents.root_cd})
	end
end

if self.parent:GetQuest() == "WitchDoctor.Quest_8" and target:IsRealHero() then
	self.parent:UpdateQuest(real_damage)
end

target:EmitSound("Hero_WitchDoctor_Ward.ProjectileImpact")
end

function modifier_witch_doctor_death_ward_custom_tracker:SpellEvent(params)
if not IsServer() then return end
if self.ability.talents.has_auto == 0 then return end
if params.unit ~= self.parent then return end
if params.ability:IsItem() then return end
if IsValid(self.ability.auto_ward) and self.ability.auto_ward:IsAlive() then return end

local pos = self.parent:GetAbsOrigin() + self.parent:GetForwardVector()*250
local point = RotatePosition( self.parent:GetAbsOrigin(), QAngle( 0, -70 + RandomInt(0, 140), 0 ), pos )

self.ability.auto_ward = self.ability:CreateWard(point, "auto")
end



modifier_witch_doctor_death_ward_custom_caster = class(mod_hidden)
function modifier_witch_doctor_death_ward_custom_caster:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
if not IsServer() then return end
self.unit = EntIndexToHScript(table.ward)

if self.ability.talents.has_bkb == 1 then
	self.damage_mod = self.parent:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_death_ward_custom_damage_reduce", {})
	if not self.parent:HasModifier("modifier_witch_doctor_death_ward_custom_bkb_cd") then
		self.parent:AddNewModifier(self.parent, self.ability, "modifier_generic_debuff_immune", {duration = self.ability.talents.bkb_duration, effect = 2})
		if self.ability.talents.has_legendary == 1 then
			self.parent:AddNewModifier(self.parent, self.ability, "modifier_witch_doctor_death_ward_custom_bkb_cd", {duration = self.ability.talents.bkb_cd})
		end
	end
end

self.sound = self.ability.talents.has_legendary == 1 and "WD.Ward_legendary_cast" or "Hero_WitchDoctor.Death_WardBuild"
local ambient_particle_name = "particles/units/heroes/hero_witchdoctor/witchdoctor_ward_cast_staff_fire.vpcf"
if self.parent:HasModifier("modifier_witch_doctor_ward_1") then
  ambient_particle_name = "particles/econ/items/witch_doctor/witch_doctor_ribbitar/witchdoctor_ward_cast_staff_fire_ribbitar.vpcf"
end
self.parent:GenericParticle(ambient_particle_name, self, true)
self:StartIntervalThink(0.1)
end

function modifier_witch_doctor_death_ward_custom_caster:OnIntervalThink()
if not IsServer() then return end
self.parent:EmitSound(self.sound)
self:StartIntervalThink(-1)
end

function modifier_witch_doctor_death_ward_custom_caster:OnDestroy()
if not IsServer() then return end

if IsValid(self.damage_mod) then
	if self.ability.talents.has_legendary == 1 then
		self.damage_mod:Destroy()
	else
		self.damage_mod:SetDuration(self.ability.talents.bkb_damage_duration, true)
	end	
end

self.parent:StopSound(self.sound)
end


witch_doctor_death_ward_custom_legendary = class({})
witch_doctor_death_ward_custom_legendary.talents = {}

function witch_doctor_death_ward_custom_legendary:CreateTalent()
if not self:IsHidden() then return end
self:GetCaster():SwapAbilities("witch_doctor_death_ward_custom", "witch_doctor_death_ward_custom_legendary", false, true)
end

function witch_doctor_death_ward_custom_legendary:UpdateTalents()
local caster = self:GetCaster()

if not self.init and caster:HasTalent("modifier_witch_doctor_deathward_7") then
	self.init = true
	self.channel = caster:GetTalentValue("modifier_witch_doctor_deathward_7", "channel", true)
	self.cd = self:GetSpecialValueFor("AbilityChargeRestoreTime")
end

if caster:HasTalent("modifier_witch_doctor_deathward_2") then
  self.talents.cd_inc = caster:GetTalentValue("modifier_witch_doctor_deathward_2", "cd")
end

end

function witch_doctor_death_ward_custom_legendary:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_witch_doctor_ward_1") then
  return "witch_doctor/ribbitar_icon/witch_doctor_death_ward"
end
return "witch_doctor_death_ward"
end

function witch_doctor_death_ward_custom_legendary:GetChannelTime()
return self.channel and self.channel or 0
end

function witch_doctor_death_ward_custom_legendary:GetAbilityChargeRestoreTime(level)
return (self.cd and self.cd or 0) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function witch_doctor_death_ward_custom_legendary:OnSpellStart()
local caster = self:GetCaster()
local point = self:GetCursorPosition()
local ability = caster:FindAbilityByName("witch_doctor_death_ward_custom")
if not ability then return end

self.ward = ability:CreateWard(point)
caster:AddNewModifier(caster, ability, "modifier_witch_doctor_death_ward_custom_caster", {ward = self.ward:entindex(), duration = self:GetChannelTime()})
end

function witch_doctor_death_ward_custom_legendary:OnChannelFinish(bInterrupted)
local caster = self:GetCaster()

caster:RemoveModifierByName("modifier_witch_doctor_death_ward_custom_caster")
if not bInterrupted then return end
if not IsValid(self.ward) then return end
self.ward:RemoveModifierByName("modifier_witch_doctor_death_ward_custom")
self.ward = nil
end



modifier_witch_doctor_death_ward_custom_damage_reduce = class(mod_hidden)
function modifier_witch_doctor_death_ward_custom_damage_reduce:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.damage_reduce = self.ability.talents.bkb_damage
self.parent:GenericParticle("particles/witch_doctor/ward_damage_reduce.vpcf", self)
end

function modifier_witch_doctor_death_ward_custom_damage_reduce:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE
}
end

function modifier_witch_doctor_death_ward_custom_damage_reduce:GetModifierIncomingDamage_Percentage()
return self.damage_reduce
end


modifier_witch_doctor_death_ward_custom_bkb_cd = class(mod_cd)
function modifier_witch_doctor_death_ward_custom_bkb_cd:GetTexture() return "buffs/witch_doctor/hero_8" end



modifier_witch_doctor_death_ward_custom_root = class(mod_hidden)
function modifier_witch_doctor_death_ward_custom_root:IsPurgable() return true end
function modifier_witch_doctor_death_ward_custom_root:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end
self.parent:GenericParticle("particles/witch_doctor/ward_root.vpcf", self)
self.parent:EmitSound("WD.Ward_root")
end

function modifier_witch_doctor_death_ward_custom_root:CheckState()
return
{
	[MODIFIER_STATE_ROOTED] = true
}
end

modifier_witch_doctor_death_ward_custom_root_cd = class(mod_hidden)


witch_doctor_voodoo_switcheroo_custom = class({})

function witch_doctor_voodoo_switcheroo_custom:GetCastRange(vLocation, hTarget)
if IsClient() then
	return self.BaseClass.GetCastRange(self, vLocation, hTarget)
end
return 99999
end

function witch_doctor_voodoo_switcheroo_custom:GetManaCost(level)
if self:GetCaster():HasModifier("modifier_witch_doctor_death_ward_custom_shard") then 
	return 0
end
return self.BaseClass.GetManaCost(self, level)
end

function witch_doctor_voodoo_switcheroo_custom:GetBehavior()
if self:GetCaster():HasModifier("modifier_witch_doctor_death_ward_custom_shard") then
	return DOTA_ABILITY_BEHAVIOR_IMMEDIATE + DOTA_ABILITY_BEHAVIOR_NO_TARGET + 137438953472
end
return DOTA_ABILITY_BEHAVIOR_POINT + DOTA_ABILITY_BEHAVIOR_UNIT_TARGET
end

function witch_doctor_voodoo_switcheroo_custom:OnSpellStart()
local caster = self:GetCaster()
local ability = caster:FindAbilityByName("witch_doctor_death_ward_custom")
if not ability or not ability:IsTrained() then return end

local mod = caster:FindModifierByName("modifier_witch_doctor_death_ward_custom_shard")
if mod then
	mod:Destroy()
	return
end

local point = self:GetCursorPosition()
local target = self:GetCursorTarget()

if (target and target == caster) or caster:IsLeashed() or caster:IsRooted() then
	point = caster:GetAbsOrigin()
else
	local max_dist = self:GetSpecialValueFor("AbilityCastRange") + caster:GetCastRangeBonus()
	local dir = point - caster:GetAbsOrigin()

	if point == caster:GetAbsOrigin() then
		point = caster:GetAbsOrigin() + caster:GetForwardVector()*10
	end

	if dir:Length2D() > max_dist then
		point = caster:GetAbsOrigin() + dir:Normalized()*max_dist
	end
end

caster:Teleport(point, true, "particles/witch_doctor/ward_shard_cast.vpcf")

local duration = self:GetSpecialValueFor("duration")
mod = caster:AddNewModifier(caster, self, "modifier_witch_doctor_death_ward_custom_shard", {duration = duration})
local ward = ability:CreateWard(point, "shard")

if mod then
	mod.ward = ward
end

self:EndCooldown()
self:StartCooldown(0.2)
end


modifier_witch_doctor_death_ward_custom_shard = class(mod_visible)
function modifier_witch_doctor_death_ward_custom_shard:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end
self.RemoveForDuel = true
self.parent:AddNoDraw()
self.parent:NoDraw(self)
self.parent:EmitSound("WD.Ward_shard_cast")
end

function modifier_witch_doctor_death_ward_custom_shard:CheckState()
return
{
	[MODIFIER_STATE_NO_UNIT_COLLISION] = true,
	[MODIFIER_STATE_SILENCED] = true,
	[MODIFIER_STATE_MUTED] = true,
	[MODIFIER_STATE_DISARMED] = true,
	[MODIFIER_STATE_INVULNERABLE] = true,
	[MODIFIER_STATE_ROOTED] = true,
	[MODIFIER_STATE_OUT_OF_GAME] = true,
	[MODIFIER_STATE_NO_HEALTH_BAR] = true
}
end

function modifier_witch_doctor_death_ward_custom_shard:OnDestroy()
if not IsServer() then return end
self.parent:StopSound("WD.Ward_shard_cast")

if IsValid(self.ward) then
	self.parent:SetAbsOrigin(self.ward:GetAbsOrigin())
	self.ward:RemoveModifierByName("modifier_witch_doctor_death_ward_custom")
end

self.ability:StartCd()
self.parent:RemoveNoDraw()
self.parent:GenericParticle("particles/witch_doctor/ward_shard_castb.vpcf")
end

