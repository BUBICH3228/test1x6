LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_tracker", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_agi_bonus", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_proc", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_proc_armor", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_legendary_active", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_knock_cd", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_legendary_stack", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_armor_reduce", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_move", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_marksmanship_custom_move_cd", "abilities/drow_ranger/drow_ranger_marksmanship_custom", LUA_MODIFIER_MOTION_NONE )

drow_ranger_marksmanship_custom = class({})
drow_ranger_marksmanship_custom.talents = {}

function drow_ranger_marksmanship_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_drow/drow_marksmanship.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_drow/drow_marksmanship_start.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/shard_effect.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/mark_legendary_stack.vpcf", context )

end

function drow_ranger_marksmanship_custom:UpdateTalents()
local caster = self:GetCaster()

if not self.init then
	self.init = true
	self.talents =
	{
		has_armor = 0,
		armor_reduce = 0,
		armor_duration = caster:GetTalentValue("modifier_drow_marksman_1", "duration", true),
		armor_max = caster:GetTalentValue("modifier_drow_marksman_1", "max", true),

		has_heal = 0,
		regen_inc = 0,
		heal_bonus = caster:GetTalentValue("modifier_drow_marksman_2", "heal", true)/100,

		has_stack = 0,
		stack_damage = 0,
		stack_bonus = 0,
		stack_max = caster:GetTalentValue("modifier_drow_marksman_3", "max", true),
		stack_duration_creeps = caster:GetTalentValue("modifier_drow_marksman_3", "duration_creeps", true),
		stack_duration = caster:GetTalentValue("modifier_drow_marksman_3", "duration", true),

		has_knock = 0,
		knock_distance = caster:GetTalentValue("modifier_drow_marksman_4", "distance", true),
		knock_stun = caster:GetTalentValue("modifier_drow_marksman_4", "stun", true),
		knock_cd = caster:GetTalentValue("modifier_drow_marksman_4", "talent_cd", true),
		knock_vision = caster:GetTalentValue("modifier_drow_marksman_4", "vision", true),
		knock_move_duration = caster:GetTalentValue("modifier_drow_marksman_4", "duration", true),
		knock_move = caster:GetTalentValue("modifier_drow_marksman_4", "move", true),

		has_legendary = 0,
		legendary_max = caster:GetTalentValue("modifier_drow_marksman_7", "max", true),
		legendary_chance = caster:GetTalentValue("modifier_drow_marksman_7", "chance", true),
		legendary_duration = caster:GetTalentValue("modifier_drow_marksman_7", "duration", true),
		legendary_stack_duration = caster:GetTalentValue("modifier_drow_marksman_7", "stack_duration", true),
		legendary_cd = caster:GetTalentValue("modifier_drow_marksman_7", "talent_cd", true),
		legendary_radius = caster:GetTalentValue("modifier_drow_marksman_7", "radius", true),	
		legendary_visual_max = 5,
	}
end

if caster:HasTalent("modifier_drow_marksman_1") then
	self.talents.has_armor = 1
	self.talents.armor_reduce = caster:GetTalentValue("modifier_drow_marksman_1", "armor")/self.talents.armor_max
end

if caster:HasTalent("modifier_drow_marksman_2") then
	self.talents.has_heal = 1
	self.talents.regen_inc = caster:GetTalentValue("modifier_drow_marksman_2", "regen")/100
end

if caster:HasTalent("modifier_drow_marksman_3") then
	self.talents.has_stack = 1
	self.talents.stack_damage = caster:GetTalentValue("modifier_drow_marksman_3", "damage")/100
	self.talents.stack_bonus = caster:GetTalentValue("modifier_drow_marksman_3", "bonus")/self.talents.stack_max
end

if caster:HasTalent("modifier_drow_marksman_4") then
	self.talents.has_knock = 1
end

if caster:HasTalent("modifier_drow_marksman_7") then
  self.talents.has_legendary = 1
  self.tracker:UpdateUI()
end

end

function drow_ranger_marksmanship_custom:GetAbilityTextureName()
local caster = self:GetCaster()
if caster:HasModifier("modifier_drow_ranger_arcana_custom") then
    return "drow_ranger_marksmanship_arcana"
end
if caster:HasModifier("modifier_drow_ranger_arcana_custom_v2") then
    return "drow_ranger_marksmanship_arcana_alt1"
end
if caster:HasModifier("modifier_drow_ranger_ti9_immortal_weapon_custom") then
    return "drow_ranger_marksmanship_ti9"
