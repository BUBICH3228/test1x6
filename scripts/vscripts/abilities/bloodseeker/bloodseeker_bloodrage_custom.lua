LinkLuaModifier("modifier_bloodseeker_bloodrage_custom", "abilities/bloodseeker/bloodseeker_bloodrage_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_bloodrage_custom_tracker", "abilities/bloodseeker/bloodseeker_bloodrage_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_bloodrage_custom_blood", "abilities/bloodseeker/bloodseeker_bloodrage_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_bloodrage_custom_slow", "abilities/bloodseeker/bloodseeker_bloodrage_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_bloodrage_custom_taunt_cd", "abilities/bloodseeker/bloodseeker_bloodrage_custom", LUA_MODIFIER_MOTION_NONE)

bloodseeker_bloodrage_custom = class({})
bloodseeker_bloodrage_custom.talents = {}

function bloodseeker_bloodrage_custom:CreateTalent()
self:GetCaster():RemoveModifierByName("modifier_bloodseeker_bloodrage_custom")
end

function bloodseeker_bloodrage_custom:GetAbilityTextureName()
local caster = self:GetCaster()
if caster:HasModifier("modifier_immortal_bloodseeker_weapon_custom") or caster:HasModifier("modifier_immortal_bloodseeker_offhand_custom") then
    return "bloodseeker/thirst_of_eztshok/bloodseeker_bloodrage"
end
return "bloodseeker_bloodrage"
end

function bloodseeker_bloodrage_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end

PrecacheResource( "particle", "particles/bloodseeker/rage_count.vpcf", context )
PrecacheResource( "particle", "particles/bloodseeker/thirst_legendary.vpcf", context )
PrecacheResource( "particle", "particles/bloodseeker/bloodseeker_bloodrage_base.vpcf", context )
PrecacheResource( "particle", "particles/bloodseeker/bloodrage_stack_main.vpcf", context )
PrecacheResource( "particle", "particles/items2_fx/sange_maim.vpcf", context )
PrecacheResource( "particle", "particles/status_fx/status_effect_beserkers_call.vpcf", context )
PrecacheResource( "particle", "particles/bloodrage_reduction.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/bloodseeker/bloodseeker_ti7/bloodseeker_ti7_thirst_owner.vpcf", context )
PrecacheResource( "particle", "particles/bs_root.vpcf", context )
end

function bloodseeker_bloodrage_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true

  self.talents =
  {
    attack_range = 0,
    cast_range = 0,

    speed_inc = 0,
    spell_inc = 0,

    has_slow = 0,
    slow_move = 0,
    slow_damage = 0,
    slow_max = caster:GetTalentValue("modifier_bloodseeker_bloodrage_2", "max", true),
    slow_duration = caster:GetTalentValue("modifier_bloodseeker_bloodrage_2", "duration", true),

    magic_resist = 0,
    status_resist = 0,
    resist_bonus = caster:GetTalentValue("modifier_bloodseeker_hero_1", "bonus", true),
    resist_health = caster:GetTalentValue("modifier_bloodseeker_hero_1", "health", true),

    has_bleed = 0,
    bleed_damage = 0,
    bleed_heal = caster:GetTalentValue("modifier_bloodseeker_bloodrage_3", "heal", true)/100,
    bleed_interval = caster:GetTalentValue("modifier_bloodseeker_bloodrage_3", "interval", true),
    bleed_duration = caster:GetTalentValue("modifier_bloodseeker_bloodrage_3", "duration", true),
    bleed_damage_type = caster:GetTalentValue("modifier_bloodseeker_bloodrage_3", "damage_type", true),

    has_taunt = 0,
    taunt_duration = caster:GetTalentValue("modifier_bloodseeker_bloodrage_4", "taunt", true),
    taunt_cd = caster:GetTalentValue("modifier_bloodseeker_bloodrage_4", "talent_cd", true),
    taunt_range = caster:GetTalentValue("modifier_bloodseeker_bloodrage_4", "range", true),
    taunt_cd_inc = caster:GetTalentValue("modifier_bloodseeker_bloodrage_4", "cd_inc", true),
    taunt_health = caster:GetTalentValue("modifier_bloodseeker_bloodrage_4", "health", true),

    has_heal = 0,
    heal_cost = caster:GetTalentValue("modifier_bloodseeker_hero_5", "health_cost", true)/100,
    heal_damage_reduce = caster:GetTalentValue("modifier_bloodseeker_hero_5", "damage_reduce", true),
    heal_health = caster:GetTalentValue("modifier_bloodseeker_hero_5", "health", true),
    heal_regen = caster:GetTalentValue("modifier_bloodseeker_hero_5", "heal", true),

    has_legendary = 0,
    legendary_cost = caster:GetTalentValue("modifier_bloodseeker_bloodrage_7", "cost", true)/100,
    legendary_bonus = caster:GetTalentValue("modifier_bloodseeker_bloodrage_7", "bonus", true),
    legendary_health = caster:GetTalentValue("modifier_bloodseeker_bloodrage_7", "health", true),
    legendary_cd = caster:GetTalentValue("modifier_bloodseeker_bloodrage_7", "cd", true),
  }
