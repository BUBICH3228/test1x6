LinkLuaModifier( "modifier_tinker_defense_matrix_custom_tracker", "abilities/tinker/tinker_defense_matrix_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_defense_matrix_custom", "abilities/tinker/tinker_defense_matrix_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_defense_matrix_custom_legendary", "abilities/tinker/tinker_defense_matrix_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_defense_matrix_custom_legendary_aura", "abilities/tinker/tinker_defense_matrix_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_defense_matrix_custom_invun", "abilities/tinker/tinker_defense_matrix_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_defense_matrix_custom_shield_cd", "abilities/tinker/tinker_defense_matrix_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_defense_matrix_custom_damage_reduce", "abilities/tinker/tinker_defense_matrix_custom", LUA_MODIFIER_MOTION_NONE )

tinker_defense_matrix_custom = class({})
tinker_defense_matrix_custom.talents = {}

function tinker_defense_matrix_custom:CreateTalent()
self:ToggleAutoCast()
end

function tinker_defense_matrix_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_tinker/tinker_defense_matrix_pulse.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_tinker/tinker_defense_matrix_cast.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_tinker/tinker_defense_matrix.vpcf", context )
PrecacheResource( "particle", "particles/zeus/bolt_disarm.vpcf", context )
PrecacheResource( "particle", "particles/tinker/matrix_legendary_laser.vpcf", context )
PrecacheResource( "particle", "particles/puck/rift_blink_starta0.vpcf", context )
PrecacheResource( "particle", "particles/tinker/matrix_invun.vpcf", context )
PrecacheResource( "particle", "particles/tinker/matrix_legendary_red.vpcf", context )
PrecacheResource( "particle", "particles/tinker/matrix_legendary.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/zeus/zeus_immortal_2021/zeus_immortal_2021_static_field.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/razor/razor_arcana/razor_arcana_static_link_debuff.vpcf", context )
end

function tinker_defense_matrix_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
      
  self.talents =
  {
    move_inc = 0,
    status_inc = 0,

    has_damage_reduce = 0,
    damage_reduce = 0,
    damage_reduce_duration = caster:GetTalentValue("modifier_tinker_hero_1", "duration", true),
    damage_reduce_radius = caster:GetTalentValue("modifier_tinker_hero_1", "radius", true),

    shield_inc = 0,

    has_damage = 0,
    heal_inc = 0,
    damage_inc = 0,

    has_health = 0,
    health_inc = 0,
    health_damage = 0,
    health_timer = caster:GetTalentValue("modifier_tinker_matrix_3", "timer", true),
    health_radius = caster:GetTalentValue("modifier_tinker_matrix_3", "radius", true),
    health_damage_type = caster:GetTalentValue("modifier_tinker_matrix_3", "damage_type", true),

    has_auto = 0,
    auto_health = caster:GetTalentValue("modifier_tinker_matrix_4", "health", true),
    auto_duration = caster:GetTalentValue("modifier_tinker_matrix_4", "duration", true),
    auto_cd = caster:GetTalentValue("modifier_tinker_matrix_4", "talent_cd", true),

    has_blink = 0,
    blink_range = caster:GetTalentValue("modifier_tinker_hero_7", "range", true),

    has_legendary = 0,
    legendary_radius = caster:GetTalentValue("modifier_tinker_matrix_7", "radius", true),
    legendary_duration = caster:GetTalentValue("modifier_tinker_matrix_7", "duration", true),
    legendary_damage = caster:GetTalentValue("modifier_tinker_matrix_7", "damage", true)/100,
    legendary_damage_type = caster:GetTalentValue("modifier_tinker_matrix_7", "damage_type", true),
    legendary_interval = caster:GetTalentValue("modifier_tinker_matrix_7", "interval", true),
    legendary_slow = caster:GetTalentValue("modifier_tinker_matrix_7", "slow", true),
    legendary_damage_reduce = caster:GetTalentValue("modifier_tinker_matrix_7", "damage_reduce", true),
  }
end
if caster:HasTalent("modifier_tinker_hero_1") then
  self.talents.has_damage_reduce = 1
  self.talents.damage_reduce = caster:GetTalentValue("modifier_tinker_hero_1", "damage_reduce")
  caster:AddSpellEvent(self.tracker, true)
