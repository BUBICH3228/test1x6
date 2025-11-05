LinkLuaModifier( "modifier_centaur_stampede_custom", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_slow", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_tracker", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_legendary_thinker", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_legendary_unit", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_legendary_stack", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_legendary_damage", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_legendary_silence", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_str_reduce", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_recast", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_crit_attack", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_stampede_custom_damage_bonus", "abilities/centaur/centaur_stampede_custom", LUA_MODIFIER_MOTION_NONE )

centaur_stampede_custom = class({})
centaur_stampede_custom.talents = {}

function centaur_stampede_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_centaur/centaur_stampede_cast.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_centaur/centaur_stampede_overhead.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_centaur/centaur_stampede_cast.vpcf", context )
PrecacheResource( "particle", "particles/items2_fx/leashed.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_primal_beast/primal_beast_onslaught_charge_active.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stampede_vector.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stampede_legendary_start.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stampede_legendary_end.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stampede_legendary_cast.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stomp_legendary_stack.vpcf", context )
PrecacheResource( "particle", "particles/centaur/stampede_hit.vpcf", context )

end

function centaur_stampede_custom:UpdateTalents()
local caster = self:GetCaster()

if not self.init then
  self.talents =
  {
    has_damage = 0,
    damage_inc = 0,
    damage_bonus = caster:GetTalentValue("modifier_centaur_stampede_1", "bonus", true),
    damage_duration = caster:GetTalentValue("modifier_centaur_stampede_1", "duration", true),

    duration_inc = 0,
    cd_inc = 0,

    has_str = 0,
    str_bonus = 0,
    str_reduce = 0,
    str_duration = caster:GetTalentValue("modifier_centaur_hero_4", "duration", true),

    has_crit = 0,
    crit_damage = 0,
    crit_heal = 0,
    crit_cleave = caster:GetTalentValue("modifier_centaur_stampede_3", "cleave", true)/100,
    crit_range = caster:GetTalentValue("modifier_centaur_stampede_3", "range", true),
    crit_distance = caster:GetTalentValue("modifier_centaur_stampede_3", "distance", true),
    crit_legendary = caster:GetTalentValue("modifier_centaur_stampede_3", "legendary_stack", true) - 1,

    has_leash = 0,
    slow_duration = 0,

    has_bkb = 0,
    bkb_duration = caster:GetTalentValue("modifier_centaur_hero_8", "bkb", true),

    has_legendary = 0,
    legendary_stack_duration = caster:GetTalentValue("modifier_centaur_stampede_7", "stack_duration", true),
    legendary_stack_radius = caster:GetTalentValue("modifier_centaur_stampede_7", "stack_radius", true),
    legendary_max = caster:GetTalentValue("modifier_centaur_stampede_7", "max", true),
    legendary_slow = caster:GetTalentValue("modifier_centaur_stampede_7", "slow", true),
  }
end

if caster:HasTalent("modifier_centaur_stampede_1") then
  self.talents.has_damage = 1
  self.talents.damage_inc = caster:GetTalentValue("modifier_centaur_stampede_1", "damage")
end

if caster:HasTalent("modifier_centaur_stampede_2") then
  self.talents.cd_inc = caster:GetTalentValue("modifier_centaur_stampede_2", "cd")
  self.talents.duration_inc = caster:GetTalentValue("modifier_centaur_stampede_2", "duration")
end

if caster:HasTalent("modifier_centaur_hero_4") then
  self.talents.has_str = 1
  self.talents.str_bonus = caster:GetTalentValue("modifier_centaur_hero_4", "str")
  self.talents.str_reduce = caster:GetTalentValue("modifier_centaur_hero_4", "str_reduce")/100
  if IsServer() then
    caster:CalculateStatBonus(true)
  end
end

if caster:HasTalent("modifier_centaur_stampede_3") then
  self.talents.has_crit = 1
  self.talents.crit_damage = caster:GetTalentValue("modifier_centaur_stampede_3", "crit")
  self.talents.crit_heal = caster:GetTalentValue("modifier_centaur_stampede_3", "heal")/100

  if not self.crit_init then
    self.crit_init = true
    caster:AddDamageEvent_out(self.tracker, true)
    self.tracker.pos = caster:GetAbsOrigin()
    self.tracker:StartIntervalThink(0.2)
  end
end

if caster:HasTalent("modifier_centaur_stampede_4") then
  self.talents.has_leash = 1
  self.talents.slow_duration = caster:GetTalentValue("modifier_centaur_stampede_4", "duration", true)
end

if caster:HasTalent("modifier_centaur_hero_8") then
  self.talents.has_bkb = 1
end

if caster:HasTalent("modifier_centaur_stampede_7") then
  self.talents.has_legendary = 1
  self.tracker:UpdateUI()
  caster:AddAttackEvent_out(self.tracker, true)
end

end

function centaur_stampede_custom:GetAbilityTextureName()
local caster = self:GetCaster()
if caster:HasModifier("modifier_centaur_stampede_custom_recast") then
  return "stampede_recast"
end
if caster:HasModifier("modifier_centaur_immortal_custom_5") then
  return "centaur/cent_2022_immortal_ability_icon/cent_2022_immortal_stampede"
end
if caster:HasModifier("modifier_centaur_immortal_custom_6") then
  return "centaur/cent_2022_immortal_ability_icon/cent_2022_immortal_stampede_gold"
end
if caster:HasModifier("modifier_centaur_immortal_custom_7") then
  return "centaur/cent_2022_immortal_ability_icon/cent_2022_immortal_crimson_stampede"
end
return "centaur_stampede"
end

function centaur_stampede_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_centaur_stampede_custom_tracker"
end

function centaur_stampede_custom:GetBehavior()
local bonus = 0
if self.talents.has_bkb == 1 then
  bonus = DOTA_ABILITY_BEHAVIOR_IGNORE_PSEUDO_QUEUE
end
return DOTA_ABILITY_BEHAVIOR_NO_TARGET + DOTA_ABILITY_BEHAVIOR_IMMEDIATE + bonus
end

function centaur_stampede_custom:GetCooldown(level)
return self.BaseClass.GetCooldown( self, level ) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function centaur_stampede_custom:GetManaCost(level)
if self:GetCaster():HasModifier("modifier_centaur_stampede_custom_recast") then
  return 0
end
return self.BaseClass.GetManaCost(self, level)
end

function centaur_stampede_custom:GetAbilityTargetFlags()
if self.talents.has_leash == 1 then 
  return DOTA_UNIT_TARGET_FLAG_MAGIC_IMMUNE_ENEMIES
else 
  return DOTA_UNIT_TARGET_FLAG_NONE
end

end


function centaur_stampede_custom:DealDamage(target)
local caster = self:GetCaster()
local damage_str = self.strength_damage
local slow_duration = self.slow_duration + self.talents.slow_duration
local damage = damage_str*caster:GetStrength()

if self.talents.has_str == 1 then
  target:AddNewModifier(caster, self, "modifier_centaur_stampede_custom_str_reduce", {duration = self.talents.str_duration})
end

target:AddNewModifier(caster, caster:BkbAbility(self, self.talents.has_leash == 1), "modifier_centaur_stampede_custom_slow", {duration = slow_duration*(1 - target:GetStatusResistance())})
DoDamage({attacker = caster, ability = self, damage_type = DAMAGE_TYPE_MAGICAL, damage = damage, victim = target})
end


function centaur_stampede_custom:OnSpellStart()
local caster = self:GetCaster()
local duration = self.duration + self.talents.duration_inc
local mod = caster:FindModifierByName("modifier_centaur_stampede_custom_recast")

self:EndCd()

if mod then
  caster:EmitSound("Centaur.Stampede_bkb")
  caster:AddNewModifier(caster, self, "modifier_generic_debuff_immune", {duration = self.talents.bkb_duration, effect = 2})
  mod:Destroy()
  return
end

local targets = FindUnitsInRadius(caster:GetTeamNumber(), Vector(0, 0, 0), nil, FIND_UNITS_EVERYWHERE, DOTA_UNIT_TARGET_TEAM_FRIENDLY, DOTA_UNIT_TARGET_HERO, DOTA_UNIT_TARGET_FLAG_INVULNERABLE + DOTA_UNIT_TARGET_FLAG_OUT_OF_WORLD, 0, false )
caster:EmitSound("Hero_Centaur.Stampede.Cast")
caster:StartGesture(ACT_DOTA_CENTAUR_STAMPEDE)

if self.talents.has_bkb == 1 then
  caster:Purge(false, true, false, true, false)
  caster:AddNewModifier(caster, self, "modifier_centaur_stampede_custom_recast", {duration = duration})
  self:SetActivated(true)
  self:StartCooldown(0.2)
end

if self.talents.has_damage == 1 then
  caster:AddNewModifier(caster, self, "modifier_centaur_stampede_custom_damage_bonus", {duration = duration + self.talents.damage_duration})
end

for _,target in pairs(targets) do
  target:AddNewModifier(caster, self, "modifier_centaur_stampede_custom", {duration = duration})
end

end


modifier_centaur_stampede_custom = class(mod_visible)
function modifier_centaur_stampede_custom:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.speed = 100
self.distance_pass = 0

if self.caster:HasScepter() and self.caster == self.parent then
  self.speed = self.ability.scepter_stampede
end

self.distance_max = self.caster:GetTalentValue("modifier_centaur_stampede_4", "distance")
self.hit_radius = self.caster:GetTalentValue("modifier_centaur_stampede_4", "radius")
self.pos = self.parent:GetAbsOrigin()

if not IsServer() then return end
self.stomp_ability = self.parent:FindAbilityByName("centaur_hoof_stomp_custom")

local pfx_list = {"particles/units/heroes/hero_centaur/centaur_stampede.vpcf", "particles/units/heroes/hero_centaur/centaur_stampede_overhead.vpcf", "particles/units/heroes/hero_centaur/centaur_stampede_cast.vpcf"}
if self.caster:HasModifier("modifier_centaur_immortal_custom_5") then
  pfx_list = {"particles/econ/items/centaur/centaur_2022_immortal/centaur_2022_immortal_stampede.vpcf", "particles/econ/items/centaur/centaur_2022_immortal/centaur_2022_immortal_stampede_overhead.vpcf", "particles/econ/items/centaur/centaur_2022_immortal/centaur_2022_immortal_stampede_cast.vpcf"}
end
if self.caster:HasModifier("modifier_centaur_immortal_custom_6") then
  pfx_list = {"particles/econ/items/centaur/centaur_2022_immortal/centaur_2022_immortal_stampede_gold.vpcf", "particles/econ/items/centaur/centaur_2022_immortal/centaur_2022_immortal_stampede_gold_overhead.vpcf", "particles/econ/items/centaur/centaur_2022_immortal/centaur_2022_immortal_stampede_cast_gold.vpcf"}
end
if self.caster:HasModifier("modifier_centaur_immortal_custom_7") then
  pfx_list = {"particles/econ/items/centaur/centaur_2022_immortal/centaur_2022_immortal_stampede_crimson.vpcf", "particles/econ/items/centaur/centaur_2022_immortal/centaur_2022_immortal_stampede_crimson_overhead.vpcf", "particles/econ/items/centaur/centaur_2022_immortal/centaur_2022_immortal_stampede_cast_crimson.vpcf"}
end
self.parent:EmitSound("Hero_Centaur.Stampede.Movement")
self.over_head = self.parent:GenericParticle(pfx_list[2], self, true)
self.parent:GenericParticle(pfx_list[1], self)
self.parent:GenericParticle(pfx_list[3])

if self.parent ~= self.caster then return end

self.radius = self.ability.radius
self.targets = {}

self.interval_think = 0
self:OnIntervalThink()
self:StartIntervalThink(FrameTime())
end

function modifier_centaur_stampede_custom:OnIntervalThink()
if not IsServer() then return end
ParticleManager:SetParticleControlForward(self.over_head, 0, self:GetParent():GetForwardVector())
ParticleManager:SetParticleControlForward(self.over_head, 1, self:GetParent():GetForwardVector())
self.interval_think = self.interval_think + FrameTime()
if self.interval_think >= 0.1 then
  self.interval_think = 0

  local targets = self.caster:FindTargets(self.radius)
  if #targets <= 0 then return end

  for _,target in pairs(targets) do
    if not self.targets[target:entindex()] then
        self.targets[target:entindex()] = true

        if self.stomp_ability and not self.cd_proc then
          self.cd_proc = true
          self.stomp_ability:ProcCd()
        end

        self.ability:DealDamage(target)
        target:EmitSound("Hero_Centaur.Stampede.Stun")
    end
  end
end

end

function modifier_centaur_stampede_custom:CheckState()
return
{
  [MODIFIER_STATE_UNSLOWABLE] = true,
  [MODIFIER_STATE_NO_UNIT_COLLISION] = true
}
end

function modifier_centaur_stampede_custom:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_centaur_stampede_custom:GetModifierMoveSpeedBonus_Percentage()
return self.speed
end

function modifier_centaur_stampede_custom:GetActivityTranslationModifiers()
return "haste"
end

function modifier_centaur_stampede_custom:OnDestroy()
if not IsServer() then return end
self.parent:StopSound("Hero_Centaur.Stampede.Movement")
self.parent:RemoveModifierByName("modifier_centaur_stampede_custom_recast")

if self.parent == self.caster then
  self.ability:StartCd()
end

end



modifier_centaur_stampede_custom_tracker = class(mod_hidden)
function modifier_centaur_stampede_custom_tracker:IsHidden() return self.ability.talents.has_crit == 0 or self.parent:HasModifier("modifier_centaur_stampede_custom_crit_attack") end
function modifier_centaur_stampede_custom_tracker:GetTexture() return "buffs/centaur/stampede_3" end
function modifier_centaur_stampede_custom_tracker:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.legendary_ability = self.parent:FindAbilityByName("centaur_stampede_custom_legendary")
if self.legendary_ability then
  self.legendary_ability:UpdateTalents()
end

self.ability.duration = self.ability:GetSpecialValueFor("duration")
self.ability.strength_damage = self.ability:GetSpecialValueFor("strength_damage")  
self.ability.slow_duration = self.ability:GetSpecialValueFor("slow_duration")
self.ability.radius = self.ability:GetSpecialValueFor("radius")
self.ability.slow_movement_speed = self.ability:GetSpecialValueFor("slow_movement_speed")
self.ability.scepter_stampede = self.ability:GetSpecialValueFor("scepter_stampede")

self.pos = self.parent:GetAbsOrigin()
end

function modifier_centaur_stampede_custom_tracker:OnRefresh()
self.ability.duration = self.ability:GetSpecialValueFor("duration")
self.ability.strength_damage = self.ability:GetSpecialValueFor("strength_damage")  
end

function modifier_centaur_stampede_custom_tracker:OnIntervalThink()
if not IsServer() then return end
if not self.parent:IsAlive() then return end
if self.ability.talents.has_crit == 0 then return end

point = self.parent:GetAbsOrigin()
local dist = (point - self.pos):Length2D()
self.pos = point

if self.parent:HasModifier("modifier_centaur_stampede_custom_crit_attack") then return end
self:SetStackCount(self:GetStackCount() + dist)
  
if self:GetStackCount() >= self.ability.talents.crit_distance then
  self:SetStackCount(0)
  self.parent:AddNewModifier(self.parent, self.ability, "modifier_centaur_stampede_custom_crit_attack", {})
end

end

function modifier_centaur_stampede_custom_tracker:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_STATS_STRENGTH_BONUS,
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE
}
end

