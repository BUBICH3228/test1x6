LinkLuaModifier("modifier_custom_bristleback_quillspray_thinker", "abilities/bristleback/bristleback_quill_spray_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_quill_spray", "abilities/bristleback/bristleback_quill_spray_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_quill_spray_tracker", "abilities/bristleback/bristleback_quill_spray_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_quill_spray_autocast", "abilities/bristleback/bristleback_quill_spray_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_quill_spray_silence", "abilities/bristleback/bristleback_quill_spray_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_quill_spray_silence_cd", "abilities/bristleback/bristleback_quill_spray_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_custom_bristleback_quill_spray_legendary", "abilities/bristleback/bristleback_quill_spray_custom", LUA_MODIFIER_MOTION_NONE)

bristleback_quill_spray_custom = class({})
bristleback_quill_spray_custom.talents = {}

function bristleback_quill_spray_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_quill_spray_conical.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_quill_spray.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_quill_spray_impact.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_quill_spray_hit.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_quill_spray_hit_creep.vpcf", context )
PrecacheResource( "particle", "particles/lc_lowhp.vpcf", context )
PrecacheResource( "particle", "particles/brist_proc.vpcf", context )
end

function bristleback_quill_spray_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
    
  self.talents = 
  {
    range_bonus = 0,

    damage_inc = 0,
    damage_max_inc = 0,

    has_heal = 0,
    heal_lifesteal = 0,
    heal_passive = caster:GetTalentValue("modifier_bristle_spray_2", "passive", true),
    heal_creeps = caster:GetTalentValue("modifier_bristle_spray_2", "creeps", true),

    damage_reduce = 0,
    heal_reduce = 0,
    reduce_max = caster:GetTalentValue("modifier_bristle_hero_2", "max", true),

    has_cd = 0,
    cd_inc = 0,
    cd_bonus = caster:GetTalentValue("modifier_bristle_spray_3", "bonus", true),
    cd_health = caster:GetTalentValue("modifier_bristle_spray_3", "health", true),

    has_silence = 0,
    silence_duration = caster:GetTalentValue("modifier_bristle_spray_4", "silence", true),
    silence_slow = caster:GetTalentValue("modifier_bristle_spray_4", "slow", true),
    silence_cd = caster:GetTalentValue("modifier_bristle_spray_4", "talent_cd", true),
    duration_inc = 0,
    silence_max = caster:GetTalentValue("modifier_bristle_spray_4", "max", true),

    has_legendary = 0,
    legendary_cost = caster:GetTalentValue("modifier_bristle_spray_7", "cost", true)/100,
    legendary_cd_inc = caster:GetTalentValue("modifier_bristle_spray_7", "cd_inc", true),
    legendary_cd = caster:GetTalentValue("modifier_bristle_spray_7", "talent_cd", true),
    legendary_count = caster:GetTalentValue("modifier_bristle_spray_7", "count", true),
    legendary_damage = caster:GetTalentValue("modifier_bristle_spray_7", "damage", true),
  }

end

if caster:HasTalent("modifier_bristle_hero_1") then
  self.talents.range_bonus = caster:GetTalentValue("modifier_bristle_hero_1", "range")
end

if caster:HasTalent("modifier_bristle_spray_1") then
  self.talents.damage_inc = caster:GetTalentValue("modifier_bristle_spray_1", "damage")/100
  self.talents.damage_max_inc = caster:GetTalentValue("modifier_bristle_spray_1", "damage_max")/100
end

if caster:HasTalent("modifier_bristle_spray_2") then
  self.talents.has_heal = 1
  self.talents.heal_lifesteal = caster:GetTalentValue("modifier_bristle_spray_2", "heal")/100
end

if caster:HasTalent("modifier_bristle_hero_2") then
  self.talents.damage_reduce = caster:GetTalentValue("modifier_bristle_hero_2", "damage_reduce")/self.talents.reduce_max
  self.talents.heal_reduce = caster:GetTalentValue("modifier_bristle_hero_2", "heal_reduce")/self.talents.reduce_max
end

if caster:HasTalent("modifier_bristle_spray_3") then
  self.talents.has_cd = 1
  self.talents.cd_inc = caster:GetTalentValue("modifier_bristle_spray_3", "cd")
