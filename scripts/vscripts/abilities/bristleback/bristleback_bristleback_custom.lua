LinkLuaModifier("modifier_bristleback_bristleback_custom_tracker", "abilities/bristleback/bristleback_bristleback_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_bristleback_custom_legendary_active", "abilities/bristleback/bristleback_bristleback_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_bristleback_custom_legendary_buff", "abilities/bristleback/bristleback_bristleback_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_bristleback_custom_make_spray", "abilities/bristleback/bristleback_bristleback_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_bristleback_custom_stats", "abilities/bristleback/bristleback_bristleback_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_bristleback_custom_buff_count", "abilities/bristleback/bristleback_bristleback_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_bristleback_custom_buff_active", "abilities/bristleback/bristleback_bristleback_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_bristleback_custom_taunt_effect", "abilities/bristleback/bristleback_bristleback_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bristleback_bristleback_custom_slow", "abilities/bristleback/bristleback_bristleback_custom", LUA_MODIFIER_MOTION_NONE)

bristleback_bristleback_custom  = class({})
bristleback_bristleback_custom.talents = {}

function bristleback_bristleback_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_back_dmg.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_quill_spray_impact.vpcf", context )
PrecacheResource( "particle", "particles/pangolier/linken_proc.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_back_dmg.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_back_lrg_dmg.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_back_dmg.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_pangolier/pangolier_tailthump_buff.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_pangolier/pangolier_tailthump_buff_egg.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_pangolier/pangolier_tailthump_buff_streaks.vpcf", context )
PrecacheResource( "particle", "particles/pangolier/linken_active.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_oracle/oracle_false_promise_heal.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_oracle/oracle_purifyingflames.vpcf", context )
PrecacheResource( "particle", "particles/bloodseeker/thirst_legendary.vpcf", context )
PrecacheResource( "particle", "particles/general/generic_armor_reduction.vpcf", context )
PrecacheResource( "particle", "particles/bristleback/armor_buff.vpcf", context )
PrecacheResource( "particle", "particles/bristleback/back_buff_count.vpcf", context )
PrecacheResource( "particle", "particles/bloodseeker/rite_stun.vpcf", context )

end

function bristleback_bristleback_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
  self.talents = 
  {
    health_inc = 0,

    has_cd = 0,
    passive_inc = 0,
    cd_bonus = caster:GetTalentValue("modifier_bristle_spray_3", "bonus", true),
    cd_health = caster:GetTalentValue("modifier_bristle_spray_3", "health", true),

    damage_inc = 0,
    damage_max_inc = 0,

    has_stats = 0,
    stats_inc = caster:GetTalentValue("modifier_bristle_back_1", "stats", true),
    stats_duration = caster:GetTalentValue("modifier_bristle_back_1", "duration", true),
    stats_damage = caster:GetTalentValue("modifier_bristle_back_1", "damage", true),
    stats_max = 0,

    has_slow = 0,
    slow_move = 0,
    slow_damage = 0,
    slow_duration = caster:GetTalentValue("modifier_bristle_back_2", "duration", true),
    slow_damage_type = caster:GetTalentValue("modifier_bristle_back_2", "damage_type", true),

    has_buff = 0,
    buff_damage = caster:GetTalentValue("modifier_bristle_back_3", "damage", true),
    buff_timer = caster:GetTalentValue("modifier_bristle_back_3", "timer", true),
    buff_duration = caster:GetTalentValue("modifier_bristle_back_3", "duration", true),
    buff_heal_creeps = caster:GetTalentValue("modifier_bristle_back_3", "creeps", true),
    buff_heal = 0,
    buff_speed = 0,

    has_taunt = 0,
    taunt_range = caster:GetTalentValue("modifier_bristle_back_4", "range", true),
    taunt_bonus = caster:GetTalentValue("modifier_bristle_back_4", "bonus", true),
    taunt_duration = caster:GetTalentValue("modifier_bristle_back_4", "taunt", true),
    taunt_timer = caster:GetTalentValue("modifier_bristle_back_4", "duration", true),

    has_break = 0,
    break_effect = caster:GetTalentValue("modifier_bristle_hero_7", "break_effect", true),
    reduce_inc = 0,

    has_legendary = 0,
    legendary_cd = caster:GetTalentValue("modifier_bristle_back_7", "talent_cd", true),
    legendary_duration = caster:GetTalentValue("modifier_bristle_back_7", "duration", true),
    legendary_damage = caster:GetTalentValue("modifier_bristle_back_7", "damage", true),
    legendary_damage_inc = caster:GetTalentValue("modifier_bristle_back_7", "damage_inc", true),
    legendary_bva = caster:GetTalentValue("modifier_bristle_back_7", "bva", true),
    legendary_damage_reduce = caster:GetTalentValue("modifier_bristle_back_7", "damage_reduce", true),
    legendary_effect_duration = caster:GetTalentValue("modifier_bristle_back_7", "effect_duration", true),
  }
