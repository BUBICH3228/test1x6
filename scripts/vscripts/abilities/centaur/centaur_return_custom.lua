LinkLuaModifier( "modifier_centaur_return_custom", "abilities/centaur/centaur_return_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_return_custom_legendary_banner", "abilities/centaur/centaur_return_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_return_custom_target_taunt", "abilities/centaur/centaur_return_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_return_custom_legendary_speed", "abilities/centaur/centaur_return_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_return_custom_shard_stun_cd", "abilities/centaur/centaur_return_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_return_custom_shard_spell_cd", "abilities/centaur/centaur_return_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_return_custom_regen", "abilities/centaur/centaur_return_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_return_custom_armor", "abilities/centaur/centaur_return_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_centaur_return_custom_banner_aura", "abilities/centaur/centaur_return_custom", LUA_MODIFIER_MOTION_NONE )

centaur_return_custom = class({})
centaur_return_custom.talents = {}

function centaur_return_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_centaur/centaur_return.vpcf", context )
PrecacheResource( "particle", "particles/centaur/return_legendary_timer.vpcf", context )
PrecacheResource( "particle", "particles/centaur/reuturn_legendary_caster.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/axe/axe_ti9_immortal/axe_ti9_call.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_axe/axe_beserkers_call_owner.vpcf", context )
PrecacheResource( "particle", "particles/centaur/return_legendary_pulses.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_brewmaster/brewmaster_thunder_clap_debuff.vpcf", context )
PrecacheResource( "particle", "particles/centaur/return_hit.vpcf", context )
PrecacheResource( "particle", "particles/mars/arena_linkena.vpcf", context )
PrecacheResource( "particle", "particles/centaur/return_leash.vpcf", context )
PrecacheResource( "particle", "particles/centaur/return_purge.vpcf", context )
PrecacheResource( "particle", "particles/lc_lowhp.vpcf", context )
PrecacheUnitByNameSync("npc_dota_centaur_banner", context, -1)

end

function centaur_return_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.talents =
  {
    damage_inc = 0,

    has_heal = 0,
    heal_amount = 0,
    heal_bonus = caster:GetTalentValue("modifier_centaur_retaliate_2", "bonus", true),
    heal_health = caster:GetTalentValue("modifier_centaur_retaliate_2", "health", true),
    heal_creeps = caster:GetTalentValue("modifier_centaur_retaliate_2", "creeps", true),

    has_regen = 0,
    regen_bonus = 0,
    armor_bonus = 0,
    regen_max = caster:GetTalentValue("modifier_centaur_hero_3", "max", true),
    regen_duration = caster:GetTalentValue("modifier_centaur_hero_3", "duration", true),

    has_armor = 0,
    armor_max = caster:GetTalentValue("modifier_centaur_retaliate_3", "max", true),
    armor_duration = caster:GetTalentValue("modifier_centaur_retaliate_3", "duration", true),
    armor_reduce = 0,
    armor_slow = 0,

    has_taunt = 0,
    taunt_timer = caster:GetTalentValue("modifier_centaur_retaliate_4", "timer", true),
    taunt_duration = caster:GetTalentValue("modifier_centaur_retaliate_4", "taunt", true),

    has_status = 0,
    status_bonus = 0,
    status_active = caster:GetTalentValue("modifier_centaur_hero_7", "status_bonus", true),
    status_damage = caster:GetTalentValue("modifier_centaur_hero_7", "damage_reduce", true),

    has_legendary = 0,
    legendary_cd = caster:GetTalentValue("modifier_centaur_retaliate_7", "talent_cd", true),
    legendary_range = caster:GetTalentValue("modifier_centaur_retaliate_7", "range", true),
    legendary_radius = caster:GetTalentValue("modifier_centaur_retaliate_7", "radius", true),
    legendary_speed = caster:GetTalentValue("modifier_centaur_retaliate_7", "speed", true),
    legendary_effect_duration = caster:GetTalentValue("modifier_centaur_retaliate_7", "effect_duration", true),
    legendary_duration = caster:GetTalentValue("modifier_centaur_retaliate_7", "duration", true),
    legendary_health = caster:GetTalentValue("modifier_centaur_retaliate_7", "health", true)/100,
    legendary_knock = caster:GetTalentValue("modifier_centaur_retaliate_7", "knock_duration", true),
    legendary_knock_radius = caster:GetTalentValue("modifier_centaur_retaliate_7", "knock_radius", true),
    legendary_attack_radius = caster:GetTalentValue("modifier_centaur_retaliate_7", "attack_radius", true)
  }
