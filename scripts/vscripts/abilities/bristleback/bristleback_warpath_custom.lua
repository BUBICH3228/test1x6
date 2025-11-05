LinkLuaModifier("modifier_custom_bristleback_warpath", "abilities/bristleback/bristleback_warpath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_warpath_buff", "abilities/bristleback/bristleback_warpath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_warpath_legendary_crit", "abilities/bristleback/bristleback_warpath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_warpath_legendary_cast", "abilities/bristleback/bristleback_warpath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_warpath_bkb_cd", "abilities/bristleback/bristleback_warpath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_warpath_proc_attack", "abilities/bristleback/bristleback_warpath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_warpath_proc_cd", "abilities/bristleback/bristleback_warpath_custom", LUA_MODIFIER_MOTION_NONE)


bristleback_warpath_custom = class({})
bristleback_warpath_custom.talents = {}

function bristleback_warpath_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_dawnbreaker/dawnbreaker_fire_wreath_smash.vpcf", context )
PrecacheResource( "particle", "particles/brist_lowhp_.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_warpath_dust.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_warpath_dust.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_warpath.vpcf", context )
PrecacheResource( "particle", "particles/status_fx/status_effect_legion_commander_duel.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ogre_magi/ogre_magi_bloodlust_buff.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_sniper/sniper_headshot_slow.vpcf", context )
PrecacheResource( "particle", "particles/items2_fx/vindicators_axe_armor.vpcf", context )
PrecacheResource( "particle", "particles/back_stack_brist.vpcf", context )
PrecacheResource( "particle", "particles/bristleback/warpath_hit.vpcf", context )

end

function bristleback_warpath_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
   
  self.talents = 
  {
    damage_bonus = 0,

    armor_bonus = 0,
    status_bonus = 0,

    has_stack = 0,
    stack_inc = 0,
    stack_regen = 0,

    has_cdr = 0,
    move_max = caster:GetTalentValue("modifier_bristle_hero_8", "move_max", true),
    cdr_bonus = 0,
    move_bonus = 0,

    has_proc = 0,
    proc_bash = 0,
    proc_cd = caster:GetTalentValue("modifier_bristle_warpath_3", "talent_cd", true),
    proc_chance = caster:GetTalentValue("modifier_bristle_warpath_3", "chance", true),
    proc_damage = 0,

    has_bkb = 0,
    bkb_max = 0,
    bkb_duration = caster:GetTalentValue("modifier_bristle_warpath_4", "bkb", true),
    bkb_cd = caster:GetTalentValue("modifier_bristle_warpath_4", "talent_cd", true),

    has_legendary = 0,
    legendary_crit = caster:GetTalentValue("modifier_bristle_warpath_7", "damage", true),
    legendary_cd = caster:GetTalentValue("modifier_bristle_warpath_7", "talent_cd", true),
    legendary_cast = caster:GetTalentValue("modifier_bristle_warpath_7", "cast", true),
    legendary_cast_inc = caster:GetTalentValue("modifier_bristle_warpath_7", "cast_inc", true),
    legendary_stun = caster:GetTalentValue("modifier_bristle_warpath_7", "stun", true),
    legendary_radius = caster:GetTalentValue("modifier_bristle_warpath_7", "radius", true),
    legendary_range = caster:GetTalentValue("modifier_bristle_warpath_7", "range", true),
    legendary_duration = caster:GetTalentValue("modifier_bristle_warpath_7", "duration", true),
    legendary_max = caster:GetTalentValue("modifier_bristle_warpath_7", "max", true),
  }
end

if caster:HasTalent("modifier_bristle_warpath_1") then
  self.talents.damage_bonus = caster:GetTalentValue("modifier_bristle_warpath_1", "damage")
end

if caster:HasTalent("modifier_bristle_hero_4") then
  self.talents.armor_bonus = caster:GetTalentValue("modifier_bristle_hero_4", "armor")
  self.talents.status_bonus = caster:GetTalentValue("modifier_bristle_hero_4", "status")
end

if caster:HasTalent("modifier_bristle_warpath_2") then
  self.talents.has_stack = 1
  self.talents.stack_inc = caster:GetTalentValue("modifier_bristle_warpath_2", "stack")
  self.talents.stack_regen = caster:GetTalentValue("modifier_bristle_warpath_2", "regen")
end

if caster:HasTalent("modifier_bristle_warpath_3") then
  self.talents.has_proc = 1
  self.talents.proc_damage = caster:GetTalentValue("modifier_bristle_warpath_3", "damage")
  self.talents.proc_bash = caster:GetTalentValue("modifier_bristle_warpath_3", "stun")
