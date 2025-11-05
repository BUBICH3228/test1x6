LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom_attack_cd", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom_tracker", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom_legendary_slow", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom_max_slow", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom_resist", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom_lowhp", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom_lowhp_cd", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom_area", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_frostbite_custom_area_effect", "abilities/crystal_maiden/crystal_maiden_frostbite_custom", LUA_MODIFIER_MOTION_NONE )

crystal_maiden_frostbite_custom = class({})
crystal_maiden_frostbite_custom.talents = {}

function crystal_maiden_frostbite_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end

PrecacheResource( "particle", "particles/units/heroes/hero_crystalmaiden/maiden_frostbite.vpcf", context )
PrecacheResource( "particle", "particles/generic_gameplay/generic_silenced.vpcf", context )
PrecacheResource( "particle", "particles/maiden_ground.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_crystalmaiden/maiden_frostbite_buff.vpcf", context )
PrecacheResource( "particle", "particles/maiden_radius.vpcf", context )
PrecacheResource( "particle", "particles/maiden_snow.vpcf", context )
PrecacheResource( "particle", "particles/crystal_maiden/frostbite_legendary_stack.vpcf", context )
PrecacheResource( "particle", "particles/maiden_mark.vpcf", context )
PrecacheResource( "particle", "particles/maiden_frostbite_slow.vpcf", context )
PrecacheResource( "particle", "particles/zeus_resist_stack.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/winter_wyvern/winter_wyvern_ti7/wyvern_cold_embrace_ti7buff.vpcf", context )
PrecacheResource( "particle", "particles/maiden_frostbite_area.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_lich/lich_ice_age_debuff.vpcf", context )
PrecacheResource( "particle", "particles/maiden_area_damage.vpcf", context )

PrecacheResource( "particle", "particles/units/heroes/hero_crystalmaiden/maiden_death.vpcf", context )
PrecacheResource( "particle", "particles/cm_death_custom/maiden_death.vpcf", context )
end


function crystal_maiden_frostbite_custom:UpdateTalents()
local caster = self:GetCaster()

if not self.init then
  self.init = true

  self.talents =
  {
    has_magic = 0,
    magic_inc = 0,
    magic_duration = caster:GetTalentValue("modifier_maiden_frostbite_1", "duration", true),
    magic_max = caster:GetTalentValue("modifier_maiden_frostbite_1", "max", true),

    has_heal = 0,
    heal_inc = 0,
    heal_bonus = caster:GetTalentValue("modifier_maiden_frostbite_2", "bonus", true),

    health_bonus = 0,
    armor_bonus = 0,

    has_aoe = 0,
    aoe_duration = caster:GetTalentValue("modifier_maiden_frostbite_3", "duration", true),
    aoe_interval = caster:GetTalentValue("modifier_maiden_frostbite_3", "interval", true),
    aoe_radius = caster:GetTalentValue("modifier_maiden_frostbite_3", "radius", true),
    aoe_damage_type = caster:GetTalentValue("modifier_maiden_frostbite_3", "damage_type", true),
    aoe_heal = 0,
    aoe_damage = 0,

    has_auto = 0,
    cd_inc = 0,
    auto_duration = caster:GetTalentValue("modifier_maiden_frostbite_4", "duration", true),
    auto_radius = caster:GetTalentValue("modifier_maiden_frostbite_4", "radius", true),
    auto_cd = caster:GetTalentValue("modifier_maiden_frostbite_4", "talent_cd", true),

    has_block = 0,
    block_heal_inc = 0,
    block_heal = caster:GetTalentValue("modifier_maiden_hero_6", "heal", true)/100,
    block_duration = caster:GetTalentValue("modifier_maiden_hero_6", "duration", true),
    block_cd = caster:GetTalentValue("modifier_maiden_hero_6", "talent_cd", true),

    has_legendary = 0,
    legendary_radius = caster:GetTalentValue("modifier_maiden_frostbite_7", "radius", true),
    legendary_slow = caster:GetTalentValue("modifier_maiden_frostbite_7", "slow", true),
    legendary_damage = caster:GetTalentValue("modifier_maiden_frostbite_7", "damage", true),
    legendary_max = caster:GetTalentValue("modifier_maiden_frostbite_7", "max", true),
    legendary_duration = caster:GetTalentValue("modifier_maiden_frostbite_7", "duration", true),
  }
end