end
if caster:HasModifier("modifier_drow_eldwurm_head_custom") then
    return "drow_ranger/dragons_touch_ability_icons/drow_ranger_marksmanship"
end
return "drow_ranger_marksmanship"
end

function drow_ranger_marksmanship_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_drow_ranger_marksmanship_custom_tracker"
end

function drow_ranger_marksmanship_custom:GetCastRange()
return (self.range and self.range or 0) - self:GetCaster():GetCastRangeBonus()
end

function drow_ranger_marksmanship_custom:GetCooldown(iLevel)
if self.talents.has_legendary == 0 then return end
return self.talents.legendary_cd
end

function drow_ranger_marksmanship_custom:GetBehavior()
if self.talents.has_legendary == 1 then 
	return DOTA_ABILITY_BEHAVIOR_NO_TARGET
end 
return DOTA_ABILITY_BEHAVIOR_PASSIVE
end

function drow_ranger_marksmanship_custom:GetCastAnimation()
if self.talents.has_legendary == 0 then return end
return ACT_DOTA_CAST_ABILITY_3
end

function drow_ranger_marksmanship_custom:OnAbilityPhaseStart()
if self.talents.has_legendary == 0 then return end
local caster = self:GetCaster()

local mod = caster:FindModifierByName("modifier_drow_ranger_marksmanship_custom_legendary_stack")
if not mod or mod:GetStackCount() <= 0 then
	CustomGameEventManager:Send_ServerToPlayer(PlayerResource:GetPlayer(caster:GetId()), "CreateIngameErrorMessage", {message = "#arc_no_charges"})
	return false
end
return true
end

function drow_ranger_marksmanship_custom:OnSpellStart()
local caster = self:GetCaster()
local mod = caster:FindModifierByName("modifier_drow_ranger_marksmanship_custom_legendary_stack")

if not mod or mod:GetStackCount() <= 0 then return end

local stack = mod:GetStackCount()
caster:EmitSound("Drow.Shard_active1")
caster:EmitSound("Drow.Shard_active2")

caster:AddNewModifier(caster, self, "modifier_drow_ranger_marksmanship_custom_legendary_active", {duration = stack*self.talents.legendary_duration})
mod:Destroy()
end

function drow_ranger_marksmanship_custom:ApplyArmor(target)
if not IsServer() then return end
local caster = self:GetCaster()