end

if caster:HasTalent("modifier_bristle_hero_8") then
  self.talents.has_cdr = 1
  self.talents.cdr_bonus = caster:GetTalentValue("modifier_bristle_hero_8", "cdr")
  self.talents.move_bonus = caster:GetTalentValue("modifier_bristle_hero_8", "move")
end

if caster:HasTalent("modifier_bristle_warpath_4") then
  self.talents.has_bkb = 1
  self.talents.bkb_max = caster:GetTalentValue("modifier_bristle_warpath_4", "max")
end

if caster:HasTalent("modifier_bristle_warpath_7") then
  self.talents.has_legendary = 1
  self.tracker:UpdateUI()
end

end

function bristleback_warpath_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_bristleback_immortal_custom_4") then
    return "bristleback/bb_2022_immortal_ability_icon/bb_2022_immortal_warpath"
end
return "bristleback_warpath"
end

function bristleback_warpath_custom:GetIntrinsicModifierName() 
if not self:GetCaster():IsRealHero() then return end
return "modifier_custom_bristleback_warpath" 
end

function bristleback_warpath_custom:GetCooldown(iLevel)
if self.talents.has_legendary == 1 then
  return self.talents.legendary_cd
end
return 0
end

function bristleback_warpath_custom:GetCastPoint(iLevel)
if self.talents.has_legendary == 1 then 
  local caster = self:GetCaster()
  local cast = self.talents.legendary_cast
  if caster:HasModifier("modifier_custom_bristleback_warpath_legendary_cast") then 
    cast = cast + caster:GetUpgradeStack("modifier_custom_bristleback_warpath_legendary_cast")*self.talents.legendary_cast_inc
  end 
  return cast
end 
return 0
end

function bristleback_warpath_custom:GetCastRange(vector, hTarget)
if self.talents.has_legendary == 0 then return end
return (self.talents.legendary_range and self.talents.legendary_range or 0) - self:GetCaster():GetCastRangeBonus()
end

function bristleback_warpath_custom:GetAOERadius()
if self.talents.has_legendary == 0 then return end
return self.talents.legendary_radius
end

function bristleback_warpath_custom:GetBehavior()
if self.talents.has_legendary == 1 then
  return DOTA_ABILITY_BEHAVIOR_POINT + DOTA_ABILITY_BEHAVIOR_AOE
end
return DOTA_ABILITY_BEHAVIOR_PASSIVE
end

function bristleback_warpath_custom:OnAbilityPhaseStart()
local caster = self:GetCaster()

caster:EmitSound("BB.Warpath_legendary_swing")
local cast = self:GetCastPoint()

local full_duration = 1.8
local anim_k = full_duration / cast
local time_1 = cast * 0.4
local time_2 = cast * 0.8

caster:StartGestureWithPlaybackRate(ACT_DOTA_VICTORY, anim_k)

self.timer_1 = Timers:CreateTimer(time_1,function() 
  caster:EmitSound("BB.Warpath_legendary_swing")
end)

self.timer_2 = Timers:CreateTimer(time_2,function() 
  caster:EmitSound("BB.Warpath_legendary_swing") 
end)

return true 
end

function bristleback_warpath_custom:OnAbilityPhaseInterrupted()
if not IsServer() then return end
self:GetCaster():FadeGesture(ACT_DOTA_VICTORY)

if self.timer_1 ~= nil then
  Timers:RemoveTimer(self.timer_1)
end

if self.timer_2 ~= nil then
  Timers:RemoveTimer(self.timer_2)
end

end

function bristleback_warpath_custom:OnSpellStart()
local caster = self:GetCaster()

if self.timer_1 then
  Timers:RemoveTimer(self.timer_1)
end

if self.timer_2 then
  Timers:RemoveTimer(self.timer_2)
end

caster:RemoveModifierByName("modifier_custom_bristleback_warpath_legendary_cast")

local origin = self:GetCursorPosition()
local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_dawnbreaker/dawnbreaker_fire_wreath_smash.vpcf", PATTACH_WORLDORIGIN, caster)
ParticleManager:SetParticleControl(particle, 0, origin)
ParticleManager:ReleaseParticleIndex(particle)

caster:FadeGesture(ACT_DOTA_VICTORY)
caster:EmitSound("BB.Warpath_legendary")