end

if caster:HasTalent("modifier_bristle_back_1") then
  self.talents.has_stats = 1
  self.talents.stats_max = caster:GetTalentValue("modifier_bristle_back_1", "max")
end

if caster:HasTalent("modifier_bristle_back_2") then
  self.talents.has_slow = 1
  self.talents.slow_move = caster:GetTalentValue("modifier_bristle_back_2", "slow")
  self.talents.slow_damage = caster:GetTalentValue("modifier_bristle_back_2", "damage")/100
  caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_bristle_spray_3") then
  self.talents.has_cd = 1
  self.talents.passive_inc = caster:GetTalentValue("modifier_bristle_spray_3", "passive")
end

if caster:HasTalent("modifier_bristle_hero_3") then
  self.talents.health_inc = caster:GetTalentValue("modifier_bristle_hero_3", "health")
  if IsServer() then
    caster:CalculateStatBonus(true)
  end
end

if caster:HasTalent("modifier_bristle_back_3") then
  self.talents.has_buff = 1
  self.talents.buff_heal = caster:GetTalentValue("modifier_bristle_back_3", "heal")/100
  self.talents.buff_speed = caster:GetTalentValue("modifier_bristle_back_3", "speed")
end

if caster:HasTalent("modifier_bristle_back_4") then
  self.talents.has_taunt = 1
  caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_bristle_hero_7") then
  self.talents.has_break = 1
  self.talents.reduce_inc = caster:GetTalentValue("modifier_bristle_hero_7", "damage_reduce")
end

if caster:HasTalent("modifier_bristle_back_7") then
  self.talents.has_legendary = 1
  caster:AddAttackEvent_out(self.tracker, true)
end

end

function bristleback_bristleback_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_bristleback_immortal_custom_5") then
    return "bristleback/bb_2022_immortal_ability_icon/bb_2022_immortal_bristleback"
end
return "bristleback_bristleback"
end

function bristleback_bristleback_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_bristleback_bristleback_custom_tracker"
end

function bristleback_bristleback_custom:GetBehavior()
if self.talents.has_legendary == 1 or self.talents.has_taunt == 1 then
  return DOTA_ABILITY_BEHAVIOR_NO_TARGET + DOTA_ABILITY_BEHAVIOR_IMMEDIATE
end
return DOTA_ABILITY_BEHAVIOR_PASSIVE 
end

function bristleback_bristleback_custom:GetCooldown(iLevel)
if self.talents.has_legendary == 1 or self.talents.has_taunt == 1 then
  return self.talents.legendary_cd
end

end

function bristleback_bristleback_custom:OnSpellStart()
local caster = self:GetCaster()
caster:StartGesture(ACT_DOTA_TELEPORT_END)

if self.talents.has_taunt == 1 then
  caster:AddNewModifier(caster, self, "modifier_bristleback_bristleback_custom_taunt_effect", {duration = self.talents.taunt_timer})
end

