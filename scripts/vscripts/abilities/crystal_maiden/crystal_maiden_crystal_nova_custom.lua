LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_custom", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_legendary", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_legendary_visual", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_legendary_aura", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_legendary_slide", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_tracker", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_stun", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_stun_cd", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_blink_stack", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_invun", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_crystal_maiden_crystal_nova_heal_reduce", "abilities/crystal_maiden/crystal_maiden_crystal_nova_custom", LUA_MODIFIER_MOTION_NONE )

crystal_maiden_crystal_nova_custom = class({})
crystal_maiden_crystal_nova_custom.talents = {}

function crystal_maiden_crystal_nova_custom:CreateTalent()
self:ToggleAutoCast()
end

function crystal_maiden_crystal_nova_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end

PrecacheResource( "particle", "particles/econ/events/winter_major_2016/blink_dagger_start_wm.vpcf", context )
PrecacheResource( "particle", "particles/econ/events/winter_major_2016/blink_dagger_wm_end.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_crystalmaiden/maiden_crystal_nova.vpcf", context )
PrecacheResource( "particle", "particles/zuus_heal.vpcf", context )
PrecacheResource( "particle", "particles/maiden_ice_rink.vpcf", context )
PrecacheResource( "particle", "particles/maiden_rink_glow.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/drow/drow_arcana/drow_arcana_rare_run_slide.vpcf", context )

dota1x6:PrecacheShopItems("npc_dota_hero_crystal_maiden", context)
end

function crystal_maiden_crystal_nova_custom:UpdateTalents()
local caster = self:GetCaster()

if not self.init then
  self.init = true

  self.talents =
  {
    damage_inc = 0,

    cd_inc = 0,

    move_speed = 0,
    cast_range = 0,

    has_reduce = 0,
    reduce_timer = caster:GetTalentValue("modifier_maiden_hero_4", "timer", true),
    reduce_duration = caster:GetTalentValue("modifier_maiden_hero_4", "duration", true),
    reduce_max = caster:GetTalentValue("modifier_maiden_hero_4", "max", true),
    reduce_damage = 0,
    reduce_heal = 0,

    has_auto = 0,
    auto_heal = 0,
    auto_damage = 0,
    auto_chance = caster:GetTalentValue("modifier_maiden_crystal_3", "chance", true),
    auto_radius = caster:GetTalentValue("modifier_maiden_crystal_3", "radius", true),
    auto_duration = caster:GetTalentValue("modifier_maiden_crystal_3", "duration", true),

    has_blink = 0,
    blink_attacks = caster:GetTalentValue("modifier_maiden_crystal_4", "attacks", true),
    blink_invun = caster:GetTalentValue("modifier_maiden_crystal_4", "invun", true),
    blink_duration = caster:GetTalentValue("modifier_maiden_crystal_4", "duration", true),

    has_stun = 0,
    radius_inc = 0,
    cast_inc = 0,
    stun_duration = caster:GetTalentValue("modifier_maiden_hero_5", "stun", true),
    stun_cd = caster:GetTalentValue("modifier_maiden_hero_5", "talent_cd", true),
  }
end

if caster:HasTalent("modifier_maiden_crystal_1") then
  self.talents.damage_inc = caster:GetTalentValue("modifier_maiden_crystal_1", "damage")/100
end

if caster:HasTalent("modifier_maiden_crystal_2") then
  self.talents.cd_inc = caster:GetTalentValue("modifier_maiden_crystal_2", "cd")
end

if caster:HasTalent("modifier_maiden_hero_1") then
  self.talents.move_speed = caster:GetTalentValue("modifier_maiden_hero_1", "move_speed")
  self.talents.cast_range = caster:GetTalentValue("modifier_maiden_hero_1", "cast_range")
end

if caster:HasTalent("modifier_maiden_hero_4") then
  self.talents.has_reduce = 1
  self.talents.reduce_damage = caster:GetTalentValue("modifier_maiden_hero_4", "damage_reduce")
  self.talents.reduce_heal = caster:GetTalentValue("modifier_maiden_hero_4", "heal_reduce")
end

