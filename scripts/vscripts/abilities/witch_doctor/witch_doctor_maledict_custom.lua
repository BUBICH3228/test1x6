LinkLuaModifier( "modifier_witch_doctor_maledict_custom_tracker", "abilities/witch_doctor/witch_doctor_maledict_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_maledict_custom", "abilities/witch_doctor/witch_doctor_maledict_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_maledict_custom_legendary_thinker", "abilities/witch_doctor/witch_doctor_maledict_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_maledict_custom_haste", "abilities/witch_doctor/witch_doctor_maledict_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_maledict_custom_slow", "abilities/witch_doctor/witch_doctor_maledict_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_witch_doctor_maledict_custom_cd_items", "abilities/witch_doctor/witch_doctor_maledict_custom", LUA_MODIFIER_MOTION_NONE )

witch_doctor_maledict_custom = class({})
witch_doctor_maledict_custom.talents = {}
witch_doctor_maledict_custom.active_mods = {}

function witch_doctor_maledict_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_witchdoctor/witchdoctor_maledict.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_witchdoctor/witchdoctor_maledict_aoe.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/maledict_legendary_proj.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/maledict_legendary_aoe.vpcf", context )
PrecacheResource( "particle", "particles/witch_doctor/maledict_legendary_stack.vpcf", context )
PrecacheResource( "particle", "particles/econ/events/ti9/phase_boots_ti9.vpcf", context )
PrecacheResource( "particle", "particles/void_astral_slow.vpcf", context )

--self.parent:EmitSound("Hero_WitchDoctor.Maledict_Loop")
end

function witch_doctor_maledict_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
	self.init = true

	self.talents =
	{
		magic_reduce = 0,
		heal_reduce = 0,

		cd_inc = 0,
		radius_inc = 0,

		cast_range = 0,
		cdr_bonus = 0,

		has_heal = 0,
		heal_amount = 0,
		heal_damage = 0,

		has_duration = 0,
		duration_inc = 0,
		duration_items = caster:GetTalentValue("modifier_witch_doctor_maledict_4", "cd_items", true),
		cast_inc = 0,

		has_silence = 0,
		silence_duration = caster:GetTalentValue("modifier_witch_doctor_hero_7", "silence", true),
		silence_slow_duration = caster:GetTalentValue("modifier_witch_doctor_hero_7", "duration", true),
		silence_slow = caster:GetTalentValue("modifier_witch_doctor_hero_7", "slow", true),

		has_legendary = 0,
		legendary_damage = caster:GetTalentValue("modifier_witch_doctor_maledict_7", "damage", true)/100,
	}
end

if caster:HasTalent("modifier_witch_doctor_maledict_1") then
	self.talents.magic_reduce = caster:GetTalentValue("modifier_witch_doctor_maledict_1", "magic")
	self.talents.heal_reduce = caster:GetTalentValue("modifier_witch_doctor_maledict_1", "heal_reduce")
end

if caster:HasTalent("modifier_witch_doctor_maledict_2") then
	self.talents.cd_inc = caster:GetTalentValue("modifier_witch_doctor_maledict_2", "cd")
	self.talents.radius_inc = caster:GetTalentValue("modifier_witch_doctor_maledict_2", "radius")
end

if caster:HasTalent("modifier_witch_doctor_hero_3") then
	self.talents.cast_range = caster:GetTalentValue("modifier_witch_doctor_hero_3", "range")
	self.talents.cdr_bonus = caster:GetTalentValue("modifier_witch_doctor_hero_3", "cdr")
end

if caster:HasTalent("modifier_witch_doctor_maledict_3") then
  self.talents.has_heal = 1
	self.talents.heal_amount = caster:GetTalentValue("modifier_witch_doctor_maledict_3", "heal")/100
	self.talents.heal_damage = caster:GetTalentValue("modifier_witch_doctor_maledict_3", "damage")/100
end