if self.talents.has_legendary == 1 then 
  caster:RemoveModifierByName("modifier_bristleback_bristleback_custom_legendary_buff")
  caster:AddNewModifier(caster, self, "modifier_bristleback_bristleback_custom_legendary_active", {duration = self.talents.legendary_duration})
end

end

function bristleback_bristleback_custom:ProcSlow(target)
if not IsServer() then return end
if self.talents.has_slow == 0 then return end
target:AddNewModifier(self:GetCaster(), self, "modifier_bristleback_bristleback_custom_slow", {})
end

function bristleback_bristleback_custom:GetFacing(attacker)
if not IsServer() then return end
local caster = self:GetCaster()
local forwardVector = caster:GetForwardVector()
local forwardAngle = math.deg(math.atan2(forwardVector.x, forwardVector.y))
    
local reverseEnemyVector = (caster:GetAbsOrigin() - attacker:GetAbsOrigin()):Normalized()
local reverseEnemyAngle = math.deg(math.atan2(reverseEnemyVector.x, reverseEnemyVector.y))

local difference = math.abs(forwardAngle - reverseEnemyAngle)

if caster:HasModifier("modifier_bristleback_bristleback_custom_legendary_active") 
  or (self.talents.has_break == 1 and caster:HasModifier("modifier_bristleback_innate_custom_shield")) then
  return 1
end

if (difference <= (self.back_angle / 1)) or (difference >= (360 - (self.back_angle / 1))) then
  return 1
elseif difference <= self.side_angle or difference >= (360 - (self.side_angle)) then 
  return 2
else
  return 3
end

end


modifier_bristleback_bristleback_custom_tracker = class(mod_hidden)
function modifier_bristleback_bristleback_custom_tracker:OnCreated()
self.ability  = self:GetAbility()
self.parent   = self:GetParent()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.side_damage_reduction = self.ability:GetSpecialValueFor("side_damage_reduction")
self.ability.back_damage_reduction = self.ability:GetSpecialValueFor("back_damage_reduction")
self.ability.quill_release_threshold = self.ability:GetSpecialValueFor("quill_release_threshold")
self.ability.side_angle = self.ability:GetSpecialValueFor("side_angle")
self.ability.back_angle = self.ability:GetSpecialValueFor("back_angle")     
self.ability.quill_interval = self.ability:GetSpecialValueFor("quill_interval") 

self.quill_count = 0
self.stats_count = 0

self.parent:AddDamageEvent_inc(self, true)
end

function modifier_bristleback_bristleback_custom_tracker:OnRefresh()
self.ability.side_damage_reduction = self.ability:GetSpecialValueFor("side_damage_reduction")
self.ability.back_damage_reduction = self.ability:GetSpecialValueFor("back_damage_reduction")
self.ability.quill_release_threshold = self.ability:GetSpecialValueFor("quill_release_threshold")
end

function modifier_bristleback_bristleback_custom_tracker:AttackEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
if not params.target:IsUnit() then return end

local target = params.target
self.ability:ProcSlow(target)

