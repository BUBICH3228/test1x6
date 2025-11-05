LinkLuaModifier("modifier_bristleback_viscous_nasal_goo_custom", "abilities/bristleback/bristleback_viscous_nasal_goo_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_viscous_nasal_goo_tracker", "abilities/bristleback/bristleback_viscous_nasal_goo_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_viscous_nasal_goo_armor", "abilities/bristleback/bristleback_viscous_nasal_goo_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_viscous_nasal_goo_auto", "abilities/bristleback/bristleback_viscous_nasal_goo_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_viscous_nasal_goo_custom_ground", "abilities/bristleback/bristleback_viscous_nasal_goo_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_viscous_nasal_goo_custom_ground_slow", "abilities/bristleback/bristleback_viscous_nasal_goo_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_viscous_nasal_goo_custom_root", "abilities/bristleback/bristleback_viscous_nasal_goo_custom", LUA_MODIFIER_MOTION_NONE)

bristleback_viscous_nasal_goo_custom = class({})
bristleback_viscous_nasal_goo_custom.talents = {}
bristleback_viscous_nasal_goo_custom.active_mods = {}

function bristleback_viscous_nasal_goo_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end

PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_viscous_nasal_goo.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_viscous_nasal_goo_debuff.vpcf", context )
PrecacheResource( "particle", "particles/status_fx/status_effect_goo.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_viscous_nasal_stack.vpcf", context )
PrecacheResource( "particle", "particles/hoodwink/bush_damage.vpcf", context )
PrecacheResource( "particle", "particles/bristleback/goo_legendary_stack.vpcf", context )
PrecacheResource( "particle", "particles/bristleback/goo_legendary_proc.vpcf", context )
PrecacheResource( "particle", "particles/bristleback/goo_legendary_proc_2.vpcf", context )
PrecacheResource( "particle", "particles/bristleback/bristle_goo_ground.vpcf", context )
PrecacheResource( "particle", "particles/alch_root.vpcf", context )
end

function bristleback_viscous_nasal_goo_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
  self.talents = 
  {
    max_inc = 0,
    cd_inc = 0,

    move_bonus = 0,
    slow_resist = 0,

    range_bonus = 0,
    mana_bonus = 0,

    has_ground = 0,
    ground_slow = 0,
    ground_armor = 0,
    ground_radius = caster:GetTalentValue("modifier_bristle_goo_3", "radius", true),
    ground_duration = caster:GetTalentValue("modifier_bristle_goo_3", "duration", true),
    ground_chance = caster:GetTalentValue("modifier_bristle_goo_3", "chance", true),
    ground_max = caster:GetTalentValue("modifier_bristle_goo_3", "max", true),
    ground_effect_duration = caster:GetTalentValue("modifier_bristle_goo_3", "effect_duration", true),

    has_double = 0,
    double_chance = caster:GetTalentValue("modifier_bristle_goo_4", "chance", true),
    double_interval = caster:GetTalentValue("modifier_bristle_goo_4", "delay", true),
    double_items = caster:GetTalentValue("modifier_bristle_goo_4", "cd_items", true),

    has_root = 0,
    root_duration = caster:GetTalentValue("modifier_bristle_hero_5", "root", true),
    root_max = caster:GetTalentValue("modifier_bristle_hero_5", "root_max", true),

    has_legendary = 0,
    legendary_damage = caster:GetTalentValue("modifier_bristle_goo_7", "damage", true)/100,
    legendary_heal = caster:GetTalentValue("modifier_bristle_goo_7", "heal", true)/100,
    legendary_interval = caster:GetTalentValue("modifier_bristle_goo_7", "interval", true),
    legendary_stun = caster:GetTalentValue("modifier_bristle_goo_7", "stun", true),
    legendary_stun_max = caster:GetTalentValue("modifier_bristle_goo_7", "stun_max", true),
    legendary_heal_creeps = caster:GetTalentValue("modifier_bristle_goo_7", "heal_creeps", true),
    legendary_damage_creeps = caster:GetTalentValue("modifier_bristle_goo_7", "damage_creeps", true),
    legendary_damage_type = caster:GetTalentValue("modifier_bristle_goo_7", "damage_type", true),
  }
end

if caster:HasTalent("modifier_bristle_goo_1") then
  self.talents.cd_inc = caster:GetTalentValue("modifier_bristle_goo_1", "cd")
  self.talents.max_inc = caster:GetTalentValue("modifier_bristle_goo_1", "max")
end

