LinkLuaModifier( "modifier_centaur_hoof_stomp_custom_prepair", "abilities/centaur/centaur_hoof_stomp_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_hoof_stomp_custom_charge", "abilities/centaur/centaur_hoof_stomp_custom", LUA_MODIFIER_MOTION_HORIZONTAL )
LinkLuaModifier( "modifier_centaur_hoof_stomp_custom_charge_target", "abilities/centaur/centaur_hoof_stomp_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_hoof_stomp_custom_legendary", "abilities/centaur/centaur_hoof_stomp_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_hoof_stomp_custom_legendary_damage", "abilities/centaur/centaur_hoof_stomp_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_hoof_stomp_custom_tracker", "abilities/centaur/centaur_hoof_stomp_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_hoof_stomp_custom_damage_reduce", "abilities/centaur/centaur_hoof_stomp_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_hoof_stomp_custom_spell_damage", "abilities/centaur/centaur_hoof_stomp_custom", LUA_MODIFIER_MOTION_NONE )

centaur_hoof_stomp_custom = class({})
centaur_hoof_stomp_custom.talents = {}

function centaur_hoof_stomp_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_centaur/centaur_warstomp.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stomp_charge.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stomp_attack.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_centaur/centaur_shard_buff_strength_counter_stack.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bloodseeker/bloodseeker_bloodbath.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_phantom_assassin/phantom_assassin_crit_impact.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stomp_crit.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stomp_crit_hit.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/sven/sven_ti7_sword/sven_ti7_sword_spell_great_cleave_gods_strength.vpcf", context )
end

function centaur_hoof_stomp_custom:UpdateTalents()
local caster = self:GetCaster()

if not self.init then
  self.talents =
  {
    damage_inc = 0,
    stun_inc = 0,

    cast_inc = 0,
    cd_inc = 0,

    has_reduce = 0,
    reduce_duration = caster:GetTalentValue("modifier_centaur_hero_1", "duration", true),
    damage_reduce = 0,
    heal_reduce = 0,

    has_stack = 0,
    spell_lifesteal = 0,
    stack_damage = 0,
    stack_max = caster:GetTalentValue("modifier_centaur_stomp_3", "max", true),
    heal_creeps = caster:GetTalentValue("modifier_centaur_stomp_3", "creeps", true),
    stack_legendary = caster:GetTalentValue("modifier_centaur_stomp_3", "stack_legendary", true),

    has_cdr = 0,
    cdr_bonus = 0,
    mana_bonus = 0,
    cdr_items = caster:GetTalentValue("modifier_centaur_stomp_4", "cd_items", true),
    cdr_distance = caster:GetTalentValue("modifier_centaur_stomp_4", "distance", true),
    cdr_radius = caster:GetTalentValue("modifier_centaur_stomp_4", "radius", true),

    has_charge = 0,
    charge_distance = caster:GetTalentValue("modifier_centaur_hero_5", "distance", true),
    charge_radius = caster:GetTalentValue("modifier_centaur_hero_5", "hit_radius", true),
    charge_speed = caster:GetTalentValue("modifier_centaur_hero_5", "speed", true),
    radius_inc = caster:GetTalentValue("modifier_centaur_hero_5", "radius", true),

    has_legendary = 0,
    legendary_duration = caster:GetTalentValue("modifier_centaur_stomp_7", "duration", true),
    legendary_distance = caster:GetTalentValue("modifier_centaur_stomp_7", "distance", true),
    legendary_max = caster:GetTalentValue("modifier_centaur_stomp_7", "max", true),
    legendary_effect_duration = caster:GetTalentValue("modifier_centaur_stomp_7", "effect_duration", true),
    legendary_resist = caster:GetTalentValue("modifier_centaur_stomp_7", "resist", true),
    legendary_damage = caster:GetTalentValue("modifier_centaur_stomp_7", "damage", true)/100,
    legendary_stun = caster:GetTalentValue("modifier_centaur_stomp_7", "stun", true),
    legendary_cast = caster:GetTalentValue("modifier_centaur_stomp_7", "cast", true),
  }