local mod = self.parent:FindModifierByName("modifier_bristleback_bristleback_custom_taunt_effect")
if mod then
  local target = params.target

  for i = 1,3 do
    local particle = ParticleManager:CreateParticle( "particles/bloodseeker/rite_stun.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent )
    ParticleManager:SetParticleControlEnt( particle, 1, target, PATTACH_POINT_FOLLOW, "attach_hitloc", Vector(0,0,0), true )
    ParticleManager:DestroyParticle(particle, false)
    ParticleManager:ReleaseParticleIndex( particle )
  end 

  if not target:IsDebuffImmune() then 
    target:AddNewModifier(self.parent, self.ability, "modifier_generic_taunt", {duration = (1 -target:GetStatusResistance())*self.ability.talents.taunt_duration})
  end
  mod:Destroy()
end

if self.parent:HasModifier("modifier_bristleback_bristleback_custom_legendary_buff") then
  target:EmitSound("BB.Back_legendary_attack")
end

end

function modifier_bristleback_bristleback_custom_tracker:DeclareFunctions()
return 
{
  MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE,
  MODIFIER_PROPERTY_ATTACK_RANGE_BONUS,
  MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE
}
end

function modifier_bristleback_bristleback_custom_tracker:GetModifierExtraHealthPercentage()
return self.ability.talents.health_inc
end

function modifier_bristleback_bristleback_custom_tracker:GetModifierAttackRangeBonus()
if self.ability.talents.has_taunt == 0 then return end
return self.parent:HasModifier("modifier_bristleback_bristleback_custom_taunt_effect") and self.ability.talents.taunt_range*self.ability.talents.taunt_bonus or self.ability.talents.taunt_range
end

function modifier_bristleback_bristleback_custom_tracker:GetModifierIncomingDamage_Percentage(params)
if not IsServer() then return end 
if self.parent:PassivesDisabled() and self.ability.talents.has_break == 0 then return end 
if bit.band(params.damage_flags, DOTA_DAMAGE_FLAG_REFLECTION) == DOTA_DAMAGE_FLAG_REFLECTION then return end 
if bit.band(params.damage_flags, DOTA_DAMAGE_FLAG_HPLOSS) == DOTA_DAMAGE_FLAG_HPLOSS then return  end
local attacker = params.attacker
if not attacker:IsUnit() then return end
local facing = self.ability:GetFacing(attacker)
local pfx_names = {"particles/units/heroes/hero_bristleback/bristleback_back_dmg.vpcf", "particles/units/heroes/hero_bristleback/bristleback_back_lrg_dmg.vpcf"}
if self.parent:HasModifier("modifier_bristleback_immortal_custom_5") then
    pfx_names = {"particles/econ/items/bristleback/bristleback_2022_immortal/bristleback_2022_immortal_back_dmg.vpcf", "particles/econ/items/bristleback/bristleback_2022_immortal/bristleback_2022_immortal_lrg_dmg.vpcf"}
end

if facing == 1 then
  local particle = ParticleManager:CreateParticle(pfx_names[1], PATTACH_ABSORIGIN_FOLLOW, self.parent)
  ParticleManager:SetParticleControl(particle, 1, self.parent:GetAbsOrigin())
  ParticleManager:SetParticleControlEnt(particle, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  ParticleManager:ReleaseParticleIndex(particle)

  local particle2 = ParticleManager:CreateParticle(pfx_names[2], PATTACH_ABSORIGIN_FOLLOW, self.parent)
  ParticleManager:SetParticleControlEnt(particle2, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  ParticleManager:ReleaseParticleIndex(particle2)
  
  local sound_name = "Hero_Bristleback.Bristleback"
  if self.parent:HasModifier("modifier_bristleback_immortal_custom_3") then
    sound_name = "Hero_Bristleback.PistonProngs.Bristleback"
  end

  self.parent:EmitSound(sound_name)

  if self.parent:GetQuest() == "Brist.Quest_7" and attacker:IsRealHero() then 
    self.parent:UpdateQuest(math.floor(params.original_damage))
  end
elseif facing == 2 then 
  local particle = ParticleManager:CreateParticle(pfx_names[1], PATTACH_ABSORIGIN_FOLLOW, self.parent)
  ParticleManager:SetParticleControl(particle, 1, self.parent:GetAbsOrigin())
  ParticleManager:SetParticleControlEnt(particle, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
  ParticleManager:ReleaseParticleIndex(particle)
end

if self.parent:HasModifier("modifier_bristleback_innate_custom_shield") then return end
return self:GetReduction(facing)
end


function modifier_bristleback_bristleback_custom_tracker:GetReduction(facing)
if not IsServer() then return end
local side_damage_reduction = self.ability.side_damage_reduction + self.ability.talents.reduce_inc
local back_damage_reduction = self.ability.back_damage_reduction + self.ability.talents.reduce_inc

if self.parent:HasModifier("modifier_bristleback_bristleback_custom_legendary_active") then
  side_damage_reduction = side_damage_reduction + self.ability.talents.legendary_damage_reduce
  back_damage_reduction = back_damage_reduction + self.ability.talents.legendary_damage_reduce
end

if self.parent:PassivesDisabled() and self.ability.talents.has_break == 1 then
  side_damage_reduction = side_damage_reduction/self.ability.talents.break_effect
  back_damage_reduction = back_damage_reduction/self.ability.talents.break_effect
end

if facing == 1 then
  return back_damage_reduction
elseif facing == 2 then
  return side_damage_reduction
end
return 0
end

function modifier_bristleback_bristleback_custom_tracker:DamageEvent_inc( params )
if not IsServer() then return end
if not params.attacker:IsUnit() then return end
if params.unit ~= self.parent then return end
if bit.band(params.damage_flags, DOTA_DAMAGE_FLAG_REFLECTION) == DOTA_DAMAGE_FLAG_REFLECTION then return end 
if bit.band(params.damage_flags, DOTA_DAMAGE_FLAG_HPLOSS) == DOTA_DAMAGE_FLAG_HPLOSS  then return end 
if self.parent:HasModifier("modifier_bristleback_innate_custom_shield") then return end

local attacker = params.attacker

if self.ability:GetFacing(attacker) ~= 1 then return end
self:IncStacks(params.damage)
end

function modifier_bristleback_bristleback_custom_tracker:IncStacks(stack)
if not IsServer() then return end

if not self.parent:PassivesDisabled() or self.ability.talents.has_break == 1 then 
  local quill_release_threshold = self.ability.quill_release_threshold
  local bonus = 0
  if self.ability.talents.has_cd == 1 then
    bonus = self.ability.talents.passive_inc
    if self.parent:GetHealthPercent() <= self.ability.talents.cd_health then
      bonus = bonus*self.ability.talents.cd_bonus
    end
  end
  quill_release_threshold = quill_release_threshold + bonus

  if self.parent:PassivesDisabled() and self.ability.talents.has_break == 1 then
    quill_release_threshold = quill_release_threshold*self.ability.talents.break_effect
  end

  local final = self.quill_count + stack

  if final >= quill_release_threshold then 
    local delta = math.floor(final/quill_release_threshold)
    self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_bristleback_custom_make_spray", {stack = delta})
    self.quill_count = final - delta*quill_release_threshold
  else 
    self.quill_count = final
  end
end

if self.ability.talents.has_stats == 1 then
  local stats_final = self.stats_count + stack
  if stats_final >= self.ability.talents.stats_damage then 
    local delta = math.floor(stats_final/self.ability.talents.stats_damage)
    self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_bristleback_custom_stats", {stack = delta, duration = self.ability.talents.stats_duration})
    self.stats_count = stats_final - delta*self.ability.talents.stats_damage
  else 
    self.stats_count = stats_final
  end 
end

if self.ability.talents.has_buff == 1 and not self.parent:HasModifier("modifier_bristleback_bristleback_custom_buff_active") then
  self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_bristleback_custom_buff_count", {duration = self.ability.talents.buff_timer, stack = stack})
end

local mod = self.parent:FindModifierByName("modifier_bristleback_bristleback_custom_legendary_active")
if mod then
  mod:AddStack(stack)
end

end


modifier_bristleback_bristleback_custom_make_spray = class(mod_hidden)
function modifier_bristleback_bristleback_custom_make_spray:OnCreated(table)
if not IsServer() then return end
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.quill_ability = self.parent:FindAbilityByName("bristleback_quill_spray_custom")

self:SetStackCount(table.stack)
self:StartIntervalThink(self.ability.quill_interval)
end

function modifier_bristleback_bristleback_custom_make_spray:OnRefresh(table)
if not IsServer() then return end
self:SetStackCount(self:GetStackCount() + table.stack)
end

function modifier_bristleback_bristleback_custom_make_spray:OnIntervalThink()
if not IsServer() then return end

if self.quill_ability and self.quill_ability:IsTrained() then
  self.quill_ability:MakeSpray(nil, true)
end

self:DecrementStackCount()
if self:GetStackCount() == 0 then 
  self:Destroy()
  return
end

end



modifier_bristleback_bristleback_custom_stats = class(mod_visible)
function modifier_bristleback_bristleback_custom_stats:GetTexture() return "buffs/bristleback/back_1" end
function modifier_bristleback_bristleback_custom_stats:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.stats_max
self.stats_inc = self.ability.talents.stats_inc
if not IsServer() then return end
self:AddStack(table.stack)
end

function modifier_bristleback_bristleback_custom_stats:OnRefresh(table)
if not IsServer() then return end
self:AddStack(table.stack)
end

function modifier_bristleback_bristleback_custom_stats:AddStack(stack)
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:SetStackCount(math.min(self.max, self:GetStackCount() + stack))
self.parent:CalculateStatBonus(true)
end

function modifier_bristleback_bristleback_custom_stats:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_STATS_STRENGTH_BONUS,
  MODIFIER_PROPERTY_STATS_AGILITY_BONUS
}
end

function modifier_bristleback_bristleback_custom_stats:GetModifierBonusStats_Strength()
return self:GetStackCount()*self.stats_inc
end

function modifier_bristleback_bristleback_custom_stats:GetModifierBonusStats_Agility()
return self:GetStackCount()*self.stats_inc
end

function modifier_bristleback_bristleback_custom_stats:OnDestroy()
if not IsServer() then return end
self.parent:CalculateStatBonus(true)
end


modifier_bristleback_bristleback_custom_buff_count = class(mod_hidden)
function modifier_bristleback_bristleback_custom_buff_count:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.count = 0
self.visual_max = 5
self.max = self.ability.talents.buff_damage
if not IsServer() then return end
self.particle = self.parent:GenericParticle("particles/bristleback/back_buff_count.vpcf", self, true)
self:AddStack(table.stack)
end

function modifier_bristleback_bristleback_custom_buff_count:OnRefresh(table)
if not IsServer() then return end
self:AddStack(table.stack)
end

function modifier_bristleback_bristleback_custom_buff_count:AddStack(stack)
if not IsServer() then return end
self.count = self.count + stack
if self.count >= self.max then
  self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_bristleback_custom_buff_active", {duration = self.ability.talents.buff_duration})
  self:Destroy()
  return
end

for i = 1,self.visual_max do 
  if i <= math.floor(self.count/(self.max/self.visual_max)) then 
    ParticleManager:SetParticleControl(self.particle, i, Vector(1, 0, 0)) 
  else 
    ParticleManager:SetParticleControl(self.particle, i, Vector(0, 0, 0)) 
  end
end

end



modifier_bristleback_bristleback_custom_buff_active = class(mod_visible)
function modifier_bristleback_bristleback_custom_buff_active:GetTexture() return "buffs/bristleback/back_3" end
function modifier_bristleback_bristleback_custom_buff_active:GetStatusEffectName() return "particles/status_fx/status_effect_legion_commander_duel.vpcf" end
function modifier_bristleback_bristleback_custom_buff_active:StatusEffectPriority() return MODIFIER_PRIORITY_HIGH  end
function modifier_bristleback_bristleback_custom_buff_active:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.speed = self.ability.talents.buff_speed
self.heal = self.ability.talents.buff_heal
self.heal_creeps = self.ability.talents.buff_heal_creeps

if not IsServer() then return end
self.parent:EmitSound("BB.Warpath_rampage")
self.parent:GenericParticle("particles/units/heroes/hero_ogre_magi/ogre_magi_bloodlust_buff.vpcf", self)
self.particle = self.parent:GenericParticle("particles/bristleback/back_buff_count.vpcf", self, true)
for i = 1,5 do 
  ParticleManager:SetParticleControl(self.particle, i, Vector(1, 0, 0)) 
end
self.parent:AddDamageEvent_out(self, true)
end

function modifier_bristleback_bristleback_custom_buff_active:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT,
}
end

function modifier_bristleback_bristleback_custom_buff_active:DamageEvent_out(params)
if not IsServer() then return end
if not self.parent:CheckLifesteal(params, 2) then return end

local heal = params.damage*self.heal
if params.unit:IsCreep() then 
  heal = heal / self.heal_creeps
end 
self.parent:GenericHeal(heal, self.ability, nil, nil, "modifier_bristle_back_3")
end

function modifier_bristleback_bristleback_custom_buff_active:GetModifierAttackSpeedBonus_Constant()
return self.speed
end


modifier_bristleback_bristleback_custom_taunt_effect = class(mod_visible)
function modifier_bristleback_bristleback_custom_taunt_effect:IsHidden() return self.ability.talents.has_legendary == 1 end
function modifier_bristleback_bristleback_custom_taunt_effect:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end
self.parent:GenericParticle("particles/bristleback/armor_buff.vpcf", self)
self.parent:EmitSound("BB.Taunt_ready")
end

function modifier_bristleback_bristleback_custom_taunt_effect:CheckState()
return
{
  [MODIFIER_STATE_CANNOT_MISS] = true
}
end



modifier_bristleback_bristleback_custom_legendary_active = class(mod_hidden)
function modifier_bristleback_bristleback_custom_legendary_active:OnCreated(table)
if not IsServer() then return end
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.parent:EmitSound("BB.Back_legendary_shield")
self.parent:EmitSound("BB.Back_legendary_active_vo")

local particle_1 = ParticleManager:CreateParticle("particles/units/heroes/hero_pangolier/pangolier_tailthump_buff.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(particle_1, 1, self.parent, PATTACH_ABSORIGIN_FOLLOW, nil, Vector(0,0,0), false) 
self:AddParticle(particle_1, false, false, -1, true, false)
ParticleManager:SetParticleControl(particle_1, 3, Vector( 255, 255, 255 ) )

local particle_2 = ParticleManager:CreateParticle("particles/units/heroes/hero_pangolier/pangolier_tailthump_buff_egg.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(particle_2, 1, self.parent, PATTACH_ABSORIGIN_FOLLOW, nil, Vector(0,0,0), false) 
self:AddParticle(particle_2, false, false, -1, true, false)

local particle_3 = ParticleManager:CreateParticle("particles/units/heroes/hero_pangolier/pangolier_tailthump_buff_streaks.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(particle_3, 1, self.parent, PATTACH_ABSORIGIN_FOLLOW, nil, Vector(0,0,0), false) 
self:AddParticle(particle_3, false, false, -1, true, false)

self.RemoveForDuel = true
self.damage = self.ability.talents.legendary_damage
self.count = 0
self.max_duration = self:GetRemainingTime()
self:OnIntervalThink()
self:StartIntervalThink(0.1)
end

function modifier_bristleback_bristleback_custom_legendary_active:AddStack(stack)
if not IsServer() then return end
self.count = self.count + stack
end

function modifier_bristleback_bristleback_custom_legendary_active:OnIntervalThink()
if not IsServer() then return end
local damage = self.ability.talents.legendary_damage_inc*math.floor(self.count/self.damage)
self.parent:UpdateUIshort({max_time = self.max_duration, time = self:GetElapsedTime(), stack = damage.."%", style = "BristBack"})
end


function modifier_bristleback_bristleback_custom_legendary_active:OnDestroy()
if not IsServer() then return end

if not self.parent:IsAlive() then
  self.parent:UpdateUIshort({hide = 1, style = "BristBack"})
  return
end

local damage = self.ability.talents.legendary_damage_inc*math.floor(self.count/self.damage)
self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_bristleback_custom_legendary_buff", {stack = damage, duration = self.ability.talents.legendary_effect_duration})
end


modifier_bristleback_bristleback_custom_legendary_buff = class(mod_hidden)
function modifier_bristleback_bristleback_custom_legendary_buff:GetStatusEffectName() return "particles/status_fx/status_effect_legion_commander_duel.vpcf" end
function modifier_bristleback_bristleback_custom_legendary_buff:StatusEffectPriority() return MODIFIER_PRIORITY_HIGH  end
function modifier_bristleback_bristleback_custom_legendary_buff:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.bva = self.ability.talents.legendary_bva

if not IsServer() then return end
self.parent:EmitSound("BB.Back_legendary_active")
self.parent:EmitSound("BB.Back_legendary_active2")
self.RemoveForDuel = true
self.max_duration = self:GetRemainingTime()
self:SetStackCount(table.stack)

self.parent:GenericParticle("particles/brist_proc.vpcf")  
self.legendary_particle = ParticleManager:CreateParticle( "particles/bloodseeker/thirst_legendary.vpcf", PATTACH_CUSTOMORIGIN, self.parent )
ParticleManager:SetParticleControlEnt( self.legendary_particle, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true )
ParticleManager:SetParticleControlEnt( self.legendary_particle, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", self.parent:GetAbsOrigin(), true )
ParticleManager:SetParticleControlEnt( self.legendary_particle, 2, self.parent, PATTACH_POINT_FOLLOW, "attach_attack2", self.parent:GetAbsOrigin(), true )
self:AddParticle(self.legendary_particle,false, false, -1, false, false)

self:OnIntervalThink()
self:StartIntervalThink(0.1)
end

function modifier_bristleback_bristleback_custom_legendary_buff:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
  MODIFIER_PROPERTY_MODEL_SCALE,
  MODIFIER_PROPERTY_BASE_ATTACK_TIME_CONSTANT
}
end

function modifier_bristleback_bristleback_custom_legendary_buff:GetModifierModelScale()
return 20
end

function modifier_bristleback_bristleback_custom_legendary_buff:GetModifierBaseAttackTimeConstant()
return self.bva
end

function modifier_bristleback_bristleback_custom_legendary_buff:GetModifierDamageOutgoing_Percentage()
return self:GetStackCount()
end

function modifier_bristleback_bristleback_custom_legendary_buff:OnIntervalThink()
if not IsServer() then return end
self.parent:UpdateUIshort({max_time = self.max_duration, time = self:GetRemainingTime(), stack = self:GetStackCount().."%", active = 1, style = "BristBack"})
end

function modifier_bristleback_bristleback_custom_legendary_buff:OnDestroy()
if not IsServer() then return end
self.parent:UpdateUIshort({hide = 1, style = "BristBack"})
end


modifier_bristleback_bristleback_custom_slow = class(mod_hidden)
function modifier_bristleback_bristleback_custom_slow:IsPurgable() return true end
function modifier_bristleback_bristleback_custom_slow:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.max = self.ability.talents.slow_duration
self.slow = self.ability.talents.slow_move
self.interval = 1
self.damage = self.ability.talents.slow_damage/self.max

if not IsServer() then return end
self.parent:GenericParticle("particles/items2_fx/sange_maim.vpcf", self)
if not self.parent:IsCreep() then
  self.parent:GenericParticle("particles/brist_proc.vpcf") 
end

self.damageTable = {victim = self.parent, attacker = self.caster, damage_type = self.ability.talents.slow_damage_type, damage_flags = DOTA_DAMAGE_FLAG_BYPASSES_PHYSICAL_BLOCK, ability = self.ability}
self:SetStackCount(self.max)
self:StartIntervalThink(self.interval)
end

function modifier_bristleback_bristleback_custom_slow:OnRefresh()
if not IsServer() then return end
self:SetStackCount(self.max)
end

function modifier_bristleback_bristleback_custom_slow:OnIntervalThink()
if not IsServer() then return end
self.damageTable.damage = self.damage*self.caster:GetAverageTrueAttackDamage(nil)
DoDamage(self.damageTable, "modifier_bristle_back_2")

self:DecrementStackCount()
if self:GetStackCount() <= 0 then 
  self:Destroy()
end

end

function modifier_bristleback_bristleback_custom_slow:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_bristleback_bristleback_custom_slow:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end