if caster:HasTalent("modifier_bristle_goo_2") then
  self.talents.move_bonus = caster:GetTalentValue("modifier_bristle_goo_2", "move")
  self.talents.slow_resist = caster:GetTalentValue("modifier_bristle_goo_2", "slow_resist")
  if IsServer() then
    Timers:CreateTimer(0.1, function()
      if IsValid(self.resist_mod) then
        self.resist_mod:Destroy()
      end
      self.resist_mod = caster:AddNewModifier(caster, self, "modifier_item_enhancement_brawny", {})
    end)
  end
end

if caster:HasTalent("modifier_bristle_hero_1") then
  self.talents.range_bonus = caster:GetTalentValue("modifier_bristle_hero_1", "range")
  self.talents.mana_bonus = caster:GetTalentValue("modifier_bristle_hero_1", "mana")
  local shard_ability = caster:FindAbilityByName("bristleback_hairball_custom")
  if shard_ability then
    shard_ability.talents.range_bonus = self.talents.range_bonus
  end
end

if caster:HasTalent("modifier_bristle_goo_3") then
  self.talents.has_ground = 1
  self.talents.ground_slow = caster:GetTalentValue("modifier_bristle_goo_3", "slow")
  self.talents.ground_armor = caster:GetTalentValue("modifier_bristle_goo_3", "armor")
end

if caster:HasTalent("modifier_bristle_goo_4") then
  self.talents.has_double = 1
end

if caster:HasTalent("modifier_bristle_hero_5") then
  self.talents.has_root = 1
end

if caster:HasTalent("modifier_bristle_goo_7") then
  self.talents.has_legendary = 1
end

end

function bristleback_viscous_nasal_goo_custom:GetAbilityTextureName()
local caster = self:GetCaster()
if caster:HasModifier("modifier_bristleback_immortal_custom_1") then
    return "bristleback_viscous_nasal_oo_immortal"
end
if caster:HasModifier("modifier_bristleback_immortal_custom_2") then
    return "bristleback_viscous_nasal_goo_crimson"
end
return "bristleback_viscous_nasal_goo"
end

function bristleback_viscous_nasal_goo_custom:GetIntrinsicModifierName() 
if not self:GetCaster():IsRealHero() then return end
return "modifier_bristleback_viscous_nasal_goo_tracker" 
end

function bristleback_viscous_nasal_goo_custom:GetBehavior()
return (self:GetCaster():HasScepter() and DOTA_ABILITY_BEHAVIOR_NO_TARGET or DOTA_ABILITY_BEHAVIOR_UNIT_TARGET) + DOTA_ABILITY_BEHAVIOR_IGNORE_BACKSWING + (self.talents.has_legendary == 1 and DOTA_ABILITY_BEHAVIOR_AUTOCAST or 0)
end

function bristleback_viscous_nasal_goo_custom:GetCastRange(Vector, hTarget)
if not self.cast_range then return end
local result = self.cast_range
local caster = self:GetCaster()
if caster:HasScepter() then
  result = result - caster:GetCastRangeBonus() + (self.talents.range_bonus and self.talents.range_bonus or 0)
end
return result
end

function bristleback_viscous_nasal_goo_custom:GetCastPoint(iLevel)
return self.BaseClass.GetCastPoint(self) + (self:GetCaster():HasScepter() and self.scepter_cast or 0)
end

function bristleback_viscous_nasal_goo_custom:GetCooldown(level)
return self.BaseClass.GetCooldown( self, level ) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function bristleback_viscous_nasal_goo_custom:OnSpellStart(new_target, is_double)
local target = self:GetCursorTarget()
local caster = self:GetCaster()
local shard_radius = 0

if new_target then
  target = new_target
end

local sound_name = "Hero_Bristleback.ViscousGoo.Cast"
local pfx_name = "particles/units/heroes/hero_bristleback/bristleback_viscous_nasal_goo.vpcf"
if caster:HasModifier("modifier_bristleback_immortal_custom_1") then
  pfx_name = "particles/econ/items/bristleback/ti7_head_nasal_goo/bristleback_ti7_nasal_goo_proj.vpcf"
  sound_name = "Hero_Bristleback.ViscousGoo.Cast.Immortal"
elseif caster:HasModifier("modifier_bristleback_immortal_custom_2") then
  pfx_name = "particles/econ/items/bristleback/ti7_head_nasal_goo/bristleback_ti7_crimson_nasal_goo_proj.vpcf"
  sound_name = "Hero_Bristleback.ViscousGoo.Cast.Immortal"