if caster:HasTalent("modifier_maiden_crystal_3") then
  self.talents.has_auto = 1
  self.talents.auto_heal = caster:GetTalentValue("modifier_maiden_crystal_3", "heal")/100
  self.talents.auto_damage = caster:GetTalentValue("modifier_maiden_crystal_3", "damage")/100
  caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_maiden_crystal_4") then
  self.talents.has_blink = 1
  caster:AddAttackStartEvent_out(self.tracker, true)
  self.tracker:UpdateUI()
end

if caster:HasTalent("modifier_maiden_hero_5") then
  self.talents.has_stun = 1
  self.talents.radius_inc = caster:GetTalentValue("modifier_maiden_hero_5", "radius")
  self.talents.cast_inc = caster:GetTalentValue("modifier_maiden_hero_5", "cast")
end

end


function crystal_maiden_crystal_nova_custom:GetAbilityTextureName()
local caster = self:GetCaster()
if caster:HasCMPersona() then
 return "crystal_maiden_crystal_nova_persona"
end
if caster:HasModifier("modifier_crystal_maiden_cownofice_custom") then
  return "crystal_maiden_crystal_nova_icecowl"
end
return "crystal_maiden_crystal_nova"
end

function crystal_maiden_crystal_nova_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_crystal_maiden_crystal_nova_tracker"
end

function crystal_maiden_crystal_nova_custom:GetBehavior()
local bonus = 0
if self.talents.has_blink == 1 then
  bonus = DOTA_ABILITY_BEHAVIOR_AUTOCAST
end
return DOTA_ABILITY_BEHAVIOR_POINT + DOTA_ABILITY_BEHAVIOR_AOE + bonus
end

function crystal_maiden_crystal_nova_custom:GetCooldown(iLevel)
return self.BaseClass.GetCooldown(self, iLevel) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function crystal_maiden_crystal_nova_custom:GetCastPoint()
return self.BaseClass.GetCastPoint(self) + (self.talents.cast_inc and self.talents.cast_inc or 0)
end

function crystal_maiden_crystal_nova_custom:GetRadius()
return (self.radius and self.radius or 0) + (self.talents.radius_inc and self.talents.radius_inc or 0)
end

function crystal_maiden_crystal_nova_custom:GetAOERadius()
return self:GetRadius()
end

function crystal_maiden_crystal_nova_custom:OnSpellStart(new_target, single_target)
local caster = self:GetCaster()
local point = self:GetCursorPosition()
local damage_ability = nil
local radius = self:GetRadius()
local damage = self.nova_damage + caster:GetIntellect(false)*self.talents.damage_inc
local duration = self.duration
local more_targets = nil
local aura = caster:FindAbilityByName("crystal_maiden_arcane_aura_custom")

if new_target then
  damage_ability = "modifier_maiden_crystal_3"
  point = new_target:GetAbsOrigin()
  radius = self.talents.auto_radius
  duration = self.talents.auto_duration
  damage = damage*self.talents.auto_damage
else
  local vision_radius = 900
  local vision_duration = self.vision_duration
  AddFOWViewer( caster:GetTeamNumber(), point, vision_radius, vision_duration, true )

  local mod = caster:FindModifierByName("modifier_crystal_maiden_crystal_nova_blink_stack")
  if mod then
    if mod:GetStackCount() >= self.talents.blink_attacks and self:GetAutoCastState() and not caster:IsRooted() and not caster:IsLeashed() then
      EmitSoundOnLocationWithCaster(caster:GetAbsOrigin(), "DOTA_Item.Arcane_Blink.Activate", caster)

      self:PlayEffect(caster:GetAbsOrigin(), radius, duration)
      more_targets = caster:FindTargets(radius)
      if aura then
        aura:SearchClones(radius, caster:GetAbsOrigin())
      end 

      local effect_end = ParticleManager:CreateParticle( "particles/econ/events/winter_major_2016/blink_dagger_start_wm.vpcf", PATTACH_WORLDORIGIN, nil )
      ParticleManager:SetParticleControl( effect_end, 0, caster:GetAbsOrigin() )
      ParticleManager:ReleaseParticleIndex( effect_end )

      FindClearSpaceForUnit(caster, point, true)

      local effect_end = ParticleManager:CreateParticle( "particles/econ/events/winter_major_2016/blink_dagger_wm_end.vpcf", PATTACH_WORLDORIGIN, nil )
      ParticleManager:SetParticleControl( effect_end, 0, caster:GetAbsOrigin() )
      ParticleManager:ReleaseParticleIndex( effect_end )

      caster:EmitSound("Puck.Rift_Legendary")
      caster:AddNewModifier(caster, self, "modifier_crystal_maiden_crystal_nova_invun", {duration = self.talents.blink_invun})
    end
    mod:Destroy() 
  end