if caster:HasModifier("modifier_drow_ranger_arcana_custom") or caster:HasModifier("modifier_drow_ranger_arcana_custom_v2") then
	local vec = (target:GetAbsOrigin() - caster:GetAbsOrigin()):Normalized()
	local mark_crit_arcana = ParticleManager:CreateParticle("particles/econ/items/drow/drow_arcana/drow_arcana_crit_or_marksmanship_proc_frost.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, target)
	ParticleManager:SetParticleControlEnt( mark_crit_arcana, 0, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetOrigin(), true )
	ParticleManager:SetParticleControl( mark_crit_arcana, 1, target:GetOrigin())
	ParticleManager:SetParticleControlForward( mark_crit_arcana, 1, -vec )
	ParticleManager:ReleaseParticleIndex( mark_crit_arcana )
end

target:AddNewModifier(caster, self, "modifier_drow_ranger_marksmanship_custom_proc_armor", {duration = FrameTime()})
end

function drow_ranger_marksmanship_custom:GetProj()
local ulti_effect = "particles/units/heroes/hero_drow/drow_marksmanship_attack.vpcf"
local caster = self:GetCaster()
if caster:HasModifier("modifier_drow_ranger_ti9_immortal_weapon_custom") then
  ulti_effect = "particles/econ/items/drow/drow_ti9_immortal/drow_ti9_marksman.vpcf"
end
if caster:HasModifier("modifier_drow_ranger_arcana_custom") then
   ulti_effect = "particles/econ/items/drow/drow_arcana/drow_arcana_marksmanship_attack.vpcf"
end
if caster:HasModifier("modifier_drow_ranger_arcana_custom_v2") then
   ulti_effect = "particles/econ/items/drow/drow_arcana/drow_arcana_marksmanship_attack.vpcf"
end
return ulti_effect
end

function drow_ranger_marksmanship_custom:LegendaryStack()
if not self:IsTrained() then return end
if self.talents.has_legendary == 0 then return end
if self:GetCooldownTimeRemaining() > 0 then return end
local caster = self:GetCaster()

if not caster:HasModifier("modifier_drow_ranger_innate_custom_active") then return end
if caster:HasModifier("modifier_drow_ranger_marksmanship_custom_legendary_active") then return end

caster:AddNewModifier(caster, self, "modifier_drow_ranger_marksmanship_custom_legendary_stack", {duration = self.talents.legendary_stack_duration})
end


modifier_drow_ranger_marksmanship_custom_tracker = class(mod_hidden)
function modifier_drow_ranger_marksmanship_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.range = self.ability:GetSpecialValueFor("disable_range")
self.ability.damage = self.ability:GetSpecialValueFor("bonus_damage")
self.ability.cleave_damage = self.ability:GetSpecialValueFor("cleave_damage")/100
self.ability.cleave_radius = self.ability:GetSpecialValueFor("cleave_radius")
self.ability.chance = self.ability:GetSpecialValueFor("chance")

self.records = {}
self.damageTable = {attacker = self.parent, ability = self.ability, damage_type = DAMAGE_TYPE_PHYSICAL, damage_flags = DOTA_DAMAGE_FLAG_BYPASSES_PHYSICAL_BLOCK}

self.level = self.ability:GetLevel()
self.parent:AddRecordDestroyEvent(self, true)
self.parent:AddAttackRecordEvent_out(self)
self.parent:AddAttackStartEvent_out(self)
end

function modifier_drow_ranger_marksmanship_custom_tracker:OnRefresh(table)
self.ability.damage = self.ability:GetSpecialValueFor("bonus_damage")
self.ability.chance = self.ability:GetSpecialValueFor("chance")
end

function modifier_drow_ranger_marksmanship_custom_tracker:CheckState()
if not self.parent:HasModifier("modifier_drow_ranger_marksmanship_custom_proc") then return end 
return
{
	[MODIFIER_STATE_CANNOT_MISS] = true
}
end

function modifier_drow_ranger_marksmanship_custom_tracker:UpdateUI()
if not IsServer() then return end
if not self.ability.talents.has_legendary == 0 then return end

local stack = 0
local override = nil
local interval = -1
local active = 0
local zero = nil
local max = self.ability.talents.legendary_max
local mod = self.parent:FindModifierByName("modifier_drow_ranger_marksmanship_custom_legendary_stack")
local active_mod = self.parent:FindModifierByName("modifier_drow_ranger_marksmanship_custom_legendary_active")

if (mod or active_mod) and self.particle then
	ParticleManager:DestroyParticle(self.particle, true)
	ParticleManager:ReleaseParticleIndex(self.particle)
	self.particle = nil
end

if self.ability:GetCooldownTimeRemaining() > 0 then
	override = self.ability:GetCooldownTimeRemaining()
	interval = 0.1
	zero = 1
else
	if mod then
		stack = mod:GetStackCount()
	elseif active_mod then
		max = self.ability.talents.legendary_duration*self.ability.talents.legendary_max
		stack = active_mod:GetRemainingTime()
		override = active_mod:GetRemainingTime()
		zero = 1
		interval = 0.1
		active = 1
	else
		if not self.particle then
			self.particle = self.parent:GenericParticle("particles/drow_ranger/mark_legendary_stack.vpcf", self, true)
			for i = 1,self.ability.talents.legendary_visual_max do 
				ParticleManager:SetParticleControl(self.particle, i, Vector(0, 0, 0))	
			end
		end
	end
end

self.parent:UpdateUIlong({stack = stack, max = max, override_stack = override, active = active, use_zero = zero, style = "DrowMark"})
self:StartIntervalThink(interval)
end

function modifier_drow_ranger_marksmanship_custom_tracker:OnIntervalThink()
if not IsServer() then return end
self:UpdateUI()
end

function modifier_drow_ranger_marksmanship_custom_tracker:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_PROJECTILE_NAME,
	MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_PHYSICAL,
}
end

function modifier_drow_ranger_marksmanship_custom_tracker:RollRandom()
if not IsServer() then return end
local chance = self.parent:HasModifier("modifier_drow_ranger_marksmanship_custom_legendary_active") and self.ability.talents.legendary_chance or self.ability.chance
return RollPseudoRandomPercentage(chance,4059,self.parent) 
end

function modifier_drow_ranger_marksmanship_custom_tracker:ProcAttack(target)
if not IsServer() then return end

if self.ability.talents.has_knock == 1 and target:IsRealHero() then
	target:AddNewModifier(self.parent, self.ability, "modifier_generic_vision", {duration = self.ability.talents.knock_vision})