end
caster:EmitSound(sound_name)

local projectile =
{
  Source        = caster,
  Ability       = self,
  iSourceAttachment = DOTA_PROJECTILE_ATTACHMENT_ATTACK_3,
  EffectName      = pfx_name,
  iMoveSpeed      = self.goo_speed,
  vSourceLoc      = caster:GetAbsOrigin(),
  bDrawsOnMinimap   = false,
  bDodgeable      = true,
  bIsAttack       = false,
  bVisibleToEnemies = true,
  bReplaceExisting  = false,
  flExpireTime    = GameRules:GetGameTime() + 10,
  bProvidesVision   = false,
  ExtraData = {}
}

local hit_type = 0
local radius = self.cast_range + self.talents.range_bonus

if caster:HasScepter() then
  for _,aoe_target in pairs(caster:FindTargets(radius, nil, nil, DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE)) do
    if aoe_target:IsHero() then
      hit_type = 2
    elseif hit_type == 0 then
      hit_type = 1
    end
    projectile.Target = aoe_target
    ProjectileManager:CreateTrackingProjectile(projectile)
  end
else
  hit_type = target:IsHero() and 2 or 1
  projectile.Target = target
  ProjectileManager:CreateTrackingProjectile(projectile)
end

if hit_type ~= 0  then
  local mod = caster:FindModifierByName("modifier_custom_bristleback_warpath")
  if mod then
    mod:AddStack(hit_type == 2)
  end
end

if is_double then return end

if caster:GetName() == "npc_dota_hero_bristleback" and RollPercentage(40) then
  caster:EmitSound("bristleback_bristle_nasal_goo_0"..math.random(1,7))
end

if self.talents.has_double == 0 then return end
if not RollPseudoRandomPercentage(self.talents.double_chance, 9874, caster) then return end

Timers:CreateTimer(self.talents.double_interval, function()
  self:OnSpellStart(target, true)
end)

caster:CdItems(self.talents.double_items)
end



function bristleback_viscous_nasal_goo_custom:OnProjectileHit_ExtraData(target, vLocation, ExtraData)
if not target then return end
local caster = self:GetCaster()

if target:TriggerSpellAbsorb(self) then return end
self:AddStack(target)
end

function bristleback_viscous_nasal_goo_custom:AddStack(target)
if not IsServer() then return end
if not IsValid(target) then return end
local caster = self:GetCaster()

local mod = caster:FindModifierByName("modifier_custom_bristleback_warpath")
if mod then
  mod:ProcAttack(target, true)
end

if self.talents.has_ground == 1 and RollPseudoRandomPercentage(self.talents.ground_chance, 9879, caster) then
  CreateModifierThinker(caster, self, "modifier_bristleback_viscous_nasal_goo_custom_ground", {duration = self.talents.ground_duration}, target:GetAbsOrigin(), caster:GetTeamNumber(), false)
end

target:EmitSound("Hero_Bristleback.ViscousGoo.Target")
target:AddNewModifier(self:GetCaster(), self, "modifier_bristleback_viscous_nasal_goo_custom", {duration = self.goo_duration})
end

modifier_bristleback_viscous_nasal_goo_custom = class({})
function modifier_bristleback_viscous_nasal_goo_custom:IsHidden() return false end
function modifier_bristleback_viscous_nasal_goo_custom:IsPurgable() return true end
function modifier_bristleback_viscous_nasal_goo_custom:GetStatusEffectName() return "particles/status_fx/status_effect_goo.vpcf" end
function modifier_bristleback_viscous_nasal_goo_custom:StatusEffectPriority() return MODIFIER_PRIORITY_NORMAL end
function modifier_bristleback_viscous_nasal_goo_custom:OnCreated()
self.ability = self:GetAbility()
self.caster = self:GetCaster()
self.parent = self:GetParent()
self.RemoveForDuel = true

self.armor_per_stack  = self.ability.armor_per_stack
self.move_slow_per_stack = self.ability.move_slow_per_stack
self.stack_limit = self.ability.stack_limit + self.ability.talents.max_inc

if not IsServer() then return end
self.ability.active_mods[self] = true

local effect = self.ability.talents.has_legendary == 1 and "particles/bristleback/goo_legendary_stack.vpcf" or "particles/units/heroes/hero_bristleback/bristleback_viscous_nasal_stack.vpcf"
self.particle = self.parent:GenericParticle(effect, self, true)
self.has_quest = self.caster:GetQuest() == "Brist.Quest_5" and self.caster:QuestCompleted() == false and self.parent:IsRealHero()