end

local targets = caster:FindTargets(radius, point)
if more_targets then
  for _,aoe_target in pairs(more_targets) do
    table.insert(targets, aoe_target)
  end
end

if aura and not new_target then
  aura:SearchClones(radius, point)
end 

local stunned = false
local damage_count = 0
local damageTable = {attacker = caster, damage_type = DAMAGE_TYPE_MAGICAL, ability = self, }
local attacked_targets = {}

for _,enemy in pairs(targets) do
  if not attacked_targets[enemy] and (not single_target or not new_target or enemy == new_target) then
    damageTable.victim = enemy
    attacked_targets[enemy] = true

    local deal_damage = damage
    if enemy:IsCreep() then 
      deal_damage = deal_damage * (1 + self.creeps_damage)
    end
    damageTable.damage = deal_damage

    if self.talents.has_stun == 1 and not enemy:HasModifier("modifier_crystal_maiden_crystal_nova_stun_cd") and not enemy:IsDebuffImmune() and not new_target then 
      stunned = true
      enemy:AddNewModifier(caster, self, "modifier_crystal_maiden_crystal_nova_stun", {duration = (1 - enemy:GetStatusResistance())*self.talents.stun_duration})
      enemy:AddNewModifier(caster, self, "modifier_crystal_maiden_crystal_nova_stun_cd", {duration = self.talents.stun_cd})
    end

    local real_damage = DoDamage(damageTable, damage_ability)
    if self.talents.has_auto == 1 then
      local result = caster:CanLifesteal(enemy)
      if result then
        damage_count = damage_count + real_damage*result
      end
    end
    enemy:AddNewModifier( caster, self, "modifier_crystal_maiden_crystal_nova_custom", { duration = duration } )

    if not new_target then
      self:ApplyReduce(enemy)
    end
  end
end

