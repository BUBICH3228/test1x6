LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom_buff", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom_shield", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom_slow", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom_haste", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom_damage", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom_shard", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_HORIZONTAL )
LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom_shard_unit", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom_legendary_clone", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_arcane_aura_custom_legendary_attacks", "abilities/crystal_maiden/crystal_maiden_arcane_aura_custom", LUA_MODIFIER_MOTION_NONE )

crystal_maiden_arcane_aura_custom = class({})
crystal_maiden_arcane_aura_custom.talents = {}
crystal_maiden_arcane_aura_custom.legendary_clones = {}

function crystal_maiden_arcane_aura_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end

PrecacheResource( "particle", "particles/units/heroes/hero_ancient_apparition/ancient_apparition_chilling_touch_projectile.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/crystal_maiden/ti9_immortal_staff/cm_ti9_staff_lvlup_globe.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_oracle/oracle_purifyingflames.vpcf", context )
PrecacheResource( "particle", "particles/items5_fx/maiden_shield_start.vpcf", context )
PrecacheResource( "particle", "particles/maiden_shield.vpcf", context )
PrecacheResource( "particle", "particles/zuus_speed.vpcf", context )
PrecacheResource( "particle", "particles/maiden_arcane.vpcf", context )
PrecacheResource( "particle", "particles/maiden_spells.vpcf", context )
PrecacheResource( "particle", "particles/maiden_shield_active.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/frost_cleave.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_lina/lina_supercharge_buff.vpcf", context )
PrecacheResource( "particle", "particles/crystal_maiden/arcane_attack.vpcf", context )
PrecacheResource( "particle", "particles/crystal_maiden/aura_legendary_explosion.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_crystalmaiden/maiden_crystal_clone_end.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_crystalmaiden/maiden_crystal_clone_movement.vpcf", context )
end


function crystal_maiden_arcane_aura_custom:UpdateTalents()
local caster = self:GetCaster()

if not self.init then
  self.init = true
  self.talents =
  {
    damage_inc = 0,

    has_slow = 0,
    range_inc = 0,
    slow_inc = 0,
    slow_duration = caster:GetTalentValue("modifier_maiden_arcane_2", "duration", true),

    has_mana = 0,
    regen_mana = 0,

    has_cdr = 0,
    cdr_bonus = 0,
    damage_bonus = 0,
    damage_duration = caster:GetTalentValue("modifier_maiden_arcane_3", "duration", true),
    damage_duration_creeps = caster:GetTalentValue("modifier_maiden_arcane_3", "duration_creeps", true),
    damage_max = caster:GetTalentValue("modifier_maiden_arcane_3", "max", true),

    has_haste = 0,
    haste_count = 0,
    haste_move = caster:GetTalentValue("modifier_maiden_arcane_4", "move", true),
    haste_duration = caster:GetTalentValue("modifier_maiden_arcane_4", "duration", true),

    has_shield = 0,
    shield_amount = caster:GetTalentValue("modifier_maiden_hero_7", "mana", true)/100,
    shield_status = caster:GetTalentValue("modifier_maiden_hero_7", "status", true),
    shield_damage = caster:GetTalentValue("modifier_maiden_hero_7", "damage", true)/100,
    shield_cd = caster:GetTalentValue("modifier_maiden_hero_7", "cd", true),

    has_legendary = 0,
    legendary_chance = caster:GetTalentValue("modifier_maiden_arcane_7", "chance", true),
    legendary_radius = caster:GetTalentValue("modifier_maiden_arcane_7", "radius", true),
    legendary_spawn_radius = caster:GetTalentValue("modifier_maiden_arcane_7", "spawn_radius", true),
    legendary_stun = caster:GetTalentValue("modifier_maiden_arcane_7", "stun", true),
    legendary_duration = caster:GetTalentValue("modifier_maiden_arcane_7", "duration", true),
    legendary_attacks = caster:GetTalentValue("modifier_maiden_arcane_7", "attacks", true),
  }
end

if caster:HasTalent("modifier_maiden_arcane_1") then
  self.talents.damage_inc = caster:GetTalentValue("modifier_maiden_arcane_1", "damage")/100
end

if caster:HasTalent("modifier_maiden_arcane_2") then
  self.talents.has_slow = 1
  self.talents.range_inc = caster:GetTalentValue("modifier_maiden_arcane_2", "range")
  self.talents.slow_inc = caster:GetTalentValue("modifier_maiden_arcane_2", "slow")
end

if caster:HasTalent("modifier_maiden_hero_3") then
  self.talents.has_mana = 1
  self.talents.regen_mana = caster:GetTalentValue("modifier_maiden_hero_3", "mana")/100