function modifier_centaur_stampede_custom_tracker:GetModifierBonusStats_Strength()
return self.ability.talents.str_bonus
end

function modifier_centaur_stampede_custom_tracker:GetModifierDamageOutgoing_Percentage()
return self.parent:HasModifier("modifier_centaur_stampede_custom_damage_bonus") and self.ability.talents.damage_inc*self.ability.talents.damage_bonus or self.ability.talents.damage_inc
end

function modifier_centaur_stampede_custom_tracker:AttackEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
if not params.target:IsUnit() then return end
if params.no_attack_cooldown then return end

if self.ability.talents.has_legendary == 0 then return end
if not self.legendary_ability or self.legendary_ability:GetCooldownTimeRemaining() > 0 then return end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_centaur_stampede_custom_legendary_stack", {duration = self.ability.talents.legendary_stack_duration})
end

function modifier_centaur_stampede_custom_tracker:DamageEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
if not params.unit:IsUnit() then return end

local target = params.unit

local mod = self.parent:FindModifierByName("modifier_centaur_stampede_custom_crit_attack")
if not mod or not mod.record or mod.record ~= params.record then return end

local heal = params.damage*self.ability.talents.crit_heal

self.parent:GenericHeal(heal, self.ability, false, "particles/units/heroes/hero_bloodseeker/bloodseeker_bloodbath.vpcf", "modifier_centaur_stampede_3")
target:EmitSound("Centaur.Stomp_crit_attack1")
target:EmitSound("Centaur.Stomp_crit_attack2")

