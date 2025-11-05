LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_target", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_caster", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_legendary", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_legendary_armor", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_slow", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_tracker", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_attack_damage", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_speed_bonus", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_unslow", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_sleight_of_fist_custom_crit_proc", "abilities/ember_spirit/sleight_of_fist", LUA_MODIFIER_MOTION_NONE)

ember_spirit_sleight_of_fist_custom = class({})
ember_spirit_sleight_of_fist_custom.talents = {}

function ember_spirit_sleight_of_fist_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end

PrecacheResource( "particle", "particles/econ/items/juggernaut/jugg_arcana/juggernaut_arcana_v2_omni_slash_tgt.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_sleight_of_fist_cast.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_sleight_of_fist_caster.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_sleightoffist_trail.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_sleight_of_fist_targetted_marker.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_marci/marci_unleash_stack.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_marci/marci_rebound_allymovespeed.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_marci/marci_rebound_bounce_impact_debuff.vpcf", context )
PrecacheResource( "particle", "particles/status_fx/status_effect_snapfire_slow.vpcf", context )
PrecacheResource( "particle", "particles/ember_spirit/fist_shield.vpcf", context )
PrecacheResource( "particle", "particles/ember_spirit/fist_resist.vpcf", context )
PrecacheResource( "model", "models/ember_spirit_fx.vmdl", context )
end

function ember_spirit_sleight_of_fist_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
	self.init = true
	self.talents = 
	{
		has_crit = 0,
		crit_chance = 0,
		crit_damage = caster:GetTalentValue("modifier_ember_fist_1", "damage", true),

		has_cleave = 0,
		cleave_inc = 0,
		range_inc = 0,

		has_move = 0,
		move_inc = 0,
		move_slow = 0,
		move_bonus = caster:GetTalentValue("modifier_ember_hero_2", "bonus", true),
		move_duration = caster:GetTalentValue("modifier_ember_hero_2", "duration", true),

		has_attack = 0,
		attack_damage = 0,
		attack_heal = caster:GetTalentValue("modifier_ember_fist_3", "heal", true)/100,

		has_cd = 0,
		cd_distance = caster:GetTalentValue("modifier_ember_fist_4", "distance", true),
		cd_inc = caster:GetTalentValue("modifier_ember_fist_4", 'cd', true),
		cd_duration = caster:GetTalentValue("modifier_ember_fist_4", "duration", true),

		has_shield = 0,
		shield_status = 0,
		shield_amount = caster:GetTalentValue("modifier_ember_hero_6", "shield", true)/100,
		shield_duration = caster:GetTalentValue("modifier_ember_hero_6", "duration", true),

		has_legendary = 0,
		legendary_duration = caster:GetTalentValue("modifier_ember_fist_7", "duration", true),
		legendary_max = caster:GetTalentValue("modifier_ember_fist_7", "max", true),
	}
end

if caster:HasTalent("modifier_ember_fist_1") then
	self.talents.has_crit = 1
	self.talents.crit_chance = caster:GetTalentValue("modifier_ember_fist_1", "chance")
	caster:AddRecordDestroyEvent(self.tracker, true)
	caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_ember_fist_2") then
	self.talents.has_cleave = 1
	self.talents.cleave_inc = caster:GetTalentValue("modifier_ember_fist_2", "cleave")/100
	self.talents.range_inc = caster:GetTalentValue("modifier_ember_fist_2", "range")
	caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_ember_fist_3") then
	self.talents.has_attack = 1
	self.talents.attack_damage = caster:GetTalentValue("modifier_ember_fist_3", "damage")
	caster:AddDamageEvent_out(self.tracker)
end

if caster:HasTalent("modifier_ember_fist_4") then
	self.talents.has_cd = 1
	if IsServer() and not self.cd_init then
		self.cd_init = true
		self.tracker.pos = caster:GetAbsOrigin()
		self.tracker:StartIntervalThink(0.2)
	end
end

if caster:HasTalent("modifier_ember_hero_2") then
	self.talents.has_move = 1
	self.talents.move_inc = caster:GetTalentValue("modifier_ember_hero_2", "move")
	self.talents.move_slow = caster:GetTalentValue("modifier_ember_hero_2", "slow")
end