end

if caster:HasTalent("modifier_bristle_spray_4") then
  self.talents.has_silence = 1
  self.talents.duration_inc = caster:GetTalentValue("modifier_bristle_spray_4", "duration")
end

if caster:HasTalent("modifier_bristle_spray_7") then
  self.talents.has_legendary = 1
end

end

function bristleback_quill_spray_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_bristleback_immortal_custom_3") then
    return "bristleback/piston_impaler/bristleback_quill_spray"
end
return "bristleback_quill_spray"
end

function bristleback_quill_spray_custom:GetIntrinsicModifierName()  
if not self:GetCaster():IsRealHero() then return end
return "modifier_custom_bristleback_quill_spray_tracker" 
end

function bristleback_quill_spray_custom:GetRadius()
return (self.radius and self.radius or 0) + (self.talents.range_bonus and self.talents.range_bonus or 0)
end

function bristleback_quill_spray_custom:GetCastRange(vLocation, hTarget)
return self:GetRadius() - self:GetCaster():GetCastRangeBonus()
end

function bristleback_quill_spray_custom:GetHealthCost(level)
if self.talents.has_legendary == 0 then return end

local caster = self:GetCaster()
if not caster:HasModifier("modifier_custom_bristleback_quill_spray_autocast") then return end
return self.talents.legendary_cost*caster:GetMaxHealth()
end

function bristleback_quill_spray_custom:GetCooldown(iLevel)
local bonus = 0
if self.talents.has_cd == 1 then
  bonus = self.talents.cd_inc
  if self:GetCaster():GetHealthPercent() <= self.talents.cd_health then
    bonus = bonus*self.talents.cd_bonus
  end
end
return self.BaseClass.GetCooldown(self, iLevel) + bonus
end

function bristleback_quill_spray_custom:OnSpellStart()
self:MakeSpray(nil)
end 

function bristleback_quill_spray_custom:MakeSpray(location, is_passive, is_legendary)
local caster = self:GetCaster()
local radius = self:GetRadius()
local duration = self.radius / self.projectile_speed
local sound_name = "Hero_Bristleback.QuillSpray.Cast"
if caster:HasModifier("modifier_bristleback_immortal_custom_3") then
  sound_name = "Hero_Bristleback.PistonProngs.QuillSpray.Cast"
end

if not location then 
  caster:FadeGesture(ACT_DOTA_CAST_ABILITY_2)
  caster:StartGesture(ACT_DOTA_CAST_ABILITY_2)
  if caster.items_data_custom and caster.items_data_custom["head"] then
    caster.items_data_custom["head"]:StartGesture(ACT_DOTA_CAST_ABILITY_2)
  end
  if caster.other_model_backup and caster.other_model_backup["head"] then
    caster.other_model_backup["head"]:StartGesture(ACT_DOTA_CAST_ABILITY_2)
  end
end

local cone = is_legendary and 1 or 0
local passive = is_passive and 1 or 0
local shard = location and 1 or 0
local x = location and location.x or nil
local y = location and location.y or nil

if caster:HasModifier("modifier_custom_bristleback_quill_spray_autocast") and self.talents.has_legendary == 1 and cone == 0 and passive == 0 and not location then
  local ability = caster:FindAbilityByName("bristleback_quill_spray_custom_legendary")
  if ability then
    caster:CdAbility(ability, self.talents.legendary_cd_inc)
  end  
end

caster:AddNewModifier(caster, self, "modifier_custom_bristleback_quillspray_thinker", {x = x, y = y, duration = duration, passive = passive, cone = cone, shard = shard})

if location then
  EmitSoundOnLocationWithCaster(location, sound_name, caster)
else
  caster:EmitSound(sound_name)
end

end

modifier_custom_bristleback_quillspray_thinker = class(mod_hidden)
function modifier_custom_bristleback_quillspray_thinker:GetAttributes() return MODIFIER_ATTRIBUTE_MULTIPLE end
function modifier_custom_bristleback_quillspray_thinker:OnCreated(table)
self.ability = self:GetAbility()
self.caster = self:GetCaster()
self.parent = self:GetParent()
self.back = self.caster:FindAbilityByName("bristleback_bristleback_custom")
self.radius  = self.ability:GetRadius()