if caster:HasTalent("modifier_witch_doctor_maledict_4") then
  self.talents.has_duration = 1
	self.talents.duration_inc = caster:GetTalentValue("modifier_witch_doctor_maledict_4", "duration")
	self.talents.cast_inc = caster:GetTalentValue("modifier_witch_doctor_maledict_4", "cast")
end

if caster:HasTalent("modifier_witch_doctor_hero_7") then
  self.talents.has_silence = 1
end

if caster:HasTalent("modifier_witch_doctor_maledict_7") then
  self.talents.has_legendary = 1
end

end

function witch_doctor_maledict_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_witch_doctor_maledict_custom_tracker"
end

function witch_doctor_maledict_custom:GetCooldown(level)
return self.BaseClass.GetCooldown( self, level ) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function witch_doctor_maledict_custom:GetAOERadius()
return (self.radius and self.radius or 0) + (self.talents.radius_inc and self.talents.radius_inc or 0)
end

function witch_doctor_maledict_custom:GetCastPoint(iLevel)
return self.BaseClass.GetCastPoint(self) + (self.talents.cast_inc and self.talents.cast_inc or 0)
end

function witch_doctor_maledict_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_witch_doctor_head_ti8_immortal") then
    return "witch_doctor/ti8_immortal_head/witch_doctor_maledict_immortal"
end
return "witch_doctor_maledict"
end

function witch_doctor_maledict_custom:CheckMods()
if self:IsActivated() then return end

local result = true
for mod,_ in pairs(self.active_mods) do
	if IsValid(mod) then
		result = false
		break
	end
end

if not result then return end
self:StartCd()
if self.talents.has_legendary == 1 and self:IsHidden() then
	local caster = self:GetCaster()
	caster:SwapAbilities(self:GetName(), "witch_doctor_maledict_custom_legendary", true, false)
end

end

function witch_doctor_maledict_custom:OnSpellStart()
local caster = self:GetCaster()
local point = self:GetCursorPosition()

local radius = self:GetAOERadius()
local duration = self.duration + self.talents.duration_inc

local targets = caster:FindTargets(radius, point)
local sound = "Hero_WitchDoctor.Maledict_CastFail"

local particle_name = caster:HasModifier("modifier_witch_doctor_head_ti8_immortal") and "particles/econ/items/witch_doctor/wd_ti8_immortal_head/wd_ti8_immortal_maledict_aoe.vpcf" or "particles/units/heroes/hero_witchdoctor/witchdoctor_maledict_aoe.vpcf"
local aoe_pfx = ParticleManager:CreateParticle(particle_name, PATTACH_WORLDORIGIN, nil)
ParticleManager:SetParticleControl( aoe_pfx, 0, point )
ParticleManager:SetParticleControl( aoe_pfx, 1, Vector(radius, radius, radius) )
ParticleManager:ReleaseParticleIndex(aoe_pfx)

if #targets > 0 then
	sound = "Hero_WitchDoctor.Maledict_Cast"
	for _,target in pairs(targets) do
		target:RemoveModifierByName("modifier_witch_doctor_maledict_custom")
		target:AddNewModifier(caster, self, "modifier_witch_doctor_maledict_custom", {duration = duration + 0.2})

		if self.talents.has_silence == 1 then
			if target:IsHero() then
				target:EmitSound("SF.Raze_silence")
			end
			target:AddNewModifier(caster, self, "modifier_generic_silence", {duration = (1 - target:GetStatusResistance())*self.talents.silence_duration})
			target:AddNewModifier(caster, caster:BkbAbility(self, true), "modifier_witch_doctor_maledict_custom_slow", {duration = self.talents.silence_slow_duration})
		end
	end

	self:EndCd()
	if self.talents.has_legendary == 1 and not self:IsHidden() then
		caster:SwapAbilities(self:GetName(), "witch_doctor_maledict_custom_legendary", false, true)
	end
end

EmitSoundOnLocationWithCaster(point, sound, caster)
end