DoCleaveAttack(self.parent, target,self.ability, params.original_damage*self.ability.talents.crit_cleave, 150, 360, 650, "particles/econ/items/sven/sven_ti7_sword/sven_ti7_sword_spell_great_cleave_gods_strength.vpcf")

local vec = (target:GetAbsOrigin() - self.parent:GetAbsOrigin()):Normalized()

local coup_pfx = ParticleManager:CreateParticle("particles/units/heroes/hero_phantom_assassin/phantom_assassin_crit_impact.vpcf", PATTACH_ABSORIGIN_FOLLOW, target)
ParticleManager:SetParticleControlEnt( coup_pfx, 0, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetOrigin(), true )
ParticleManager:SetParticleControl( coup_pfx, 1, target:GetOrigin() )
ParticleManager:SetParticleControlForward( coup_pfx, 1, -vec )
ParticleManager:ReleaseParticleIndex( coup_pfx )

local particle_edge_fx = ParticleManager:CreateParticle("particles/centaur/stomp_crit.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, target)
ParticleManager:SetParticleControlEnt(particle_edge_fx, 0, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true )
ParticleManager:SetParticleControlForward(particle_edge_fx, 2, vec)
ParticleManager:ReleaseParticleIndex(particle_edge_fx)

self.parent:GenericParticle("particles/centaur/stomp_crit_hit.vpcf")

if self.ability.talents.has_legendary == 1 and self.legendary_ability and self.legendary_ability:GetCooldownTimeRemaining() <= 0 then
  for i = 1,self.ability.talents.crit_legendary do
    self.parent:AddNewModifier(self.parent, self.ability, "modifier_centaur_stampede_custom_legendary_stack", {duration = self.ability.talents.legendary_stack_duration})
  end
end

mod:Destroy()
end

function modifier_centaur_stampede_custom_tracker:UpdateUI()
if not IsServer() then return end
if not self.ability.talents.has_legendary == 0 then return end
local stack = 0
local mod = self.parent:FindModifierByName("modifier_centaur_stampede_custom_legendary_stack")

if mod then
  stack = mod:GetStackCount()
  if self.legendary_ability then
    self.legendary_ability:SetActivated(true)
  end
elseif self.legendary_ability then
  self.legendary_ability:SetActivated(false)
end

self.parent:UpdateUIlong({stack = stack, max = self.ability.talents.legendary_max, style = "CentaurStampede"})
end




modifier_centaur_stampede_custom_slow = class({})
function modifier_centaur_stampede_custom_slow:IsHidden() return false end
function modifier_centaur_stampede_custom_slow:GetTexture() return "centaur_stampede" end
function modifier_centaur_stampede_custom_slow:IsPurgable() return self.ability.talents.has_leash == 0 end
function modifier_centaur_stampede_custom_slow:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self.caster:FindAbilityByName("centaur_stampede_custom")
if not self.ability then 
  self:Destroy()
  return
end

self.slow = self.ability.slow_movement_speed
if not IsServer() then return end
self.parent:GenericParticle("particles/items2_fx/leashed.vpcf", self)

if not self.parent:IsRealHero() then return end
if self.caster:GetQuest() ~= "Centaur.Quest_8" then return end
if self.caster:QuestCompleted() then return end

self.interval = 0.1
self:StartIntervalThink(self.interval)
end


function modifier_centaur_stampede_custom_slow:OnIntervalThink()
if not IsServer() then return end
self.caster:UpdateQuest(self.interval)
end

function modifier_centaur_stampede_custom_slow:DeclareFunctions()
return
{ 
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_centaur_stampede_custom_slow:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end

function modifier_centaur_stampede_custom_slow:CheckState()
if self.ability.talents.has_leash == 0 then return end
return
{
  [MODIFIER_STATE_TETHERED] = true
}
end



centaur_stampede_custom_legendary = class({})

function centaur_stampede_custom_legendary:CreateTalent()
self:SetHidden(false)
self:UpdateVectorValues()
end

function centaur_stampede_custom_legendary:UpdateTalents()
local caster = self:GetCaster()

if not self.init and caster:HasTalent("modifier_centaur_stampede_7") then
  self.init = true
  if IsServer() and not self:IsTrained() then
    self:SetLevel(1)
    self:SetActivated(false)
  end
  self.cd = caster:GetTalentValue("modifier_centaur_stampede_7", "talent_cd", true)
  self.duration = caster:GetTalentValue("modifier_centaur_stampede_7", "duration", true)
  self.max_stack = caster:GetTalentValue("modifier_centaur_stampede_7", "max", true)
  self.silence = caster:GetTalentValue("modifier_centaur_stampede_7", "silence", true)
  self.damage = caster:GetTalentValue("modifier_centaur_stampede_7", "damage", true)

  self.width = self:GetSpecialValueFor("width")
  self.interval = self:GetSpecialValueFor("interval")  
  self.speed = self:GetSpecialValueFor("speed")     
  self.hit_radius = self:GetSpecialValueFor("hit_radius")
  self.hit_stun = self:GetSpecialValueFor("hit_stun")
  self.hit_knock = self:GetSpecialValueFor("hit_knock") 
  self.distance = self:GetSpecialValueFor("distance")
end

if caster:HasTalent("modifier_centaur_stampede_4") then
  self.has_leash = 1
end

end


function centaur_stampede_custom_legendary:GetCooldown()
return self.cd
end

function centaur_stampede_custom_legendary:OnVectorCastStart(vStartLocation, vDirection)
local caster = self:GetCaster()

local mod = caster:FindModifierByName("modifier_centaur_stampede_custom_legendary_stack")
if not mod then return end

local stack = mod:GetStackCount()
local duration = stack*self.duration + 0.2
mod:Destroy()

local point = vStartLocation
local vec = vDirection

if self:GetCursorPosition() == caster:GetAbsOrigin() then
  point = caster:GetAbsOrigin() + caster:GetForwardVector()*10
  vec = caster:GetForwardVector()
end

caster:EmitSound("Centaur.Stampede_legendary_cast1")

local particle = ParticleManager:CreateParticle( "particles/centaur/stampede_legendary_cast.vpcf", PATTACH_ABSORIGIN_FOLLOW, caster )
ParticleManager:SetParticleControlEnt( particle, 1, caster, PATTACH_POINT_FOLLOW, "attach_head", caster:GetOrigin(), true )
ParticleManager:ReleaseParticleIndex( particle ) 

particle = ParticleManager:CreateParticle( "particles/items_fx/drum_of_endurance_buff.vpcf", PATTACH_ABSORIGIN_FOLLOW, caster )
ParticleManager:DestroyParticle(particle, false)
ParticleManager:ReleaseParticleIndex( particle ) 

CreateModifierThinker(caster, self, "modifier_centaur_stampede_custom_legendary_thinker", {duration = duration, stack = stack, x = vec.x, y = vec.y}, point, caster:GetTeamNumber(), false)
end


modifier_centaur_stampede_custom_legendary_thinker = class(mod_hidden)
function modifier_centaur_stampede_custom_legendary_thinker:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.distance_start = 100
self.width = self.ability.width
self.interval = self.ability.interval
self.hit_radius = self.ability.hit_radius
self.distance = self.ability.distance
self.speed = self.ability.speed

if not IsServer() then return end

self.stack = table.stack

if self.stack >= self.ability.max_stack then
  self.caster:EmitSound("Centaur.Stampede_legendary_cast2")
end

self.vec = Vector(table.x, table.y, 0)
self.center_point = self.parent:GetAbsOrigin() - self.distance_start*self.vec
local line_pos = self.center_point + self.vec*self.width

self.left = RotatePosition(self.center_point, QAngle(0, 90, 0), line_pos)
self.right = RotatePosition(self.center_point, QAngle(0, -90, 0), line_pos)

self.dir = (self.right - self.left)
self.length = self.dir:Length2D()
self.dir = self.dir:Normalized()

self.last_left = 0
self.last_right = 0

self.parent:SetAbsOrigin(GetGroundPosition((self.parent:GetAbsOrigin() + self.vec*self.distance/2), nil))
self.parent:EmitSound("Centaur.Stampede_legendary_thinker")

self.units = {}
self:OnIntervalThink()
self:StartIntervalThink(self.interval)
end

function modifier_centaur_stampede_custom_legendary_thinker:OnDestroy()
if not IsServer() then return end

self.parent:StopSound("Centaur.Stampede_legendary_thinker")
end

function modifier_centaur_stampede_custom_legendary_thinker:OnIntervalThink()
if not IsServer() then return end

local length
local count = 0

repeat length = RandomInt(0, self.length/2)
  count = count + 1
until (math.abs(length - self.last_left) > self.hit_radius) or (count >= 20)
 
count = 0

local point = self.center_point + self.dir*length
self.last_left = length
self:SpawnUnit(point)


repeat length = RandomInt(0, self.length/2)
  count = count + 1
until ((math.abs(length - self.last_right) > self.hit_radius) and (math.abs(length - self.last_left) > self.hit_radius)) or (count >= 20)
 
point = self.center_point - self.dir*length
self.last_right = length
self:SpawnUnit(point)

self:StartIntervalThink(self.interval)
end

function modifier_centaur_stampede_custom_legendary_thinker:SpawnUnit(point)
if not IsServer() then return end

local unit = CreateUnitByName("custom_centaur_scepter_unit_"..tostring(RandomInt(1, 2)), point, false, self.caster, self.caster, self.caster:GetTeamNumber())
unit.owner = self.caster
unit:SetForwardVector(self.vec)
unit:FaceTowards(unit:GetAbsOrigin() + self.vec*5)
unit:AddNewModifier(self.caster, self.ability, "modifier_centaur_stampede_custom_legendary_unit", {duration = self.distance/self.speed + 2, stack = self.stack, x = self.vec.x, y = self.vec.y})
end


modifier_centaur_stampede_custom_legendary_unit = class(mod_hidden)
function modifier_centaur_stampede_custom_legendary_unit:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()
self.distance = self.ability.distance
self.hit_radius = self.ability.hit_radius
self.hit_stun = self.ability.hit_stun
self.hit_knock = self.ability.hit_knock
self.silence = self.ability.silence
self.speed = self.ability.speed
self.max = self.ability.max_stack
self.silence = self.ability.silence

if not IsServer() then return end
self.stack = table.stack

local pfx_list = {"particles/units/heroes/hero_centaur/centaur_stampede.vpcf", "particles/units/heroes/hero_centaur/centaur_stampede_overhead.vpcf", "particles/units/heroes/hero_centaur/centaur_stampede_cast.vpcf"}

if self.stack >= self.max then
  self.stampede_particle = self.parent:GenericParticle(pfx_list[2], self, true)
  self.parent:GenericParticle(pfx_list[3])
end

self.parent:GenericParticle(pfx_list[1], self)
self.parent:EmitSound("Hero_Centaur.Stampede.Movement")

local effect = ParticleManager:CreateParticle("particles/centaur/stampede_legendary_start.vpcf", PATTACH_CUSTOMORIGIN, self.parent)
ParticleManager:SetParticleControlEnt( effect, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetOrigin(), true )
ParticleManager:ReleaseParticleIndex(effect)

self.stampede_particle = nil
self.targets = {}

self.dir = Vector(table.x, table.y, 0)
self.final_point = self.parent:GetAbsOrigin() + self.dir*self.distance

self.pass = 0
self.position = self.parent:GetAbsOrigin()

self:OnIntervalThink()
self:StartIntervalThink(0.2)
end

function modifier_centaur_stampede_custom_legendary_unit:CheckState()
return
{
  [MODIFIER_STATE_NO_HEALTH_BAR] = true,
  [MODIFIER_STATE_OUT_OF_GAME] = true,
  [MODIFIER_STATE_DISARMED] = true,
  [MODIFIER_STATE_UNSELECTABLE] = true,
  [MODIFIER_STATE_UNTARGETABLE] = true,
  [MODIFIER_STATE_FLYING_FOR_PATHING_PURPOSES_ONLY] = true,
  [MODIFIER_STATE_NO_UNIT_COLLISION] = true,
  [MODIFIER_STATE_INVULNERABLE] = true
}
end

function modifier_centaur_stampede_custom_legendary_unit:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_ABSOLUTE,
  MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS
}
end

function modifier_centaur_stampede_custom_legendary_unit:GetActivityTranslationModifiers()
return "haste"
end

function modifier_centaur_stampede_custom_legendary_unit:GetModifierMoveSpeed_Absolute()
return self.speed
end

function modifier_centaur_stampede_custom_legendary_unit:OnIntervalThink()
if not IsServer() then return end

self.parent:MoveToPosition(self.final_point + self.dir*500)

local point = self.parent:GetAbsOrigin()
self.pass = self.pass + (point - self.position):Length2D()
self.position = point

if self.pass >= self.distance then
  self:Destroy()
  return
end

for _,target in pairs(self.parent:FindTargets(self.hit_radius)) do
  if not self.targets[target:entindex()] then
    self.targets[target:entindex()] = true
    target:EmitSound("Hero_Centaur.Stampede.Stun")

    if self.stack >= self.max then
      target:AddNewModifier(self.caster, self.caster:BkbAbility(self.ability, self.ability.has_leash == 1), "modifier_centaur_stampede_custom_legendary_silence", {duration = (1 - target:GetStatusResistance())*self.silence})
    end

    self.caster:AddNewModifier(self.caster, self.ability, "modifier_centaur_stampede_custom_legendary_damage", {duration = 1})
    self.caster:PerformAttack(target, true, true, true, true, false, false, true)
    self.caster:RemoveModifierByName("modifier_centaur_stampede_custom_legendary_damage")

    local center = target:GetAbsOrigin() - self.dir*10
    local knockbackProperties =
    {
      center_x = center.x,
      center_y = center.y,
      center_z = center.z,
      duration = self.hit_stun,
      knockback_duration = self.hit_stun,
      knockback_distance = self.hit_knock,
      knockback_height = 30,
      should_stun = 1,
    }
    target:AddNewModifier( self.caster, self.caster:BkbAbility(self.ability, self.ability.has_leash == 1), "modifier_knockback", knockbackProperties )
  end
end

end


function modifier_centaur_stampede_custom_legendary_unit:OnDestroy()
if not IsServer() then return end

local effect = ParticleManager:CreateParticle("particles/centaur/stampede_legendary_end.vpcf", PATTACH_WORLDORIGIN, nil)
ParticleManager:SetParticleControl( effect, 0, self.parent:GetOrigin())
ParticleManager:ReleaseParticleIndex(effect)

self.parent:StopSound("Hero_Centaur.Stampede.Movement")
UTIL_Remove(self.parent)
end


modifier_centaur_stampede_custom_legendary_damage = class(mod_hidden)
function modifier_centaur_stampede_custom_legendary_damage:OnCreated()
self.damage = self:GetAbility().damage - 100
end

function modifier_centaur_stampede_custom_legendary_damage:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE
}
end