if caster:HasTalent("modifier_maiden_frostbite_1") then
  self.talents.has_magic = 1
  self.talents.magic_inc = caster:GetTalentValue("modifier_maiden_frostbite_1", "magic")
end

if caster:HasTalent("modifier_maiden_frostbite_2") then
  self.talents.has_heal = 1
  self.talents.heal_inc = caster:GetTalentValue("modifier_maiden_frostbite_2", "heal")/100
  caster:AddDamageEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_maiden_hero_2") then
  self.talents.health_bonus = caster:GetTalentValue("modifier_maiden_hero_2", "health")
  self.talents.armor_bonus = caster:GetTalentValue("modifier_maiden_hero_2", "armor")
  if IsServer() then
    caster:CalculateStatBonus(true)
  end
end

if caster:HasTalent("modifier_maiden_frostbite_3") then
  self.talents.has_aoe = 1
  self.talents.aoe_heal = caster:GetTalentValue("modifier_maiden_frostbite_3", "heal")/100
  self.talents.aoe_damage = caster:GetTalentValue("modifier_maiden_frostbite_3", "damage")/100
  caster:AddSpellEvent(self.tracker, true)
end

if caster:HasTalent("modifier_maiden_frostbite_4") then
  self.talents.has_auto = 1
  self.talents.cd_inc = caster:GetTalentValue("modifier_maiden_frostbite_4", "cd")
  caster:AddDamageEvent_inc(self.tracker, true)
  caster:AddSpellEvent(self.tracker, true)
end

if caster:HasTalent("modifier_maiden_hero_6") then
  self.talents.has_block = 1
  self.talents.block_heal_inc = caster:GetTalentValue("modifier_maiden_hero_6", "heal_inc")
  caster:AddDamageEvent_inc(self.tracker, true)
end

if caster:HasTalent("modifier_maiden_frostbite_7") then
  self.talents.has_legendary = 1
  if IsServer() then
    self.tracker:OnIntervalThink()
  end
end

end

function crystal_maiden_frostbite_custom:GetAbilityTextureName()
local caster = self:GetCaster()
if caster:HasCMPersona() then
  return "crystal_maiden_frostbite_persona"
end
if caster:HasModifier("modifier_crystal_maiden_immortal_shoulders_custom") then
  return "crystal_maiden_frostbite_immortal"
end
return "crystal_maiden_frostbite"
end

function crystal_maiden_frostbite_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_crystal_maiden_frostbite_custom_tracker"
end

function crystal_maiden_frostbite_custom:GetCooldown(iLevel)
return self.BaseClass.GetCooldown(self, iLevel) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function crystal_maiden_frostbite_custom:OnSpellStart()
local caster = self:GetCaster()
local target = self:GetCursorTarget()

if target:TriggerSpellAbsorb(self) then 
  return
end

if self.talents.has_magic == 1 then
  target:AddNewModifier(caster, self, "modifier_crystal_maiden_frostbite_custom_resist", {duration = self.talents.magic_duration})
end

target:AddNewModifier( caster, self, "modifier_crystal_maiden_frostbite_custom", {duration = self.duration*(1 - target:GetStatusResistance())} )
local nova = caster:FindAbilityByName("crystal_maiden_crystal_nova_custom")
if nova and nova:IsTrained() then
  nova:ApplyReduce(target)
end

self:PlayEffect(target)
end

function crystal_maiden_frostbite_custom:PlayEffect(target)
if not IsServer() then return end
local caster = self:GetCaster()

local projectile_name = "particles/units/heroes/hero_crystalmaiden/maiden_frostbite.vpcf"
if caster:HasModifier("modifier_crystal_maiden_immortal_shoulders_custom") then
  projectile_name = "particles/econ/items/crystal_maiden/ti7_immortal_shoulder/cm_ti7_immortal_frostbite_proj.vpcf"
end

local projectile_speed = 1000
local info = {
  Target = target,
  Source = caster,
  Ability = self, 
  
  EffectName = projectile_name,
  iMoveSpeed = projectile_speed,
  vSourceLoc = caster:GetAbsOrigin(),
  bDodgeable = false, 
}
ProjectileManager:CreateTrackingProjectile(info)
end


modifier_crystal_maiden_frostbite_custom = class({})
function modifier_crystal_maiden_frostbite_custom:IsHidden() return false end
function modifier_crystal_maiden_frostbite_custom:IsPurgable() return true end
function modifier_crystal_maiden_frostbite_custom:OnCreated( kv )
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.interval = self.ability.tick_interval
self.damage = self.interval*self.ability.damage_per_second