modifier_witch_doctor_maledict_custom = class(mod_visible)
function modifier_witch_doctor_maledict_custom:GetStatusEffectName() return "particles/status_fx/status_effect_maledict.vpcf" end
function modifier_witch_doctor_maledict_custom:StatusEffectPriority() return MODIFIER_PRIORITY_ULTRA end
function modifier_witch_doctor_maledict_custom:RemoveOnDeath() return false end
function modifier_witch_doctor_maledict_custom:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()
self.interval = 0.1

self.tick_interval = self.ability.duration/self.ability.ticks
self.tick_count = -self.interval

self.damage_interval = 0.5
self.damage_count = self.damage_interval

self.damage = self.ability.damage
self.health_damage = self.ability.bonus_damage/100

if not IsServer() then return end
self.RemoveForDuel = true
self.ability.active_mods[self] = true

self.start_health = self.parent:GetHealth()
self.damageTable = {victim = self.parent, attacker = self.caster, ability = self.ability, damage_type = DAMAGE_TYPE_MAGICAL}

if self.parent:IsRealHero() and not self.ability.main_mod and self.ability.talents.has_legendary == 1 then
	self.ability.main_mod = self
end

self.max_time = self:GetRemainingTime()

local particle_name = self.caster:HasModifier("modifier_witch_doctor_head_ti8_immortal") and "particles/econ/items/witch_doctor/wd_ti8_immortal_head/wd_ti8_immortal_maledict.vpcf" or "particles/units/heroes/hero_witchdoctor/witchdoctor_maledict.vpcf"
local particle = ParticleManager:CreateParticle(particle_name, PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControl(particle, 0, self.parent:GetAbsOrigin())
ParticleManager:SetParticleControl(particle, 1, Vector(self.tick_interval, 0, 0))
self:AddParticle(particle, false, false, -1, true, false)

self:OnIntervalThink()
self:StartIntervalThink(self.interval)
end

function modifier_witch_doctor_maledict_custom:OnIntervalThink()
if not IsServer() then return end

if not self.parent:IsAlive() then
	self:Destroy()
end

if self.ability.main_mod and self.ability.main_mod == self then
	local damage = (self.start_health - self.parent:GetHealth())*self.health_damage*self:DamageInc()
	self.caster:UpdateUIshort({max_time = self.max_time, time = self:GetRemainingTime(), stack = math.max(0, damage), style = "WitchDoctorMaledict"})
end

self.damage_count = self.damage_count + self.interval
if self.damage_count >= self.damage_interval then
	self.damage_count = 0
	local damage = (self.damage + self.ability.talents.heal_damage*self.caster:GetIntellect(false))*self:DamageInc()*self.damage_interval
	self.damageTable.damage = damage
	local real_damage = DoDamage(self.damageTable)
	self:ProcHeal(real_damage)
end

self.tick_count = self.tick_count + self.interval
if self.tick_count < self.tick_interval then return end
self.tick_count = 0
self:HealthDamage()
end

function modifier_witch_doctor_maledict_custom:HealthDamage()
if not IsServer() then return end

damage = (self.start_health - self.parent:GetHealth())*self.health_damage*self:DamageInc()
self.parent:EmitSound("Hero_WitchDoctor.Maledict_Tick")

if self.ability.talents.has_silence == 1 then
	self.parent:AddNewModifier(self.caster, self.caster:BkbAbility(self.ability, true), "modifier_witch_doctor_maledict_custom_slow", {duration = self.ability.talents.silence_slow_duration})
end

if self.caster:IsAlive() and self.ability.talents.has_duration == 1 and not self.caster:HasModifier("modifier_witch_doctor_maledict_custom_cd_items") then
	self.caster:AddNewModifier(self.caster, self.ability, "modifier_witch_doctor_maledict_custom_cd_items", {duration = 1})
	self.caster:CdItems(self.ability.talents.duration_items)
end

if damage <= 0 then return end 

self.damageTable.damage = damage
local real_damage = DoDamage(self.damageTable)
self.parent:SendNumber(4, damage)

if self.parent:IsRealHero() and self.caster:GetQuest() == "WitchDoctor.Quest_7" and (self.start_health - self.parent:GetHealth())*self.health_damage >= self.parent:GetMaxHealth()*self.caster.quest.number/100 then
	self.caster:UpdateQuest(1)
end

self:ProcHeal(real_damage)
end


function modifier_witch_doctor_maledict_custom:ProcHeal(damage)
if not IsServer() then return end
if self.ability.talents.has_heal == 0 then return end
local result = self.caster:CanLifesteal(self.parent)
if not result then return end
self.caster:GenericHeal(damage*self.ability.talents.heal_amount*result, self.ability, true, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_witch_doctor_maledict_3")
end

function modifier_witch_doctor_maledict_custom:DamageInc()
if not IsServer() then return end
local result = 1
if self.ability.talents.has_legendary == 1 then
	result = result * (1 + self:GetStackCount()*self.ability.talents.legendary_damage)
end
return result
end

function modifier_witch_doctor_maledict_custom:AddStack()
if not IsServer() then return end
if self.ability.talents.has_legendary == 0 then return end
self:IncrementStackCount()

if not self.particle then 
	self.particle = self.parent:GenericParticle("particles/witch_doctor/maledict_legendary_stack.vpcf", self, true)
end

if not self.particle then return end
ParticleManager:SetParticleControl(self.particle, 1, Vector(0, self:GetStackCount(), 0))
end

function modifier_witch_doctor_maledict_custom:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET,
  MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS,
}
end

function modifier_witch_doctor_maledict_custom:GetModifierMagicalResistanceBonus()
return self.ability.talents.magic_reduce
end

function modifier_witch_doctor_maledict_custom:GetModifierLifestealRegenAmplify_Percentage() 
return self.ability.talents.heal_reduce
end

function modifier_witch_doctor_maledict_custom:GetModifierHealAmplify_PercentageTarget()
return self.ability.talents.heal_reduce
end

function modifier_witch_doctor_maledict_custom:GetModifierHPRegenAmplify_Percentage() 
return self.ability.talents.heal_reduce
end



function modifier_witch_doctor_maledict_custom:OnDestroy()
if not IsServer() then return end

if self.ability.main_mod and self.ability.main_mod == self then
	self.caster:UpdateUIshort({hide = 1, hide_full = 1, style = "WitchDoctorMaledict"})
	self.ability.main_mod = nil
end

self.ability.active_mods[self] = nil
self.ability:CheckMods()
end


modifier_witch_doctor_maledict_custom_tracker = class(mod_hidden)
function modifier_witch_doctor_maledict_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.legendary_ability = self.parent:FindAbilityByName("witch_doctor_maledict_custom_legendary")
if self.legendary_ability then
	self.legendary_ability:UpdateTalents()
end
	
self.ability.radius = self.ability:GetSpecialValueFor("radius")		
self.ability.bonus_damage = self.ability:GetSpecialValueFor("bonus_damage")  
self.ability.damage = self.ability:GetSpecialValueFor("AbilityDamage")        
self.ability.ticks = self.ability:GetSpecialValueFor("ticks")
self.ability.duration = self.ability:GetSpecialValueFor("AbilityDuration")         

self:StartIntervalThink(2)
end

function modifier_witch_doctor_maledict_custom_tracker:OnRefresh()
self.ability.bonus_damage = self.ability:GetSpecialValueFor("bonus_damage")  
self.ability.damage = self.ability:GetSpecialValueFor("AbilityDamage")  
end

function modifier_witch_doctor_maledict_custom_tracker:OnIntervalThink()
if not IsServer() then return end
self.ability:CheckMods()
end

function modifier_witch_doctor_maledict_custom_tracker:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_CAST_RANGE_BONUS_STACKING,
	MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE
}
end