end

if caster:HasTalent("modifier_maiden_arcane_3") then
  self.talents.has_cdr = 1
  self.talents.cdr_bonus = caster:GetTalentValue("modifier_maiden_arcane_3", "cdr")
  self.talents.damage_bonus = caster:GetTalentValue("modifier_maiden_arcane_3", "damage")/self.talents.damage_max
end

if caster:HasTalent("modifier_maiden_arcane_4") then
  self.talents.has_haste = 1
  self.talents.haste_count = caster:GetTalentValue("modifier_maiden_arcane_4", "count")
end

if caster:HasTalent("modifier_maiden_hero_7") then
  self.talents.has_shield = 1
  caster:AddDamageEvent_inc(self.tracker, true)
  if IsServer() and not self.shield_init then
    self.shield_init = true
    self.tracker:OnIntervalThink()
  end
end

if caster:HasTalent("modifier_maiden_arcane_7") then
  self.talents.has_legendary = 1
end

end

function crystal_maiden_arcane_aura_custom:GetAbilityTextureName()
if self:GetCaster():HasCMPersona() then
  return "crystal_maiden_brilliance_aura_persona"
end
if self:GetCaster():HasModifier("modifier_crystal_maiden_ti9_immortal_weapon_custom") then
  return "crystal_maiden_brilliance_aura_ti9"
end
if self:GetCaster():HasModifier("modifier_crystal_maiden_cm_ti9_immortal_custom_golden") then
  return "crystal_maiden_brilliance_aura_ti9_gold"
end
return "crystal_maiden_brilliance_aura"
end

function crystal_maiden_arcane_aura_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_crystal_maiden_arcane_aura_custom"
end

function crystal_maiden_arcane_aura_custom:OnUpgrade()
if not IsServer() then return end
local caster = self:GetCaster()

if not caster:IsRealHero() then return end

if caster:HasModifier("modifier_crystal_maiden_ti9_immortal_weapon_custom") or caster:HasModifier("modifier_crystal_maiden_cm_ti9_immortal_custom_golden") then
  local effect_name = "particles/econ/items/crystal_maiden/ti9_immortal_staff/cm_ti9_staff_lvlup_globe.vpcf"

  if caster:HasModifier("modifier_crystal_maiden_cm_ti9_immortal_custom_golden") then
    effect_name = "particles/econ/items/crystal_maiden/ti9_immortal_staff/cm_ti9_golden_staff_lvlup_globe.vpcf"
  end
  local particle = ParticleManager:CreateParticle( effect_name, PATTACH_ABSORIGIN_FOLLOW, caster )
  ParticleManager:SetParticleControlEnt( particle, 0, caster, PATTACH_POINT_FOLLOW, "attach_hitloc", caster:GetAbsOrigin(), true )
  ParticleManager:SetParticleControl(particle, 5, Vector(1,1,1))
  ParticleManager:ReleaseParticleIndex( particle )
end

end

function crystal_maiden_arcane_aura_custom:GetBehavior()
if self:GetCaster():HasShard() then
  return DOTA_ABILITY_BEHAVIOR_POINT + DOTA_ABILITY_BEHAVIOR_DONT_RESUME_MOVEMENT + DOTA_ABILITY_BEHAVIOR_DONT_RESUME_ATTACK + DOTA_ABILITY_BEHAVIOR_IGNORE_BACKSWING + DOTA_ABILITY_BEHAVIOR_IGNORE_CHANNEL
end
return DOTA_ABILITY_BEHAVIOR_PASSIVE
end

function crystal_maiden_arcane_aura_custom:GetCooldown(iLevel)
local caster = self:GetCaster()
if not caster:HasShard() then return end 
return self.shard_cd and self.shard_cd or 0
end

function crystal_maiden_arcane_aura_custom:GetManaCost(iLevel)
local caster = self:GetCaster()
if not caster:HasShard() then return end 
return self.shard_mana and self.shard_mana or 0
end 

function crystal_maiden_arcane_aura_custom:GetCastRange(vLocation, hTarget)
local caster = self:GetCaster()
if not caster:HasShard() then return end 
if IsServer() then return 99999 end
return (self.shard_range and self.shard_range or 0) - caster:GetCastRangeBonus()
end

function crystal_maiden_arcane_aura_custom:GetCastAnimation()
return ACT_DOTA_CAST_ABILITY_5
end

function crystal_maiden_arcane_aura_custom:OnSpellStart()
local caster = self:GetCaster()
caster:StartGesture(ACT_DOTA_CAST_ABILITY_5)