if not IsServer() then return end
self.parent:RemoveModifierByName("modifier_crystal_maiden_arcane_aura_custom_legendary_clone")

if self.parent:IsCreep() then
  self.damage = self.damage*self.ability.creeps_damage
end
self.damageTable = { victim = self.parent, attacker = self.caster, damage = self.damage,  damage_type = DAMAGE_TYPE_MAGICAL, ability = self.ability }


local particle_name = "particles/units/heroes/hero_crystalmaiden/maiden_frostbite_buff.vpcf"
if self.caster:HasModifier("modifier_crystal_maiden_immortal_shoulders_custom") then
  particle_name = "particles/econ/items/crystal_maiden/ti7_immortal_shoulder/cm_ti7_immortal_frostbite.vpcf"
end
self.parent:GenericParticle(particle_name, self)

local mod = self.parent:FindModifierByName("modifier_crystal_maiden_frostbite_custom_legendary_slow")
if mod and mod:GetStackCount() >= self.caster:GetTalentValue("modifier_maiden_frostbite_7", "max") then 
  self:SetStackCount(1)
  self.parent:EmitSound("Maiden.Arcane_frostbite")
  self.parent:EmitSound("Maiden.Frostbite_stun")
  self.ground_particle = ParticleManager:CreateParticle("particles/maiden_ground.vpcf", PATTACH_CUSTOMORIGIN, self.parent)
  ParticleManager:SetParticleControlEnt(self.ground_particle, 0, self.parent, PATTACH_OVERHEAD_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControlEnt(self.ground_particle, 1, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControlEnt(self.ground_particle, 5, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  self:AddParticle(self.ground_particle, false, false, -1, true, false)
end

self.parent:EmitSound("hero_Crystal.frostbite")
self:StartIntervalThink( self.interval - FrameTime())
end

function modifier_crystal_maiden_frostbite_custom:OnRefresh(table)
self:OnCreated(table)
end

function modifier_crystal_maiden_frostbite_custom:OnIntervalThink()
if not IsServer() then return end
DoDamage( self.damageTable )
end

function modifier_crystal_maiden_frostbite_custom:OnDestroy()
if not IsServer() then return end
self.parent:StopSound("hero_Crystal.frostbite")
end

function modifier_crystal_maiden_frostbite_custom:CheckState()
local state =  
{
  [MODIFIER_STATE_DISARMED] = true,
  [MODIFIER_STATE_ROOTED] = true,
}
if self:GetStackCount() == 1 then
  state =  
  {
    [MODIFIER_STATE_FROZEN] = true,
    [MODIFIER_STATE_STUNNED] = true,
  }
end
return state
end

function modifier_crystal_maiden_frostbite_custom:GetStatusEffectName()
if self.stun == 0 then return end
return "particles/status_fx/status_effect_frost.vpcf"
end

function modifier_crystal_maiden_frostbite_custom:StatusEffectPriority()
return MODIFIER_PRIORITY_NORMAL 
end

function modifier_crystal_maiden_frostbite_custom:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_DISABLE_HEALING
}
end

function modifier_crystal_maiden_frostbite_custom:GetDisableHealing()
if not IsServer() then return end
if self.stun == 0 then return end
return 1
end


modifier_crystal_maiden_frostbite_custom_tracker = class(mod_hidden)
function modifier_crystal_maiden_frostbite_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.damage_per_second = self.ability:GetSpecialValueFor("damage_per_second")
self.ability.duration = self.ability:GetSpecialValueFor("duration")
self.ability.creeps_damage = self.ability:GetSpecialValueFor("creeps_damage")
self.ability.tick_interval = self.ability:GetSpecialValueFor("tick_interval")
end

function modifier_crystal_maiden_frostbite_custom_tracker:OnRefresh()
self.ability.duration = self.ability:GetSpecialValueFor("duration")
end

function modifier_crystal_maiden_frostbite_custom_tracker:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS,
  MODIFIER_PROPERTY_HEALTH_BONUS,
  MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET,
  MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_MIN_HEALTH,
}
end

function modifier_crystal_maiden_frostbite_custom_tracker:GetModifierPhysicalArmorBonus()
if not self.ability.talents.armor_bonus or self.ability.talents.armor_bonus == 0 then return end
return self.parent:GetIntellect(false)/self.ability.talents.armor_bonus
end

function modifier_crystal_maiden_frostbite_custom_tracker:GetModifierHealthBonus()
return self.parent:GetIntellect(false)*self.ability.talents.health_bonus
end

function modifier_crystal_maiden_frostbite_custom_tracker:GetModifierLifestealRegenAmplify_Percentage() 
return self.ability.talents.block_heal_inc
end

function modifier_crystal_maiden_frostbite_custom_tracker:GetModifierHealAmplify_PercentageTarget()
return self.ability.talents.block_heal_inc
end

function modifier_crystal_maiden_frostbite_custom_tracker:GetModifierHPRegenAmplify_Percentage() 
return self.ability.talents.block_heal_inc
end

function modifier_crystal_maiden_frostbite_custom_tracker:DamageEvent_out(params)
if not IsServer() then return end 
local result = self.parent:CheckLifesteal(params)
if not result then return end

local heal = params.damage*self.ability.talents.heal_inc*result

local effect = ""
if params.unit:HasModifier("modifier_crystal_maiden_frostbite_custom") then
  effect = "particles/items3_fx/octarine_core_lifesteal.vpcf"
  heal = heal*self.ability.talents.heal_bonus
end
self.parent:GenericHeal(heal, self.ability, true, effect, "modifier_maiden_frostbite_2")
end 

function modifier_crystal_maiden_frostbite_custom_tracker:CheckAuto(target)
if not IsServer() then return end
if self.ability.talents.has_auto == 0 then return end
if target:GetTeamNumber() == self.parent:GetTeamNumber() then return end
if not target:IsUnit() or target:IsDebuffImmune() then return end
if target:IsCreep() then return end
if target:HasModifier("modifier_crystal_maiden_frostbite_custom_attack_cd") then return end
if (target:GetAbsOrigin() - self.parent:GetAbsOrigin()):Length2D() > self.ability.talents.auto_radius then return end

self.ability:PlayEffect(target)
target:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_frostbite_custom_attack_cd", {duration = self.ability.talents.auto_cd})
target:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_frostbite_custom", { duration = self.ability.talents.auto_duration*(1 - target:GetStatusResistance())})
end

function modifier_crystal_maiden_frostbite_custom_tracker:DamageEvent_inc(params)
if not IsServer() then return end 
if self.parent ~= params.unit then return end

local attacker = params.attacker
if not params.inflictor then
  self:CheckAuto(attacker)
end

if self.ability.talents.has_block == 0 then return end
if self.parent:GetHealth() > 1 then return end
if self.parent:HasModifier("modifier_death") then return end
if self.parent:PassivesDisabled() then return end
if self.parent:HasModifier("modifier_crystal_maiden_frostbite_custom_lowhp_cd") then return end

self.parent:Purge(false, true, false, true, false)
self.parent:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_frostbite_custom_lowhp", {duration = self.ability.talents.block_duration})
self.parent:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_frostbite_custom_lowhp_cd", {duration = self.ability.talents.block_cd})
end

function modifier_crystal_maiden_frostbite_custom_tracker:GetMinHealth()
if self.ability.talents.has_block == 0 then return end
if not self.parent:IsAlive() then return end
if self.parent:LethalDisabled() then return end
if self.parent:PassivesDisabled() then return end
if self.parent:HasModifier("modifier_crystal_maiden_frostbite_custom_lowhp_cd")
and not self.parent:HasModifier("modifier_crystal_maiden_frostbite_custom_lowhp") then return end

return 1
end

function modifier_crystal_maiden_frostbite_custom_tracker:SpellEvent(params)
if not IsServer() then return end
if params.ability:IsItem() then return end

self:CheckAuto(params.unit)

if self.ability.talents.has_aoe == 0 then return end
if params.ability:GetName() == "crystal_maiden_arcane_aura_custom" then return end
if self.parent ~= params.unit then return end
local point = self.parent:GetAbsOrigin()
if params.target then
  point = params.target:GetAbsOrigin()
elseif params.point then
  point = params.point
end

self:CreateArea(point)
end

function modifier_crystal_maiden_frostbite_custom_tracker:CreateArea(point)
if not IsServer() then return end
if self.ability.talents.has_aoe == 0 then return end

CreateModifierThinker(self.parent, self.ability, "modifier_crystal_maiden_frostbite_custom_area", {duration = self.ability.talents.aoe_duration}, point, self.parent:GetTeamNumber(), false)
end

function modifier_crystal_maiden_frostbite_custom_tracker:OnIntervalThink()
if not IsServer() then return end
if not self.ability.talents.has_legendary == 0 then return end
local radius = self.ability.talents.legendary_radius

local enemies = self.parent:FindTargets(radius) 

if #enemies > 0 and not self.ring and self.parent:IsAlive() then 
  self.ring = ParticleManager:CreateParticle("particles/maiden_radius.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
  ParticleManager:SetParticleControlEnt(self.ring, 0, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControlEnt(self.ring, 1, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControl(self.ring, 2, Vector(radius, radius, radius ))
  self:AddParticle(self.ring,false, false, -1, false, false)

  self.effect_cast = ParticleManager:CreateParticle("particles/maiden_snow.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent )
  ParticleManager:SetParticleControl( self.effect_cast, 1, Vector( radius, radius, 1 ) )
  self:AddParticle( self.effect_cast, false, false, -1, false, false )

  self.parent:EmitSound("Maiden.Frostbite_snow")
end

if (#enemies == 0 or not self.parent:IsAlive()) and self.ring then 
  ParticleManager:DestroyParticle(self.ring, false)
  ParticleManager:ReleaseParticleIndex(self.ring)

  ParticleManager:DestroyParticle(self.effect_cast, false)
  ParticleManager:ReleaseParticleIndex(self.effect_cast)

  self.ring = nil
  self.effect_cast = nil
  self.parent:StopSound("Maiden.Frostbite_snow")
end

if not self.parent:IsAlive() then return end

for _,enemy in pairs(enemies) do
  enemy:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_frostbite_custom_legendary_slow", {})
end

self:StartIntervalThink(0.2)
end

modifier_crystal_maiden_frostbite_custom_legendary_slow = class(mod_visible)
function modifier_crystal_maiden_frostbite_custom_legendary_slow:GetTexture() return "buffs/crystal_maiden/frostbite_legendary" end
function modifier_crystal_maiden_frostbite_custom_legendary_slow:OnCreated(table)
self.caster = self:GetCaster()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.legendary_max
self.slow = self.ability.talents.legendary_slow/self.max
self.damage = self.ability.talents.legendary_damage/self.max
self.radius = self.ability.talents.legendary_radius
self.duration = self.ability.talents.legendary_duration

if not IsServer() then return end
self.end_timer = self.duration
self.start_timer = 1
self.interval = 0.5

self:OnIntervalThink()
self:StartIntervalThink(1)
end

function modifier_crystal_maiden_frostbite_custom_legendary_slow:OnIntervalThink()
if not IsServer() then return end

if (self.parent:GetAbsOrigin() - self.caster:GetAbsOrigin()):Length2D() <= self.radius and self.caster:IsAlive() then
  self.end_timer = self.duration
  if self.start_timer > 0 then
    self.start_timer = self.start_timer - 1
  elseif self:GetStackCount() < self.max then
    self:IncrementStackCount()
  end
else
  self.start_timer = 1
  if self.end_timer > 0 then
    self.end_timer = self.end_timer - 1
  else
    self:DecrementStackCount()
    if self:GetStackCount() <= 0 then
      self:Destroy()
    end
  end
end

end

function modifier_crystal_maiden_frostbite_custom_legendary_slow:OnStackCountChanged(iStackCount)
if not IsServer() then return end

if self:GetStackCount() < self.max then
  if not self.effect_cast then
    self.effect_cast = self.parent:GenericParticle("particles/crystal_maiden/frostbite_legendary_stack.vpcf", self, true)
  end
  ParticleManager:SetParticleControl( self.effect_cast, 1, Vector( 0, self:GetStackCount(), 0 ) )
  if self.mark then
    ParticleManager:DestroyParticle(self.mark, false)
    ParticleManager:ReleaseParticleIndex(self.mark)
    self.mark = nil
  end
  self.parent:RemoveModifierByName("modifier_crystal_maiden_frostbite_custom_max_slow")
else
  if not self.mark then
    self.mark = self.parent:GenericParticle("particles/maiden_mark.vpcf", self, true)
  end
  if self.effect_cast then
    ParticleManager:DestroyParticle(self.effect_cast, false)
    ParticleManager:ReleaseParticleIndex(self.effect_cast)
    self.effect_cast = nil
  end
  self.parent:AddNewModifier(self.parent, self:GetAbility(), "modifier_crystal_maiden_frostbite_custom_max_slow", {})
end

end

function modifier_crystal_maiden_frostbite_custom_legendary_slow:OnDestroy()
if not IsServer() then return end
self.parent:RemoveModifierByName("modifier_crystal_maiden_frostbite_custom_max_slow")
end

function modifier_crystal_maiden_frostbite_custom_legendary_slow:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
  MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE,
}
end

function modifier_crystal_maiden_frostbite_custom_legendary_slow:GetModifierIncomingDamage_Percentage(params)
if IsServer() and (not params.attacker or params.attacker:FindOwner() ~= self.caster) then return end
return self.damage * self:GetStackCount()
end

function modifier_crystal_maiden_frostbite_custom_legendary_slow:GetModifierMoveSpeedBonus_Percentage()
return self:GetStackCount()*self.slow
end


modifier_crystal_maiden_frostbite_custom_max_slow = class(mod_hidden)
function modifier_crystal_maiden_frostbite_custom_max_slow:GetStatusEffectName()
return "particles/status_fx/status_effect_frost.vpcf"
end

function modifier_crystal_maiden_frostbite_custom_max_slow:StatusEffectPriority()
return MODIFIER_PRIORITY_ULTRA  
end

function modifier_crystal_maiden_frostbite_custom_max_slow:GetEffectName() 
return "particles/maiden_frostbite_slow.vpcf"
end

function modifier_crystal_maiden_frostbite_custom_max_slow:OnCreated()
if not IsServer() then return end
self.parent = self:GetParent()
self.parent:EmitSound("Maiden.Frostbite_max_slow")
end



modifier_crystal_maiden_frostbite_custom_resist = class(mod_visible)
function modifier_crystal_maiden_frostbite_custom_resist:GetTexture() return "buffs/crystal_maiden/frostbite_1" end
function modifier_crystal_maiden_frostbite_custom_resist:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.max = self.ability.talents.magic_max
self.magic = self.ability.talents.magic_inc

if not IsServer() then return end
self:SetStackCount(1)
end

function modifier_crystal_maiden_frostbite_custom_resist:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_crystal_maiden_frostbite_custom_resist:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS,
}
end

function modifier_crystal_maiden_frostbite_custom_resist:GetModifierMagicalResistanceBonus()
return self.magic*self:GetStackCount()
end



modifier_crystal_maiden_frostbite_custom_lowhp = class(mod_visible)
function modifier_crystal_maiden_frostbite_custom_lowhp:GetTexture() return "buffs/crystal_maiden/hero_6" end
function modifier_crystal_maiden_frostbite_custom_lowhp:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.heal = self.ability.talents.block_heal*self.parent:GetMaxHealth()/self:GetRemainingTime()

if not IsServer() then return end

self.parent:EmitSound("Creep.Wyvern_heal") 
self.shallow_grave_particle = ParticleManager:CreateParticle("particles/econ/items/winter_wyvern/winter_wyvern_ti7/wyvern_cold_embrace_ti7buff.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControl( self.shallow_grave_particle, 0, self.parent:GetOrigin() ) 
ParticleManager:SetParticleControl( self.shallow_grave_particle, 1, self.parent:GetOrigin() ) 
ParticleManager:SetParticleControl( self.shallow_grave_particle, 2, self.parent:GetOrigin() ) 
self:AddParticle(self.shallow_grave_particle, false, false, -1, false, false)

self.interval = 0.5
self:StartIntervalThink(self.interval)
end

function modifier_crystal_maiden_frostbite_custom_lowhp:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT
}
end

function modifier_crystal_maiden_frostbite_custom_lowhp:OnIntervalThink()
if not IsServer() then return end
SendOverheadEventMessage(self.parent, 10, self.parent, self.interval*self.heal, nil)
end

function modifier_crystal_maiden_frostbite_custom_lowhp:GetModifierConstantHealthRegen()
return self.heal
end

function modifier_crystal_maiden_frostbite_custom_lowhp:CheckState() return 
{
  [MODIFIER_STATE_STUNNED] = true,
  [MODIFIER_STATE_FROZEN] = true,
  [MODIFIER_STATE_INVULNERABLE] = true
}
end



modifier_crystal_maiden_frostbite_custom_lowhp_cd = class(mod_cd)
function modifier_crystal_maiden_frostbite_custom_lowhp_cd:GetTexture() return "buffs/crystal_maiden/hero_6" end

modifier_crystal_maiden_frostbite_custom_attack_cd = class(mod_hidden)
function modifier_crystal_maiden_frostbite_custom_attack_cd:RemoveOnDeath() return false end
function modifier_crystal_maiden_frostbite_custom_attack_cd:OnCreated()
self.RemoveForDuel = true
end

modifier_crystal_maiden_frostbite_custom_area = class(mod_hidden)
function modifier_crystal_maiden_frostbite_custom_area:OnCreated(table)
if not IsServer() then return end
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.radius = self.ability.talents.aoe_radius
self.interval = self.ability.talents.aoe_interval

self.origin = self.parent:GetAbsOrigin()

self.aoe_efx = ParticleManager:CreateParticle("particles/maiden_frostbite_area.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControl(self.aoe_efx, 1, Vector(0, 0, 100))
ParticleManager:SetParticleControl(self.aoe_efx, 5, Vector(self.radius, self.radius, self.radius))
self:AddParticle(self.aoe_efx, false, false, -1, false, false)

self:OnIntervalThink()
self:StartIntervalThink(self.interval - FrameTime())
end

function modifier_crystal_maiden_frostbite_custom_area:OnIntervalThink()
if not IsServer() then return end
self.parent:EmitSound("Maiden.Frostbite_aoe")

local damage_ring = ParticleManager:CreateParticle("particles/maiden_area_damage.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControl(damage_ring, 0, self.origin)
ParticleManager:SetParticleControl(damage_ring, 1, self.origin)
ParticleManager:SetParticleControl(damage_ring, 2, Vector(150, 150, 150))
ParticleManager:ReleaseParticleIndex(damage_ring)
end

function modifier_crystal_maiden_frostbite_custom_area:IsAura() return true end
function modifier_crystal_maiden_frostbite_custom_area:GetAuraDuration() return 0 end
function modifier_crystal_maiden_frostbite_custom_area:GetAuraRadius() return self.radius end
function modifier_crystal_maiden_frostbite_custom_area:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_BOTH end
function modifier_crystal_maiden_frostbite_custom_area:GetAuraSearchType() return DOTA_UNIT_TARGET_HERO + DOTA_UNIT_TARGET_BASIC end
function modifier_crystal_maiden_frostbite_custom_area:GetAuraSearchFlags() return DOTA_UNIT_TARGET_FLAG_INVULNERABLE end
function modifier_crystal_maiden_frostbite_custom_area:GetModifierAura() return "modifier_crystal_maiden_frostbite_custom_area_effect" end
function modifier_crystal_maiden_frostbite_custom_area:GetAuraEntityReject(hEntity)
if hEntity:IsInvulnerable() and hEntity ~= self.caster then return true end
return not hEntity:IsUnit() or (hEntity:GetTeamNumber() == self.caster:GetTeamNumber() and hEntity ~= self.caster)
end


modifier_crystal_maiden_frostbite_custom_area_effect = class(mod_hidden)
function modifier_crystal_maiden_frostbite_custom_area_effect:OnCreated(table)
if not IsServer() then return end
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.interval = self.ability.talents.aoe_interval
self.damage = self.ability.talents.aoe_damage*self.interval
self.heal = self.ability.talents.aoe_heal*self.interval

self.origin = self.parent:GetAbsOrigin()
self.is_caster = self.parent == self.caster

self.damageTable = {victim = self.parent, attacker = self.caster, damage_type = self.ability.talents.aoe_damage_type, ability = self.ability }

self:StartIntervalThink(self.interval - FrameTime())
end

function modifier_crystal_maiden_frostbite_custom_area_effect:OnIntervalThink()
if not IsServer() then return end

if not self.is_caster then
  local damage = self.caster:GetMaxHealth()*self.damage
  self.damageTable.damage = damage
  self.parent:SendNumber(4, damage)
  DoDamage(self.damageTable, "modifier_maiden_frostbite_3")
else
  self.parent:GenericHeal(self.heal*self.parent:GetMaxHealth(), self.ability, false, "", "modifier_maiden_frostbite_3")
end

self.parent:EmitSound("Hero_Lich.IceAge.Damage")
self.parent:GenericParticle("particles/units/heroes/hero_lich/lich_ice_age_debuff.vpcf")
end