function modifier_witch_doctor_maledict_custom_tracker:GetModifierCastRangeBonusStacking()
return self.ability.talents.cast_range
end

function modifier_witch_doctor_maledict_custom_tracker:GetModifierPercentageCooldown()
return self.ability.talents.cdr_bonus
end


witch_doctor_maledict_custom_legendary = class({})
witch_doctor_maledict_custom_legendary.talents = {}

function witch_doctor_maledict_custom_legendary:UpdateTalents()
local caster = self:GetCaster()

if not self.init and caster:HasTalent("modifier_witch_doctor_maledict_7") then
	self.init = true
	if IsServer() then
		self:SetLevel(1)
	end
	self.talents.cd = caster:GetTalentValue("modifier_witch_doctor_maledict_7", "talent_cd", true)
	self.talents.radius = self:GetSpecialValueFor("radius")		
	self.talents.speed = caster:GetTalentValue("modifier_witch_doctor_maledict_7", "speed", true)
	self.talents.damage = caster:GetTalentValue("modifier_witch_doctor_maledict_7", "impact_damage", true)/100
	self.talents.damage_type = caster:GetTalentValue("modifier_witch_doctor_maledict_7", "damage_type", true)
	self.talents.speed_duration = caster:GetTalentValue("modifier_witch_doctor_maledict_7", "duration", true)
	self.talents.move = caster:GetTalentValue("modifier_witch_doctor_maledict_7", "move", true)