end

if caster:HasTalent("modifier_centaur_stomp_1") then
  self.talents.damage_inc = caster:GetTalentValue("modifier_centaur_stomp_1", "damage")
  self.talents.stun_inc = caster:GetTalentValue("modifier_centaur_stomp_1", "stun")
end

if caster:HasTalent("modifier_centaur_stomp_2") then
  self.talents.cd_inc = caster:GetTalentValue("modifier_centaur_stomp_2", "cd")
  self.talents.cast_inc = caster:GetTalentValue("modifier_centaur_stomp_2", "cast")
end

if caster:HasTalent("modifier_centaur_hero_1") then
  self.talents.has_reduce = 1
  self.talents.damage_reduce = caster:GetTalentValue("modifier_centaur_hero_1", "damage_reduce")
  self.talents.heal_reduce = caster:GetTalentValue("modifier_centaur_hero_1", "heal_reduce")
end

if caster:HasTalent("modifier_centaur_stomp_3") then
  self.talents.has_stack = 1
  self.talents.stack_damage = caster:GetTalentValue("modifier_centaur_stomp_3", "damage")/self.talents.stack_max
  self.talents.spell_lifesteal = caster:GetTalentValue("modifier_centaur_stomp_3", "heal")/100
  caster:AddDamageEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_centaur_stomp_4") then
  self.talents.has_cdr = 1
  self.talents.cdr_mana = caster:GetTalentValue("modifier_centaur_stomp_4", "mana")
  self.talents.cdr_bonus = caster:GetTalentValue("modifier_centaur_stomp_4", "cdr")
end

if caster:HasTalent("modifier_centaur_hero_5") then
  self.talents.has_charge = 1
end

if caster:HasTalent("modifier_centaur_stomp_7") then
  self.talents.has_legendary = 1
end

end

function centaur_hoof_stomp_custom:GetAbilityTextureName()
local caster = self:GetCaster()
if caster:HasModifier("modifier_centaur_immortal_custom_2") or caster:HasModifier("modifier_centaur_immortal_custom_4") then
  return "centaur/immortal/centaur_hoof_stomp"
elseif caster:HasModifier("modifier_centaur_immortal_custom_3") then
  return "centaur/immortal_gold/centaur_hoof_stomp"
end
return "centaur_hoof_stomp"
end

function centaur_hoof_stomp_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_centaur_hoof_stomp_custom_tracker"
end

function centaur_hoof_stomp_custom:GetBehavior()
local caster = self:GetCaster()
if self.talents.has_charge == 1 and not caster:HasModifier("modifier_centaur_hoof_stomp_custom_legendary") then
  return DOTA_ABILITY_BEHAVIOR_POINT + DOTA_ABILITY_BEHAVIOR_AOE + DOTA_ABILITY_BEHAVIOR_UNIT_TARGET
end
return DOTA_ABILITY_BEHAVIOR_NO_TARGET + DOTA_ABILITY_BEHAVIOR_IMMEDIATE
end

function centaur_hoof_stomp_custom:GetManaCost(level)
if self:GetCaster():HasModifier("modifier_centaur_hoof_stomp_custom_legendary") then
  return 0
end
return self.BaseClass.GetManaCost(self,level)
end

function centaur_hoof_stomp_custom:GetCooldown(level)
return self.BaseClass.GetCooldown( self, level ) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function centaur_hoof_stomp_custom:GetCastRange(vLocation, hTarget)
local caster = self:GetCaster()
if self.talents.has_charge == 1 and not caster:HasModifier("modifier_centaur_hoof_stomp_custom_legendary") then
  if IsClient() then
    return self.talents.charge_distance
  else
    return 999999
  end