if caster:HasTalent("modifier_ember_hero_6") then
	self.talents.has_shield = 1
	self.talents.shield_status = caster:GetTalentValue("modifier_ember_hero_6", "status")
end

if caster:HasTalent("modifier_ember_fist_7") then
	self.talents.has_legendary = 1
end

end

function ember_spirit_sleight_of_fist_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_ember_spirit_sleight_of_fist_custom_tracker"
end

function ember_spirit_sleight_of_fist_custom:GetBehavior()
local bonus = self.talents.has_shield == 0 and DOTA_ABILITY_BEHAVIOR_ROOT_DISABLES or 0
return DOTA_ABILITY_BEHAVIOR_POINT + DOTA_ABILITY_BEHAVIOR_AOE + bonus
end

function ember_spirit_sleight_of_fist_custom:GetManaCost(level)
if self.talents.has_cd == 1 then return 0 end
return self.BaseClass.GetManaCost(self,level) 
end

function ember_spirit_sleight_of_fist_custom:GetAOERadius()
return (self.radius and self.radius or 0)
end

function ember_spirit_sleight_of_fist_custom:OnAbilityPhaseStart()
return not self:GetCaster():HasModifier("modifier_ember_spirit_activate_fire_remnant_custom_caster")
end

function ember_spirit_sleight_of_fist_custom:OnSpellStart()
local caster = self:GetCaster()
local target_loc = self:GetCursorPosition()
local effect_radius = self:GetSpecialValueFor("radius")

caster:EmitSound("Hero_EmberSpirit.SleightOfFist.Cast")

local cast_pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_ember_spirit/ember_spirit_sleight_of_fist_cast.vpcf", PATTACH_CUSTOMORIGIN, nil)
ParticleManager:SetParticleControl(cast_pfx, 0, target_loc)
ParticleManager:SetParticleControl(cast_pfx, 1, Vector(effect_radius, 1, 1))
ParticleManager:ReleaseParticleIndex(cast_pfx)

caster:AddNewModifier(caster, self, "modifier_ember_spirit_sleight_of_fist_custom_caster", {x = target_loc.x, y = target_loc.y, disarmed = caster:IsDisarmed() and 1 or 0})
end 

function ember_spirit_sleight_of_fist_custom:ProcAttack(targets)
if not self:IsTrained() then return end
if self.talents.has_attack == 0 then return end

local caster = self:GetCaster()

caster:AddNewModifier(caster, self, "modifier_ember_spirit_sleight_of_fist_custom_attack_damage", {})

for _,target in pairs(targets) do
	if IsValid(target) and target:IsAlive() then
		self:PlayEffect(target)
		caster:PerformAttack(target, true, true, true, false, false, false, true)
	end
end

caster:RemoveModifierByName("modifier_ember_spirit_sleight_of_fist_custom_attack_damage")
end

function ember_spirit_sleight_of_fist_custom:PlayEffect(target)
if not IsServer() then return end
local caster = self:GetCaster()
local attack_sound = (caster:HasModifier("modifier_weapon_sindur_sensei_weapon_custom") and caster:HasModifier("modifier_weapon_sindur_sensei_offhand_custom")) and "Hero_EmberSpirit.SleightOfFist.Damage.TI9" or "Hero_EmberSpirit.SleightOfFist.Damage"

target:EmitSound(attack_sound)

local particle = ParticleManager:CreateParticle( "particles/econ/items/juggernaut/jugg_arcana/juggernaut_arcana_v2_omni_slash_tgt.vpcf", PATTACH_ABSORIGIN_FOLLOW, target )
ParticleManager:SetParticleControlEnt( particle, 0, target, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true )
ParticleManager:SetParticleControlEnt( particle, 1, target, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true )
ParticleManager:ReleaseParticleIndex(particle)
end


modifier_ember_spirit_sleight_of_fist_custom_caster = class(mod_visible)
function modifier_ember_spirit_sleight_of_fist_custom_caster:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.attack_interval = self.ability.attack_interval
self.effect_radius = self.ability.radius
self.damage = self.ability.bonus_hero_damage

self.parent_loc = self.parent:GetAbsOrigin()
self.previous_position = self.parent_loc

self.current_count = 1
self.hit_array = {}
self.armor_targets = {}
self.sleight_targets = {}

if not IsServer() then return end
self.disarmed = table.disarmed
local target_loc = GetGroundPosition(Vector(table.x, table.y, 0), nil)