end

if caster:HasTalent("modifier_centaur_retaliate_1") then
  self.talents.damage_inc = caster:GetTalentValue("modifier_centaur_retaliate_1", "damage")
end

if caster:HasTalent("modifier_centaur_retaliate_2") then
  self.talents.has_heal = 1
  self.talents.heal_amount = caster:GetTalentValue("modifier_centaur_retaliate_2", "heal")/100
  caster:AddDamageEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_centaur_hero_3") then
  self.talents.has_regen = 1
  self.talents.regen_bonus = caster:GetTalentValue("modifier_centaur_hero_3", "regen")/self.talents.regen_max
  self.talents.armor_bonus = caster:GetTalentValue("modifier_centaur_hero_3", "armor")/self.talents.regen_max
end

if caster:HasTalent("modifier_centaur_hero_7") then
  self.talents.has_status = 1
  self.talents.status_bonus = caster:GetTalentValue("modifier_centaur_hero_7", "status")
end

if caster:HasTalent("modifier_centaur_retaliate_3") then
  self.talents.has_armor = 1
  self.talents.armor_reduce = caster:GetTalentValue("modifier_centaur_retaliate_3", "armor")/self.talents.armor_max
  self.talents.armor_slow = caster:GetTalentValue("modifier_centaur_retaliate_3", "slow")/self.talents.armor_max
end

if caster:HasTalent("modifier_centaur_retaliate_4") then
  self.talents.has_taunt = 1
end

if caster:HasTalent("modifier_centaur_retaliate_7") then
  self.talents.has_legendary = 1
  caster:AddAttackEvent_out(self.tracker, true)
end

end

function centaur_return_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_centaur_return_custom"
end

function centaur_return_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_centaur_immortal_custom_8") then
  return "centaur/centaur_crownfall_belt/centaur_retaliate"
elseif self:GetCaster():HasModifier("modifier_centaur_immortal_custom_9") then
  return "centaur/centaur_crownfall_belt/centaur_retaliate_gold"
end
return "centaur_return"
end

function centaur_return_custom:OnInventoryContentsChanged()
if not IsServer() then return end
local mod = self:GetCaster():FindModifierByName("modifier_centaur_return_custom")
if not mod then return end
mod:InitShard()
end

function centaur_return_custom:HasActive()
local caster = self:GetCaster()
return self.talents.has_legendary == 1 or self.talents.has_taunt == 1 or self.talents.has_status == 1
end

function centaur_return_custom:GetBehavior()
if self:HasActive() then
  return DOTA_ABILITY_BEHAVIOR_POINT + DOTA_ABILITY_BEHAVIOR_AOE
end
return DOTA_ABILITY_BEHAVIOR_PASSIVE
end

function centaur_return_custom:GetAOERadius()
if not self:HasActive() then return end
return self.talents.legendary_radius
end

function centaur_return_custom:GetCastRange(vLocation, hTarget)
if not self:HasActive() then return end
return self.talents.legendary_range
end

function centaur_return_custom:GetCooldown(level)
if not self:HasActive() then return end
return self.talents.legendary_cd
end

function centaur_return_custom:ProcHeal(damage, unit)
if not IsServer() then return end
local caster = self:GetCaster()
local heal = damage*self.talents.heal_amount

if caster:GetHealthPercent() <= self.talents.heal_health then
  heal = heal*self.talents.heal_bonus
end
if unit:IsCreep() then
  heal = heal/self.talents.heal_creeps