end
return self:GetRadius() - caster:GetCastRangeBonus()
end

function centaur_hoof_stomp_custom:GetAOERadius()
return self:GetRadius()
end

function centaur_hoof_stomp_custom:GetRadius()
return (self.radius and self.radius or 0) + (self.talents.has_charge == 1 and self.talents.radius_inc or 0)
end

function centaur_hoof_stomp_custom:ProcCd()
if not self:IsTrained() then return end
if self.talents.has_cdr == 0 then return end
if not self.talents.cdr_items then return end
self:GetCaster():CdItems(self.talents.cdr_items)
end

function centaur_hoof_stomp_custom:OnSpellStart()
local caster = self:GetCaster()
local target = self:GetCursorTarget()
local duration = self.windup_time + self.talents.cast_inc
self:RefundManaCost()

local distance = 0
if self.talents.has_charge == 1 and not caster:HasModifier("modifier_centaur_hoof_stomp_custom_legendary") and (not target or target ~= caster) then
  local point = self:GetCursorPosition()
  local vec = point - caster:GetAbsOrigin()
  local max = self.talents.charge_distance + caster:GetCastRangeBonus()

  if point == caster:GetAbsOrigin() then
    point = caster:GetAbsOrigin() + caster:GetForwardVector()*10
  end

  if vec:Length2D() > max then
    point = caster:GetAbsOrigin() + vec:Normalized()*max
  end

  distance = (point - caster:GetAbsOrigin()):Length2D()
  vec.z = 0
  caster:FaceTowards(point)
  caster:SetForwardVector(vec:Normalized())
end

if caster:HasModifier("modifier_centaur_hoof_stomp_custom_legendary") then
  duration = self.talents.legendary_cast
end
print(duration)
caster:AddNewModifier(caster, self, "modifier_centaur_hoof_stomp_custom_prepair", {distance = distance, duration = duration})
end

function centaur_hoof_stomp_custom:Stomp()
local caster = self:GetCaster()
local radius = self:GetRadius()
local damage = self.stomp_damage + self.talents.damage_inc
local stun = self.stun_duration + self.talents.stun_inc
local damage_ability = nil
local hit_hero = false

local point = caster:GetAbsOrigin()

local pfx_name = "particles/units/heroes/hero_centaur/centaur_warstomp.vpcf"
if caster:HasModifier("modifier_centaur_immortal_custom_2") or caster:HasModifier("modifier_centaur_immortal_custom_4") then
  pfx_name = "particles/econ/items/centaur/centaur_ti6/centaur_ti6_warstomp.vpcf"
elseif caster:HasModifier("modifier_centaur_immortal_custom_3") then
  pfx_name = "particles/econ/items/centaur/centaur_ti6_gold/centaur_ti6_warstomp_gold.vpcf"
end
    
local particle_stomp_fx = ParticleManager:CreateParticle(pfx_name, PATTACH_ABSORIGIN, caster)
ParticleManager:SetParticleControl(particle_stomp_fx, 0, point)
ParticleManager:SetParticleControl(particle_stomp_fx, 1, Vector(radius, radius, radius))
ParticleManager:SetParticleControl(particle_stomp_fx, 2, point)
ParticleManager:SetParticleControl(particle_stomp_fx, 3, point)
ParticleManager:ReleaseParticleIndex(particle_stomp_fx)

caster:EmitSound("Hero_Centaur.HoofStomp")
local mod = caster:FindModifierByName("modifier_centaur_hoof_stomp_custom_legendary")
local is_legendary = 0

if mod then
  is_legendary = 1
  damage = damage*self.talents.legendary_damage
  stun = self.talents.legendary_stun
  damage_ability = "modifier_centaur_stomp_7"
elseif self.talents.has_legendary == 1 then
  caster:AddNewModifier(caster, self, "modifier_centaur_hoof_stomp_custom_legendary", {duration = self.talents.legendary_duration})
end