function modifier_centaur_stampede_custom_legendary_damage:GetModifierDamageOutgoing_Percentage()
if IsClient() then return end
return self.damage
end

modifier_centaur_stampede_custom_legendary_silence = class({})
function modifier_centaur_stampede_custom_legendary_silence:IsHidden() return true end
function modifier_centaur_stampede_custom_legendary_silence:IsPurgable() return true end
function modifier_centaur_stampede_custom_legendary_silence:OnCreated(table)
self.ability = self:GetCaster():FindAbilityByName("centaur_stampede_custom")
if not self.ability then 
  self:Destroy()
  return
end

self.slow = self.ability.talents.legendary_slow
end

function modifier_centaur_stampede_custom_legendary_silence:CheckState()
return
{
  [MODIFIER_STATE_SILENCED] = true,
}
end

function modifier_centaur_stampede_custom_legendary_silence:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_centaur_stampede_custom_legendary_silence:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end

function modifier_centaur_stampede_custom_legendary_silence:GetEffectName() return "particles/generic_gameplay/generic_silenced.vpcf" end
function modifier_centaur_stampede_custom_legendary_silence:ShouldUseOverheadOffset() return true end
function modifier_centaur_stampede_custom_legendary_silence:GetEffectAttachType() return PATTACH_OVERHEAD_FOLLOW end