end
caster:GenericHeal(heal, self, true, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_centaur_retaliate_2")
end

function centaur_return_custom:DealDamage(target, is_attack)
local caster = self:GetCaster()

if caster:PassivesDisabled() then return end
if not IsValid(target) or not target:IsAlive() then return end
if target:IsInvulnerable() then return end
if (target:GetAbsOrigin() - caster:GetAbsOrigin()):Length2D() >= 1200 then return end

local damage_base = self.return_damage
local damage_str = self.return_damage_str + self.talents.damage_inc
local damage = damage_base + damage_str*caster:GetStrength()/100
local shard_chance = self.shard_chance

if self.talents.has_regen == 1 then
  caster:AddNewModifier(caster, self, "modifier_centaur_return_custom_regen", {duration = self.talents.regen_duration})
end

local pfx_name = "particles/units/heroes/hero_centaur/centaur_return.vpcf"
if caster:HasModifier("modifier_centaur_immortal_custom_8") then
  pfx_name = "particles/econ/items/centaur/centaur_crownfall_belt/centaur_crownfall_belt_retaliate.vpcf"
elseif caster:HasModifier("modifier_centaur_immortal_custom_9") then
  pfx_name = "particles/econ/items/centaur/centaur_crownfall_belt/centaur_crownfall_belt_retaliate.vpcf"
end

local targets = {}
if is_attack then
  targets = caster:FindTargets(self.talents.legendary_attack_radius, target:GetAbsOrigin())
else
  table.insert(targets, target)
end

local damageTable = { attacker = caster, damage = damage, ability = self, damage_type = DAMAGE_TYPE_PHYSICAL, damage_flags = DOTA_DAMAGE_FLAG_BYPASSES_PHYSICAL_BLOCK + DOTA_DAMAGE_FLAG_REFLECTION}
for _,aoe_target in pairs(targets) do
  if self.talents.has_armor == 1 then
    aoe_target:AddNewModifier(caster, self, "modifier_centaur_return_custom_armor", {duration = self.talents.armor_duration})
  end
  if caster:HasShard() and not aoe_target:HasModifier("modifier_centaur_return_custom_target_taunt") and not is_attack
    and not aoe_target:HasModifier("modifier_centaur_return_custom_shard_stun_cd") and RollPseudoRandomPercentage(shard_chance, 1896, aoe_target) then

    aoe_target:AddNewModifier(caster, self, "modifier_bashed", {duration = (1 - aoe_target:GetStatusResistance())*self.shard_stun})
    aoe_target:AddNewModifier(caster, self, "modifier_centaur_return_custom_shard_stun_cd", {duration = self.shard_cd})
    aoe_target:EmitSound("Centaur.Return_shard_bash")
  end

  if aoe_target:IsRealHero() and caster:GetQuest() == "Centaur.Quest_7" and not caster:QuestCompleted() then
    caster:UpdateQuest(1)
  end

  damageTable.victim = aoe_target
  local real_damage = DoDamage(damageTable, is_attack)
  if self.talents.has_heal == 1 then
    self:ProcHeal(real_damage, target)
  end

  if aoe_target:IsHero() then
    aoe_target:EmitSound("Hero_Centaur.Retaliate.Target")
  end

  local caster_pfx  = ParticleManager:CreateParticle(pfx_name, PATTACH_CUSTOMORIGIN_FOLLOW, caster)
  ParticleManager:SetParticleControlEnt(caster_pfx, 0, caster, PATTACH_POINT_FOLLOW, "attach_hitloc", caster:GetAbsOrigin(), true)
  ParticleManager:SetParticleControlEnt(caster_pfx, 1, aoe_target, PATTACH_POINT_FOLLOW, "attach_hitloc", aoe_target:GetAbsOrigin(), true)
  ParticleManager:ReleaseParticleIndex(caster_pfx)
end

end


function centaur_return_custom:OnSpellStart()
local caster = self:GetCaster()

caster:RemoveModifierByName("modifier_centaur_return_custom_legendary_speed")

local duration = self.talents.legendary_duration + 0.2
local point = self:GetCursorPosition()

caster:StartGesture(ACT_DOTA_CAST_ABILITY_3)

local banner = CreateUnitByName("npc_dota_centaur_banner", point, true, caster, caster, caster:GetTeamNumber())
banner.owner = caster
banner:AddNewModifier(caster, self, "modifier_kill", {duration = duration})
banner:AddNewModifier(caster, self, "modifier_centaur_return_custom_legendary_banner", {duration = duration})
end



modifier_centaur_return_custom_legendary_banner = class(mod_hidden)
function modifier_centaur_return_custom_legendary_banner:OnCreated()
self.caster = self:GetCaster()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.radius = self.ability.talents.legendary_radius
self.knock_radius = self.ability.talents.legendary_knock_radius
self.taunt = self.ability.talents.taunt_duration
self.taunt_timer = self.ability.talents.taunt_timer
self.taunt_count = 0

if not IsServer() then return end
self.ability:EndCd()
self.parent:SetMaxHealth(self.ability.talents.legendary_health*self.caster:GetMaxHealth())
self.parent:SetHealth(self.parent:GetMaxHealth())

self.parent:EmitSound("Centaur.Return_legendary_banner1")
self.parent:EmitSound("Centaur.Return_legendary_banner2")
self.parent:EmitSound("Centaur.Return_legendary_banner3")

self.targets = self.caster:FindTargets(self.radius, self.parent:GetAbsOrigin(), nil, DOTA_UNIT_TARGET_FLAG_INVULNERABLE)
if self.ability.talents.has_legendary == 1 then
  for _,target in pairs(self.targets) do
    local effect_cast = ParticleManager:CreateParticle( "particles/centaur/return_leash.vpcf", PATTACH_ABSORIGIN, target )
    ParticleManager:SetParticleControl( effect_cast, 0, self.parent:GetAbsOrigin() )
    ParticleManager:SetParticleControlEnt(effect_cast, 1, target, PATTACH_POINT_FOLLOW,"attach_hitloc", target:GetOrigin(),true)
    self:AddParticle(effect_cast,false,false,-1,false,false)
  end
end

local pos = self.parent:GetAbsOrigin() + self.parent:GetForwardVector()*10
local qangle = QAngle(0, -90, 0)
pos = RotatePosition(self.parent:GetAbsOrigin(), qangle, pos)

local dir = pos - self.parent:GetAbsOrigin()
self.parent:FaceTowards(pos)
self.parent:SetForwardVector(dir:Normalized())

self.interval = 0.1
self.count = 0
self.particle_count = 0.5
self.particle_number = -1
self.pulse_count = 1
self.stage = 0

self.timer = self.taunt_timer*2 
self:OnIntervalThink()
self:StartIntervalThink(self.interval)
end

function modifier_centaur_return_custom_legendary_banner:CheckState()
return
{
  [MODIFIER_STATE_NO_UNIT_COLLISION] = true
}
end

function modifier_centaur_return_custom_legendary_banner:OnIntervalThink()
if not IsServer() then return end

if not self.parent:IsAlive() then
  self:Destroy()
  return
end

self.pulse_count = self.pulse_count + self.interval

local point = self.parent:GetAbsOrigin()

for _,target in pairs(self.caster:FindTargets(self.radius, point)) do 
  if target:IsRealHero() then
    AddFOWViewer(target:GetTeamNumber(), point, 50, self.interval*2, false)
  end
end

if self.ability.talents.has_legendary == 1 then
  for _,target in pairs(self.targets) do
    if IsValid(target) and target:IsAlive() then 
      if (point - target:GetAbsOrigin()):Length2D() > self.knock_radius and not target:IsInvulnerable() and not target:IsOutOfGame() and not target:HasModifier("modifier_generic_arc") then 
        target:EmitSound("Centaur.Return_banner_knock")
        self.parent:PullTarget(target, self.ability, self.ability.talents.legendary_knock)
      end
    end
  end
end

if self.pulse_count >= 0.95 then
  self.pulse_count = 0
  self.parent:EmitSound("Centaur.Return_legendary_pulse")

  local effect_cast = ParticleManager:CreateParticle( "particles/centaur/return_legendary_pulses.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, self.parent )
  ParticleManager:SetParticleControlEnt( effect_cast, 0, self.parent, PATTACH_ABSORIGIN_FOLLOW, nil, point, true )
  ParticleManager:SetParticleControl( effect_cast, 1, Vector(self.radius,self.radius,self.radius))
  ParticleManager:SetParticleControlEnt( effect_cast, 2, self.parent, PATTACH_POINT_FOLLOW, "torch", point, true )
  ParticleManager:ReleaseParticleIndex( effect_cast )

  if self.ability.talents.has_legendary == 1 and self.caster:IsAlive() and (self.caster:GetAbsOrigin() - point):Length2D() <= self.radius and self:GetElapsedTime() > 0.1 then
    self.caster:AddNewModifier(self.caster, self.ability, "modifier_centaur_return_custom_legendary_speed", {duration = self.ability.talents.legendary_effect_duration})
  end
end

if self.ability.talents.has_taunt == 0 or self.taunt_count >= 2 then return end

local max = self.taunt_timer
if self.stage == 1 then
  max = self.taunt
end

self.count = self.count + self.interval

if self.stage == 0 then
  self.particle_count = self.particle_count + self.interval

  if self.particle_count >= 0.5 then
    self.particle_count = 0
    self.particle_number = self.particle_number + 1

    local number = (self.timer-self.particle_number)/2 
    local int = number
    if number % 1 ~= 0 then 
      int = number - 0.5
    end

    local digits = math.floor(math.log10(number)) + 2
    local decimal = number % 1
    if decimal == 0.5 then
      decimal = 8
    else 
      decimal = 1
    end

    local particle = ParticleManager:CreateParticle("particles/centaur/return_legendary_timer.vpcf", PATTACH_OVERHEAD_FOLLOW, self.parent)
    ParticleManager:SetParticleControl(particle, 0, point)
    ParticleManager:SetParticleControl(particle, 1, Vector(0, int, decimal))
    ParticleManager:SetParticleControl(particle, 2, Vector(digits, 0, 0))
    ParticleManager:ReleaseParticleIndex(particle)
  end
end

if self.count < max then return end

self.count = 0

if self.stage == 0 then
  self.stage = 1
  self.particle_count = 0.5
  self.particle_number = -1
  self.taunt_count = self.taunt_count + 1

  self.parent:EmitSound("Centaur.Return_legendary_taunt")

  local effect_cast = ParticleManager:CreateParticle( "particles/econ/items/axe/axe_ti9_immortal/axe_ti9_call.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent )
  ParticleManager:SetParticleControl( effect_cast, 0, self.parent:GetAbsOrigin() )
  ParticleManager:SetParticleControl( effect_cast, 2, Vector(self.radius,self.radius,self.radius))
  ParticleManager:ReleaseParticleIndex( effect_cast )

  local effect_cast2 = ParticleManager:CreateParticle( "particles/units/heroes/hero_axe/axe_beserkers_call_owner.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent )
  ParticleManager:SetParticleControlEnt( effect_cast2, 1, self.parent, PATTACH_POINT_FOLLOW, "torch", self.parent:GetAbsOrigin(), true )
  ParticleManager:ReleaseParticleIndex( effect_cast2 )

  if IsValid(self.caster) and self.caster:IsAlive() then
    local targets = self.caster:FindTargets(self.radius, self.parent:GetAbsOrigin())
    for _,target in pairs(targets) do 
      if target:IsHero()then
        target:AddNewModifier(self.caster, self.ability, "modifier_centaur_return_custom_target_taunt", {duration = self.taunt*(1 - target:GetStatusResistance())})
      end
    end
  end
else
  self.stage = 0
end

end

function modifier_centaur_return_custom_legendary_banner:OnDestroy()
if not IsServer() then return end
self.ability:StartCd()
self.parent:Kill(nil, nil)

self.parent:EmitSound("Centaur.Return_legendary_banner_death")
end

function modifier_centaur_return_custom_legendary_banner:IsAura() return self.ability.talents.has_status == 1 end
function modifier_centaur_return_custom_legendary_banner:GetAuraDuration() return 0.1 end
function modifier_centaur_return_custom_legendary_banner:GetAuraRadius() return self.radius end
function modifier_centaur_return_custom_legendary_banner:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_BOTH end
function modifier_centaur_return_custom_legendary_banner:GetAuraSearchType() return DOTA_UNIT_TARGET_HERO + DOTA_UNIT_TARGET_BASIC end
function modifier_centaur_return_custom_legendary_banner:GetModifierAura() return "modifier_centaur_return_custom_banner_aura" end
function modifier_centaur_return_custom_legendary_banner:GetAuraEntityReject(hEntity)
return hEntity:GetTeamNumber() == self.caster:GetTeamNumber() and hEntity ~= self.caster
end


modifier_centaur_return_custom = class(mod_hidden)
function modifier_centaur_return_custom:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.return_damage = self.ability:GetSpecialValueFor("return_damage")    
self.ability.return_damage_str = self.ability:GetSpecialValueFor("return_damage_str")
self.ability.shard_spell_cd = self.ability:GetSpecialValueFor("shard_spell_cd")
self.ability.shard_chance = self.ability:GetSpecialValueFor("shard_chance")
self.ability.shard_stun = self.ability:GetSpecialValueFor("shard_stun")
self.ability.shard_cd = self.ability:GetSpecialValueFor("shard_cd")

self.parent:AddAttackEvent_inc(self, true)

self:InitShard()
end

function modifier_centaur_return_custom:OnRefresh()
self.ability.return_damage = self.ability:GetSpecialValueFor("return_damage")    
self.ability.return_damage_str = self.ability:GetSpecialValueFor("return_damage_str")
end

function modifier_centaur_return_custom:InitShard()
if not IsServer() then return end
if self.init_shard then return end
if not self.parent:HasShard() then return end
self.init_shard = true
self.parent:AddDamageEvent_inc(self, true)
end

function modifier_centaur_return_custom:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING,
}
end

function modifier_centaur_return_custom:GetModifierStatusResistanceStacking() 
return self.parent:HasModifier("modifier_centaur_return_custom_banner_aura") and self.ability.talents.status_bonus*self.ability.talents.status_active or self.ability.talents.status_bonus
end

function modifier_centaur_return_custom:AttackEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
if not params.target:IsUnit() then return end
local target = params.target

if self.ability.talents.has_legendary == 1 then
  self.ability:DealDamage(target, "modifier_centaur_retaliate_7")
end

end

function modifier_centaur_return_custom:AttackEvent_inc(params)
if not IsServer() then return end
if self.parent:HasShard() then return end
if self.parent ~= params.target then return end
if not params.attacker:IsUnit() then return end

self.ability:DealDamage(params.attacker)
end

function modifier_centaur_return_custom:DamageEvent_out(params)
if not IsServer() then return end
if self.ability.talents.has_heal == 0 then return end
if not self.parent:CheckLifesteal(params, 2) then return end

self.ability:ProcHeal(params.damage, params.unit)
end

function modifier_centaur_return_custom:DamageEvent_inc(params)
if not IsServer() then return end
if self.parent ~= params.unit then return end
if not params.attacker:IsUnit() then return end
if params.attacker:GetTeamNumber() == self.parent:GetTeamNumber() then return end
if params.original_damage <= 1 then return end
if not self.parent:HasShard() then return end

if params.damage_category == DOTA_DAMAGE_CATEGORY_SPELL then 
  if self.parent:HasModifier("modifier_centaur_return_custom_shard_spell_cd") then return end
  self.parent:AddNewModifier(self.parent, self.ability, "modifier_centaur_return_custom_shard_spell_cd", {duration = self.ability.shard_spell_cd})
end

self.ability:DealDamage(params.attacker)
end


modifier_centaur_return_custom_target_taunt = class(mod_hidden)
function modifier_centaur_return_custom_target_taunt:OnCreated( kv )
if not IsServer() then return end
self.parent = self:GetParent()
self.caster = self:GetCaster()

self.parent:Stop()
self.parent:Interrupt()

self.parent:SetForceAttackTarget( self:GetCaster() )
self.parent:MoveToTargetToAttack( self:GetCaster() )
self:StartIntervalThink(FrameTime())
end

function modifier_centaur_return_custom_target_taunt:OnIntervalThink()
if not IsServer() then return end

if not self.caster or self.caster:IsNull() or not self.caster:IsAlive() 
  or (self.caster:GetAbsOrigin() - self.parent:GetAbsOrigin()):Length2D() >= 1200 then
  self.parent:Stop()
  self.parent:Interrupt()
  self:Destroy()
end

end

function modifier_centaur_return_custom_target_taunt:OnDestroy()
if not IsServer() then return end
self.parent:SetForceAttackTarget( nil )
end

function modifier_centaur_return_custom_target_taunt:CheckState()
return 
{
  [MODIFIER_STATE_TAUNTED] = true,
}
end

function modifier_centaur_return_custom_target_taunt:GetStatusEffectName()
return "particles/status_fx/status_effect_beserkers_call.vpcf"
end

function modifier_centaur_return_custom_target_taunt:StatusEffectPriority()
return MODIFIER_PRIORITY_ULTRA 
end



modifier_centaur_return_custom_legendary_speed = class(mod_visible)
function modifier_centaur_return_custom_legendary_speed:OnCreated( kv )
self.ability = self:GetAbility()
self.parent = self:GetParent()
self.speed = self.ability.talents.legendary_speed
self.max = self.ability.talents.legendary_duration
self.model = 25/self.max
self:SetStackCount(1)
end

function modifier_centaur_return_custom_legendary_speed:OnRefresh()
if not IsServer() then return end
self:IncrementStackCount()
if self:GetStackCount() >= self.max/2 and not self.legendary_particle then
  self.legendary_particle = self.parent:GenericParticle("particles/lc_lowhp.vpcf", self)
end

end

function modifier_centaur_return_custom_legendary_speed:DeclareFunctions()
return 
{
  MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT,
  MODIFIER_PROPERTY_MODEL_SCALE
}
end

function modifier_centaur_return_custom_legendary_speed:GetModifierAttackSpeedBonus_Constant()
return self.speed*self:GetStackCount()
end

function modifier_centaur_return_custom_legendary_speed:GetModifierModelScale()
return self.model*self:GetStackCount()
end


modifier_centaur_return_custom_regen = class(mod_visible)
function modifier_centaur_return_custom_regen:GetTexture() return "buffs/centaur/hero_3" end
function modifier_centaur_return_custom_regen:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.max = self.ability.talents.regen_max
self.regen = self.ability.talents.regen_bonus
self.armor = self.ability.talents.armor_bonus

if not IsServer() then return end
self:SetStackCount(1)
end

function modifier_centaur_return_custom_regen:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()
end

function modifier_centaur_return_custom_regen:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT,
  MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS
}
end

function modifier_centaur_return_custom_regen:GetModifierConstantHealthRegen()
return self:GetStackCount()*self.regen
end

function modifier_centaur_return_custom_regen:GetModifierPhysicalArmorBonus()
return self:GetStackCount()*self.armor
end


modifier_centaur_return_custom_banner_aura = class(mod_hidden)
function modifier_centaur_return_custom_banner_aura:IsHidden() return true end
function modifier_centaur_return_custom_banner_aura:IsPurgable() return false end
function modifier_centaur_return_custom_banner_aura:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.is_enemy = self.parent ~= self.caster

if not IsServer() then return end

if not self.is_enemy and self.ability.talents.has_status == 1 then
  local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_centaur/centaur_double_edge_body.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, self.parent)
  ParticleManager:SetParticleControlEnt(particle, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true )
  ParticleManager:ReleaseParticleIndex(particle)

  self.parent:EmitSound("Centaur.Return_legendary_caster")
  self.parent:GenericParticle("particles/centaur/reuturn_legendary_caster.vpcf", self)
end

end

function modifier_centaur_return_custom_banner_aura:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE
}
end