local point = self:GetCursorPosition()
local dir = (point - caster:GetAbsOrigin()):Normalized()
if point == caster:GetAbsOrigin() then
  dir = caster:GetForwardVector()
end
dir.z = 0

local illusion_self = CreateIllusions(caster, caster, 
{
  outgoing_damage = 0,
  duration = self.clone_duration
}, 1, 0, false, false)

for _,illusion in pairs(illusion_self) do
  illusion.owner = caster
  illusion:SetForwardVector(dir)
  illusion:FaceTowards(caster:GetAbsOrigin() + dir*10)
  illusion:AddNewModifier(caster, self, "modifier_crystal_maiden_arcane_aura_custom_shard_unit", {duration = self.clone_duration})
  illusion:SetAbsOrigin(caster:GetAbsOrigin())
end

point = caster:GetAbsOrigin() + dir*self.shard_range

local mod = caster:FindModifierByName("modifier_crystal_maiden_frostbite_custom_tracker")
if mod then
  mod:CreateArea(point)
end
caster:FaceTowards(point)
caster:SetForwardVector(dir)
caster:AddNewModifier(caster, self, "modifier_crystal_maiden_arcane_aura_custom_shard", {duration = self.shard_duration, x = point.x, y = point.y})
end

function crystal_maiden_arcane_aura_custom:SearchClones(radius, point)
if not IsServer() then return end
if not self.legendary_clones then return end

for clone,_ in pairs(self.legendary_clones) do
  if IsValid(clone) and clone:IsAlive() and (clone:GetAbsOrigin() - point):Length2D() <= radius then
    local mod = clone:FindModifierByName("modifier_crystal_maiden_arcane_aura_custom_legendary_clone")
    if mod then
      mod:Destroy()
    else
      mod = clone:FindModifierByName("modifier_crystal_maiden_arcane_aura_custom_shard_unit")
      if mod then
        mod:Destroy()
      end
    end
  end
end

end

function crystal_maiden_arcane_aura_custom:ProcEffects(hit_type)
if not IsServer() then return end
local caster = self:GetCaster()

if self.talents.has_cdr == 1 and hit_type then
  local duration = hit_type == 2 and self.talents.damage_duration or self.talents.damage_duration_creeps
  local mod = caster:FindModifierByName("modifier_crystal_maiden_arcane_aura_custom_damage")
  if mod then
    duration = math.max(mod:GetRemainingTime(), duration)
  end
  caster:AddNewModifier(caster, self, "modifier_crystal_maiden_arcane_aura_custom_damage", {duration = duration})
end

if self.talents.has_mana == 0 then return end
local mana = caster:GetMaxMana()*self.talents.regen_mana
caster:GiveMana(mana)
caster:GenericHeal(mana, self, false, "particles/generic_gameplay/generic_lifesteal_blue.vpcf", "modifier_maiden_hero_3")
end

function crystal_maiden_arcane_aura_custom:DealDamage(target)
if not IsServer() then return end
local caster = self:GetCaster()
if target:GetTeamNumber() == caster:GetTeamNumber() then return end

local damage = self.damage + caster:GetAverageTrueAttackDamage(nil)*self.talents.damage_inc
local damageTable = {attacker = caster, ability = self, damage = damage, victim = target, damage_type = DAMAGE_TYPE_MAGICAL,}

target:EmitSound("Maiden.Arcane_attack")

DoDamage(damageTable)
target:SendNumber(4, damage)