end

if caster:HasTalent("modifier_witch_doctor_maledict_2") then
	self.talents.radius_inc = caster:GetTalentValue("modifier_witch_doctor_maledict_2", "radius")
end

if caster:HasTalent("modifier_witch_doctor_maledict_3") then
	self.talents.has_heal = 1
	self.talents.heal_amount = caster:GetTalentValue("modifier_witch_doctor_maledict_3", "heal")/100
end

end

function witch_doctor_maledict_custom_legendary:GetCooldown()
return self.talents.cd and self.talents.cd or 0
end

function witch_doctor_maledict_custom_legendary:GetAOERadius()
return (self.talents.radius and self.talents.radius or 0) + (self.talents.radius_inc and self.talents.radius_inc or 0)
end

function witch_doctor_maledict_custom_legendary:OnSpellStart()
local caster = self:GetCaster()
local point = self:GetCursorPosition()
local origin = caster:GetAbsOrigin()

if point == origin then
	point = origin + caster:GetForwardVector()*50
end

local vec = point - origin
local speed = self.talents.speed
local duration = vec:Length2D()/speed

local dummy = CreateUnitByName("npc_dota_target_custom", point, false, nil, nil, caster:GetTeamNumber())
dummy:AddNewModifier(caster, self, "modifier_witch_doctor_maledict_custom_legendary_thinker", {duration = duration + 1})
dummy:SetAbsOrigin(dummy:GetAbsOrigin() + Vector(0,0,20))
dummy.maledict_target = true

caster:EmitSound("WD.Maledict_legendary_cast")
caster:EmitSound("WD.Maledict_legendary_cast2")

local info = 
{
	Target = dummy,
	Source = caster,
	Ability = self,	
  iSourceAttachment = DOTA_PROJECTILE_ATTACHMENT_ATTACK_1, 
	EffectName = "particles/witch_doctor/maledict_legendary_proj.vpcf",
	iMoveSpeed = speed,
	bDodgeable = false,                         
	bVisibleToEnemies = true,                   
	bProvidesVision = false,        
}
ProjectileManager:CreateTrackingProjectile(info)

caster:RemoveModifierByName("modifier_witch_doctor_maledict_custom_haste")
caster:AddNewModifier(caster, self, "modifier_witch_doctor_maledict_custom_haste", {duration = self.talents.speed_duration})
end