function modifier_centaur_return_custom_banner_aura:GetModifierIncomingDamage_Percentage()
if self.is_enemy or self.ability.talents.has_status == 0 then return end
return self.ability.talents.status_damage
end

function modifier_centaur_return_custom_banner_aura:GetStatusEffectName()
if self.is_enemy or self.ability.talents.has_status == 0 then return end
return "particles/status_fx/status_effect_overpower.vpcf"
end

function modifier_centaur_return_custom_banner_aura:StatusEffectPriority()
return MODIFIER_PRIORITY_ULTRA 
end




modifier_centaur_return_custom_armor = class(mod_visible)
function modifier_centaur_return_custom_armor:GetTexture() return "buffs/centaur/retaliate_3" end
function modifier_centaur_return_custom_armor:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max = self.ability.talents.armor_max
self.armor = self.ability.talents.armor_reduce
self.slow = self.ability.talents.armor_slow

if not IsServer() then return end
self:SetStackCount(1)
end

function modifier_centaur_return_custom_armor:OnRefresh()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end
self:IncrementStackCount()

if self:GetStackCount() >= self.max then
  self.parent:EmitSound("Centaur.Return_armor")
  self.parent:GenericParticle("particles/general/generic_armor_reduction.vpcf", self, true)
  self.parent:GenericParticle("particles/units/heroes/hero_brewmaster/brewmaster_thunder_clap_debuff.vpcf", self)
end

end

function modifier_centaur_return_custom_armor:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
  MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS
}
end

function modifier_centaur_return_custom_armor:GetModifierPhysicalArmorBonus()
return self.armor*self:GetStackCount()
end

function modifier_centaur_return_custom_armor:GetModifierMoveSpeedBonus_Percentage()
return self.slow*self:GetStackCount()
end


modifier_centaur_return_custom_shard_spell_cd = class(mod_hidden)
modifier_centaur_return_custom_shard_stun_cd = class(mod_hidden)