end

if self.ability.talents.has_armor == 0 then return end
target:AddNewModifier(self.parent, self.ability, "modifier_drow_ranger_marksmanship_custom_armor_reduce", {duration = self.ability.talents.armor_duration})
end

function modifier_drow_ranger_marksmanship_custom_tracker:AttackRecordEvent_out(params)
if not IsServer() then return end 
if not params.target:IsUnit() then return end 
if self.parent ~= params.attacker then return end 

self.parent:RemoveModifierByName("modifier_drow_ranger_marksmanship_custom_proc")

if not self.parent:HasModifier("modifier_drow_ranger_innate_custom_active") then return end
if not self:RollRandom() then return end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_drow_ranger_marksmanship_custom_proc", {})
end 

function modifier_drow_ranger_marksmanship_custom_tracker:AttackStartEvent_out(params)
if not IsServer() then return end 
if not params.target:IsUnit() then return end 
if self.parent ~= params.attacker then return end 

local target = params.target

if self.parent:HasModifier("modifier_drow_ranger_marksmanship_custom_proc") then
	self.records[params.record] = true

	if self.parent:HasModifier("modifier_drow_ranger_marksmanship_custom_legendary_active") then
		self.parent:EmitSound("Drow.Mark_legendary_attack")
	end

	if self.parent:HasModifier("modifier_drow_ranger_arcana_custom") or self.parent:HasModifier("modifier_drow_ranger_arcana_custom_v2") then 
		self.parent:StartGestureWithPlaybackRate(ACT_DOTA_ATTACK_SPECIAL, self.parent:GetAttackSpeed(true))
	end 

	if self.parent:GetQuest() == "Drow.Quest_8" and not self.parent:QuestCompleted() and target:IsRealHero() then 
		self.parent:UpdateQuest(1)
	end 

	if self.ability.talents.has_knock == 1 and not self.parent:HasModifier("modifier_drow_ranger_marksmanship_custom_move_cd") then
		self.parent:AddNewModifier(self.parent, self.ability, "modifier_drow_ranger_marksmanship_custom_move_cd", {duration = self.ability.talents.knock_cd})
		self.parent:AddNewModifier(self.parent, self.ability, "modifier_drow_ranger_marksmanship_custom_move", {duration = self.ability.talents.knock_move_duration})
	end

	self.parent:RemoveModifierByName("modifier_drow_ranger_marksmanship_custom_proc")
end

if params.no_attack_cooldown then return end
self.ability:LegendaryStack()
end

function modifier_drow_ranger_marksmanship_custom_tracker:GetModifierProcAttack_BonusDamage_Physical( params )
if not IsServer() then return end 
if self.parent ~= params.attacker then return end 
if not params.target:IsUnit() then return end

local target = params.target

self:ProcAttack(target)

if self.parent:HasModifier("modifier_drow_ranger_frost_arrows_custom_attack_damage") or self.parent:HasModifier("modifier_drow_ranger_frost_arrows_custom_legendary_damage") then 
	if not self.parent:HasModifier("modifier_drow_ranger_innate_custom_active") then 
		return 
	end
	if not self:RollRandom() then 
		return
	end 
else 
	if not self.records[params.record] then 
		return
	end
end 

local damage = self.ability.damage + self.ability.talents.stack_damage*self.parent:GetAgility()

self.damageTable.damage = (params.damage + damage)*self.ability.cleave_damage
for _,aoe_target in pairs(self.parent:FindTargets(self.ability.cleave_radius, target:GetAbsOrigin())) do
	if target ~= aoe_target then 
		self.damageTable.victim = aoe_target
		DoDamage(self.damageTable)
	end 
end 

local particle = ParticleManager:CreateParticle("particles/drow_ranger/frost_cleave.vpcf", PATTACH_WORLDORIGIN, nil)	
ParticleManager:SetParticleControl(particle, 0, target:GetAbsOrigin())
ParticleManager:ReleaseParticleIndex(particle)