local particle = ParticleManager:CreateParticle( "particles/crystal_maiden/arcane_attack.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, target )
ParticleManager:SetParticleControlEnt( particle, 0, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true )
ParticleManager:ReleaseParticleIndex( particle )

if self.talents.has_slow == 1 then
  target:AddNewModifier(caster, self, "modifier_crystal_maiden_arcane_aura_custom_slow", {duration = self.talents.slow_duration})
end

end



modifier_crystal_maiden_arcane_aura_custom = class(mod_hidden)
function modifier_crystal_maiden_arcane_aura_custom:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.attack = false
self.proc = nil
self.records = {}

self.ability.count = self.ability:GetSpecialValueFor("count") 
self.ability.duration = self.ability:GetSpecialValueFor("duration") 
self.ability.attack_range = self.ability:GetSpecialValueFor("attack_range")  
self.ability.speed = self.ability:GetSpecialValueFor("speed") 
self.ability.damage = self.ability:GetSpecialValueFor("damage") 
self.ability.proj_speed = self.ability:GetSpecialValueFor("proj_speed")

self.ability.clone_health = self.ability:GetSpecialValueFor("clone_health")     
self.ability.clone_duration = self.ability:GetSpecialValueFor("clone_duration")   
self.ability.shard_duration = self.ability:GetSpecialValueFor("shard_duration")         
self.ability.shard_cd = self.ability:GetSpecialValueFor("cd")               
self.ability.frostbite_duration = self.ability:GetSpecialValueFor("frostbite_duration")
self.ability.frostbite_radius = self.ability:GetSpecialValueFor("frostbite_radius")
self.ability.shard_mana = self.ability:GetSpecialValueFor("mana")             
self.ability.shard_range = self.ability:GetSpecialValueFor("range")            

self.parent:AddAttackStartEvent_out(self)
self.parent:AddSpellEvent(self, true)
self.parent:AddAttackEvent_out(self, true)
self.parent:AddRecordDestroyEvent(self, true)
end

function modifier_crystal_maiden_arcane_aura_custom:OnRefresh()
self.ability.attack_range = self.ability:GetSpecialValueFor("attack_range")  
self.ability.speed = self.ability:GetSpecialValueFor("speed") 
self.ability.damage = self.ability:GetSpecialValueFor("damage") 
end

function modifier_crystal_maiden_arcane_aura_custom:OnIntervalThink()
if not IsServer() then return end
if self.ability.talents.has_shield == 0 then return end
if not self.parent:IsAlive() then
  self:StartIntervalThink(0.5)
  return
end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_arcane_aura_custom_shield", {})
self:StartIntervalThink(-1)
end

function modifier_crystal_maiden_arcane_aura_custom:LegendaryRoll()
if not IsServer() then return end
self.legendary_proc = false
if self.ability.talents.has_legendary == 0 then return end
if not RollPseudoRandomPercentage(self.ability.talents.legendary_chance, 6583, self.parent) then return end

self.legendary_proc = true
end

function modifier_crystal_maiden_arcane_aura_custom:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_ATTACK_RANGE_BONUS,
  MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE
}
end

function modifier_crystal_maiden_arcane_aura_custom:GetModifierPercentageCooldown()
return self.ability.talents.cdr_bonus
end

function modifier_crystal_maiden_arcane_aura_custom:GetModifierAttackRangeBonus()
return self.ability.talents.range_inc
end

function modifier_crystal_maiden_arcane_aura_custom:DamageEvent_inc(params)
if not IsServer() then return end
if self.ability.talents.has_shield == 0 then return end
if self.parent ~= params.unit then return end

self:StartIntervalThink(self.ability.talents.shield_cd)
end

function modifier_crystal_maiden_arcane_aura_custom:AttackStartEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end

local target = params.target
local has_crystal = self.parent:HasModifier("modifier_crystal_maiden_crystal_nova_legendary_aura")

if self.parent:HasModifier("modifier_crystal_maiden_arcane_aura_custom_legendary_attacks") then return end
if params.no_attack_cooldown and not has_crystal then return end
if target:HasModifier("modifier_crystal_maiden_arcane_aura_custom_legendary_clone") then return end

local mod = self.parent:FindModifierByName("modifier_crystal_maiden_arcane_aura_custom_buff")
if not mod then return end 

local type = 1
self:LegendaryRoll()

if self.legendary_proc then
  local projectile =
  {
    Target = params.target,
    Source = self.parent,
    Ability = self.ability,
    EffectName = "particles/units/heroes/hero_ancient_apparition/ancient_apparition_chilling_touch_projectile.vpcf",
    iMoveSpeed = self.parent:GetProjectileSpeed(),
    vSourceLoc = self.parent:GetAbsOrigin(),
    bDodgeable = true,
    bProvidesVision = false,
  }
  self.parent:EmitSound("Maiden.Arcane_legendary_attack")
  local hProjectile = ProjectileManager:CreateTrackingProjectile( projectile )
  type = 2
end

if not params.no_attack_cooldown then
  self.ability:ProcEffects(target:IsHero() and 2 or 1)
  mod:DecrementStackCount()
end

if mod:GetStackCount() <= 0 then 
  mod:Destroy()
end

self.records[params.record] = type
end

function modifier_crystal_maiden_arcane_aura_custom:AttackEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
local target = params.target
local type = self.records[params.record]

if not target:IsUnit() then return end
if not type then return end

self.ability:DealDamage(target)