if damage_count > 0 then
  caster:GenericHeal(damage_count*self.talents.auto_heal, self, true, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_maiden_crystal_3")
end

if stunned == true then 
  EmitSoundOnLocationWithCaster(point, "Maiden.Frostbite_stun", caster)
end 

local copy = FindUnitsInRadius(caster:GetTeamNumber(), point, nil, radius, DOTA_UNIT_TARGET_TEAM_FRIENDLY, DOTA_UNIT_TARGET_HERO + DOTA_UNIT_TARGET_BASIC, DOTA_UNIT_TARGET_FLAG_INVULNERABLE, 0, false )

for _,unit in pairs(copy) do 
  if unit:HasModifier("modifier_crystal_maiden_crystal_clone_statue") then 
    damageTable.victim = unit
    damageTable.damage = damage
    DoDamage(damageTable)
  end 
end 

self:PlayEffect(point, radius, duration, new_target)
end

function crystal_maiden_crystal_nova_custom:PlayEffect(point, radius, duration, auto)
local caster = self:GetCaster()

local particle_cast = "particles/units/heroes/hero_crystalmaiden/maiden_crystal_nova.vpcf"
local sound_cast = "Hero_Crystal.CrystalNova"
local speed = auto and 200 or 1000

if not auto then
  if caster:HasCMPersona() then
    particle_cast = "particles/units/heroes/hero_crystalmaiden_persona/cm_persona_nova.vpcf"
  elseif caster:HasModifier("modifier_crystal_maiden_cownofice_custom") then
    sound_cast = "Hero_Crystal.CrystalNova.Yulsaria"
    particle_cast = "particles/econ/items/crystal_maiden/crystal_maiden_cowl_of_ice/maiden_crystal_nova_cowlofice.vpcf"
  end
end

local effect_cast = ParticleManager:CreateParticle( particle_cast, PATTACH_WORLDORIGIN, nil )
ParticleManager:SetParticleControl( effect_cast, 0, point )
ParticleManager:SetParticleControl( effect_cast, 1, Vector( radius, 2, speed) )

Timers:CreateTimer(2, function()
  ParticleManager:DestroyParticle(effect_cast, false)
  ParticleManager:ReleaseParticleIndex( effect_cast )
end)

EmitSoundOnLocationWithCaster( point, sound_cast, caster)
end

function crystal_maiden_crystal_nova_custom:ApplyReduce(target, timer)
if not IsServer() then return end
if self.talents.has_reduce == 0 then return end
target:AddNewModifier(self:GetCaster(), self, "modifier_crystal_maiden_crystal_nova_heal_reduce", {duration = self.talents.reduce_duration, timer = timer})
end

modifier_crystal_maiden_crystal_nova_tracker = class(mod_hidden)

function modifier_crystal_maiden_crystal_nova_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.legendary_ability = self.parent:FindAbilityByName("crystal_maiden_crystal_nova_custom_legendary")
if self.legendary_ability then
  self.legendary_ability:UpdateTalents()
end

self.ability.radius = self.ability:GetSpecialValueFor("radius")
self.ability.movespeed_slow = self.ability:GetSpecialValueFor("movespeed_slow")
self.ability.attackspeed_slow = self.ability:GetSpecialValueFor("attackspeed_slow")
self.ability.nova_damage = self.ability:GetSpecialValueFor("nova_damage")   
self.ability.duration = self.ability:GetSpecialValueFor("duration")        
self.ability.vision_duration = self.ability:GetSpecialValueFor("vision_duration")   
self.ability.creeps_damage = self.ability:GetSpecialValueFor("creeps_damage")/100
end

function modifier_crystal_maiden_crystal_nova_tracker:OnRefresh()
self.ability.movespeed_slow = self.ability:GetSpecialValueFor("movespeed_slow")
self.ability.attackspeed_slow = self.ability:GetSpecialValueFor("attackspeed_slow")
self.ability.nova_damage = self.ability:GetSpecialValueFor("nova_damage") 
end

function modifier_crystal_maiden_crystal_nova_tracker:UpdateUI()
if not IsServer() then return end
if self.ability.talents.has_blink == 0 then return end

local mod = self.parent:FindModifierByName("modifier_crystal_maiden_crystal_nova_blink_stack")
local max = self.ability.talents.blink_attacks
local stack = 0
local active = 0
local zero = nil
local override_stack = nil

if mod then
  stack = mod:GetStackCount()
  active = 1
end

if self.ability:GetCooldownTimeRemaining() > 0 then
  override_stack = self.ability:GetCooldownTimeRemaining()
  zero = 1
  self:StartIntervalThink(0.1)
else
  self:StartIntervalThink(-1)
end

self.parent:UpdateUIlong({max = max, stack = stack, override_stack = override_stack, active = 1, use_zero = zero, style = "MaidenNova"})
end

function modifier_crystal_maiden_crystal_nova_tracker:OnIntervalThink()
if not IsServer() then return end
self:UpdateUI()
end

function modifier_crystal_maiden_crystal_nova_tracker:AttackStartEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
if not params.target:IsUnit() then return end
if self.ability.talents.has_blink == 0 then return end
if self.ability:GetCooldownTimeRemaining() > 0 then return end
if params.no_attack_cooldown then return end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_crystal_nova_blink_stack", {duration = self.ability.talents.blink_duration})
end

function modifier_crystal_maiden_crystal_nova_tracker:AttackEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
local target = params.target

if not target:IsUnit() then return end

if self.ability.talents.has_auto == 1 and RollPseudoRandomPercentage(self.ability.talents.auto_chance, 5438, self.parent) then
  self.ability:OnSpellStart(target, params.no_attack_cooldown)
end

end

function modifier_crystal_maiden_crystal_nova_tracker:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_CAST_RANGE_BONUS_STACKING,
  MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT
}
end