if self.ability.talents.has_knock == 1 and not target:IsCurrentlyHorizontalMotionControlled() and not target:IsCurrentlyVerticalMotionControlled()
	and not target:IsDebuffImmune() and not target:HasModifier("modifier_drow_ranger_marksmanship_custom_knock_cd") then 

	local dist = (target:GetAbsOrigin() - self.parent:GetAbsOrigin()):Length2D()
	local knockback_dist = math.max(5, (1 - dist/800)*self.ability.talents.knock_distance)

	local knockback = 
	{
		should_stun = 1,
		knockback_duration = self.ability.talents.knock_stun,
		duration = self.ability.talents.knock_stun,
		knockback_distance = knockback_dist,
		knockback_height = 0,
		center_x = self.parent:GetAbsOrigin().x,
		center_y = self.parent:GetAbsOrigin().y,
		center_z = self.parent:GetAbsOrigin().z,
	}

	target:EmitSound("Drow.Mark_knock")
	target:AddNewModifier(self.parent, self.ability, "modifier_knockback", knockback)
	target:AddNewModifier(self.parent, self.ability, "modifier_drow_ranger_marksmanship_custom_knock_cd", {duration = self.ability.talents.knock_cd})
end

if self.ability.talents.has_stack == 1 then
	local duration = target:IsCreep() and self.ability.talents.stack_duration_creeps or self.ability.talents.stack_duration
	local mod = self.parent:FindModifierByName("modifier_drow_ranger_marksmanship_custom_agi_bonus")
	if mod then
		duration = math.max(duration, mod:GetRemainingTime())
	end
	self.parent:AddNewModifier(self.parent, self.ability, "modifier_drow_ranger_marksmanship_custom_agi_bonus", {duration = duration})
end

if self.ability.talents.has_heal == 1 then
	local result = self.parent:CanLifesteal(target)
	if result then
		self.parent:GenericHeal(result*self.ability.talents.regen_inc*self.ability.talents.heal_bonus*self.parent:GetAgility(), self.ability, false, false, "modifier_drow_marksman_2")
	end
end

self.ability:ApplyArmor(params.target)
return damage
end

function modifier_drow_ranger_marksmanship_custom_tracker:RecordDestroyEvent( params )
self.records[params.record] = nil
end

function modifier_drow_ranger_marksmanship_custom_tracker:GetModifierProjectileName()
if not self.parent:HasModifier("modifier_drow_ranger_frost_arrows_custom_tracker") and self.parent:HasModifier("modifier_drow_ranger_marksmanship_custom_proc") then  
	return "particles/units/heroes/hero_drow/drow_marksmanship_attack.vpcf"
end

end


modifier_drow_ranger_marksmanship_custom_agi_bonus = class(mod_visible)
function modifier_drow_ranger_marksmanship_custom_agi_bonus:GetTexture() return "buffs/drow_ranger/marksman_3" end
function modifier_drow_ranger_marksmanship_custom_agi_bonus:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.stack_max
self.bonus = self.ability.talents.stack_bonus

if not IsServer() then return end
self:SetStackCount(1)
end

function modifier_drow_ranger_marksmanship_custom_agi_bonus:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_drow_ranger_marksmanship_custom_agi_bonus:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_TOOLTIP
}
end

function modifier_drow_ranger_marksmanship_custom_agi_bonus:OnTooltip()
return self.bonus*self:GetStackCount()
end


modifier_drow_ranger_marksmanship_custom_proc_armor = class(mod_hidden)
function modifier_drow_ranger_marksmanship_custom_proc_armor:OnCreated()
self.armor = self:GetParent():GetPhysicalArmorBaseValue()*-1
end

function modifier_drow_ranger_marksmanship_custom_proc_armor:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS
}
end

function modifier_drow_ranger_marksmanship_custom_proc_armor:GetModifierPhysicalArmorBonus()
return self.armor
end


modifier_drow_ranger_marksmanship_custom_legendary_active = class(mod_visible)
function modifier_drow_ranger_marksmanship_custom_legendary_active:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end

self.RemoveForDuel = true
self.ability:EndCd()