end

if caster:HasTalent("modifier_tinker_hero_3") then
  self.talents.status_inc = caster:GetTalentValue("modifier_tinker_hero_3", "status")
  self.talents.move_inc = caster:GetTalentValue("modifier_tinker_hero_3", "move")
end

if caster:HasTalent("modifier_tinker_matrix_1") then
  self.talents.has_damage = 1
  self.talents.damage_inc = caster:GetTalentValue("modifier_tinker_matrix_1", "damage")
  self.talents.heal_inc = caster:GetTalentValue("modifier_tinker_matrix_1", "heal")/100
  caster:AddDamageEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_tinker_matrix_2") then
  self.talents.shield_inc = caster:GetTalentValue("modifier_tinker_matrix_2", "shield")/100
end

if caster:HasTalent("modifier_tinker_matrix_3") then
  self.talents.has_health = 1
  self.talents.health_inc = caster:GetTalentValue("modifier_tinker_matrix_3", "health")
  self.talents.health_damage = caster:GetTalentValue("modifier_tinker_matrix_3", "damage")/100
  if IsServer() then
    caster:CalculateStatBonus(true)
  end
end

if caster:HasTalent("modifier_tinker_matrix_4") then
  self.talents.has_auto = 1
  caster:AddDamageEvent_inc(self.tracker, true)
end

if caster:HasTalent("modifier_tinker_hero_7") then
  self.talents.has_blink = 1
end

if caster:HasTalent("modifier_tinker_matrix_7") then
  self.talents.has_legendary = 1
  caster:AddSpellEvent(self.tracker, true)
end

end

function tinker_defense_matrix_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() or self:GetCaster():IsCreepHero() then return end
return "modifier_tinker_defense_matrix_custom_tracker"
end

function tinker_defense_matrix_custom:GetBehavior()
local bonus = self.talents.has_auto == 1 and DOTA_ABILITY_BEHAVIOR_IMMEDIATE or 0
if self.talents.has_blink == 1 then
  bonus = bonus + DOTA_ABILITY_BEHAVIOR_AUTOCAST
end
return DOTA_ABILITY_BEHAVIOR_NO_TARGET + bonus
end

function tinker_defense_matrix_custom:OnSpellStart()
local target = self:GetCaster()
local caster = self:GetCaster()

local duration = self.duration

target:RemoveModifierByName("modifier_tinker_defense_matrix_custom")
target:AddNewModifier(caster, self, "modifier_tinker_defense_matrix_custom", {duration = duration, auto = 0})
end

function tinker_defense_matrix_custom:ProcBlink(auto, attacker)
if not IsServer() then return end
if self.talents.has_blink == 0 then return end

local caster = self:GetCaster()
caster:Purge(false, true, false, false, false)

if not self:GetAutoCastState() or auto == 1 then return end
if caster:IsLeashed() or caster:IsRooted() then return end

local old_point = caster:GetAbsOrigin()
local dir = caster:GetForwardVector()
if attacker then
  dir = (caster:GetAbsOrigin() - attacker:GetAbsOrigin()):Normalized()
end

local point = caster:GetAbsOrigin() + dir*self.talents.blink_range
caster:Teleport(point, true, "particles/puck/rift_blink_starta0.vpcf", "particles/items_fx/blink_dagger_end.vpcf", "Tinker.Matrix_blink")
end

function tinker_defense_matrix_custom:OnProjectileHit_ExtraData(target, vLocation, table)
if not target then return end
local caster = self:GetCaster()
local damage = caster:GetMaxHealth()*self.talents.health_damage
local damage_table = {victim = target, attacker = caster, ability = self, damage = damage, damage_type = self.talents.health_damage_type}
local real_damage = DoDamage(damage_table, "modifier_tinker_matrix_3")
target:SendNumber(24, real_damage)
target:EmitSound("Tinker.Matrix_hit")
end