self.quill_base_damage = self.ability.quill_base_damage + self.ability.talents.damage_inc*self.caster:GetMaxHealth()
self.quill_stack_damage = self.ability.quill_stack_damage
self.quill_stack_duration = self.ability.quill_stack_duration + self.ability.talents.duration_inc
self.max_damage = self.ability.max_damage  + self.ability.talents.damage_inc*self.caster:GetMaxHealth()*self.ability.talents.damage_max_inc
if not IsServer() then return end

self.hit_type = 0

self.cast_point = self.parent:GetAbsOrigin()
if table.x and table.y then 
  self.cast_point = GetGroundPosition(Vector(table.x, table.y, 0), nil)
end

self.duration = self:GetRemainingTime()
self.passive = table.passive
self.shard = table.shard
self.cone = table.cone
self.direction = self.caster:GetForwardVector()
self.angle = 0

if self.cone == 1 then 
  self.angle = self.ability.legendary_angle
  self.max_damage = self.max_damage*self.ability.talents.legendary_damage

  self.legendary_ability = self.caster:FindAbilityByName("bristleback_quill_spray_custom_legendary")
  if self.legendary_ability then
    self.angle = self.legendary_ability:GetSpecialValueFor("activation_angle")
  end
  self.direction = self.direction*-1
  self.caster:GenericParticle("particles/units/heroes/hero_bristleback/bristleback_quill_spray_conical.vpcf", self)
else 
  local pfx_name = "particles/units/heroes/hero_bristleback/bristleback_quill_spray.vpcf"
  if self.caster:HasModifier("modifier_bristleback_immortal_custom_3") then
    pfx_name = "particles/econ/items/bristleback/bristle_spikey_spray/bristle_spikey_quill_spray.vpcf"
  end
  self.particle = ParticleManager:CreateParticle(pfx_name, PATTACH_WORLDORIGIN, nil)
  ParticleManager:SetParticleControl(self.particle, 0, self.cast_point)
  self:AddParticle(self.particle, false, false, -1, false, false)
end

self.warpath_mod = self.caster:FindModifierByName("modifier_custom_bristleback_warpath")

if self.shard == 1 then
  local shard_ability = self.caster:FindAbilityByName("bristleback_hairball_custom")
  if shard_ability then
    self.shard_count = shard_ability:GetSpecialValueFor("goo_count")
    self.goo_ability = self.caster:FindAbilityByName("bristleback_viscous_nasal_goo_custom")
  end
end

self.heal = self.ability.talents.heal_lifesteal
if self.passive == 1 then
  self.heal = self.heal/self.ability.talents.heal_passive
end

self.direction.z = 0
self.hit_enemies = {}
self:StartIntervalThink(FrameTime())
end

function modifier_custom_bristleback_quillspray_thinker:OnIntervalThink()
if not IsServer() then return end
local radius_pct = math.min((self.duration - self:GetRemainingTime()) / self.duration, 1)