function modifier_crystal_maiden_crystal_nova_tracker:GetModifierCastRangeBonusStacking()
return self.ability.talents.cast_range
end

function modifier_crystal_maiden_crystal_nova_tracker:GetModifierMoveSpeedBonus_Constant()
return self.ability.talents.move_speed
end


modifier_crystal_maiden_crystal_nova_custom = class({})
function modifier_crystal_maiden_crystal_nova_custom:IsHidden() return false end
function modifier_crystal_maiden_crystal_nova_custom:IsPurgable() return true end
function modifier_crystal_maiden_crystal_nova_custom:OnCreated( kv )
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.as_slow = self.ability.attackspeed_slow
self.ms_slow = self.ability.movespeed_slow  

if not IsServer() then return end

self.interval = 0.2
if self.caster:GetQuest() == "Maiden.Quest_5" and self.parent:IsRealHero() and not self.caster:QuestCompleted() then 
  self:StartIntervalThink(self.interval)
end

end

function modifier_crystal_maiden_crystal_nova_custom:OnIntervalThink()
if not IsServer() then return end
self.caster:UpdateQuest(self.interval)
end

function modifier_crystal_maiden_crystal_nova_custom:DeclareFunctions()
return 
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
  MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT,
}
end

function modifier_crystal_maiden_crystal_nova_custom:GetModifierMoveSpeedBonus_Percentage()
return self.ms_slow
end

function modifier_crystal_maiden_crystal_nova_custom:GetModifierAttackSpeedBonus_Constant()
return self.as_slow
end

function modifier_crystal_maiden_crystal_nova_custom:GetStatusEffectName()
return "particles/status_fx/status_effect_frost.vpcf"
end

function modifier_crystal_maiden_crystal_nova_custom:StatusEffectPriority()
return MODIFIER_PRIORITY_NORMAL 
end




crystal_maiden_crystal_nova_custom_legendary = class({})
crystal_maiden_crystal_nova_custom_legendary.talents = {}

function crystal_maiden_crystal_nova_custom_legendary:CreateTalent()
self:SetHidden(false)
end

function crystal_maiden_crystal_nova_custom_legendary:UpdateTalents()
local caster = self:GetCaster()

if caster:HasTalent("modifier_maiden_crystal_7") and not self.init then
  self.init = true
  if IsServer() and not self:IsTrained() then
    self:SetLevel(1)
  end
  self.talents.radius = caster:GetTalentValue("modifier_maiden_crystal_7", "radius", true)
  self.talents.duration = caster:GetTalentValue("modifier_maiden_crystal_7", "duration", true)
  self.talents.cd = caster:GetTalentValue("modifier_maiden_crystal_7", "talent_cd", true)
  self.talents.attack_range = caster:GetTalentValue("modifier_maiden_crystal_7", "attack_range", true)
  self.talents.speed = caster:GetTalentValue("modifier_maiden_crystal_7", "speed", true)/100
end

end

function crystal_maiden_crystal_nova_custom_legendary:GetAOERadius()
return (self.talents.radius and self.talents.radius) or 0
end

function crystal_maiden_crystal_nova_custom_legendary:GetCooldown(iLevel)
return (self.talents.cd and self.talents.cd) or 0
end

function crystal_maiden_crystal_nova_custom_legendary:OnSpellStart()
local caster = self:GetCaster()
local point = self:GetCursorPosition()
local duration = self.talents.duration

CreateModifierThinker(caster, self, "modifier_crystal_maiden_crystal_nova_legendary", {duration = duration}, point, caster:GetTeamNumber(), false)
CreateModifierThinker(caster, self, "modifier_crystal_maiden_crystal_nova_legendary_slide", {duration = duration}, point, caster:GetTeamNumber(), false)
caster:EmitSound("Maiden.Crystal_rink_cast")
end


modifier_crystal_maiden_crystal_nova_legendary = class(mod_hidden)
function modifier_crystal_maiden_crystal_nova_legendary:OnCreated(table)
if not IsServer() then return end
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()
self.ability:EndCd()

self.radius = self.ability.talents.radius
self.duration =  self.ability.talents.duration