caster:AddNewModifier(caster, self, "modifier_custom_bristleback_warpath_legendary_crit", {})
caster:AddNewModifier(caster, self, "modifier_tidehunter_anchor_smash_caster", {})

local mod = caster:FindModifierByName("modifier_custom_bristleback_warpath")
for _,enemy in pairs(caster:FindTargets(self.talents.legendary_radius, origin)) do 
  caster:PerformAttack(enemy, false, true, true, true, false, false, true)
  if mod then
    mod:ProcAttack(enemy)
  end
  enemy:AddNewModifier(caster, self, "modifier_stunned", {duration = self.talents.legendary_stun*(1 - enemy:GetStatusResistance())})
end 

caster:RemoveModifierByName("modifier_custom_bristleback_warpath_legendary_crit")
caster:RemoveModifierByName("modifier_tidehunter_anchor_smash_caster")
end


modifier_custom_bristleback_warpath = class(mod_hidden)
function modifier_custom_bristleback_warpath:OnCreated()
self.ability  = self:GetAbility()
self.parent   = self:GetParent()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.damage_per_stack = self.ability:GetSpecialValueFor("damage_per_stack")
self.ability.move_speed_per_stack = self.ability:GetSpecialValueFor("move_speed_per_stack")
self.ability.max_stacks = self.ability:GetSpecialValueFor("max_stacks")
self.ability.stack_duration = self.ability:GetSpecialValueFor("stack_duration")
end

function modifier_custom_bristleback_warpath:OnRefresh()
self.ability.damage_per_stack = self.ability:GetSpecialValueFor("damage_per_stack")
self.ability.move_speed_per_stack = self.ability:GetSpecialValueFor("move_speed_per_stack")
self.ability.max_stacks = self.ability:GetSpecialValueFor("max_stacks")
end

function modifier_custom_bristleback_warpath:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_LIMIT,
  MODIFIER_PROPERTY_MOVESPEED_MAX,
  MODIFIER_PROPERTY_IGNORE_MOVESPEED_LIMIT,
}
end

function modifier_custom_bristleback_warpath:GetModifierIgnoreMovespeedLimit()
return self.ability.talents.has_cdr == 1 and 1 or 0
end

function modifier_custom_bristleback_warpath:GetModifierMoveSpeed_Max()
return self.ability.talents.has_cdr == 1 and self.ability.talents.move_max or nil
end

function modifier_custom_bristleback_warpath:GetModifierMoveSpeed_Limit()
return self.ability.talents.has_cdr == 1 and self.ability.talents.move_max or nil
end

function modifier_custom_bristleback_warpath:ProcAttack(target, insta)
if not IsServer() then return end
if self.ability.talents.has_proc == 0 then return end
if not RollPseudoRandomPercentage(self.ability.talents.proc_chance, 6668, self.parent) then return end

local timer = 0.2
if insta then
  timer = 0
end