if type == 2 then
  local point = target:GetAbsOrigin() + RandomVector(self.ability.talents.legendary_spawn_radius)
  local vec = target:GetAbsOrigin() - point
  local duration = self.ability.talents.legendary_duration
  local illusion = CreateUnitByName("npc_crystal_maiden_clone_custom", point, true, nil, nil, DOTA_TEAM_CUSTOM_5)

  illusion.owner = self.parent
  illusion.crystal_clone = true
  illusion:SetHealth(illusion:GetMaxHealth())
  illusion:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_arcane_aura_custom_legendary_clone",  {duration = duration})
  illusion:AddNewModifier(self.parent, self.ability, "modifier_kill", {duration = duration})
  illusion:SetOrigin(GetGroundPosition(point, nil))
  illusion:SetForwardVector(vec:Normalized())
  illusion:FaceTowards(point)
  AddFOWViewer(self.parent:GetTeamNumber(), point, self.ability.talents.legendary_radius, duration, false)
end

end

function modifier_crystal_maiden_arcane_aura_custom:RecordDestroyEvent(params)
if not IsServer() then return end
if not self.records[params.record] then return end
self.records[params.record] = nil
end

function modifier_crystal_maiden_arcane_aura_custom:SpellEvent(params)
if not IsServer() then return end
if params.unit ~= self.parent then return end
if self.parent:PassivesDisabled() then return end
if params.ability:IsItem() then return end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_arcane_aura_custom_buff", {duration = self.ability.duration})
end



modifier_crystal_maiden_arcane_aura_custom_buff = class(mod_visible)
function modifier_crystal_maiden_arcane_aura_custom_buff:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.range = self.ability.attack_range
self.speed = self.ability.speed
self.proj_speed = self.ability.proj_speed
self.max = self.ability.count + self.ability.talents.haste_count

if not IsServer() then return end
self:SetStackCount(self.max)
self.parent:GenericParticle("particles/units/heroes/hero_lina/lina_supercharge_buff.vpcf", self)
end

function modifier_crystal_maiden_arcane_aura_custom_buff:OnRefresh()
if not IsServer() then return end
self:SetStackCount(self.max)
end

function modifier_crystal_maiden_arcane_aura_custom_buff:CheckState()
return
{
  [MODIFIER_STATE_CANNOT_MISS] = true
}
end

function modifier_crystal_maiden_arcane_aura_custom_buff:OnDestroy()
if not IsServer() then return end
if self:GetStackCount() > 0 then return end
if self.ability.talents.has_haste == 0 then return end

self.parent:RemoveModifierByName("modifier_crystal_maiden_arcane_aura_custom_haste")
self.parent:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_arcane_aura_custom_haste", {duration = self.ability.talents.haste_duration})
end

function modifier_crystal_maiden_arcane_aura_custom_buff:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_PROJECTILE_SPEED_BONUS,
  MODIFIER_PROPERTY_ATTACK_RANGE_BONUS,
  MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT,
}
end

function modifier_crystal_maiden_arcane_aura_custom_buff:GetModifierProjectileSpeedBonus()
return self.proj_speed
end

function modifier_crystal_maiden_arcane_aura_custom_buff:GetModifierAttackRangeBonus()
return self.range
end

function modifier_crystal_maiden_arcane_aura_custom_buff:GetModifierAttackSpeedBonus_Constant()
return self.speed
end


modifier_crystal_maiden_arcane_aura_custom_shield = class(mod_visible)
function modifier_crystal_maiden_arcane_aura_custom_shield:GetTexture() return "buffs/crystal_maiden/hero_7" end
function modifier_crystal_maiden_arcane_aura_custom_shield:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.shield_damage = self.ability.talents.shield_damage
self.shield_resist = self.ability.talents.shield_status
self.shield_talent = "modifier_maiden_hero_7"
self.max_shield = self.ability.talents.shield_amount*self.parent:GetMaxMana()

if not IsServer() then return end
self:SetStackCount(self.max_shield)

self.parent:EmitSound("Maiden.Arcane_shield_loop")
self.parent:GenericParticle("particles/items5_fx/maiden_shield_start.vpcf", self)
self.parent:GenericParticle("particles/maiden_arcane.vpcf")
self.parent:EmitSound("Maiden.Arcane_shield")
self.parent:EmitSound("Maiden.Arcane_shield_2")
self.parent:SendNumber(11, self.max_shield)