end

if caster:HasTalent("modifier_bloodseeker_bloodrage_1") then
  self.talents.speed_inc = caster:GetTalentValue("modifier_bloodseeker_bloodrage_1", "speed")
  self.talents.spell_inc = caster:GetTalentValue("modifier_bloodseeker_bloodrage_1", "spell")
end

if caster:HasTalent("modifier_bloodseeker_bloodrage_2") then
  self.talents.has_slow = 1
  self.talents.slow_move = caster:GetTalentValue("modifier_bloodseeker_bloodrage_2", "slow")/self.talents.slow_max
  self.talents.slow_damage = caster:GetTalentValue("modifier_bloodseeker_bloodrage_2", "damage_reduce")/self.talents.slow_max
  caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_bloodseeker_hero_1") then
  self.talents.status_resist = caster:GetTalentValue("modifier_bloodseeker_hero_1", "status")
  self.talents.magic_resist = caster:GetTalentValue("modifier_bloodseeker_hero_1", "magic")
end

if caster:HasTalent("modifier_bloodseeker_hero_4") then
  self.talents.attack_range = caster:GetTalentValue("modifier_bloodseeker_hero_4", "attack_range")
  self.talents.cast_range = caster:GetTalentValue("modifier_bloodseeker_hero_4", "cast_range")
end

if caster:HasTalent("modifier_bloodseeker_bloodrage_3") then
  self.talents.has_bleed = 1
  self.talents.bleed_damage = caster:GetTalentValue("modifier_bloodseeker_bloodrage_3", "damage")
  caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_bloodseeker_bloodrage_4") then
  self.talents.has_taunt = 1
  caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_bloodseeker_hero_5") then
  self.talents.has_heal = 1
end

if caster:HasTalent("modifier_bloodseeker_bloodrage_7") then
  self.talents.has_legendary = 1
  self.tracker:UpdateUI()
end

end

function bloodseeker_bloodrage_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_bloodseeker_bloodrage_custom_tracker"
end

function bloodseeker_bloodrage_custom:GetBehavior()
if self.talents.has_legendary == 1 then
  return DOTA_ABILITY_BEHAVIOR_NO_TARGET + DOTA_ABILITY_BEHAVIOR_IMMEDIATE + DOTA_ABILITY_BEHAVIOR_TOGGLE + DOTA_ABILITY_BEHAVIOR_IGNORE_CHANNEL
end
return DOTA_ABILITY_BEHAVIOR_NO_TARGET + DOTA_ABILITY_BEHAVIOR_IMMEDIATE + DOTA_ABILITY_BEHAVIOR_IGNORE_CHANNEL
end

function bloodseeker_bloodrage_custom:GetCooldown(iLevel)
local upgrade_cooldown = 0
if self.talents.has_legendary == 1 then 
 return self.talents.legendary_cd
end
return self.BaseClass.GetCooldown(self, iLevel) 
end

function bloodseeker_bloodrage_custom:OnInventoryContentsChanged()
if not IsServer() then return end

local mod = self:GetCaster():FindModifierByName("modifier_bloodseeker_bloodrage_custom_tracker")
if mod then
	mod:InitScepter()
end

end

function bloodseeker_bloodrage_custom:OnToggle()

local caster = self:GetCaster()
local modifier = caster:FindModifierByName("modifier_bloodseeker_bloodrage_custom")

if modifier then
  modifier:Destroy()
  self:StartCd()
else
  self:Activate()
end 

end

function bloodseeker_bloodrage_custom:OnSpellStart()
self:Activate()
end

function bloodseeker_bloodrage_custom:Activate()
local caster = self:GetCaster()
local duration = self.duration

if self.talents.has_legendary == 1 then 
	duration = nil
end 

local slark_mod = caster:FindModifierByName("modifier_slark_essence_shift_custom_legendary_steal")
if slark_mod then
  duration = slark_mod:GetRemainingTime()