modifier_centaur_stampede_custom_legendary_stack = class(mod_hidden)
function modifier_centaur_stampede_custom_legendary_stack:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.max = self.ability.talents.legendary_max
self.radius = self.ability.talents.legendary_stack_radius
self.duration = self.ability.talents.legendary_stack_duration

if not IsServer() then return end
self.mod = self.parent:FindModifierByName("modifier_centaur_stampede_custom_tracker")

self:SetStackCount(1)
self:StartIntervalThink(0.2)
end

function modifier_centaur_stampede_custom_legendary_stack:OnIntervalThink()
if not IsServer() then return end
local targets = FindUnitsInRadius( self.parent:GetTeamNumber(), self.parent:GetAbsOrigin(), nil, self.radius, DOTA_UNIT_TARGET_TEAM_ENEMY, DOTA_UNIT_TARGET_HERO, DOTA_UNIT_TARGET_FLAG_INVULNERABLE + DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE, FIND_CLOSEST, false )

if #targets > 0 then
  self:SetDuration(self.duration, true)
end

end

function modifier_centaur_stampede_custom_legendary_stack:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_centaur_stampede_custom_legendary_stack:OnStackCountChanged()
if not IsServer() then return end
if not self.mod then return end
self.mod:UpdateUI()
end

function modifier_centaur_stampede_custom_legendary_stack:OnDestroy()
if not IsServer() then return end
if not self.mod then return end
self.mod:UpdateUI()
end