local targets = caster:FindTargets(radius, point)
local damageTable = {attacker = caster, ability = self, damage_type = DAMAGE_TYPE_MAGICAL, damage = damage}
for _,target in pairs(targets) do
  damageTable.victim = target
  local stun_duration = stun*(1 - target:GetStatusResistance())

  if target:IsRealHero() then
    hit_hero = true
    if caster:GetQuest() == "Centaur.Quest_5" and not caster:QuestCompleted() then
      caster:UpdateQuest(1)
    end
    if is_legendary == 0 then
      caster:AddNewModifier(caster, self, "modifier_centaur_hoof_stomp_custom_spell_damage", {})
    end
  end

  DoDamage(damageTable, damage_ability)
 
  if self.talents.has_legendary == 1 then
    target:AddNewModifier(caster, caster:BkbAbility(self, true), "modifier_centaur_hoof_stomp_custom_legendary_damage", {duration = self.talents.legendary_effect_duration})
  end

  if self.talents.has_reduce == 1 then
    target:AddNewModifier(caster, self, "modifier_centaur_hoof_stomp_custom_damage_reduce", {duration = stun_duration + self.talents.reduce_duration})
  end

  target:AddNewModifier(caster, self, "modifier_generic_stun", {duration = stun_duration})
end

if #targets > 0 then
  self:ProcCd()
end

if mod then
  mod:AddStack(hit_hero)
end

if dota1x6.event_thinker then
  local mod = dota1x6.event_thinker:FindModifierByName("modifier_event_thinker")
  if mod then
    local data = 
    {
      unit = caster,
      ability = self,
      new_pos = Vector(0, 0, 0),
      ignore_unvalid = true,
    }
    mod:OnAbilityExecuted(data)
  end
end

end



modifier_centaur_hoof_stomp_custom_prepair = class(mod_visible)
function modifier_centaur_hoof_stomp_custom_prepair:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end

local mod = self.parent:FindModifierByName("modifier_centaur_hoof_stomp_custom_legendary")
if mod then
  mod:SetDuration(self.ability.talents.legendary_duration, true)
end

self.parent:AddOrderEvent(self, true)

self.distance = table.distance
self.ability:EndCd()
self.base_time = self.ability.windup_time

local anim_k = self.base_time/self:GetRemainingTime()

if self.ability.talents.has_charge == 1 and self.distance > 0 then
  anim_k = 0.85
end

self.parent:StartGestureWithPlaybackRate(ACT_DOTA_CAST_ABILITY_1, anim_k)
self.full_time = self:GetRemainingTime()

self.interval = 0.1

self:OnIntervalThink()
self:StartIntervalThink(self.interval)
end

function modifier_centaur_hoof_stomp_custom_prepair:OnIntervalThink()
if not IsServer() then return end

if self.parent:IsStunned() or self.parent:IsHexed() or self.parent:IsSilenced() or self.parent:GetForceAttackTarget() ~= nil or self.parent:IsFeared() then
  self:Destroy()
end

end

function modifier_centaur_hoof_stomp_custom_prepair:OrderEvent( params )
if params.ability and params.ability == self.ability then return false end

if params.order_type == DOTA_UNIT_ORDER_STOP or 
  params.order_type == DOTA_UNIT_ORDER_HOLD_POSITION or
  params.order_type == DOTA_UNIT_ORDER_CAST_POSITION or 
  params.order_type == DOTA_UNIT_ORDER_CAST_NO_TARGET or 
  params.order_type == DOTA_UNIT_ORDER_CAST_TOGGLE or 
  params.order_type == DOTA_UNIT_ORDER_CAST_TARGET then
  
  self:Destroy()
end

end

function modifier_centaur_hoof_stomp_custom_prepair:CheckState()
if self.distance <= 0 or self.ability.talents.has_charge == 0 then return end
return
{
  [MODIFIER_STATE_FLYING_FOR_PATHING_PURPOSES_ONLY] = true
}
end