self.pfx = ParticleManager:CreateParticle("particles/maiden_shield.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(self.pfx, 1, self.parent, PATTACH_ABSORIGIN_FOLLOW, "", self.parent:GetAbsOrigin(), false)
ParticleManager:SetParticleControl(self.pfx, 2, Vector(90, 90, 90))
self:AddParticle(self.pfx,false, false, -1, false, false)
end

function modifier_crystal_maiden_arcane_aura_custom_shield:OnRefresh(table)
self.max_shield = self.ability.talents.shield_amount*self.parent:GetMaxMana()

if not IsServer() then return end
self.parent:EmitSound("Maiden.Arcane_shield")
self.parent:GenericParticle("particles/maiden_arcane.vpcf")
self:SetStackCount(self.max_shield)
end

function modifier_crystal_maiden_arcane_aura_custom_shield:OnDestroy()
if not IsServer() then return end
self.parent:EmitSound("Maiden.Arcane_shield_end")
self.parent:StopSound("Maiden.Arcane_shield_loop")
end

function modifier_crystal_maiden_arcane_aura_custom_shield:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT,
  MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING,
}
end
function modifier_crystal_maiden_arcane_aura_custom_shield:GetStatusEffectName()
return "particles/status_fx/status_effect_frost.vpcf"
end

function modifier_crystal_maiden_arcane_aura_custom_shield:StatusEffectPriority()
return MODIFIER_PRIORITY_HIGH
end

function modifier_crystal_maiden_arcane_aura_custom_shield:GetModifierStatusResistanceStacking()
return self.shield_resist
end

function modifier_crystal_maiden_arcane_aura_custom_shield:GetModifierIncomingDamageConstant( params )

if IsClient() then 
  if params.report_max then 
    return self.max_shield
  else 
    return self:GetStackCount()
  end 
end

if not IsServer() then return end
self.parent:EmitSound("Hero_Lich.ProjectileImpact")

local damage = math.min(self.shield_damage*params.damage, self:GetStackCount())
self.parent:AddShieldInfo({shield_mod = self, healing = damage, healing_type = "shield"})

self:SetStackCount(self:GetStackCount() - damage)
if self:GetStackCount() <= 0 then
  self:Destroy()
end

return -damage
end


modifier_crystal_maiden_arcane_aura_custom_legendary_clone = class(mod_hidden)
function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

if not IsServer() then return end
self.frozen = false
self.parent:EmitSound("Maiden.Aura_clone_start")
self.ability.legendary_clones[self.parent] = true

self.parent:GenericParticle("particles/units/heroes/hero_lina/lina_supercharge_buff.vpcf", self)