end

caster:EmitSound("hero_bloodseeker.bloodRage")
caster:StartGesture(ACT_DOTA_CAST_ABILITY_1)
caster:AddNewModifier(caster, self, "modifier_bloodseeker_bloodrage_custom", {duration = duration})
end


modifier_bloodseeker_bloodrage_custom = class({})
function modifier_bloodseeker_bloodrage_custom:IsHidden() return self.ability.talents.has_legendary == 1 end
function modifier_bloodseeker_bloodrage_custom:IsPurgable() return self.ability.talents.has_legendary == 0 end
function modifier_bloodseeker_bloodrage_custom:OnCreated( kv )
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.attack_speed = self.ability.attack_speed + self.ability.talents.speed_inc
self.spell_amp = self.ability.spell_amp + self.ability.talents.spell_inc
self.damage_pct = self.ability.damage_pct

if self.ability.talents.has_legendary == 1 then
	self.damage_pct = self.ability.talents.legendary_cost
end

if self.ability.talents.has_heal == 1 then
	self.damage_pct = self.damage_pct + self.ability.talents.heal_cost
end

if not IsServer() then return end

if self.parent:HasModifier("modifier_immortal_bloodseeker_weapon_custom") or self.parent:HasModifier("modifier_immortal_bloodseeker_offhand_custom") then
	self.parent:GenericParticle("particles/bloodseeker/bloodseeker_bloodrage_immortal.vpcf", self, true)
else
	self.parent:GenericParticle("particles/bloodseeker/bloodseeker_bloodrage_base.vpcf", self)
end

local mod = self.parent:FindModifierByName("modifier_bloodseeker_bloodrage_custom_tracker")
if mod then
	mod:UpdateUI()
end

self.interval = 0.5
self:StartIntervalThink(self.interval)
end

function modifier_bloodseeker_bloodrage_custom:OnRefresh( kv )
self:OnCreated(table)
end

function modifier_bloodseeker_bloodrage_custom:OnIntervalThink()
if not IsServer() then return end
if self.parent:IsInvulnerable() then return end
if self.parent:GetHealth() <= 1 then return end