modifier_centaur_stampede_custom_str_reduce = class(mod_hidden)
function modifier_centaur_stampede_custom_str_reduce:OnCreated()
self:GetParent():AddPercentStat({str = self:GetAbility().talents.str_reduce}, self)
end


modifier_centaur_stampede_custom_crit_attack = class(mod_visible)
function modifier_centaur_stampede_custom_crit_attack:GetTexture() return "buffs/centaur/stampede_3" end
function modifier_centaur_stampede_custom_crit_attack:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.crit = self.ability.talents.crit_damage
self.range = self.ability.talents.crit_range
self.record = nil

if not IsServer() then return end
self.parent:GenericParticle("particles/centaur/stomp_attack.vpcf", self, true)
self.parent:EmitSound("Centaur.Stomp_crit_ready")
end

function modifier_centaur_stampede_custom_crit_attack:CheckState()
return
{
  [MODIFIER_STATE_CANNOT_MISS] = true
}
end

function modifier_centaur_stampede_custom_crit_attack:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_PREATTACK_CRITICALSTRIKE,
  MODIFIER_PROPERTY_ATTACK_RANGE_BONUS
}
end

function modifier_centaur_stampede_custom_crit_attack:GetModifierAttackRangeBonus()
return self.range
end

function modifier_centaur_stampede_custom_crit_attack:GetModifierPreAttack_CriticalStrike(params)
if self.parent:HasModifier("modifier_centaur_stampede_custom_legendary_damage") then return end
self.record = params.record
return self.crit
end

function modifier_centaur_stampede_custom_crit_attack:GetCritDamage()
return self.crit
end


modifier_centaur_stampede_custom_damage_bonus = class(mod_visible)
function modifier_centaur_stampede_custom_damage_bonus:IsHidden() return self.parent:HasModifier("modifier_centaur_stampede_custom") end
function modifier_centaur_stampede_custom_damage_bonus:GetTexture() return "buffs/centaur/stampede_1" end
function modifier_centaur_stampede_custom_damage_bonus:OnCreated()
self.parent = self:GetParent()
end


modifier_centaur_stampede_custom_recast = class(mod_hidden)