local states = {ACT_DOTA_GENERIC_CHANNEL_1, ACT_DOTA_CAST_ABILITY_1, ACT_DOTA_CAST_ABILITY_2}
self.parent:StartGesture(states[RandomInt(1, #states)])
self.parent:GenericParticle("particles/maiden_shield_active.vpcf")
self:StartIntervalThink(0.15)
end

function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:OnIntervalThink()
if not IsServer() then return end
self.frozen = true
self:StartIntervalThink(-1)
end

function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:GetStatusEffectName()
return "particles/status_fx/crystal_maiden_crystal_clone.vpcf"
end

function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:StatusEffectPriority()
return MODIFIER_PRIORITY_ILLUSION
end

function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:CheckState()
return
{
  [MODIFIER_STATE_FROZEN] = self.frozen,
  [MODIFIER_STATE_STUNNED] = true,
  [MODIFIER_STATE_NO_UNIT_COLLISION] = true,
  [MODIFIER_STATE_UNTARGETABLE_ALLIED] = true, 
}
end

function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:CheckDamage(params)
if not IsServer() then return end
if params.damage <= 0 then return 1 end
if params.inflictor then return 1 end
if params.attacker ~= self.caster then return 1 end

self:Destroy()
return 1
end

function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_HEALTHBAR_PIPS,
  MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PHYSICAL,
  MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PURE,
  MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_MAGICAL,
}
end

function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:GetModifierHealthBarPips() return 1 end
function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:GetAbsoluteNoDamageMagical(params) return self:CheckDamage(params) end
function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:GetAbsoluteNoDamagePhysical(params) return self:CheckDamage(params) end
function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:GetAbsoluteNoDamagePure(params) return self:CheckDamage(params) end


function modifier_crystal_maiden_arcane_aura_custom_legendary_clone:OnDestroy()
if not IsServer() then return end
if self.ended then return end

self.ended = true
self.ability.legendary_clones[self.parent] = nil
self.parent:EmitSound("Maiden.Aura_clone_end")

local radius = self.ability.talents.legendary_radius
local effect_cast = ParticleManager:CreateParticle( "particles/crystal_maiden/aura_legendary_explosion.vpcf", PATTACH_WORLDORIGIN, nil )
ParticleManager:SetParticleControl( effect_cast, 0, self.parent:GetAbsOrigin() )
ParticleManager:SetParticleControl( effect_cast, 1, Vector( radius, duration, radius ) )
ParticleManager:ReleaseParticleIndex( effect_cast )

local first = 1
for _,target in pairs(self.caster:FindTargets(radius, self.parent:GetAbsOrigin())) do
  if not target.crystal_clone then
    target:AddNewModifier(self.caster, self.ability, "modifier_stunned", {duration = (1 - target:GetStatusResistance())*self.ability.talents.legendary_stun})
    self.caster:AddNewModifier(self.caster, self.ability, "modifier_crystal_maiden_arcane_aura_custom_legendary_attacks", {target = target:entindex(), first = first})
    first = 0
  end
end

self.parent:Kill(nil, nil)
self.parent:AddNoDraw()
end


modifier_crystal_maiden_arcane_aura_custom_legendary_attacks = class(mod_hidden)
function modifier_crystal_maiden_arcane_aura_custom_legendary_attacks:GetAttributes() return MODIFIER_ATTRIBUTE_MULTIPLE end
function modifier_crystal_maiden_arcane_aura_custom_legendary_attacks:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end
self.first = table.first
self.target = EntIndexToHScript(table.target)
self:SetStackCount(self.ability.talents.legendary_attacks)

self:OnIntervalThink()
self:StartIntervalThink(0.2)
end

function modifier_crystal_maiden_arcane_aura_custom_legendary_attacks:OnIntervalThink()
if not IsServer() then return end

if IsValid(self.target) and self.target:IsAlive() then
  self.parent:PerformAttack(self.target, true, true, true, true, false, false, true)
  self.ability:DealDamage(self.target)
end

if self.first == 1 then
  self.ability:ProcEffects()
end

self:DecrementStackCount()
if self:GetStackCount() <= 0 then
  self:Destroy()
  return
end

end


modifier_crystal_maiden_arcane_aura_custom_slow = class({})
function modifier_crystal_maiden_arcane_aura_custom_slow:IsHidden() return true end
function modifier_crystal_maiden_arcane_aura_custom_slow:IsPurgable() return true end
function modifier_crystal_maiden_arcane_aura_custom_slow:DeclareFunctions()
return 
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
}
end

function modifier_crystal_maiden_arcane_aura_custom_slow:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end

function modifier_crystal_maiden_arcane_aura_custom_slow:GetStatusEffectName()
return "particles/status_fx/status_effect_frost.vpcf"
end

function modifier_crystal_maiden_arcane_aura_custom_slow:StatusEffectPriority()
return MODIFIER_PRIORITY_NORMAL 
end

function modifier_crystal_maiden_arcane_aura_custom_slow:OnCreated()
self.slow = self:GetAbility().talents.slow_inc
end 



modifier_crystal_maiden_arcane_aura_custom_haste = class(mod_visible)
function modifier_crystal_maiden_arcane_aura_custom_haste:GetTexture() return "buffs/crystal_maiden/arcane_4" end
function modifier_crystal_maiden_arcane_aura_custom_haste:GetEffectName() return "particles/zuus_speed.vpcf" end
function modifier_crystal_maiden_arcane_aura_custom_haste:OnCreated()
self.speed = self:GetAbility().talents.haste_move
end

function modifier_crystal_maiden_arcane_aura_custom_haste:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_crystal_maiden_arcane_aura_custom_haste:GetModifierMoveSpeedBonus_Percentage()
return self.speed
end

function modifier_crystal_maiden_arcane_aura_custom_haste:CheckState()
return
{
  [MODIFIER_STATE_UNSLOWABLE] = true
}
end


modifier_crystal_maiden_arcane_aura_custom_damage = class(mod_visible)
function modifier_crystal_maiden_arcane_aura_custom_damage:GetTexture() return "buffs/crystal_maiden/arcane_3" end
function modifier_crystal_maiden_arcane_aura_custom_damage:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.damage_max
self.damage = self.ability.talents.damage_bonus
if not IsServer() then return end
self:IncrementStackCount()
end

function modifier_crystal_maiden_arcane_aura_custom_damage:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_crystal_maiden_arcane_aura_custom_damage:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE
}
end

function modifier_crystal_maiden_arcane_aura_custom_damage:GetModifierDamageOutgoing_Percentage()
return self.damage*self:GetStackCount()
end




modifier_crystal_maiden_arcane_aura_custom_shard = class(mod_hidden)

function modifier_crystal_maiden_arcane_aura_custom_shard:OnCreated(params)
if not IsServer() then return end

self.parent = self:GetParent()
self.ability = self:GetAbility()