Timers:CreateTimer(timer, function()
  if IsValid(target) and target:IsAlive() and not target:IsAttackImmune() then
    if not target:HasModifier("modifier_custom_bristleback_warpath_proc_cd") then
       target:EmitSound("DOTA_Item.SkullBasher")
      target:AddNewModifier(self.parent, self.ability, "modifier_custom_bristleback_warpath_proc_cd", {duration = self.ability.talents.proc_cd})
      target:AddNewModifier(self.parent, self.ability, "modifier_bashed", {duration = (1 - target:GetStatusResistance())*self.ability.talents.proc_bash})
    end
    target:EmitSound("BB.Warpath_attack")

    local particle =  ParticleManager:CreateParticle("particles/bristleback/warpath_hit.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, target)
    ParticleManager:SetParticleControl(particle, 0, target:GetAbsOrigin() )
    ParticleManager:SetParticleControlEnt(particle, 1, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true)
    ParticleManager:ReleaseParticleIndex(particle)

    self.parent:AddNewModifier(self.parent, self.ability, "modifier_custom_bristleback_warpath_proc_attack", {duration = 0.2})
    self.parent:PerformAttack(target, true, true, true, true, false, false, true)
    self.parent:RemoveModifierByName("modifier_custom_bristleback_warpath_proc_attack")
  end
end)

end

function modifier_custom_bristleback_warpath:AddStack(hit_hero)
if not IsServer() then return end

if hit_hero and self.ability.talents.has_legendary == 1 and self.ability:GetCooldownTimeRemaining() <= 0 then
  self.parent:AddNewModifier(self.parent, self.ability, "modifier_custom_bristleback_warpath_legendary_cast", {duration = self.ability.talents.legendary_duration})
end

if self.parent:PassivesDisabled() then return end
self.parent:AddNewModifier(self.parent, self.ability, "modifier_custom_bristleback_warpath_buff", {duration = self.ability.stack_duration})
end

function modifier_custom_bristleback_warpath:UpdateUI()
if not IsServer() then return end
if not self.ability.talents.has_legendary == 0 then return end

local stack = 0
local override = nil
local interval = -1
local zero = nil
local mod = self.parent:FindModifierByName("modifier_custom_bristleback_warpath_legendary_cast")

if mod then
  stack = mod:GetStackCount()
end

if self.ability:GetCooldownTimeRemaining() > 0 then
  override = self.ability:GetCooldownTimeRemaining()
  interval = 0.1
  zero = 1
end

self.parent:UpdateUIlong({stack = stack, max = self.ability.talents.legendary_max, override_stack = override, use_zero = zero, style = "BristWarpath"})
self:StartIntervalThink(interval)
end

function modifier_custom_bristleback_warpath:OnIntervalThink()
if not IsServer() then return end
self:UpdateUI()
end


modifier_custom_bristleback_warpath_buff = class(mod_visible)
function modifier_custom_bristleback_warpath_buff:OnCreated()
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.max = self.ability.max_stacks + self.ability.talents.bkb_max
self.model = 50/self.max
self.damage_per_stack = self.ability.damage_per_stack + self.ability.talents.damage_bonus
self.move_speed_per_stack = self.ability.move_speed_per_stack + self.ability.talents.move_bonus

self.armor = self.ability.talents.armor_bonus/self.max
self.status = self.ability.talents.status_bonus/self.max
self.cdr = self.ability.talents.cdr_bonus/self.max
self.regen = self.ability.talents.stack_regen/self.max

if not IsServer() then return end
self.RemoveForDuel = true

local stack = self.ability.talents.has_stack == 1 and self.ability.talents.stack_inc or 1
for i = 1,stack do
  self:AddStack()
end

if self.ability.talents.has_bkb == 1 then
  self.parent:AddDamageEvent_inc(self, true)
end

end

function modifier_custom_bristleback_warpath_buff:OnRefresh()
self.damage_per_stack = self.ability.damage_per_stack + self.ability.talents.damage_bonus
self.move_speed_per_stack = self.ability.move_speed_per_stack + self.ability.talents.move_bonus
if not IsServer() then return end
self:AddStack()
end

function modifier_custom_bristleback_warpath_buff:AddStack()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
self.parent:GenericParticle("particles/units/heroes/hero_bristleback/bristleback_warpath_dust.vpcf", self)

local pfx_name = "particles/units/heroes/hero_bristleback/bristleback_warpath.vpcf"
if self.parent:HasModifier("modifier_bristleback_immortal_custom_4") then
  pfx_name = "particles/econ/items/bristleback/bristleback_2022_immortal/bristleback_2022_immortal_warpath.vpcf"
end
self.particle = ParticleManager:CreateParticle(pfx_name, PATTACH_POINT_FOLLOW, self.parent)
if self.parent:HasModifier("modifier_bristleback_immortal_custom_4") then
  local weapon_model = nil
  if self.parent.items_data_custom and self.parent.items_data_custom["weapon"] then
      weapon_model = self.parent.items_data_custom["weapon"]
  end
  ParticleManager:SetParticleControlEnt(self.particle, 3, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControlEnt(self.particle, 4, self.parent, PATTACH_POINT_FOLLOW, "attach_attack2", self.parent:GetAbsOrigin(), true)
  if weapon_model then
    ParticleManager:SetParticleControlEnt(self.particle, 6, weapon_model, PATTACH_POINT_FOLLOW, "attach_weapon", weapon_model:GetAbsOrigin(), true)
  else
    ParticleManager:SetParticleControlEnt(self.particle, 6, self.parent, PATTACH_POINT_FOLLOW, "attach_weapon", self.parent:GetAbsOrigin(), true)
  end
else
  ParticleManager:SetParticleControlEnt(self.particle, 3, self.parent, PATTACH_POINT_FOLLOW, "attach_attack2", self.parent:GetAbsOrigin(), true)
  ParticleManager:SetParticleControlEnt(self.particle, 4, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", self.parent:GetAbsOrigin(), true)
end
self:AddParticle(self.particle, false, false, -1, false, false)
end

function modifier_custom_bristleback_warpath_buff:DamageEvent_inc(params)
if not IsServer() then return end
if self:GetStackCount() < self.max then return end
if self.ability.talents.has_bkb == 0 then return end
if self.parent ~= params.unit then return end
local attacker = params.attacker:FindOwner()

if not attacker:IsUnit() or not attacker:IsRealHero() then return end
if self.parent:PassivesDisabled() then return end
if self.parent:HasModifier("modifier_custom_bristleback_warpath_bkb_cd") then return end
self.parent:EmitSound("DOTA_Item.MinotaurHorn.Cast")
self.parent:AddNewModifier(self.parent, self.ability, "modifier_custom_bristleback_warpath_bkb_cd", {duration = self.ability.talents.bkb_cd})
self.parent:AddNewModifier(self.parent, self.ability, "modifier_generic_debuff_immune", {duration = self.ability.talents.bkb_duration, effect = 2})
end

function modifier_custom_bristleback_warpath_buff:DeclareFunctions()
return 
{
  MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE,
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
  MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE,
  MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS,
  MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING,
  MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT,
  MODIFIER_PROPERTY_MODEL_SCALE
}
end

function modifier_custom_bristleback_warpath_buff:GetModifierPercentageCooldown()
return self.cdr*self:GetStackCount()
end
  
function modifier_custom_bristleback_warpath_buff:GetModifierPhysicalArmorBonus()
return self.armor*self:GetStackCount()
end
  
function modifier_custom_bristleback_warpath_buff:GetModifierStatusResistanceStacking()
return self.status*self:GetStackCount()
end

function modifier_custom_bristleback_warpath_buff:GetModifierConstantHealthRegen()
return self.regen*self:GetStackCount()
end

function modifier_custom_bristleback_warpath_buff:GetModifierPreAttack_BonusDamage()
return self.damage_per_stack * self:GetStackCount()
end

function modifier_custom_bristleback_warpath_buff:GetModifierMoveSpeedBonus_Percentage()
return self.move_speed_per_stack * self:GetStackCount()
end

function modifier_custom_bristleback_warpath_buff:GetModifierModelScale()
return self.model * self:GetStackCount()
end


modifier_custom_bristleback_warpath_legendary_cast = class(mod_hidden)
function modifier_custom_bristleback_warpath_legendary_cast:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.legendary_max

if not IsServer() then return end
self.mod = self.parent:FindModifierByName("modifier_custom_bristleback_warpath")
self:AddStack()
end

function modifier_custom_bristleback_warpath_legendary_cast:OnRefresh()
if not IsServer() then return end
self:AddStack()
end

function modifier_custom_bristleback_warpath_legendary_cast:AddStack()
if not IsServer() then return end 
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()

if not self.mod then return end
self.mod:UpdateUI()
end

function modifier_custom_bristleback_warpath_legendary_cast:OnDestroy()
if not IsServer() then return end
if not self.mod then return end
self.mod:UpdateUI()
end

modifier_custom_bristleback_warpath_legendary_crit = class(mod_hidden)
function modifier_custom_bristleback_warpath_legendary_crit:GetCritDamage() return self.damage end
function modifier_custom_bristleback_warpath_legendary_crit:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_PREATTACK_CRITICALSTRIKE
}
end

function modifier_custom_bristleback_warpath_legendary_crit:GetCritDamage() 
return self.damage 
end
function modifier_custom_bristleback_warpath_legendary_crit:GetModifierPreAttack_CriticalStrike() 
if self.parent:HasModifier("modifier_custom_bristleback_warpath_proc_attack") then return end
return self.damage 
end

function modifier_custom_bristleback_warpath_legendary_crit:OnCreated()
self.parent = self:GetParent()
self.damage = self:GetAbility().talents.legendary_crit
end

modifier_custom_bristleback_warpath_bkb_cd = class(mod_cd)
function modifier_custom_bristleback_warpath_bkb_cd:GetTexture() return "buffs/bristleback/warpath_4" end

modifier_custom_bristleback_warpath_proc_attack = class(mod_hidden)
function modifier_custom_bristleback_warpath_proc_attack:OnCreated()
self.damage = self:GetAbility().talents.proc_damage - 100
end

function modifier_custom_bristleback_warpath_proc_attack:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE
}
end

function modifier_custom_bristleback_warpath_proc_attack:GetModifierDamageOutgoing_Percentage()
if IsClient() then return end
return self.damage
end

modifier_custom_bristleback_warpath_proc_cd = class(mod_hidden)