if self.ability.talents.has_legendary == 1 then
	local low_health = self.parent:GetHealthPercent() <= 50

	if low_health and not self.legendary_particle then 
		self.legendary_particle = ParticleManager:CreateParticle( "particles/bloodseeker/thirst_legendary.vpcf", PATTACH_CUSTOMORIGIN, self.parent )
		ParticleManager:SetParticleControlEnt( self.legendary_particle, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true )
		ParticleManager:SetParticleControlEnt( self.legendary_particle, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", self.parent:GetAbsOrigin(), true )
		ParticleManager:SetParticleControlEnt( self.legendary_particle, 2, self.parent, PATTACH_POINT_FOLLOW, "attach_attack2", self.parent:GetAbsOrigin(), true )
		self:AddParticle(self.legendary_particle,false, false, -1, false, false)
	end 
	if not low_health and self.legendary_particle then
		ParticleManager:Delete(self.legendary_particle, 2)
		self.legendary_particle = nil
	end
end

if self.ability.talents.has_heal == 1 then 
	local low_health = self.parent:GetHealthPercent() <= self.ability.talents.heal_health
	if low_health and not self.lowhp_particle then 
		self.lowhp_particle = self.parent:GenericParticle("particles/bloodrage_reduction.vpcf", self)
		self.parent:EmitSound("BS.Bloodrage_bva")
	end 
	if self.parent:GetHealthPercent() > (self.ability.talents.heal_health + 5) and self.lowhp_particle then
		ParticleManager:Delete(self.lowhp_particle, 2)
		self.lowhp_particle = nil
	end
	if low_health then
		return 
	end
end

local self_damage = self.parent:GetMaxHealth() * (self.damage_pct  * self.interval)

if self.ability.talents.has_legendary == 1 then
	self.parent:SetHealth(math.max(1, self.parent:GetHealth() - self_damage))
else
	DoDamage({attacker = self.parent, victim = self.parent, damage_type = DAMAGE_TYPE_PURE, ability = self.ability, damage = self_damage, damage_flags = DOTA_DAMAGE_FLAG_NO_DAMAGE_MULTIPLIERS + DOTA_DAMAGE_FLAG_NON_LETHAL + DOTA_DAMAGE_FLAG_BYPASSES_PHYSICAL_BLOCK})
end

end

function modifier_bloodseeker_bloodrage_custom:DeclareFunctions()
return 
{
	MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
	MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT,
	MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE,
	MODIFIER_PROPERTY_HEALTH_REGEN_PERCENTAGE,
	MODIFIER_PROPERTY_ATTACK_RANGE_BONUS,
}
end

function modifier_bloodseeker_bloodrage_custom:GetModifierHealthRegenPercentage()
if self.ability.talents.has_heal == 0 then return end
if self.parent:GetHealthPercent() > self.ability.talents.heal_health then return end
return self.ability.talents.heal_regen
end

function modifier_bloodseeker_bloodrage_custom:GetModifierIncomingDamage_Percentage()
if self.ability.talents.has_heal == 0 then return end
if self.parent:GetHealthPercent() > self.ability.talents.heal_health then return end
return self.ability.talents.heal_damage_reduce
end

function modifier_bloodseeker_bloodrage_custom:GetModifierSpellAmplify_Percentage()
if self.ability.talents.has_legendary == 1 then return end
return self.spell_amp
end

function modifier_bloodseeker_bloodrage_custom:GetModifierAttackSpeedBonus_Constant()
if self.ability.talents.has_legendary == 1 then return end
return self.attack_speed
end

function modifier_bloodseeker_bloodrage_custom:GetModifierAttackRangeBonus()
if self.ability.talents.has_taunt == 0 or self.parent:HasModifier("modifier_bloodseeker_bloodrage_custom_taunt_cd") or not self.parent:HasModifier("modifier_attacking_hero") then return end
return self.ability.talents.taunt_range
end

function modifier_bloodseeker_bloodrage_custom:CheckState()
if self.ability.talents.has_taunt == 0 or self.parent:HasModifier("modifier_bloodseeker_bloodrage_custom_taunt_cd") or not self.parent:HasModifier("modifier_attacking_hero") then return end
return
{
	[MODIFIER_STATE_CANNOT_MISS] = true
}
end



modifier_bloodseeker_bloodrage_custom_tracker = class(mod_hidden)
function modifier_bloodseeker_bloodrage_custom_tracker:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS,
	MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING,
	MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
	MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT,
	MODIFIER_PROPERTY_CAST_RANGE_BONUS_STACKING,
	MODIFIER_PROPERTY_ATTACK_RANGE_BONUS,
	MODIFIER_PROPERTY_MODEL_SCALE,
}
end

function modifier_bloodseeker_bloodrage_custom_tracker:OnCreated()
self.ability  = self:GetAbility()
self.parent   = self:GetParent()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.attack_speed = self.ability:GetSpecialValueFor( "attack_speed" )
self.ability.spell_amp = self.ability:GetSpecialValueFor( "spell_amp" )
self.ability.damage_pct = self.ability:GetSpecialValueFor("damage_pct")/100
self.ability.duration = self.ability:GetSpecialValueFor("duration")

self.scepter_damage = self.ability:GetSpecialValueFor("scepter_damage")/100
self.scepter_heal = self.ability:GetSpecialValueFor("scepter_heal")/100
self.scepter_max_creeps = self.ability:GetSpecialValueFor("scepter_max_creeps")

self.legendary_model = 30

self:InitScepter()
end

function modifier_bloodseeker_bloodrage_custom_tracker:OnRefresh()
self.ability.attack_speed = self.ability:GetSpecialValueFor( "attack_speed" )
self.ability.spell_amp = self.ability:GetSpecialValueFor( "spell_amp" )
end

function modifier_bloodseeker_bloodrage_custom_tracker:InitScepter()
if not IsServer() then return end
if self.init_scepter then return end
if not self.parent:HasScepter() then return end

self.init_scepter = true
self.parent:AddAttackEvent_out(self, true)
end

function modifier_bloodseeker_bloodrage_custom_tracker:GetModifierMagicalResistanceBonus()
return self.parent:GetHealthPercent() <= self.ability.talents.resist_health and self.ability.talents.magic_resist*self.ability.talents.resist_bonus or self.ability.talents.magic_resist
end

function modifier_bloodseeker_bloodrage_custom_tracker:GetModifierStatusResistanceStacking()
return self.parent:GetHealthPercent() <= self.ability.talents.resist_health and self.ability.talents.status_resist*self.ability.talents.resist_bonus or self.ability.talents.status_resist
end

function modifier_bloodseeker_bloodrage_custom_tracker:GetModifierCastRangeBonusStacking()
return self.ability.talents.cast_range
end