function modifier_centaur_hoof_stomp_custom_prepair:OnDestroy()
if not IsServer() then return end

local mod = self.parent:FindModifierByName("modifier_centaur_hoof_stomp_custom_legendary")

if not mod then
  self.ability:StartCd()
end

if self:GetRemainingTime() >= 0.03 then
  self.ability:EndCooldown()
  self.parent:FadeGesture(ACT_DOTA_CAST_ABILITY_1)
  return
end

if self.ability.talents.has_charge == 1 and self.distance > 0 then
  self.parent:EmitSound("Centaur.Stomp_charge1")
  self.parent:EmitSound("Centaur.Stomp_charge2")
  self.parent:EmitSound("Centaur.Stomp_charge3")
  local duration = self.distance/self.ability.talents.charge_speed
  self.parent:AddNewModifier(self.parent, self.ability, "modifier_centaur_hoof_stomp_custom_charge", {distance = self.distance, duration = duration})
else
  self.ability:Stomp()
end

self.ability:UseResources(true, false, false, false)
end



modifier_centaur_hoof_stomp_custom_tracker = class(mod_hidden)
function modifier_centaur_hoof_stomp_custom_tracker:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.radius = self.ability:GetSpecialValueFor("radius")     
self.ability.stomp_damage = self.ability:GetSpecialValueFor("stomp_damage")    
self.ability.stun_duration = self.ability:GetSpecialValueFor("stun_duration")
self.ability.windup_time = self.ability:GetSpecialValueFor("windup_time")
end

function modifier_centaur_hoof_stomp_custom_tracker:OnRefresh()
self.ability.stomp_damage = self.ability:GetSpecialValueFor("stomp_damage")    
self.ability.stun_duration = self.ability:GetSpecialValueFor("stun_duration")
end

function modifier_centaur_hoof_stomp_custom_tracker:DamageEvent_out(params)
if not IsServer() then return end
if self.ability.talents.has_stack == 0 then return end
if not self.parent:CheckLifesteal(params, 1) then return end

local heal = params.damage*self.ability.talents.spell_lifesteal
if params.unit:IsCreep() then
  heal = heal/self.ability.talents.heal_creeps
end
self.parent:GenericHeal(heal, self.ability, true, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_centaur_stomp_3")
end

function modifier_centaur_hoof_stomp_custom_tracker:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING,
  MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE
}
end

function modifier_centaur_hoof_stomp_custom_tracker:GetModifierPercentageCooldown() 
return self.ability.talents.cdr_bonus
end

function modifier_centaur_hoof_stomp_custom_tracker:GetModifierPercentageManacostStacking()
return self.ability.talents.cdr_mana
end


modifier_centaur_hoof_stomp_custom_charge = class(mod_hidden)
function modifier_centaur_hoof_stomp_custom_charge:OnCreated(params)
if not IsServer() then return end

self.parent = self:GetParent()
self.ability = self:GetAbility()

self.parent:AddOrderEvent(self, true)

self.aoe = self.ability.talents.charge_radius

self.parent:GenericParticle("particles/units/heroes/hero_primal_beast/primal_beast_onslaught_charge_active.vpcf", self)
self.parent:StartGestureWithPlaybackRate(ACT_DOTA_CAST_ABILITY_2, 0.8)

self.speed = params.distance/params.duration

self.angle = self.parent:GetForwardVector():Normalized()
self.origin = self.parent:GetAbsOrigin()

self.bkb_mod = self.parent:AddNewModifier(self.parent, self.ability, "modifier_generic_debuff_immune", {duration = self:GetRemainingTime() + 1})

self.targets = {}

if not self:ApplyHorizontalMotionController() then
  self:Destroy()
  return
end

end


function modifier_centaur_hoof_stomp_custom_charge:UpdateHorizontalMotion( me, dt )
if self.parent:IsHexed() or self.parent:IsStunned() then 
  self:Destroy()
  return