self.interval = self.ability.talents.legendary_interval

self.damageTable = {victim = self.parent, damage_type = self.ability.talents.legendary_damage_type, damage_flags = DOTA_DAMAGE_FLAG_BYPASSES_PHYSICAL_BLOCK, attacker = self.caster, ability = self.ability}

if self.has_quest or self.ability.talents.has_legendary == 1 then 
  self:StartIntervalThink(self.interval)
end

if self.caster:HasModifier("modifier_bristleback_immortal_custom_2") or self.caster:HasModifier("modifier_bristleback_immortal_custom_1")  then
  local pfx = self.caster:HasModifier("modifier_bristleback_immortal_custom_1") and "particles/econ/items/bristleback/ti7_head_nasal_goo/bristleback_ti7_nasal_goo_debuff.vpcf" or "particles/econ/items/bristleback/ti7_head_nasal_goo/bristleback_ti7_crimson_nasal_goo_debuff.vpcf"
  local particle = ParticleManager:CreateParticle(pfx, PATTACH_ABSORIGIN_FOLLOW, self.parent)
  ParticleManager:SetParticleControl(particle, 1, self.parent:GetAbsOrigin())
  ParticleManager:SetParticleControlEnt(particle, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  self:AddParticle(particle, false, false, -1, true, false)  
else
  self.parent:GenericParticle("particles/units/heroes/hero_bristleback/bristleback_viscous_nasal_goo_debuff.vpcf", self)
end
self:Init()
end

function modifier_bristleback_viscous_nasal_goo_custom:OnRefresh(table)
self:Init()
end

function modifier_bristleback_viscous_nasal_goo_custom:Init()
if not IsServer() then return end 

if self:GetStackCount() < self.stack_limit then 
  self:IncrementStackCount()
end 

if self.particle then 
  ParticleManager:SetParticleControl(self.particle, 1, Vector(0, self:GetStackCount(), 0))
end

end 

function modifier_bristleback_viscous_nasal_goo_custom:LegendaryDamage(damage_k)
if not IsServer() then return end
local damage = self.parent:GetMaxHealth()*self.ability.talents.legendary_damage
if self.parent:IsCreep() then
  damage = self.ability.talents.legendary_damage_creeps
end
self.damageTable.damage = damage*self:GetStackCount()*damage_k

local real_damage = DoDamage(self.damageTable, "modifier_bristle_goo_7")
if self.caster:IsAlive() and not self.parent:IsIllusion() then
  local heal = real_damage*self.ability.talents.legendary_heal
  if self.parent:IsCreep() then
    heal = heal/self.ability.talents.legendary_heal_creeps
  end
  self.caster:GenericHeal(heal, self.ability, true, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_bristle_goo_7")
end
return real_damage
end

function modifier_bristleback_viscous_nasal_goo_custom:OnIntervalThink()
if not IsServer() then return end

if self.ability.talents.has_legendary == 1 then
  self:LegendaryDamage(self.interval)
end

if not self.has_quest or self:GetStackCount() < self.caster.quest.number then return end
self.caster:UpdateQuest(0.1)
end

function modifier_bristleback_viscous_nasal_goo_custom:DeclareFunctions()
return 
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
  MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS,
}
end

function modifier_bristleback_viscous_nasal_goo_custom:GetModifierMoveSpeedBonus_Percentage()
return self.move_slow_per_stack * self:GetStackCount() 
end

function modifier_bristleback_viscous_nasal_goo_custom:GetModifierPhysicalArmorBonus()
if self.parent:HasModifier("modifier_bristleback_viscous_nasal_goo_custom_root") then return end
return self.armor_per_stack * self:GetStackCount() 
end

function modifier_bristleback_viscous_nasal_goo_custom:OnDestroy()
if not IsServer() then return end
self.ability.active_mods[self] = nil

if self.ability.talents.has_root == 0 then return end
if not self.parent:IsAlive() then return end

local root = math.min(self.ability.talents.root_max, self.ability.talents.root_duration*self:GetStackCount())
self.parent:AddNewModifier(self.caster, self.ability, "modifier_bristleback_viscous_nasal_goo_custom_root", {stack = self:GetStackCount(), duration = root*(1 - self.parent:GetStatusResistance())})
self.parent:EmitSound("BB.Goo_root") 
end

function modifier_bristleback_viscous_nasal_goo_custom:Activate()
if not IsServer() then return end
if self.ability.talents.has_legendary == 0 then return end
local damage = self:LegendaryDamage(self:GetRemainingTime())
self.parent:SendNumber(6, damage)

self.parent:GenericParticle("particles/bristleback/goo_legendary_proc.vpcf", self)
self.parent:EmitSound("BB.Goo_legendary_proc")
self.parent:EmitSound("BB.Goo_legendary_proc2")

local effect_cast = ParticleManager:CreateParticle( "particles/bristleback/goo_legendary_proc_2.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent )
ParticleManager:SetParticleControlEnt( effect_cast, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetOrigin(), true )
ParticleManager:ReleaseParticleIndex( effect_cast )

if self:GetStackCount() >= self.ability.talents.legendary_stun_max then
  self.parent:AddNewModifier(self.caster, self.ability, "modifier_bashed", {duration = self.ability.talents.legendary_stun})
  self.parent:EmitSound("BB.Goo_stun")
end
self:Destroy()
end


modifier_bristleback_viscous_nasal_goo_tracker = class(mod_hidden)
function modifier_bristleback_viscous_nasal_goo_tracker:OnCreated()
self.ability  = self:GetAbility()
self.parent   = self:GetParent()
self.ability.tracker = self
self.ability:UpdateTalents()

self.shard_ability = self.parent:FindAbilityByName("bristleback_hairball_custom")

self.ability.scepter_cast = self.ability:GetSpecialValueFor("scepter_cast")
self.ability.goo_speed = self.ability:GetSpecialValueFor("goo_speed")
self.ability.goo_duration = self.ability:GetSpecialValueFor("goo_duration")
self.ability.armor_per_stack = self.ability:GetSpecialValueFor("armor_per_stack")
self.ability.move_slow_per_stack = self.ability:GetSpecialValueFor("move_slow_per_stack")
self.ability.stack_limit = self.ability:GetSpecialValueFor("stack_limit")
self.ability.cast_range = self.ability:GetSpecialValueFor("cast_range")
end

function modifier_bristleback_viscous_nasal_goo_tracker:OnRefresh()
self.ability.armor_per_stack = self.ability:GetSpecialValueFor("armor_per_stack")
self.ability.move_slow_per_stack = self.ability:GetSpecialValueFor("move_slow_per_stack")
end

function modifier_bristleback_viscous_nasal_goo_tracker:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT,
  MODIFIER_PROPERTY_CAST_RANGE_BONUS_STACKING,
  MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING,
  MODIFIER_PROPERTY_OVERRIDE_ABILITY_SPECIAL,
  MODIFIER_PROPERTY_OVERRIDE_ABILITY_SPECIAL_VALUE
}
end

function modifier_bristleback_viscous_nasal_goo_tracker:GetModifierMoveSpeedBonus_Constant()
return self.ability.talents.move_bonus
end

function modifier_bristleback_viscous_nasal_goo_tracker:GetModifierPercentageManacostStacking()
return self.ability.talents.mana_bonus
end

function modifier_bristleback_viscous_nasal_goo_tracker:GetModifierCastRangeBonusStacking()
return self.ability.talents.range_bonus
end

function modifier_bristleback_viscous_nasal_goo_tracker:GetModifierOverrideAbilitySpecial(data)
if data.ability:GetAbilityName() ~= self.ability:GetName() or data.ability_special_value ~= "slow_resist" then return end
return 1
end

function modifier_bristleback_viscous_nasal_goo_tracker:GetModifierOverrideAbilitySpecialValue(data)
if data.ability:GetAbilityName() ~= self.ability:GetName() or data.ability_special_value ~= "slow_resist" then return end
return self.ability.talents.slow_resist
end





modifier_bristleback_viscous_nasal_goo_auto = class(mod_hidden)
function modifier_bristleback_viscous_nasal_goo_auto:RemoveOnDeath() return false end
function modifier_bristleback_viscous_nasal_goo_auto:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end
local has_mod = false

for mod,_ in pairs(self.ability.active_mods) do
  if IsValid(mod) then
    has_mod = true
    mod:Activate()
  end
end

if not has_mod then
  CustomGameEventManager:Send_ServerToPlayer(PlayerResource:GetPlayer(self.parent:GetId()), 'CreateIngameErrorMessage', {message = 'bristleback_no_goo'})
end

self.ability:ToggleAutoCast()
self.ability:StartCooldown(2)
self:Destroy()
end



modifier_bristleback_viscous_nasal_goo_custom_ground = class(mod_hidden)
function modifier_bristleback_viscous_nasal_goo_custom_ground:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.caster = self:GetCaster()

self.radius = self.ability.talents.ground_radius
if not IsServer() then return end
self.parent:EmitSound("BB.Goo_poison")
self.parent:GenericParticle("particles/bristleback/bristle_goo_ground.vpcf", self)
end

function modifier_bristleback_viscous_nasal_goo_custom_ground:IsAura() return true end
function modifier_bristleback_viscous_nasal_goo_custom_ground:GetAuraDuration() return 0 end
function modifier_bristleback_viscous_nasal_goo_custom_ground:GetAuraRadius() return self.radius end
function modifier_bristleback_viscous_nasal_goo_custom_ground:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_ENEMY end
function modifier_bristleback_viscous_nasal_goo_custom_ground:GetAuraSearchType() return DOTA_UNIT_TARGET_BASIC + DOTA_UNIT_TARGET_HERO end
function modifier_bristleback_viscous_nasal_goo_custom_ground:GetModifierAura() return "modifier_bristleback_viscous_nasal_goo_custom_ground_slow" end


modifier_bristleback_viscous_nasal_goo_custom_ground_slow = class(mod_hidden)
function modifier_bristleback_viscous_nasal_goo_custom_ground_slow:GetEffectName() return "particles/units/heroes/hero_bristleback/bristleback_viscous_nasal_goo_debuff.vpcf" end
function modifier_bristleback_viscous_nasal_goo_custom_ground_slow:GetStatusEffectName() return "particles/status_fx/status_effect_goo.vpcf" end
function modifier_bristleback_viscous_nasal_goo_custom_ground_slow:StatusEffectPriority() return MODIFIER_PRIORITY_NORMAL end
function modifier_bristleback_viscous_nasal_goo_custom_ground_slow:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.caster = self:GetCaster()

self.duration = self.ability.talents.ground_effect_duration
self.slow = self.ability.talents.ground_slow
if not IsServer() then return end
self:StartIntervalThink(1)
end

function modifier_bristleback_viscous_nasal_goo_custom_ground_slow:OnIntervalThink()
if not IsServer() then return end
self.parent:AddNewModifier(self.caster, self.ability, "modifier_bristleback_viscous_nasal_goo_armor", {duration = self.duration})
end

function modifier_bristleback_viscous_nasal_goo_custom_ground_slow:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_bristleback_viscous_nasal_goo_custom_ground_slow:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end


modifier_bristleback_viscous_nasal_goo_armor = class(mod_visible)
function modifier_bristleback_viscous_nasal_goo_armor:GetTexture() return "buffs/bristleback/goo_3" end
function modifier_bristleback_viscous_nasal_goo_armor:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.ground_max
self.armor = self.ability.talents.ground_armor/self.max

if not IsServer() then return end
self:SetStackCount(1)
end

function modifier_bristleback_viscous_nasal_goo_armor:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()

if self:GetStackCount() >= self.max then
  self.parent:GenericParticle("particles/hoodwink/bush_damage.vpcf", self)
  self.parent:EmitSound("BB.Goo_armor")
end

end

function modifier_bristleback_viscous_nasal_goo_armor:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS
}
end

function modifier_bristleback_viscous_nasal_goo_armor:GetModifierPhysicalArmorBonus()
return self.armor*self:GetStackCount()
end



modifier_bristleback_viscous_nasal_goo_custom_root = class({})
function modifier_bristleback_viscous_nasal_goo_custom_root:IsHidden() return true end
function modifier_bristleback_viscous_nasal_goo_custom_root:IsPurgable() return true end
function modifier_bristleback_viscous_nasal_goo_custom_root:CheckState() return {[MODIFIER_STATE_ROOTED] = true} end
function modifier_bristleback_viscous_nasal_goo_custom_root:GetEffectName() return "particles/alch_root.vpcf" end
function modifier_bristleback_viscous_nasal_goo_custom_root:OnCreated(table)
self.ability = self:GetAbility()
self.parent = self:GetParent()
self.armor_per_stack  = self.ability.armor_per_stack
if not IsServer() then return end
self:SetStackCount(table.stack)
end

function modifier_bristleback_viscous_nasal_goo_custom_root:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS
}
end

function modifier_bristleback_viscous_nasal_goo_custom_root:GetModifierPhysicalArmorBonus()
return self:GetStackCount()*self.armor_per_stack
end