local cast_angle = VectorToAngles( self.direction ).y
for _, enemy in pairs(self.caster:FindTargets(self.radius*radius_pct, self.cast_point)) do
  local enemy_direction = (enemy:GetOrigin() - self.cast_point):Normalized()
  local enemy_angle = VectorToAngles( enemy_direction ).y
  local angle_diff = math.abs( AngleDiff( cast_angle, enemy_angle ) )

  if (angle_diff <= self.angle or self.cone == 0) and enemy:IsUnit() and not self.hit_enemies[enemy] then 
    self.hit_enemies[enemy] = true

    local mod = enemy:FindModifierByName("modifier_custom_bristleback_quill_spray")
    local stack = mod and mod:GetStackCount() or 0
    local damage = math.min(self.max_damage, self.quill_base_damage + stack*self.quill_stack_damage)

    local ability = self.ability
    local damage_flags = DOTA_DAMAGE_FLAG_BYPASSES_PHYSICAL_BLOCK
    if self.passive == 1 then
      damage_flags = damage_flags + DOTA_DAMAGE_FLAG_REFLECTION
      ability = self.back
      self.back:ProcSlow(enemy)
    end
    if self.cone == 1 then
      ability = self.legendary_ability
    end

    if self.shard_count and self.shard == 1 and self.goo_ability and self.goo_ability:IsTrained() then
      for i = 1,self.shard_count do
        self.goo_ability:AddStack(enemy)
      end
    end

    local damageTable = {victim = enemy, damage = damage, damage_type = DAMAGE_TYPE_PHYSICAL, damage_flags  = damage_flags, attacker = self.caster, ability = ability}        
    local real_damage = DoDamage(damageTable)

    if self.warpath_mod then
      self.warpath_mod:ProcAttack(enemy)
    end

    if self.ability.talents.has_heal == 1 and self.caster:IsAlive() then
      local heal = real_damage*self.heal
      if enemy:IsCreep() then
        heal = heal/self.ability.talents.heal_creeps
      end
      self.caster:GenericHeal(heal, self.ability, true, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_bristle_spray_2")
    end
    if self.cone == 1 then
      enemy:SendNumber(6, real_damage)
    end

    local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_bristleback/bristleback_quill_spray_impact.vpcf", PATTACH_ABSORIGIN_FOLLOW, enemy)
    ParticleManager:SetParticleControlEnt(particle, 1, enemy, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", enemy:GetAbsOrigin(), true)
    ParticleManager:ReleaseParticleIndex(particle)
    
    enemy:EmitSound("Hero_Bristleback.QuillSpray.Target")
    enemy:AddNewModifier(self.caster, self.ability, "modifier_custom_bristleback_quill_spray", {duration = self.quill_stack_duration})

    if enemy:IsHero() then
      self.hit_type = 2
    elseif self.hit_type == 0 then
      self.hit_type = 1
    end
  end
end

end

function modifier_custom_bristleback_quillspray_thinker:OnDestroy()
if not IsServer() then return end
if self.hit_type == 0 then return end

if self.warpath_mod then
  self.warpath_mod:AddStack(self.hit_type == 2)
end

end

modifier_custom_bristleback_quill_spray = class(mod_visible)
function modifier_custom_bristleback_quill_spray:OnCreated()
self.ability = self:GetAbility()
self.caster = self:GetCaster()
self.parent = self:GetParent()

self.reduce_max = self.ability.talents.reduce_max
self.heal_reduce = self.ability.talents.heal_reduce
self.damage_reduce = self.ability.talents.damage_reduce

self.RemoveForDuel = true
if not IsServer() then return end

self.duration = self:GetRemainingTime()

local particle_name = "particles/units/heroes/hero_bristleback/bristleback_quill_spray_hit.vpcf"
if self.caster:HasModifier("modifier_bristleback_immortal_custom_3") then
  particle_name = "particles/econ/items/bristleback/bristle_spikey_spray/bristle_spikey_quill_spray_hit.vpcf"
end

if self.parent:IsCreep() then 
  particle_name ="particles/units/heroes/hero_bristleback/bristleback_quill_spray_hit_creep.vpcf"
  if self.caster:HasModifier("modifier_bristleback_immortal_custom_3") then
    particle_name = "particles/econ/items/bristleback/bristle_spikey_spray/bristle_spikey_quill_spray_hit_creep.vpcf"
  end
end

self.particle = ParticleManager:CreateParticle(particle_name, PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(self.particle, 0, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControlEnt(self.particle, 1, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
self:AddParticle(self.particle, false, false, -1, false, false)

self:AddStack()
end

function modifier_custom_bristleback_quill_spray:OnRefresh()
if not IsServer() then return end
self:AddStack()
end

function modifier_custom_bristleback_quill_spray:AddStack()
if not IsServer() then return end

Timers:CreateTimer(self.duration, function() 
  if IsValid(self) then 
    self:DecrementStackCount()
    if self:GetStackCount() <= 0 then 
      self:Destroy()
    end 
  end 
end)

self:IncrementStackCount()

if self.ability.talents.has_silence == 1 and not self.parent:IsDebuffImmune() and self:GetStackCount() >= self.ability.talents.silence_max and not self.parent:HasModifier("modifier_custom_bristleback_quill_spray_silence_cd") then
  self.parent:AddNewModifier(self.caster, self.ability, "modifier_custom_bristleback_quill_spray_silence_cd", {duration = self.ability.talents.silence_cd})
  self.parent:AddNewModifier(self.caster, self.ability, "modifier_custom_bristleback_quill_spray_silence", {duration = self.ability.talents.silence_duration*(1 - self.parent:GetStatusResistance())})
end

end 

function modifier_custom_bristleback_quill_spray:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
  MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET,
  MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE,
  MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE
}
end

function modifier_custom_bristleback_quill_spray:GetModifierLifestealRegenAmplify_Percentage() 
return self.heal_reduce*(math.min(self.reduce_max, self:GetStackCount()))
end

function modifier_custom_bristleback_quill_spray:GetModifierHealAmplify_PercentageTarget() 
return self.heal_reduce*(math.min(self.reduce_max, self:GetStackCount()))
end

function modifier_custom_bristleback_quill_spray:GetModifierHPRegenAmplify_Percentage() 
return self.heal_reduce*(math.min(self.reduce_max, self:GetStackCount()))
end

function modifier_custom_bristleback_quill_spray:GetModifierSpellAmplify_Percentage()
return self.damage_reduce*(math.min(self.reduce_max, self:GetStackCount()))
end

function modifier_custom_bristleback_quill_spray:GetModifierDamageOutgoing_Percentage()
return self.damage_reduce*(math.min(self.reduce_max, self:GetStackCount()))
end

modifier_custom_bristleback_quill_spray_tracker = class(mod_hidden)
function modifier_custom_bristleback_quill_spray_tracker:RemoveOnDeath() return false end
function modifier_custom_bristleback_quill_spray_tracker:OnCreated(table)
self.ability  = self:GetAbility()
self.parent   = self:GetParent()
self.ability.tracker = self
self.ability:UpdateTalents()

self.legendary_ability = self.parent:FindAbilityByName("bristleback_quill_spray_custom_legendary")
if self.legendary_ability then
  self.legendary_ability:UpdateTalents()
end

self.ability.radius = self.ability:GetSpecialValueFor("radius")
self.ability.quill_base_damage = self.ability:GetSpecialValueFor("quill_base_damage")
self.ability.quill_stack_damage = self.ability:GetSpecialValueFor("quill_stack_damage")
self.ability.quill_stack_duration = self.ability:GetSpecialValueFor("quill_stack_duration")
self.ability.max_damage = self.ability:GetSpecialValueFor("max_damage")
self.ability.projectile_speed = self.ability:GetSpecialValueFor("projectile_speed")
end

function modifier_custom_bristleback_quill_spray_tracker:OnRefresh()
self.ability.quill_base_damage = self.ability:GetSpecialValueFor("quill_base_damage")
end

function modifier_custom_bristleback_quill_spray_tracker:OnIntervalThink()
if not IsServer() then return end

if not self.parent:HasModifier("modifier_custom_bristleback_quill_spray_autocast") then
  self:StartIntervalThink(-1)
  return
end

if self.parent:IsAlive() and not self.parent:IsSilenced() and not self.parent:IsFeared() and not self.parent:IsChanneling() and not self.parent:IsStunned() and not self.parent:IsHexed() and self.ability:IsFullyCastable() then
  self.parent:CastAbilityNoTarget(self.ability, -1)
end

self:StartIntervalThink(0.1)
end


modifier_custom_bristleback_quill_spray_autocast = class(mod_hidden)
function modifier_custom_bristleback_quill_spray_autocast:RemoveOnDeath() return false end
function modifier_custom_bristleback_quill_spray_autocast:OnCreated()
self.parent = self:GetParent()
if not IsServer() then return end
self.mod = self.parent:FindModifierByName("modifier_custom_bristleback_quill_spray_tracker")
if self.mod then
  self.mod:OnIntervalThink()
end

end


modifier_custom_bristleback_quill_spray_silence = class({})
function modifier_custom_bristleback_quill_spray_silence:IsHidden() return true end
function modifier_custom_bristleback_quill_spray_silence:IsPurgable() return true end
function modifier_custom_bristleback_quill_spray_silence:GetEffectName() return "particles/generic_gameplay/generic_silenced.vpcf" end
function modifier_custom_bristleback_quill_spray_silence:ShouldUseOverheadOffset() return true end
function modifier_custom_bristleback_quill_spray_silence:GetEffectAttachType() return PATTACH_OVERHEAD_FOLLOW end
function modifier_custom_bristleback_quill_spray_silence:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.slow = self.ability.talents.silence_slow
if not IsServer() then return end

self.parent:EmitSound("SF.Raze_silence")
self.parent:EmitSound("BB.Quill_proc")
self.parent:GenericParticle("particles/brist_proc.vpcf")     
end

function modifier_custom_bristleback_quill_spray_silence:CheckState()
return
{
  [MODIFIER_STATE_SILENCED] = true,
}
end

function modifier_custom_bristleback_quill_spray_silence:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE
}
end

function modifier_custom_bristleback_quill_spray_silence:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end

modifier_custom_bristleback_quill_spray_silence_cd = class(mod_hidden)
function modifier_custom_bristleback_quill_spray_silence_cd:OnCreated()
self.RemoveForDuel = true
end


bristleback_quill_spray_custom_legendary = class({})
bristleback_quill_spray_custom_legendary.talents = {}

function bristleback_quill_spray_custom_legendary:CreateTalent()
self:SetHidden(false)
end

function bristleback_quill_spray_custom_legendary:UpdateTalents()
local caster = self:GetCaster()
if not self.init and caster:HasTalent("modifier_bristle_spray_7") then
  self.init = true
  if IsServer() and not self:IsTrained() then
    self:SetLevel(1)
  end
  self.talents.legendary_cd = caster:GetTalentValue("modifier_bristle_spray_7", "talent_cd", true)
  self.talents.legendary_count = caster:GetTalentValue("modifier_bristle_spray_7", "count", true)
end

end

function bristleback_quill_spray_custom_legendary:GetCooldown(iLevel)
return self.talents.legendary_cd
end 

function bristleback_quill_spray_custom_legendary:OnSpellStart()
local caster = self:GetCaster()

caster:StartGesture(ACT_DOTA_CAST_ABILITY_3)
caster:EmitSound("Hero_Bristleback.Bristleback.Active")

local point = self:GetCursorPosition()
caster:AddNewModifier(caster, self, "modifier_bristleback_active_conical_quill_spray", {x = point.x, y = point.y, z = point.z})
caster:AddNewModifier(caster, self, "modifier_custom_bristleback_quill_spray_legendary", {})

if not IsServer() then return end
local caster = self:GetCaster()
if caster.items_data_custom and caster.items_data_custom["head"] then
    caster.items_data_custom["head"]:StartGesture(ACT_DOTA_CAST_ABILITY_2)
end
if caster.other_model_backup and caster.other_model_backup["head"] then
    caster.other_model_backup["head"]:StartGesture(ACT_DOTA_CAST_ABILITY_2)
end
end


modifier_custom_bristleback_quill_spray_legendary = class(mod_hidden)
function modifier_custom_bristleback_quill_spray_legendary:OnCreated()
if not IsServer() then return end 
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.count = 0
self.max = self.ability.talents.legendary_count
self.interval = self.ability:GetSpecialValueFor("activation_spray_interval")
self.quill_spray_ability = self.parent:FindAbilityByName("bristleback_quill_spray_custom")

self:StartIntervalThink(self.ability:GetSpecialValueFor("activation_delay"))
end 

function modifier_custom_bristleback_quill_spray_legendary:OnIntervalThink()
if not IsServer() then return end 

if self.quill_spray_ability and self.quill_spray_ability:IsTrained() then 
  self.parent:FadeGesture(ACT_DOTA_CAST_ABILITY_2)
  self.parent:StartGesture(ACT_DOTA_CAST_ABILITY_2)
  self.quill_spray_ability:MakeSpray(nil, false, true)
end

self.count = self.count + 1

if self.count >= self.max then 
  self:Destroy()
  return
end 

self:StartIntervalThink(self.interval)
end 

function modifier_custom_bristleback_quill_spray_legendary:OnDestroy()
if not IsServer() then return end 
self.parent:RemoveModifierByName("modifier_bristleback_active_conical_quill_spray")
end 