self.parent:EmitSound("Maiden.Crystal_rink_loop")
AddFOWViewer(self.parent:GetTeamNumber(), self.parent:GetAbsOrigin(), self.radius, self:GetRemainingTime(), false)

self.effect_cast = ParticleManager:CreateParticle("particles/maiden_ice_rink.vpcf", PATTACH_WORLDORIGIN, nil )
ParticleManager:SetParticleControl( self.effect_cast, 0, self.parent:GetAbsOrigin() )
ParticleManager:SetParticleControl( self.effect_cast, 1, Vector(self.radius*1.05, self.radius*1.05, self.radius*1.05 ) )
ParticleManager:SetParticleControl( self.effect_cast, 2, Vector(self.duration, 0, 0) )
self:AddParticle( self.effect_cast, false, false, -1, false, false )

self.particle = ParticleManager:CreateParticle("particles/maiden_rink_glow.vpcf", PATTACH_WORLDORIGIN, nil)
ParticleManager:SetParticleControl(self.particle, 0, self.parent:GetAbsOrigin())
ParticleManager:SetParticleControl(self.particle, 1, Vector(self.duration + 0.5, self.radius, 0))
self:AddParticle( self.particle, false, false, -1, false, false )
end

function modifier_crystal_maiden_crystal_nova_legendary:OnDestroy()
if not IsServer() then return end
self.ability:StartCd()
self.parent:StopSound("Maiden.Crystal_rink_loop")
self.parent:EmitSound("Lich.Spire_destroy")
end

function modifier_crystal_maiden_crystal_nova_legendary:IsAura() return true end
function modifier_crystal_maiden_crystal_nova_legendary:GetAuraDuration() return 0 end
function modifier_crystal_maiden_crystal_nova_legendary:GetAuraRadius() return self.radius end
function modifier_crystal_maiden_crystal_nova_legendary:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_BOTH end
function modifier_crystal_maiden_crystal_nova_legendary:GetAuraSearchType() return DOTA_UNIT_TARGET_HERO + DOTA_UNIT_TARGET_BASIC end
function modifier_crystal_maiden_crystal_nova_legendary:GetAuraSearchFlags() return DOTA_UNIT_TARGET_FLAG_INVULNERABLE end
function modifier_crystal_maiden_crystal_nova_legendary:GetModifierAura() return "modifier_crystal_maiden_crystal_nova_legendary_aura" end
function modifier_crystal_maiden_crystal_nova_legendary:GetAuraEntityReject(hEntity)
if hEntity:IsInvulnerable() and hEntity ~= self.caster then return true end
return not hEntity:IsUnit() or (hEntity:GetTeamNumber() == self.caster:GetTeamNumber() and hEntity ~= self.caster)
end



modifier_crystal_maiden_crystal_nova_legendary_aura = class(mod_hidden)
function modifier_crystal_maiden_crystal_nova_legendary_aura:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

if not IsServer() then return end
self.attack_range = self.ability.talents.attack_range
self.speed = 1 - self.ability.talents.speed

self.parent:MoveToPosition(self.parent:GetAbsOrigin() + self.parent:GetForwardVector())

self.parent:RemoveModifierByName("modifier_crystal_maiden_crystal_nova_legendary_visual")
self.parent:AddNewModifier(self.parent, self.ability, "modifier_crystal_maiden_crystal_nova_legendary_visual", {duration = 2})

if self.caster ~= self.parent then return end
self.nova_ability = self.parent:FindAbilityByName("crystal_maiden_crystal_nova_custom")
self:StartIntervalThink(0.1)
end

function modifier_crystal_maiden_crystal_nova_legendary_aura:OnIntervalThink()
if not IsServer() then return end

local radius = self.parent:Script_GetAttackRange() + self.attack_range
local targets = self.caster:FindTargets(radius)
local hit_type = 1
for _,target in pairs(targets) do 
  self.caster:PerformAttack(target, true, true, true, false, true, false, false)
  if target:IsRealHero() then
    hit_type = 2
  end
end