self.ground_particle = ParticleManager:CreateParticle("particles/drow_ranger/shard_effect.vpcf", PATTACH_CUSTOMORIGIN, self.parent)
ParticleManager:SetParticleControlEnt(self.ground_particle, 0, self.parent, PATTACH_OVERHEAD_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControlEnt(self.ground_particle, 1, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControlEnt(self.ground_particle, 5, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
self:AddParticle(self.ground_particle, false, false, -1, true, false)
end

function modifier_drow_ranger_marksmanship_custom_legendary_active:GetStatusEffectName()
return "particles/econ/items/drow/drow_ti9_immortal/status_effect_drow_ti9_frost_arrow.vpcf"
end

function modifier_drow_ranger_marksmanship_custom_legendary_active:StatusEffectPriority()
return MODIFIER_PRIORITY_HIGH 
end

function modifier_drow_ranger_marksmanship_custom_legendary_active:OnDestroy()
if not IsServer() then return end
self.ability:StartCd()
end




modifier_drow_ranger_marksmanship_custom_legendary_stack = class(mod_hidden)
function modifier_drow_ranger_marksmanship_custom_legendary_stack:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.max = self.ability.talents.legendary_max
self.radius = self.ability.talents.legendary_radius
self.duration = self.ability.talents.legendary_stack_duration

if not IsServer() then return end
self.mod = self.parent:FindModifierByName("modifier_drow_ranger_marksmanship_custom_tracker")

self.visual_max = self.ability.talents.legendary_visual_max
self.particle = self.parent:GenericParticle("particles/drow_ranger/mark_legendary_stack.vpcf", self, true)

self:SetStackCount(1)
self:StartIntervalThink(0.5)
end

function modifier_drow_ranger_marksmanship_custom_legendary_stack:OnIntervalThink()
if not IsServer() then return end
local targets = FindUnitsInRadius( self.parent:GetTeamNumber(), self.parent:GetAbsOrigin(), nil, self.radius, DOTA_UNIT_TARGET_TEAM_ENEMY, DOTA_UNIT_TARGET_HERO, DOTA_UNIT_TARGET_FLAG_INVULNERABLE + DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE, FIND_CLOSEST, false )

if #targets > 0 then
  self:SetDuration(self.duration, true)
end

end

function modifier_drow_ranger_marksmanship_custom_legendary_stack:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_drow_ranger_marksmanship_custom_legendary_stack:OnStackCountChanged()
if not IsServer() then return end
if not self.mod then return end
self.mod:UpdateUI()

if not self.particle then return end

for i = 1,self.visual_max do 
	if i <= math.floor(self:GetStackCount()/(self.max/self.visual_max)) then 
		ParticleManager:SetParticleControl(self.particle, i, Vector(1, 0, 0))	
	else 
		ParticleManager:SetParticleControl(self.particle, i, Vector(0, 0, 0))	
	end
end

end

function modifier_drow_ranger_marksmanship_custom_legendary_stack:OnDestroy()
if not IsServer() then return end
if not self.mod then return end
self.mod:UpdateUI()
end



modifier_drow_ranger_marksmanship_custom_armor_reduce = class(mod_visible)
function modifier_drow_ranger_marksmanship_custom_armor_reduce:GetTexture() return "buffs/drow_ranger/marksman_1" end
function modifier_drow_ranger_marksmanship_custom_armor_reduce:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.max = self.ability.talents.armor_max
self.armor = self.ability.talents.armor_reduce

if not IsServer() then return end
self:SetStackCount(1)
end

function modifier_drow_ranger_marksmanship_custom_armor_reduce:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()

if self:GetStackCount() >= self.max then
	self.parent:EmitSound("Item.StarEmblem.Enemy")
	self.parent:GenericParticle("particles/drow_ranger/multi_armor.vpcf", self, true)
end

end

function modifier_drow_ranger_marksmanship_custom_armor_reduce:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS
}
end

function modifier_drow_ranger_marksmanship_custom_armor_reduce:GetModifierPhysicalArmorBonus()
return self.armor*self:GetStackCount()
end


modifier_drow_ranger_marksmanship_custom_move = class(mod_visible)
function modifier_drow_ranger_marksmanship_custom_move:GetTexture() return "buffs/drow_ranger/marksman_4" end
function modifier_drow_ranger_marksmanship_custom_move:OnCreated() 
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.move = self.ability.talents.knock_move

self.parent:GenericParticle("particles/drow_ranger/silence_legendary_speed.vpcf", self )
self.parent:GenericParticle("particles/drow_ranger/silence_legendary_speed_start.vpcf")
if not IsServer() then return end
self.parent:EmitSound("Drow.Mark_move")
end

function modifier_drow_ranger_marksmanship_custom_move:CheckState()
return
{
	[MODIFIER_STATE_UNSLOWABLE] = true
}
end

function modifier_drow_ranger_marksmanship_custom_move:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_drow_ranger_marksmanship_custom_move:GetModifierMoveSpeedBonus_Percentage()
return self.move
end



modifier_drow_ranger_marksmanship_custom_move_cd = class(mod_hidden)
modifier_drow_ranger_marksmanship_custom_knock_cd = class(mod_hidden)
modifier_drow_ranger_marksmanship_custom_proc = class(mod_hidden)