function modifier_bloodseeker_bloodrage_custom_tracker:GetModifierAttackRangeBonus()
return self.ability.talents.attack_range
end

function modifier_bloodseeker_bloodrage_custom_tracker:GetModifierModelScale()
if self.ability.talents.has_legendary == 0 then return end
return self.legendary_model*self:GetLegendaryBonus()/100
end

function modifier_bloodseeker_bloodrage_custom_tracker:GetModifierSpellAmplify_Percentage()
if self.ability.talents.has_legendary == 0 then return end
return (self.ability.spell_amp + self.ability.talents.spell_inc)*(1 + self:GetLegendaryBonus()/100)
end

function modifier_bloodseeker_bloodrage_custom_tracker:GetModifierAttackSpeedBonus_Constant()
if self.ability.talents.has_legendary == 0 then return end
return (self.ability.attack_speed + self.ability.talents.speed_inc)*(1 + self:GetLegendaryBonus()/100)
end

function modifier_bloodseeker_bloodrage_custom_tracker:GetLegendaryBonus()
if not self.parent:HasModifier("modifier_bloodseeker_bloodrage_custom") then return 0 end
local health_percent = self.parent:GetHealthPercent()
health_percent = math.max(self.ability.talents.legendary_health, math.min(100, health_percent))
local bonus = self.ability.talents.legendary_bonus * (1 - (health_percent - self.ability.talents.legendary_health)/(100 - self.ability.talents.legendary_health))
return bonus
end

function modifier_bloodseeker_bloodrage_custom_tracker:UpdateUI()
if not IsServer() then return end
if self.ability.talents.has_legendary == 0 then return end
if self.parent:HasTalent("modifier_bloodseeker_thirst_7") then return end

local max = self.ability.talents.legendary_bonus
local stack = math.floor(self:GetLegendaryBonus())
local mod = self.parent:FindModifierByName("modifier_bloodseeker_bloodrage_custom")
local active = 0

if mod then
	active = 1
	self:StartIntervalThink(0.2)
else
	self:StartIntervalThink(-1)
end

self.parent:UpdateUIlong({max = max, stack = stack, override_stack = tostring(stack).."%", active = active, priority = 1, no_min = 1, style = "BloodseekerRage"})
end

function modifier_bloodseeker_bloodrage_custom_tracker:OnIntervalThink()
if not IsServer() then return end
self:UpdateUI()
end

function modifier_bloodseeker_bloodrage_custom_tracker:AttackEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
local target = params.target

if not target:IsUnit() then return end
local mod = self.parent:HasModifier("modifier_bloodseeker_bloodrage_custom")

if self.ability.talents.has_bleed == 1 and mod then 
	target:AddNewModifier(self.parent, self.ability, "modifier_bloodseeker_bloodrage_custom_blood", {duration = self.ability.talents.bleed_duration})
end 

if self.ability.talents.has_slow == 1 then 
	target:AddNewModifier(self.parent, self.ability, "modifier_bloodseeker_bloodrage_custom_slow", {duration = self.ability.talents.slow_duration})
end 