function witch_doctor_maledict_custom_legendary:OnProjectileHit(target, location)
if not IsValid(target) then return end
if not target.maledict_target then return end
local caster = self:GetCaster()
local radius = self:GetAOERadius()
local point = GetGroundPosition(location, nil)

AddFOWViewer(caster:GetTeamNumber(), point, radius, 3, false)
EmitSoundOnLocationWithCaster(point, "WD.Maledict_legendary_hit", caster)

local aoe_pfx = ParticleManager:CreateParticle("particles/witch_doctor/maledict_legendary_aoe.vpcf", PATTACH_WORLDORIGIN, nil)
ParticleManager:SetParticleControl( aoe_pfx, 0, point )
ParticleManager:SetParticleControl( aoe_pfx, 1, Vector(radius, radius, radius) )
ParticleManager:ReleaseParticleIndex(aoe_pfx)

local damageTable = {damage = caster:GetIntellect(false)*self.talents.damage, ability = self, damage_type = self.talents.damage_type, attacker = caster} 
local targets = caster:FindTargets(radius, point)

local final_damage = 0

for _,target in pairs(targets) do
	damageTable.victim = target
	local real_damage = DoDamage(damageTable, "modifier_witch_doctor_maledict_7")
	local mod = target:FindModifierByName("modifier_witch_doctor_maledict_custom")
	if mod then
		mod:AddStack()
	end
	local result = caster:CanLifesteal(target)
	if result then
		final_damage = final_damage + real_damage*result
	end
end

if final_damage > 0 and self.talents.has_heal == 1 then
	caster:GenericHeal(final_damage*self.talents.heal_amount, self, false, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_witch_doctor_maledict_3")
end

if #targets > 0 then
	EmitSoundOnLocationWithCaster(point, "WD.Maledict_legendary_hit2", caster)
end

end


modifier_witch_doctor_maledict_custom_legendary_thinker = class(mod_hidden)
function modifier_witch_doctor_maledict_custom_legendary_thinker:CheckState()
return
{
	[MODIFIER_STATE_INVULNERABLE] = true,
	[MODIFIER_STATE_OUT_OF_GAME] = true,
	[MODIFIER_STATE_NOT_ON_MINIMAP] = true,
	[MODIFIER_STATE_NO_HEALTH_BAR] = true,
	[MODIFIER_STATE_UNSELECTABLE] = true,
	[MODIFIER_STATE_UNTARGETABLE] = true,
	[MODIFIER_STATE_NO_UNIT_COLLISION] = true,
}
end
function modifier_witch_doctor_maledict_custom_legendary_thinker:OnDestroy()
if not IsServer() then return end
UTIL_Remove(self:GetParent())
end



modifier_witch_doctor_maledict_custom_haste = class(mod_visible)
function modifier_witch_doctor_maledict_custom_haste:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.speed = self.ability.talents.move
if not IsServer() then return end
self.parent:GenericParticle("particles/econ/events/ti9/phase_boots_ti9.vpcf", self)
end

function modifier_witch_doctor_maledict_custom_haste:CheckState()
return
{
	[MODIFIER_STATE_UNSLOWABLE] = true
}
end

function modifier_witch_doctor_maledict_custom_haste:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_witch_doctor_maledict_custom_haste:GetModifierMoveSpeedBonus_Percentage()
return self.speed
end


modifier_witch_doctor_maledict_custom_slow = class(mod_hidden)
function modifier_witch_doctor_maledict_custom_slow:IsPurgable() return true end
function modifier_witch_doctor_maledict_custom_slow:OnCreated()
self.ability = self:GetCaster():FindAbilityByName("witch_doctor_maledict_custom")
if not self.ability then self:Destroy() return end

self.slow = self.ability.talents.silence_slow
self:GetParent():GenericParticle("particles/void_astral_slow.vpcf", self)
end

function modifier_witch_doctor_maledict_custom_slow:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_witch_doctor_maledict_custom_slow:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end


modifier_witch_doctor_maledict_custom_cd_items = class(mod_hidden)