if #targets > 0 then
  local mod = self.parent:FindModifierByName("modifier_crystal_maiden_arcane_aura_custom_buff")
  if mod then
    mod:DecrementStackCount()
    mod:GetAbility():ProcEffects(hit_type)
    if mod:GetStackCount() <= 0 then 
      mod:Destroy()
    end  
  end

  if self.nova_ability.talents.has_blink == 1 and self.nova_ability:GetCooldownTimeRemaining() <= 0 then
    self.parent:AddNewModifier(self.parent, self.nova_ability, "modifier_crystal_maiden_crystal_nova_blink_stack", {duration = self.nova_ability.talents.blink_duration})
  end
end

self:StartIntervalThink((1/self.caster:GetAttacksPerSecond(true))*self.speed)
end

function modifier_crystal_maiden_crystal_nova_legendary_aura:CheckState()
if self.caster:GetTeamNumber() == self.parent:GetTeamNumber() then
  return
  {
    [MODIFIER_STATE_DISARMED] = true
  }
end
return
{
  [MODIFIER_STATE_TETHERED] = true
}
end


modifier_crystal_maiden_crystal_nova_legendary_visual = class(mod_hidden)
function modifier_crystal_maiden_crystal_nova_legendary_visual:OnCreated()
self.parent = self:GetParent()

if not IsServer() then return end
self.parent:EmitSound("Maiden.Crystal_rink_slide")
self.parent:GenericParticle("particles/econ/items/drow/drow_arcana/drow_arcana_rare_run_slide.vpcf")
end

function modifier_crystal_maiden_crystal_nova_legendary_visual:OnDestroy()
if not IsServer() then return end

if self.parent:HasModifier("modifier_crystal_maiden_crystal_nova_legendary_aura") then
  self.parent:AddNewModifier(self.parent, self:GetAbility(), self:GetName(), {duration = 2})
end

end



modifier_crystal_maiden_crystal_nova_legendary_slide = class({})

function modifier_crystal_maiden_crystal_nova_legendary_slide:OnCreated(table)
if not IsServer() then return end
self.ability = self:GetAbility()
self.caster = self:GetCaster()
self.radius = self.ability.talents.radius
end

function modifier_crystal_maiden_crystal_nova_legendary_slide:IsAura() return true end
function modifier_crystal_maiden_crystal_nova_legendary_slide:GetAuraDuration() return 0 end
function modifier_crystal_maiden_crystal_nova_legendary_slide:GetAuraRadius() return self.radius end
function modifier_crystal_maiden_crystal_nova_legendary_slide:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_BOTH end
function modifier_crystal_maiden_crystal_nova_legendary_slide:GetAuraSearchType() return DOTA_UNIT_TARGET_HERO + DOTA_UNIT_TARGET_BASIC end
function modifier_crystal_maiden_crystal_nova_legendary_slide:GetAuraSearchFlags() return DOTA_UNIT_TARGET_FLAG_INVULNERABLE end
function modifier_crystal_maiden_crystal_nova_legendary_slide:GetModifierAura() return "modifier_ice_slide" end


function modifier_crystal_maiden_crystal_nova_legendary_slide:GetAuraEntityReject(hEntity)
local is_friend = self.caster:GetTeamNumber() == hEntity:GetTeamNumber()

if not hEntity:IsUnit() then return true end
if (is_friend and self.caster ~= hEntity) then return true end
if not is_friend and hEntity:IsRooted() then return true end
if is_friend and not self.caster:HasScepter() and self.caster:HasModifier("modifier_crystal_maiden_freezing_field_custom") then return true end
if not is_friend and hEntity:IsDebuffImmune() then return true end
if hEntity:HasModifier("modifier_crystal_maiden_crystal_nova_stun") then return true end
if hEntity:IsInvulnerable() and not is_friend then return true end

return false
end



modifier_crystal_maiden_crystal_nova_stun = class(mod_hidden)
function modifier_crystal_maiden_crystal_nova_stun:IsStunDebuff() return true end
function modifier_crystal_maiden_crystal_nova_stun:IsPurgeException() return true end
function modifier_crystal_maiden_crystal_nova_stun:GetStatusEffectName()
return "particles/status_fx/status_effect_frost.vpcf"
end

function modifier_crystal_maiden_crystal_nova_stun:StatusEffectPriority()
return MODIFIER_PRIORITY_NORMAL 
end