end

local pos = self.parent:GetAbsOrigin()
GridNav:DestroyTreesAroundPoint(pos, 100, false)

local pos_p = self.angle * self.speed * dt
local next_pos = GetGroundPosition(pos + pos_p,self.parent)
self.parent:SetAbsOrigin(next_pos)

local targets = self.parent:FindTargets(self.aoe)

for _,target in pairs(targets) do 
  if not self.targets[target] and target:IsHero() then 
    self.targets[target] = true
    target:EmitSound("Hero_Centaur.Stampede.Stun")
    target:InterruptMotionControllers(false)
    target:AddNewModifier(self.parent, self.ability, "modifier_centaur_hoof_stomp_custom_charge_target", {duration = self:GetRemainingTime() + 0.1})
  end 
end 

local point = self.parent:GetAbsOrigin() + self.parent:GetForwardVector()*60

for target,_ in pairs(self.targets) do
  target:SetAbsOrigin(point)
end

end

function modifier_centaur_hoof_stomp_custom_charge:OnHorizontalMotionInterrupted()
self:Destroy()
end

function modifier_centaur_hoof_stomp_custom_charge:OnDestroy()
if not IsServer() then return end
self.parent:RemoveHorizontalMotionController( self )

if self.bkb_mod and not self.bkb_mod:IsNull() then
  self.bkb_mod:Destroy()
end

self.parent:FadeGesture(ACT_DOTA_CAST_ABILITY_2)
FindClearSpaceForUnit(self.parent, self.parent:GetAbsOrigin(), true)

local center = self.parent:GetAbsOrigin()
for target,_ in pairs(self.targets) do
  target:RemoveModifierByName("modifier_centaur_hoof_stomp_custom_charge_target")
  FindClearSpaceForUnit(target, target:GetAbsOrigin(), true)
  local knockbackProperties =
  {
    center_x = center.x,
    center_y = center.y,
    center_z = center.z,
    duration = 0.25,
    knockback_duration = 0.25,
    knockback_distance = 100,
    knockback_height = 30,
    should_stun = 1,
  }
  target:AddNewModifier( self.parent, self.ability, "modifier_knockback", knockbackProperties )
end

self.ability:Stomp()
end

function modifier_centaur_hoof_stomp_custom_charge:CheckState()
return
{
  [MODIFIER_STATE_ROOTED] = true,
  [MODIFIER_STATE_DISARMED] = true,
  [MODIFIER_STATE_SILENCED] = true
}
end

function modifier_centaur_hoof_stomp_custom_charge:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
  MODIFIER_PROPERTY_DISABLE_TURNING,
  MODIFIER_PROPERTY_OVERRIDE_ANIMATION,
}
end

function modifier_centaur_hoof_stomp_custom_charge:GetOverrideAnimation()
return ACT_DOTA_RUN
end

function modifier_centaur_hoof_stomp_custom_charge:GetActivityTranslationModifiers()
return "haste"
end

function modifier_centaur_hoof_stomp_custom_charge:GetModifierDisableTurning()
return 1
end

function modifier_centaur_hoof_stomp_custom_charge:OrderEvent( params )

if params.order_type==DOTA_UNIT_ORDER_STOP or params.order_type==DOTA_UNIT_ORDER_HOLD_POSITION then
  self:Destroy()
end

end

function modifier_centaur_hoof_stomp_custom_charge:GetStatusEffectName()
return "particles/econ/items/invoker/invoker_ti7/status_effect_alacrity_ti7.vpcf"
end

function modifier_centaur_hoof_stomp_custom_charge:StatusEffectPriority()
return MODIFIER_PRIORITY_HIGH 
end