self.original_direction = (self.parent_loc - target_loc):Normalized()

for _,enemy in pairs(self.parent:FindTargets(self.effect_radius, target_loc, FIND_ANY_ORDER, DOTA_UNIT_TARGET_FLAG_NOT_ATTACK_IMMUNE + DOTA_UNIT_TARGET_FLAG_NO_INVIS)) do
	if enemy:IsUnit() then 
		local mod = enemy:FindModifierByName("modifier_ember_spirit_sleight_of_fist_custom_legendary")
		self.sleight_targets[#self.sleight_targets + 1] = enemy:entindex()

		if mod then 
			for i = 1,mod:GetStackCount() do
				self.sleight_targets[#self.sleight_targets + 1] = enemy:entindex()
			end
			if mod:GetStackCount() >= self.ability.talents.legendary_max then
				self.armor_targets[enemy] = true
			end
		end
		if not mod then
			enemy:AddNewModifier(self.parent, self, "modifier_ember_spirit_sleight_of_fist_custom_target", {})
		end
	end
end

if #self.sleight_targets == 0 then 
	self.quick_end = true
	self:Destroy()
	return
end

self.ended = false
self.RemoveForDuel = true

self.particle = ParticleManager:CreateParticle("particles/units/heroes/hero_ember_spirit/ember_spirit_sleight_of_fist_caster.vpcf", PATTACH_CUSTOMORIGIN, nil)
ParticleManager:SetParticleControl(self.particle, 0, self.parent:GetAbsOrigin())
ParticleManager:SetParticleControlEnt(self.particle, 1, self.parent, PATTACH_CUSTOMORIGIN_FOLLOW, nil, self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControlForward(self.particle, 1, self.parent:GetForwardVector())
self:AddParticle(self.particle, false, false, -1, false, false)

self.parent:NoDraw(self, true)
self.parent:AddNoDraw()
self.ability:EndCd()

self:OnIntervalThink()
self:StartIntervalThink(self.attack_interval)
end


function modifier_ember_spirit_sleight_of_fist_custom_caster:OnIntervalThink()
if not IsServer() then return end 
if self.ending then return end

local current_target = nil

if self.current_count > #self.sleight_targets then
	self:Destroy()
	return
end

for i = self.current_count, #self.sleight_targets do
	if self.sleight_targets[i] then
		current_target = EntIndexToHScript(self.sleight_targets[i])
		if IsValid(current_target) and current_target:IsAlive() then
			self.current_count = i + 1
			break
		end
	end
end

if not IsValid(current_target) or not current_target:IsAlive() then
	self:Destroy()
	return
end

local trail_pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_ember_spirit/ember_spirit_sleightoffist_trail.vpcf", PATTACH_CUSTOMORIGIN, nil)
ParticleManager:SetParticleControl(trail_pfx, 0, current_target:GetAbsOrigin())
ParticleManager:SetParticleControl(trail_pfx, 1, self.previous_position)
ParticleManager:ReleaseParticleIndex(trail_pfx)

self.previous_position = current_target:GetAbsOrigin()
self.parent:SetAbsOrigin(self.previous_position + self.original_direction * 64)

if self.disarmed == 0 then 
	if not self.hit_array[current_target:entindex()] then 
		self.hit_array[current_target:entindex()] = current_target

		if self.ability.talents.has_legendary == 1 then
			current_target:AddNewModifier(self.parent, self.ability, "modifier_ember_spirit_sleight_of_fist_custom_legendary", {duration = self.ability.talents.legendary_duration})
			if self.armor_targets[current_target] then
				current_target:GenericParticle("particles/general/generic_armor_reduction.vpcf", self, true)
				current_target:EmitSound("Ember.Fist_armor_start")
			end
		end
	end

	if self.armor_targets[current_target] then
		current_target:EmitSound("Ember.Fist_armor_hit")
		current_target:AddNewModifier(self.parent, self.parent:BkbAbility(self.ability, true), "modifier_ember_spirit_sleight_of_fist_custom_legendary_armor", {})
	end

	self.ability:PlayEffect(current_target)
	self.parent:PerformAttack(current_target, true, true, true, false, false, false, false)
	current_target:RemoveModifierByName("modifier_ember_spirit_sleight_of_fist_custom_legendary_armor")

	if self.ability.talents.has_move == 1  then 
		current_target:AddNewModifier(self.parent, self.ability, "modifier_ember_spirit_sleight_of_fist_custom_slow", {duration = self.ability.talents.move_duration})
	end
end

self:StartIntervalThink(self.attack_interval)
end 



function modifier_ember_spirit_sleight_of_fist_custom_caster:OnDestroy()
if not IsServer() then return end
if self.quick_end then return end

if self.ability.talents.has_move == 1 or self.ability.talents.has_cd == 1 then
	self.parent:AddNewModifier(self.parent, self.ability, "modifier_ember_spirit_sleight_of_fist_custom_speed_bonus", {duration = self.ability.talents.move_duration})
end

if self.ability.talents.has_shield == 1 then
	if IsValid(self.ability.active_shield) then
		self.ability.active_shield:Destroy()
	end

	self.ability.active_shield = self.parent:AddNewModifier(self.parent, self.ability, "modifier_generic_shield",
	{
		duration = self.ability.talents.shield_duration,
		max_shield = self.parent:GetMaxHealth()*self.ability.talents.shield_amount,
		shield_talent = "modifier_ember_hero_6",
		start_full = 1,
	})
	if self.ability.active_shield then
		self.parent:GenericParticle("particles/ember_spirit/fist_shield.vpcf", self.ability.active_shield)
		self.ability.active_shield:SetHitFunction(function()
			self.parent:EmitSound("Juggernaut.Parry")
			local particle = ParticleManager:CreateParticle( "particles/jugg_parry.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent )
			ParticleManager:SetParticleControlEnt( particle, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", self.parent:GetAbsOrigin(), true )
			ParticleManager:SetParticleControl( particle, 1, self.parent:GetAbsOrigin() )
			ParticleManager:ReleaseParticleIndex(particle)
		end)
	end
end

for _, target in pairs(self.sleight_targets) do
	local unit = EntIndexToHScript(target)
	if IsValid(unit) then 
		unit:RemoveModifierByName("modifier_ember_spirit_sleight_of_fist_custom_target")
	end
end

self.ability:StartCd()

local trail_pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_ember_spirit/ember_spirit_sleightoffist_trail.vpcf", PATTACH_CUSTOMORIGIN, nil)
ParticleManager:SetParticleControl(trail_pfx, 0, self.parent_loc)
ParticleManager:SetParticleControl(trail_pfx, 1, self.parent:GetAbsOrigin())
ParticleManager:ReleaseParticleIndex(trail_pfx) 
FindClearSpaceForUnit(self.parent, self.parent_loc, true)

self.parent:EndNoDraw(self)
self.parent:RemoveNoDraw()
self.ability:ProcAttack(self.hit_array)
end

function modifier_ember_spirit_sleight_of_fist_custom_caster:CheckState()
return 
{
	[MODIFIER_STATE_NO_UNIT_COLLISION] = true,
	[MODIFIER_STATE_INVULNERABLE] = true,
	[MODIFIER_STATE_NO_HEALTH_BAR] = true,
	[MODIFIER_STATE_IGNORING_MOVE_AND_ATTACK_ORDERS] = true,
	[MODIFIER_STATE_DISARMED] = true
}
end

function modifier_ember_spirit_sleight_of_fist_custom_caster:DeclareFunctions()
return 
{
	MODIFIER_PROPERTY_IGNORE_CAST_ANGLE,
	MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE,
}
end

function modifier_ember_spirit_sleight_of_fist_custom_caster:GetModifierIgnoreCastAngle()
return 1
end

function modifier_ember_spirit_sleight_of_fist_custom_caster:GetModifierPreAttack_BonusDamage(params)
if not IsServer() then return end

if params.target and params.target:IsHero() then
	return self.damage
end

end

modifier_ember_spirit_sleight_of_fist_custom_target = class(mod_hidden)
function modifier_ember_spirit_sleight_of_fist_custom_target:GetEffectName() return "particles/units/heroes/hero_ember_spirit/ember_spirit_sleight_of_fist_targetted_marker.vpcf" end
function modifier_ember_spirit_sleight_of_fist_custom_target:GetEffectAttachType() return PATTACH_OVERHEAD_FOLLOW end




modifier_ember_spirit_sleight_of_fist_custom_tracker = class(mod_hidden)
function modifier_ember_spirit_sleight_of_fist_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.radius = self.ability:GetSpecialValueFor("radius")	
self.ability.bonus_hero_damage = self.ability:GetSpecialValueFor("bonus_hero_damage")
self.ability.attack_interval = self.ability:GetSpecialValueFor("attack_interval")

self.pos = self.parent:GetAbsOrigin()
self.distance = 0
self.records = {}
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:OnRefresh()
self.ability.radius = self.ability:GetSpecialValueFor("radius")	
self.ability.bonus_hero_damage = self.ability:GetSpecialValueFor("bonus_hero_damage")
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT,
  MODIFIER_PROPERTY_PREATTACK_CRITICALSTRIKE,
  MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING,
  MODIFIER_PROPERTY_CAST_RANGE_BONUS_STACKING
}
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:CheckState()
if not self.parent:HasModifier("modifier_ember_spirit_sleight_of_fist_custom_crit_proc") then return end 
return
{
    [MODIFIER_STATE_CANNOT_MISS] = true
}
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:GetModifierMoveSpeedBonus_Constant()
return self.ability.talents.move_inc*(self.parent:HasModifier("modifier_ember_spirit_sleight_of_fist_custom_speed_bonus") and self.ability.talents.move_bonus or 1)
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:GetModifierCastRangeBonusStacking()
return self.ability.talents.range_inc
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:GetModifierStatusResistanceStacking()
return self.ability.talents.shield_status
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:GetModifierPreAttack_CriticalStrike( params )
if not IsServer() then return end
if self.ability.talents.has_crit == 0 then return end

if self.parent:HasModifier("modifier_ember_spirit_sleight_of_fist_custom_crit_proc") then 
  self.records[params.record] = true
	self.parent:RemoveModifierByName("modifier_ember_spirit_sleight_of_fist_custom_crit_proc")
end

self:RollProc()
if not self.records[params.record] then return end
return self.ability.talents.crit_damage
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:RecordDestroyEvent( params )
if not self.records[params.record] then return end
self.records[params.record] = nil
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:RollProc()
if not IsServer() then return end
if self.ability.talents.has_crit == 0 then return end
if not RollPseudoRandomPercentage(self.ability.talents.crit_chance,4259,self.parent) then return end 

self.parent:AddNewModifier(self.parent, self.ability, "modifier_ember_spirit_sleight_of_fist_custom_crit_proc", {})
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:AttackEvent_out(params)
if not IsServer() then return end 
if self.parent ~= params.attacker then return end 

local target = params.target

if not params.target:IsUnit() then return end 

if self.ability.talents.has_cleave == 1 then
	DoCleaveAttack(self.parent, target, nil, params.damage * self.ability.talents.cleave_inc , 150, 360, 650, "particles/items_fx/battlefury_cleave.vpcf")
end

if not self.records[params.record] then return end
target:EmitSound("DOTA_Item.Daedelus.Crit")
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:DamageEvent_out(params)
if not IsServer() then return end
if not self.parent:HasModifier("modifier_ember_spirit_sleight_of_fist_custom_attack_damage") then return end

local result = self.parent:CheckLifesteal(params, 2)
if not result then return end

self.parent:GenericHeal(result*params.damage*self.ability.talents.attack_heal, self.ability, true, nil, "modifier_ember_fist_3")
end

function modifier_ember_spirit_sleight_of_fist_custom_tracker:OnIntervalThink()
if not IsServer() then return end
if self.ability.talents.has_cd == 0 then return end
if self.parent:HasModifier("modifier_ember_spirit_sleight_of_fist_custom_caster") then return end

local pass = (self.parent:GetAbsOrigin() - self.pos):Length2D()
self.pos = self.parent:GetAbsOrigin()

if self.ability:GetCooldownTimeRemaining() <= 0 then 
	self.distance = 0
	return 
end

local final = self.distance + pass
local max_distance = self.ability.talents.cd_distance

if final >= max_distance then 
    local delta = math.floor(final/max_distance)
    self.parent:CdAbility(self.ability, self.ability.talents.cd_inc*delta)
    self.distance = final - delta*max_distance
else 
    self.distance = final
end 

end



modifier_ember_spirit_sleight_of_fist_custom_attack_damage = class(mod_hidden)
function modifier_ember_spirit_sleight_of_fist_custom_attack_damage:OnCreated(table)
if not IsServer() then return end 
self.damage =  self:GetAbility().talents.attack_damage - 100
end

function modifier_ember_spirit_sleight_of_fist_custom_attack_damage:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_TOTALDAMAGEOUTGOING_PERCENTAGE
}
end

function modifier_ember_spirit_sleight_of_fist_custom_attack_damage:GetModifierTotalDamageOutgoing_Percentage(params)
if params.inflictor then return end
return self.damage
end



modifier_ember_spirit_sleight_of_fist_custom_speed_bonus = class(mod_visible)
function modifier_ember_spirit_sleight_of_fist_custom_speed_bonus:GetTexture() return "buffs/ember_spirit/hero_2" end
function modifier_ember_spirit_sleight_of_fist_custom_speed_bonus:GetEffectName() return "particles/units/heroes/hero_marci/marci_rebound_allymovespeed.vpcf" end
function modifier_ember_spirit_sleight_of_fist_custom_speed_bonus:GetEffectAttachType() return PATTACH_ABSORIGIN_FOLLOW end
function modifier_ember_spirit_sleight_of_fist_custom_speed_bonus:CheckState()
if self.ability.talents.has_cd == 0 then return end
return
{
	[MODIFIER_STATE_UNSLOWABLE] = true
}
end

function modifier_ember_spirit_sleight_of_fist_custom_speed_bonus:OnCreated()
self.ability = self:GetAbility()
end



modifier_ember_spirit_sleight_of_fist_custom_legendary = class(mod_visible)
function modifier_ember_spirit_sleight_of_fist_custom_legendary:OnCreated(table)
if not IsServer() then return end
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.RemoveForDuel = true
self.max = self.ability.talents.legendary_max

self.effect_cast = self.parent:GenericParticle("particles/units/heroes/hero_marci/marci_unleash_stack.vpcf", self, true)
self:SetStackCount(1)
end

function modifier_ember_spirit_sleight_of_fist_custom_legendary:OnRefresh(table)
if not IsServer() then return end
if self:GetStackCount() < self.max then 
	self:IncrementStackCount()
else 
	self:Destroy()
end

end

function modifier_ember_spirit_sleight_of_fist_custom_legendary:OnStackCountChanged(iStackCount)
if not self.effect_cast then return end
ParticleManager:SetParticleControl( self.effect_cast, 1, Vector( 0, self:GetStackCount(), 0 ) )
end


modifier_ember_spirit_sleight_of_fist_custom_legendary_armor = class(mod_hidden)
function modifier_ember_spirit_sleight_of_fist_custom_legendary_armor:OnCreated()
self.armor = self:GetParent():GetPhysicalArmorBaseValue()*-1
end

function modifier_ember_spirit_sleight_of_fist_custom_legendary_armor:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS
}
end

function modifier_ember_spirit_sleight_of_fist_custom_legendary_armor:GetModifierPhysicalArmorBonus()
return self.armor
end


modifier_ember_spirit_sleight_of_fist_custom_slow = class({})
function modifier_ember_spirit_sleight_of_fist_custom_slow:IsHidden() return true end
function modifier_ember_spirit_sleight_of_fist_custom_slow:IsPurgable() return true end
function modifier_ember_spirit_sleight_of_fist_custom_slow:DeclareFunctions()
return 
{
	MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
}
end

function modifier_ember_spirit_sleight_of_fist_custom_slow:OnCreated()
self.slow = self:GetAbility().talents.move_slow
end

function modifier_ember_spirit_sleight_of_fist_custom_slow:GetModifierMoveSpeedBonus_Percentage()
return self.slow 
end

function modifier_ember_spirit_sleight_of_fist_custom_slow:GetEffectName()
return "particles/units/heroes/hero_marci/marci_rebound_bounce_impact_debuff.vpcf"
end

function modifier_ember_spirit_sleight_of_fist_custom_slow:GetEffectAttachType()
return PATTACH_ABSORIGIN_FOLLOW
end


modifier_ember_spirit_sleight_of_fist_custom_crit_proc = class(mod_hidden)
function modifier_ember_spirit_sleight_of_fist_custom_crit_proc:RemoveOnDeath() return false end