function modifier_crystal_maiden_crystal_nova_stun:CheckState()
return
{
  [MODIFIER_STATE_FROZEN] = true,
  [MODIFIER_STATE_STUNNED] = true
}
end

modifier_crystal_maiden_crystal_nova_stun_cd = class(mod_hidden)
function modifier_crystal_maiden_crystal_nova_stun_cd:RemoveOnDeath() return false end
function modifier_crystal_maiden_crystal_nova_stun_cd:OnCreated()
self.RemoveForDuel = true
end


modifier_crystal_maiden_crystal_nova_blink_stack = class(mod_hidden)
function modifier_crystal_maiden_crystal_nova_blink_stack:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.attacks = self.ability.talents.blink_attacks

if not IsServer() then return end
self.mod = self.parent:FindModifierByName("modifier_crystal_maiden_crystal_nova_tracker")
self:SetStackCount(1)
end

function modifier_crystal_maiden_crystal_nova_blink_stack:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.attacks then return end
self:IncrementStackCount()
end

function modifier_crystal_maiden_crystal_nova_blink_stack:OnStackCountChanged(iStackCount)
if not IsServer() then return end
if not self.mod then return end
self.mod:UpdateUI()
end

function modifier_crystal_maiden_crystal_nova_blink_stack:OnDestroy()
if not IsServer() then return end
if not self.mod then return end
self.mod:UpdateUI()
end



modifier_crystal_maiden_crystal_nova_invun = class(mod_hidden)
function modifier_crystal_maiden_crystal_nova_invun:CheckState()
return
{
  [MODIFIER_STATE_INVULNERABLE] = true,
  [MODIFIER_STATE_NO_HEALTH_BAR] = true,
}
end

function modifier_crystal_maiden_crystal_nova_invun:GetStatusEffectName()
return "particles/econ/items/effigies/status_fx_effigies/status_effect_effigy_frosty_dire.vpcf"
end

function modifier_crystal_maiden_crystal_nova_invun:StatusEffectPriority()
return MODIFIER_PRIORITY_SUPER_ULTRA 
end




modifier_crystal_maiden_crystal_nova_heal_reduce = class(mod_visible)
function modifier_crystal_maiden_crystal_nova_heal_reduce:GetTexture() return "buffs/crystal_maiden/hero_4" end
function modifier_crystal_maiden_crystal_nova_heal_reduce:OnCreated( table )
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.max = self.ability.talents.reduce_max
self.damage_reduce = self.ability.talents.reduce_damage/self.max
self.heal_reduce = self.ability.talents.reduce_heal/self.max
self.timer = self.ability.talents.reduce_timer
self.count = 0
if not IsServer() then return end
self:AddStack(table)
end

function modifier_crystal_maiden_crystal_nova_heal_reduce:OnRefresh(table)
if not IsServer() then return end
self:AddStack(table)
end

function modifier_crystal_maiden_crystal_nova_heal_reduce:AddStack(table)
if not IsServer() then return end

if table.timer then
  self.count = self.count + table.timer
  if self.count < self.timer then return end
  self.count = 0
end

if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_crystal_maiden_crystal_nova_heal_reduce:DeclareFunctions()
return 
{
  MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET,
  MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
  MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
}
end

function modifier_crystal_maiden_crystal_nova_heal_reduce:GetModifierLifestealRegenAmplify_Percentage() 
return self.heal_reduce*self:GetStackCount()
end

function modifier_crystal_maiden_crystal_nova_heal_reduce:GetModifierHealAmplify_PercentageTarget()
return self.heal_reduce*self:GetStackCount()
end

function modifier_crystal_maiden_crystal_nova_heal_reduce:GetModifierHPRegenAmplify_Percentage() 
return self.heal_reduce*self:GetStackCount()
end

function modifier_crystal_maiden_crystal_nova_heal_reduce:GetModifierDamageOutgoing_Percentage()
return self.damage_reduce*self:GetStackCount()
end

function modifier_crystal_maiden_crystal_nova_heal_reduce:GetModifierSpellAmplify_Percentage() 
return self.damage_reduce*self:GetStackCount()
end