modifier_centaur_hoof_stomp_custom_charge_target = class({})
function modifier_centaur_hoof_stomp_custom_charge_target:IsHidden() return true end
function modifier_centaur_hoof_stomp_custom_charge_target:IsPurgable() return false end
function modifier_centaur_hoof_stomp_custom_charge_target:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_OVERRIDE_ANIMATION
}
end

function modifier_centaur_hoof_stomp_custom_charge_target:GetOverrideAnimation()
return ACT_DOTA_FLAIL
end


function modifier_centaur_hoof_stomp_custom_charge_target:CheckState()
return
{
  [MODIFIER_STATE_STUNNED] = true
}
end



modifier_centaur_hoof_stomp_custom_legendary = class(mod_visible)
function modifier_centaur_hoof_stomp_custom_legendary:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.interval = 0.1

self.distance = self.ability.talents.legendary_distance
self.max_timer = self.ability.talents.legendary_duration
self.max = self.ability.talents.legendary_max
self.dist_count = 0
self.legendary_stack = 0
self.origin = self.parent:GetAbsOrigin()

if not IsServer() then return end
self.ability:EndCooldown()
self.RemoveForDuel = true
self.good_ending = false

self:OnIntervalThink()
self:StartIntervalThink(self.interval)
end

function modifier_centaur_hoof_stomp_custom_legendary:AddStack(hit_hero)
if not IsServer() then return end
self.dist_count = 0
self:IncrementStackCount()
self:SetDuration(self.max_timer, true)

if hit_hero then
  self.legendary_stack = self.legendary_stack + 1
  if self.legendary_stack >= self.ability.talents.stack_legendary then
    self.legendary_stack = 0
    self.parent:AddNewModifier(self.parent, self.ability, "modifier_centaur_hoof_stomp_custom_spell_damage", {})
  end
end

if self:GetStackCount() >= self.max then
  self.good_ending = true
  self:Destroy()
end

end

function modifier_centaur_hoof_stomp_custom_legendary:OnIntervalThink()
if not IsServer() then return end
local dist = (self.parent:GetAbsOrigin() - self.origin):Length2D()
self.origin = self.parent:GetAbsOrigin()
if self.parent:HasModifier("modifier_centaur_hoof_stomp_custom_prepair") then return end

self.dist_count = math.min(self.distance, (self.dist_count + dist))
self.ability:SetActivated(self.dist_count >= self.distance)

local stack = math.floor((self.dist_count/self.distance)*100)
self.parent:UpdateUIshort({max_time = self.distance, time = self.dist_count, stack = stack.."%", stack_icon = self:GetStackCount() + 1, active = self.dist_count >= self.distance and 1 or 0, priority = 2, style = "CentaurStomp"})
end

function modifier_centaur_hoof_stomp_custom_legendary:OnDestroy()
if not IsServer() then return end

if self.good_ending == false then
  self.parent:EmitSound("Centaur.Stomp_legendary_fail2")
  self.parent:EmitSound("Centaur.Stomp_legendary_fail")
end

self.parent:UpdateUIshort({hide = 1, style = "CentaurStomp"})
self.ability:StartCd()
end




modifier_centaur_hoof_stomp_custom_legendary_damage = class(mod_visible)
function modifier_centaur_hoof_stomp_custom_legendary_damage:GetTexture() return "centaur_hoof_stomp" end
function modifier_centaur_hoof_stomp_custom_legendary_damage:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self.caster:FindAbilityByName("centaur_hoof_stomp_custom")
if not self.ability then self:Destroy() return end

self.magic_resist = self.ability.talents.legendary_resist
self.max = self.ability.talents.legendary_max + 1