modifier_tinker_defense_matrix_custom = class({})
function modifier_tinker_defense_matrix_custom:IsHidden() return false end
function modifier_tinker_defense_matrix_custom:IsPurgable() return self.ability.talents.has_auto == 0 end
function modifier_tinker_defense_matrix_custom:OnCreated(params)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.max_shield =  math.floor(self.ability.max_shield + self.ability.talents.shield_inc*self.parent:GetMaxHealth())
self.interval = 0.2
self.timer = self.ability.timer
self.shield_start = true
self.shield_count = self.max_shield*self.ability.start_absorb
self.shield_add = math.floor(((self.max_shield - self.shield_count)/self.timer)*self.interval)

if not IsServer() then return end

self.RemoveForDuel = true

local scepter_mod = self.parent:FindModifierByName("modifier_tinker_innate_custom_scepter")
if scepter_mod then
  local ability = self.parent:FindAbilityByName("tinker_innate_custom")
  if ability then
    self.parent:AddNewModifier(self.parent, self.ability, "modifier_tinker_defense_matrix_custom_invun", {duration = ability:GetSpecialValueFor("scepter_matrix")})
  end
  scepter_mod:Proc()
end

self.auto = params.auto
if self.auto == 1 then
  self.shield_start = false
  self.shield_count = self.max_shield
end

self:SetStackCount(self.shield_count)
self.ability:ProcBlink(params.auto)