if self.ability.talents.has_taunt == 1 and not params.no_attack_cooldown and not self.parent:HasModifier("modifier_bloodseeker_bloodrage_custom_taunt_cd") and mod and self.parent:HasModifier("modifier_attacking_hero") then
	self.parent:AddNewModifier(self.parent, self.ability, "modifier_bloodseeker_bloodrage_custom_taunt_cd", {})

	for i = 1,3 do
		local particle = ParticleManager:CreateParticle( "particles/bloodseeker/rite_stun.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent )
		ParticleManager:SetParticleControlEnt( particle, 1, target, PATTACH_POINT_FOLLOW, "attach_hitloc", Vector(0,0,0), true )
		ParticleManager:DestroyParticle(particle, false)
		ParticleManager:ReleaseParticleIndex( particle )
	end 

	if not target:IsDebuffImmune() then 
		target:AddNewModifier(self.parent, self.ability, "modifier_generic_taunt", {duration = (1 - target:GetStatusResistance())*self.ability.talents.taunt_duration})
	end
end

if mod and self.parent:HasScepter() then 
	local damage = self.scepter_damage*target:GetHealth()
	if target:IsCreep() then
		damage = math.min(damage, self.scepter_max_creeps)
	end
	local effect = ""
	if target:GetHealthPercent() > 50 then
		effect = nil
	end
	local real_damage = DoDamage({attacker = self.parent, victim = target, damage_type = DAMAGE_TYPE_PURE, ability = self.ability, damage = damage, damage_flags = DOTA_DAMAGE_FLAG_NO_SPELL_AMPLIFICATION }, "scepter")
	self.parent:GenericHeal(real_damage*self.scepter_heal, self.ability, true, effect, "scepter")
end

end


modifier_bloodseeker_bloodrage_custom_blood = class(mod_visible)
function modifier_bloodseeker_bloodrage_custom_blood:GetTexture() return "buffs/bloodseeker/bloodrage_3" end
function modifier_bloodseeker_bloodrage_custom_blood:OnCreated(table)
if not IsServer() then return end
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.interval = self.ability.talents.bleed_interval
self.damage = self.ability.talents.bleed_damage*self.interval
self.heal = self.ability.talents.bleed_heal

self.table = {attacker = self.caster, victim = self.parent, damage_type = self.ability.talents.bleed_damage_type, ability = self.ability }

for i = 1,2 do 
	self.parent:GenericParticle("particles/items2_fx/sange_maim.vpcf", self)
end

self:StartIntervalThink(self.interval)

self.RemoveForDuel = true
self:AddStack()
end

function modifier_bloodseeker_bloodrage_custom_blood:OnRefresh(table)
self:AddStack()
end 

function modifier_bloodseeker_bloodrage_custom_blood:OnIntervalThink()
if not IsServer() then return end 
self.table.damage = self.damage*self:GetStackCount()
local damage = DoDamage(self.table, "modifier_bloodseeker_bloodrage_3")

if not self.caster:IsAlive() then return end
self.caster:GenericHeal(damage*self.heal, self.ability, true, "", "modifier_bloodseeker_bloodrage_3")
end 

function modifier_bloodseeker_bloodrage_custom_blood:AddStack()
if not IsServer() then return end

Timers:CreateTimer(self.ability.talents.bleed_duration, function() 
	if self and not self:IsNull() then 
		self:DecrementStackCount()
		if self:GetStackCount() <= 0 then 
			self:Destroy()
		end 
	end 
end)

self:IncrementStackCount()
end 


modifier_bloodseeker_bloodrage_custom_slow = class({})
function modifier_bloodseeker_bloodrage_custom_slow:IsHidden() return false end
function modifier_bloodseeker_bloodrage_custom_slow:IsPurgable() return true end
function modifier_bloodseeker_bloodrage_custom_slow:GetTexture() return "buffs/bloodseeker/bloodrage_2" end
function modifier_bloodseeker_bloodrage_custom_slow:OnCreated()
self.caster = self:GetCaster()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.slow_max
self.move = self.ability.talents.slow_move
self.damage_reduce = self.ability.talents.slow_damage
self:SetStackCount(1)
end 

function modifier_bloodseeker_bloodrage_custom_slow:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end 

self:IncrementStackCount()

if self:GetStackCount() >= self.max then 
	self.parent :EmitSound("DOTA_Item.Maim")
end 

end 

function modifier_bloodseeker_bloodrage_custom_slow:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
	MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
	MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
}
end

function modifier_bloodseeker_bloodrage_custom_slow:GetModifierMoveSpeedBonus_Percentage()
return self.move*self:GetStackCount()
end

function modifier_bloodseeker_bloodrage_custom_slow:GetModifierDamageOutgoing_Percentage()
return self.damage_reduce*self:GetStackCount()
end

function modifier_bloodseeker_bloodrage_custom_slow:GetModifierSpellAmplify_Percentage()
return self.damage_reduce*self:GetStackCount()
end


modifier_bloodseeker_bloodrage_custom_taunt_cd = class(mod_cd)
function modifier_bloodseeker_bloodrage_custom_taunt_cd:GetTexture() return "buffs/bloodseeker/bloodrage_4" end
function modifier_bloodseeker_bloodrage_custom_taunt_cd:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.cd_inc = self.ability.talents.taunt_cd_inc

if not IsServer() then return end
self.RemoveForDuel = true
self:SetStackCount(self.ability.talents.taunt_cd)
self.interval = 1

self:StartIntervalThink(self:GetInterval())
end

function modifier_bloodseeker_bloodrage_custom_taunt_cd:OnIntervalThink()
if not IsServer() then return end

self:DecrementStackCount()
if self:GetStackCount() <= 0 then
	self:Destroy()
end

self:StartIntervalThink(self:GetInterval())
end

function modifier_bloodseeker_bloodrage_custom_taunt_cd:GetInterval()
return self.parent:GetHealthPercent() <= self.ability.talents.taunt_health and self.interval/self.cd_inc or self.interval
end