if not IsServer() then return end
self.particle = ParticleManager:CreateParticle("particles/units/heroes/hero_centaur/centaur_shard_buff_strength_counter_stack.vpcf", PATTACH_OVERHEAD_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(self.particle, 3, self.parent, PATTACH_OVERHEAD_FOLLOW, nil, self.parent:GetAbsOrigin(), true )
self:AddParticle(self.particle, false, false, -1, false, false)

self:SetStackCount(1)
end

function modifier_centaur_hoof_stomp_custom_legendary_damage:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_centaur_hoof_stomp_custom_legendary_damage:OnStackCountChanged()
if not IsServer() then return end
if not self.particle then return end
ParticleManager:SetParticleControl(self.particle, 2, Vector(self:GetStackCount(), 0, 0))
end

function modifier_centaur_hoof_stomp_custom_legendary_damage:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS
}
end

function modifier_centaur_hoof_stomp_custom_legendary_damage:GetModifierMagicalResistanceBonus()
return self.magic_resist*self:GetStackCount()
end



modifier_centaur_hoof_stomp_custom_damage_reduce = class(mod_visible)
function modifier_centaur_hoof_stomp_custom_damage_reduce:GetTexture() return "buffs/centaur/hero_1" end
function modifier_centaur_hoof_stomp_custom_damage_reduce:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.caster = self:GetCaster()

self.damage_reduce = self.ability.talents.damage_reduce
self.heal_reduce = self.ability.talents.heal_reduce

if not IsServer() then return end
self.parent:GenericParticle("particles/items2_fx/sange_maim.vpcf", self)
self.parent:GenericParticle("particles/items2_fx/sange_maim.vpcf", self)
end

function modifier_centaur_hoof_stomp_custom_damage_reduce:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
  MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET,
  MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE,
}
end

function modifier_centaur_hoof_stomp_custom_damage_reduce:GetModifierDamageOutgoing_Percentage()
return self.damage_reduce
end

function modifier_centaur_hoof_stomp_custom_damage_reduce:GetModifierSpellAmplify_Percentage()
return self.damage_reduce
end

function modifier_centaur_hoof_stomp_custom_damage_reduce:GetModifierLifestealRegenAmplify_Percentage() 
return self.heal_reduce
end

function modifier_centaur_hoof_stomp_custom_damage_reduce:GetModifierHealAmplify_PercentageTarget()
return self.heal_reduce
end

function modifier_centaur_hoof_stomp_custom_damage_reduce:GetModifierHPRegenAmplify_Percentage() 
return self.heal_reduce
end



modifier_centaur_hoof_stomp_custom_spell_damage = class({})
function modifier_centaur_hoof_stomp_custom_spell_damage:IsHidden() return self.ability.talents.has_stack == 0 or self:GetStackCount() >= self.ability.talents.stack_max end
function modifier_centaur_hoof_stomp_custom_spell_damage:IsPurgable() return false end
function modifier_centaur_hoof_stomp_custom_spell_damage:RemoveOnDeath() return false end
function modifier_centaur_hoof_stomp_custom_spell_damage:GetTexture() return "buffs/centaur/stomp_3" end
function modifier_centaur_hoof_stomp_custom_spell_damage:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.stack_max

if not IsServer() then return end 
self:StartIntervalThink(2)
self:SetStackCount(1)
end 

function modifier_centaur_hoof_stomp_custom_spell_damage:OnRefresh()
if not IsServer() then return end 
if self:GetStackCount() >= self.max then return end 
self:IncrementStackCount()
end 

function modifier_centaur_hoof_stomp_custom_spell_damage:OnIntervalThink()
if not IsServer() then return end
if self.ability.talents.has_stack == 0 then return end 
if self:GetStackCount() < self.max then return end 

self.parent:GenericParticle("particles/brist_lowhp_.vpcf")
self.parent:EmitSound("BS.Thirst_legendary_active")
self:StartIntervalThink(-1)
end 

function modifier_centaur_hoof_stomp_custom_spell_damage:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE
}
end

function modifier_centaur_hoof_stomp_custom_spell_damage:GetModifierSpellAmplify_Percentage()
if self.ability.talents.has_stack == 0 then return end 
return self.ability.talents.stack_damage*self:GetStackCount()
end