local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_tinker/tinker_defense_matrix_cast.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.caster)
ParticleManager:SetParticleControlEnt(particle, 0, self.caster, PATTACH_POINT_FOLLOW, "attach_attack1", self.caster:GetAbsOrigin(), true)
ParticleManager:SetParticleControlEnt(particle, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:ReleaseParticleIndex(particle)

local particle2 = ParticleManager:CreateParticle("particles/units/heroes/hero_tinker/tinker_defense_matrix.vpcf", PATTACH_POINT_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt( particle2, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
self:AddParticle(particle2, false, false, -1, false, false)

self.caster:EmitSound("Hero_Tinker.DefensiveMatrix.Cast")
self.parent:EmitSound("Hero_Tinker.DefensiveMatrix.Target")

self:StartIntervalThink(self.interval)
end

function modifier_tinker_defense_matrix_custom:OnIntervalThink()
if not IsServer() then return end

if self.shield_start == true then
  self.shield_count = self.shield_count + self.shield_add
  self:SetStackCount(math.min(self.max_shield, self:GetStackCount() + self.shield_add))
end

if self.shield_count >= self.max_shield then
  self.shield_start = false
  self:StartIntervalThink(-1)
end

end

function modifier_tinker_defense_matrix_custom:OnDestroy()
if not IsServer() then return end
self.parent:StopSound("Hero_Tinker.DefensiveMatrix.Target")

if self.ability.talents.has_health == 1 and self:GetElapsedTime() >= self.ability.talents.health_timer then
  local info = 
  {
    EffectName = "particles/units/heroes/hero_tinker/tinker_shard_warp_flare.vpcf",
    Ability = self.ability,
    iMoveSpeed = 1500,
    Source = self.parent,
    bDodgeable = false,
    iSourceAttachment = DOTA_PROJECTILE_ATTACHMENT_ATTACK_1, 
    ExtraData = {}
  }
  self.parent:EmitSound("Tinker.Matrix_launch")
  for _,target in pairs(self.parent:FindTargets(self.ability.talents.health_radius)) do
    info.Target = target
    ProjectileManager:CreateTrackingProjectile(info)
  end
end

end

function modifier_tinker_defense_matrix_custom:DeclareFunctions()
return 
{
  MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING,
  MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT,
}
end

function modifier_tinker_defense_matrix_custom:GetModifierStatusResistanceStacking()
return self.ability.status_resistance + self.ability.talents.status_inc
end

function modifier_tinker_defense_matrix_custom:GetModifierSpellAmplify_Percentage()
return self.ability.talents.damage_inc
end


function modifier_tinker_defense_matrix_custom:GetModifierIncomingDamageConstant(params)
if IsClient() then 
  if params.report_max then 
    return self.max_shield
  else 
    return self:GetStackCount()
  end 
end

if not IsServer() then return end
if params.attacker and params.attacker:IsBuilding() then return end

local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_tinker/tinker_defense_matrix_pulse.vpcf", PATTACH_POINT_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt( particle, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:ReleaseParticleIndex(particle)

local damage = math.min(params.damage, self:GetStackCount())

if not self.parent:HasModifier("modifier_tinker_defense_matrix_custom_invun") then
  self:SetStackCount(math.max(0, self:GetStackCount() - damage))
  if self:GetStackCount() <= 0 then
    self.ability:ProcBlink(false, params.attacker)
    self:Destroy()
  end
else
  self.parent:EmitSound("Tinker.Matrix_invun")
  local forward = self.parent:GetAbsOrigin() - params.attacker:GetAbsOrigin()
  forward.z = 0
  forward = forward:Normalized()

  local particle_2 = ParticleManager:CreateParticle("particles/tinker/matrix_invun.vpcf", PATTACH_CUSTOMORIGIN, self.parent)
  ParticleManager:SetParticleControlEnt(particle_2, 0, self.parent, PATTACH_POINT, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControl(particle_2, 1, self.parent:GetAbsOrigin())
  ParticleManager:SetParticleControlForward(particle_2, 1, forward)
  ParticleManager:SetParticleControlEnt(particle_2, 2, self.parent, PATTACH_ABSORIGIN_FOLLOW, nil, self.parent:GetAbsOrigin(), false)
  ParticleManager:ReleaseParticleIndex(particle_2)
  damage = params.damage
end

self.parent:AddShieldInfo({shield_mod = self, healing = damage, healing_type = "shield"})
if players[params.attacker:GetId()] and not params.attacker:IsBuilding() and self.parent:GetQuest() == "Tinker.Quest_7" and not self.parent:QuestCompleted() then
  self.parent:UpdateQuest(damage)
end

return -damage
end


modifier_tinker_defense_matrix_custom_tracker = class(mod_hidden)
function modifier_tinker_defense_matrix_custom_tracker:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.duration = self.ability:GetSpecialValueFor("barrier_duration")
self.ability.status_resistance = self.ability:GetSpecialValueFor("status_resistance")
self.ability.max_shield = self.ability:GetSpecialValueFor("damage_absorb")
self.ability.start_absorb = self.ability:GetSpecialValueFor("start_absorb")/100
self.ability.timer = self.ability:GetSpecialValueFor("timer")
end

function modifier_tinker_defense_matrix_custom_tracker:OnRefresh()
self.ability.status_resistance = self.ability:GetSpecialValueFor("status_resistance")
self.ability.max_shield = self.ability:GetSpecialValueFor("damage_absorb")
end

function modifier_tinker_defense_matrix_custom_tracker:DamageEvent_out(params)
if not IsServer() then return end
if self.ability.talents.has_damage == 0 then return end
local result = self.parent:CheckLifesteal(params, 1)
if not result then return end

self.parent:GenericHeal(self.ability.talents.heal_inc*params.damage*result, self.ability, true, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_tinker_matrix_1")
end

function modifier_tinker_defense_matrix_custom_tracker:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT,
  MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE,
}
end

function modifier_tinker_defense_matrix_custom_tracker:GetModifierExtraHealthPercentage()
return self.ability.talents.health_inc
end

function modifier_tinker_defense_matrix_custom_tracker:GetModifierMoveSpeedBonus_Constant()
return self.ability.talents.move_inc
end

function modifier_tinker_defense_matrix_custom_tracker:SpellEvent(params)
if not IsServer() then return end
if self.parent ~= params.unit then return end
if params.ability:IsItem() then return end

if self.ability.talents.has_damage_reduce == 1 then
  for _,target in pairs(self.parent:FindTargets(self.ability.talents.damage_reduce_radius)) do
    local nParticleIndex = ParticleManager:CreateParticle("particles/items_fx/chain_lightning.vpcf", PATTACH_POINT_FOLLOW, target)
    ParticleManager:SetParticleControlEnt(nParticleIndex, 0, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true)
    ParticleManager:SetParticleControlEnt(nParticleIndex, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", self.parent:GetAbsOrigin(), true)
    ParticleManager:ReleaseParticleIndex(nParticleIndex)

    target:AddNewModifier(self.parent, self.ability, "modifier_tinker_defense_matrix_custom_damage_reduce", {duration = self.ability.talents.damage_reduce_duration})
  end
end

if self.ability.talents.has_legendary == 0 then return end

local mod = self.parent:FindModifierByName("modifier_tinker_defense_matrix_custom_legendary")
if mod then
  mod:SetDuration(self.ability.talents.legendary_duration, true)
  return
end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_tinker_defense_matrix_custom_legendary", {duration = self.ability.talents.legendary_duration})
end


function modifier_tinker_defense_matrix_custom_tracker:DamageEvent_inc(params)
if not IsServer() then return end
if self.ability.talents.has_auto == 0 then return end
if params.damage <= 0 then return end
if self.parent ~= params.unit then return end
if self.parent:PassivesDisabled() then return end
if self.parent:GetHealthPercent() > self.ability.talents.auto_health then return end
if self.parent:HasModifier("modifier_death") then return end
if self.parent:HasModifier("modifier_tinker_defense_matrix_custom_shield_cd") then return end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_tinker_defense_matrix_custom_shield_cd", {duration = self.ability.talents.auto_cd})

self.parent:RemoveModifierByName("modifier_tinker_defense_matrix_custom")
self.parent:AddNewModifier(self.parent, self.ability, "modifier_tinker_defense_matrix_custom", {duration = self.ability.talents.auto_duration, auto = 1})
end

modifier_tinker_defense_matrix_custom_invun = class(mod_hidden)

modifier_tinker_defense_matrix_custom_shield_cd = class(mod_cd)
function modifier_tinker_defense_matrix_custom_shield_cd:GetTexture() return "buffs/tinker/matrix_4" end

modifier_tinker_defense_matrix_custom_legendary = class(mod_hidden)
function modifier_tinker_defense_matrix_custom_legendary:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.radius = self.ability.talents.legendary_radius
if not IsServer() then return end
self.parent:EmitSound("Tinker.Matrix_legendary_start")
self.parent:EmitSound("Tinker.Matrix_legendary_loop")

local effect_cast = ParticleManager:CreateParticle( "particles/tinker/matrix_legendary.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent )
ParticleManager:SetParticleControl( effect_cast, 0, self.parent:GetOrigin() )
ParticleManager:SetParticleControl( effect_cast, 1, Vector( self.radius*0.9, 1, 1 ) )
self:AddParticle( effect_cast, false, false, -1, false, false )

self.interval = 0.1
self.effect_interval = 0.18
self.effect_count = 0
self.max_time = self:GetRemainingTime()

self:OnIntervalThink()
self:StartIntervalThink(self.interval)
end

function modifier_tinker_defense_matrix_custom_legendary:OnIntervalThink()
if not IsServer() then return end

self.effect_count = self.effect_count + self.interval
if self.effect_count >= self.effect_interval then
  self.effect_count = 0
  local count = RandomInt(1, 3)

  for i = 1,count do
    local point = self.parent:GetAbsOrigin() + RandomVector(RandomInt(150, self.radius))
    local nParticleIndex = ParticleManager:CreateParticle("particles/items_fx/chain_lightning.vpcf", PATTACH_POINT_FOLLOW, self.parent)
    ParticleManager:SetParticleControlEnt(nParticleIndex, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", self.parent:GetAbsOrigin(), true)
    ParticleManager:SetParticleControl(nParticleIndex, 1, point)
    ParticleManager:ReleaseParticleIndex(nParticleIndex)
  end
end

end

function modifier_tinker_defense_matrix_custom_legendary:OnDestroy()
if not IsServer() then return end
self.parent:StopSound("Tinker.Matrix_legendary_loop")
end

function modifier_tinker_defense_matrix_custom_legendary:IsAura() return true end
function modifier_tinker_defense_matrix_custom_legendary:GetAuraDuration() return 0.3 end
function modifier_tinker_defense_matrix_custom_legendary:GetAuraRadius() return self.radius end
function modifier_tinker_defense_matrix_custom_legendary:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_ENEMY end
function modifier_tinker_defense_matrix_custom_legendary:GetAuraSearchType() return DOTA_UNIT_TARGET_BASIC + DOTA_UNIT_TARGET_HERO end
function modifier_tinker_defense_matrix_custom_legendary:GetModifierAura() return "modifier_tinker_defense_matrix_custom_legendary_aura" end
function modifier_tinker_defense_matrix_custom_legendary:GetStatusEffectName()
return "particles/status_fx/status_effect_mjollnir_shield.vpcf"
end

function modifier_tinker_defense_matrix_custom_legendary:StatusEffectPriority()
return MODIFIER_PRIORITY_HIGH
end

modifier_tinker_defense_matrix_custom_legendary_aura = class(mod_hidden)
function modifier_tinker_defense_matrix_custom_legendary_aura:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.interval = self.ability.talents.legendary_interval
self.damage = self.ability.talents.legendary_damage*self.interval
self.slow = self.ability.talents.legendary_slow
self.damage_reduce = self.ability.talents.legendary_damage_reduce

if not IsServer() then return end
self.damageTable = {victim = self.parent, attacker = self.caster, ability = self.ability, damage_type = self.ability.talents.legendary_damage_type}

self:StartIntervalThink(self.interval)
end

function modifier_tinker_defense_matrix_custom_legendary_aura:OnIntervalThink()
if not IsServer() then return end
self.parent:EmitSound("Tinker.Matrix_legendary_damage")
self.parent:GenericParticle("particles/econ/items/zeus/zeus_immortal_2021/zeus_immortal_2021_static_field.vpcf")

local nParticleIndex = ParticleManager:CreateParticle("particles/items_fx/chain_lightning.vpcf", PATTACH_POINT_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(nParticleIndex, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControlEnt(nParticleIndex, 1, self.caster, PATTACH_POINT_FOLLOW, "attach_attack1", self.caster:GetAbsOrigin(), true)
ParticleManager:ReleaseParticleIndex(nParticleIndex)

self.damageTable.damage = self.damage*self.caster:GetMaxHealth()
DoDamage(self.damageTable, "modifier_tinker_matrix_7")
end

function modifier_tinker_defense_matrix_custom_legendary_aura:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_tinker_defense_matrix_custom_legendary_aura:GetModifierMoveSpeedBonus_Percentage()
if not self.caster:HasModifier("modifier_tinker_defense_matrix_custom") then return end
return self.slow
end

function modifier_tinker_defense_matrix_custom_legendary_aura:GetModifierDamageOutgoing_Percentage()
if not self.caster:HasModifier("modifier_tinker_defense_matrix_custom") then return end
return self.damage_reduce
end

function modifier_tinker_defense_matrix_custom_legendary_aura:GetModifierSpellAmplify_Percentage()
if not self.caster:HasModifier("modifier_tinker_defense_matrix_custom") then return end
return self.damage_reduce
end

function modifier_tinker_defense_matrix_custom_legendary_aura:GetStatusEffectName()
return "particles/status_fx/status_effect_mjollnir_shield.vpcf"
end

function modifier_tinker_defense_matrix_custom_legendary_aura:StatusEffectPriority()
return MODIFIER_PRIORITY_HIGH
end



modifier_tinker_defense_matrix_custom_damage_reduce = class(mod_visible)
function modifier_tinker_defense_matrix_custom_damage_reduce:GetTexture() return "buffs/tinker/hero_1" end
function modifier_tinker_defense_matrix_custom_damage_reduce:OnCreated()
self.ability = self:GetAbility()
self.parent = self:GetParent()
self.caster = self:GetCaster()

self.damage_reduce = self.ability.talents.damage_reduce
if not IsServer() then return end
self.particle =  self.parent:GenericParticle("particles/econ/items/razor/razor_arcana/razor_arcana_static_link_debuff.vpcf", self)
ParticleManager:SetParticleControl(self.particle, 1, Vector(100, 0, 0))
end 


function modifier_tinker_defense_matrix_custom_damage_reduce:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
  MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
}
end

function modifier_tinker_defense_matrix_custom_damage_reduce:GetModifierDamageOutgoing_Percentage()
return self.damage_reduce
end

function modifier_tinker_defense_matrix_custom_damage_reduce:GetModifierSpellAmplify_Percentage()
return self.damage_reduce
end