self.parent:EmitSound("Hero_Crystal.CrystalClone.Cast")
self.parent:GenericParticle("particles/units/heroes/hero_crystalmaiden/maiden_crystal_clone_movement.vpcf", self)
self.point = GetGroundPosition(Vector(params.x, params.y, 0), nil)

self.dir = (self.point - self.parent:GetAbsOrigin())
self.dir.z = 0
self.distance = self.dir:Length2D() / self:GetDuration()

if self:ApplyHorizontalMotionController() == false then
  self:Destroy()
end

end

function modifier_crystal_maiden_arcane_aura_custom_shard:OnDestroy()
if not IsServer() then return end
self.parent:InterruptMotionControllers( true )
local dir = self.parent:GetForwardVector()
dir.z = 0
self.parent:SetForwardVector(dir)
self.parent:FaceTowards(self.parent:GetAbsOrigin() + dir*10)

ResolveNPCPositions(self.parent:GetAbsOrigin(), 128)
end

function modifier_crystal_maiden_arcane_aura_custom_shard:UpdateHorizontalMotion( me, dt )
if not IsServer() then return end
local pos = self.parent:GetAbsOrigin()
GridNav:DestroyTreesAroundPoint(pos, 80, false)
self.parent:SetAbsOrigin(GetGroundPosition(pos + self.dir:Normalized() * self.distance * dt,self.parent))
end

function modifier_crystal_maiden_arcane_aura_custom_shard:OnHorizontalMotionInterrupted()
self:Destroy()
end



modifier_crystal_maiden_arcane_aura_custom_shard_unit = class(mod_hidden)
function modifier_crystal_maiden_arcane_aura_custom_shard_unit:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.health = self.ability.clone_health - self.parent:GetMaxHealth()

if not IsServer() then return end
self.ability.legendary_clones[self.parent] = true
self.frostbite = self.caster:FindAbilityByName("crystal_maiden_frostbite_custom")

self.parent:StartGesture(ACT_DOTA_CAST_ABILITY_5)
self.frozen = false

self.parent:CalculateStatBonus(true)
self:StartIntervalThink(0.1)
end

function modifier_crystal_maiden_arcane_aura_custom_shard_unit:OnIntervalThink()
if not IsServer() then return end
self.frozen = true
self:StartIntervalThink(-1)
end

function modifier_crystal_maiden_arcane_aura_custom_shard_unit:GetStatusEffectName()
return "particles/status_fx/crystal_maiden_crystal_clone.vpcf"
end

function modifier_crystal_maiden_arcane_aura_custom_shard_unit:StatusEffectPriority()
return MODIFIER_PRIORITY_ILLUSION
end

function modifier_crystal_maiden_arcane_aura_custom_shard_unit:CheckState()
return
{
  [MODIFIER_STATE_FROZEN] = self.frozen,
  [MODIFIER_STATE_STUNNED] = true,
  [MODIFIER_STATE_NO_UNIT_COLLISION] = true,
  [MODIFIER_STATE_NO_HEALTH_BAR] = true,
  [MODIFIER_STATE_UNTARGETABLE] = true, 
  [MODIFIER_STATE_UNSELECTABLE] = true, 
}
end

function modifier_crystal_maiden_arcane_aura_custom_shard_unit:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_HEALTH_BONUS
}
end

function modifier_crystal_maiden_arcane_aura_custom_shard_unit:GetModifierHealthBonus()
return self.health
end

function modifier_crystal_maiden_arcane_aura_custom_shard_unit:OnDestroy()
if not IsServer() then return end
self.ability.legendary_clones[self.parent] = nil
if self.ended then return end

self.ended = true
local radius = self.ability.frostbite_radius

if self.frostbite and self.frostbite:IsTrained() then
  for _,target in pairs(self.caster:FindTargets(radius, self.parent:GetAbsOrigin())) do
    target:AddNewModifier(self.caster, self.frostbite, "modifier_crystal_maiden_frostbite_custom", { duration = self.ability.frostbite_duration*(1 - target:GetStatusResistance())})
  end
end

local effect_cast = ParticleManager:CreateParticle( "particles/units/heroes/hero_crystalmaiden/maiden_crystal_clone_end.vpcf", PATTACH_WORLDORIGIN, nil )
ParticleManager:SetParticleControl( effect_cast, 0, self.parent:GetAbsOrigin() )
ParticleManager:SetParticleControl( effect_cast, 1, Vector( radius, radius, radius ) )
ParticleManager:ReleaseParticleIndex( effect_cast )
self.parent:EmitSound("Hero_Crystal.CrystalClone.Destroy")
self.parent:Kill(nil, nil)
end
