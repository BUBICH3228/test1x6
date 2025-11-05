LinkLuaModifier("modifier_bloodseeker_blood_bath_custom_thinker", "abilities/bloodseeker/bloodseeker_blood_bath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_blood_bath_custom_damage_inc", "abilities/bloodseeker/bloodseeker_blood_bath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_blood_bath_custom_legendary_self", "abilities/bloodseeker/bloodseeker_blood_bath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_blood_bath_custom_tracker", "abilities/bloodseeker/bloodseeker_blood_bath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_blood_bath_custom_silence", "abilities/bloodseeker/bloodseeker_blood_bath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_blood_bath_custom_health_change", "abilities/bloodseeker/bloodseeker_blood_bath_custom", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_bloodseeker_blood_mist_custom", "abilities/bloodseeker/bloodseeker_blood_bath_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier("modifier_bloodseeker_blood_mist_custom_effect", "abilities/bloodseeker/bloodseeker_blood_bath_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier("modifier_bloodseeker_blood_mist_custom_root", "abilities/bloodseeker/bloodseeker_blood_bath_custom", LUA_MODIFIER_MOTION_NONE )


bloodseeker_blood_bath_custom = class({})
bloodseeker_blood_bath_custom.talents = {}

function bloodseeker_blood_bath_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end

PrecacheResource( "particle", "particles/units/heroes/hero_bloodseeker/bloodseeker_bloodritual_ring.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bloodseeker/bloodseeker_bloodritual_ring.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bloodseeker/bloodseeker_bloodritual_impact.vpcf", context )
PrecacheResource( "particle", "particles/generic_gameplay/generic_silenced.vpcf", context )
PrecacheResource( "particle", "particles/items2_fx/sange_maim.vpcf", context )
PrecacheResource( "particle", "particles/status_fx/status_effect_rupture.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bloodseeker/bloodseeker_rupture.vpcf", context )
PrecacheResource( "particle", "particles/bloodseeker/rite_stun.vpcf", context )
PrecacheResource( "particle", "particles/bs_root.vpcf", context )
end

function bloodseeker_blood_bath_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true

  self.talents =
  {
    damage_inc = 0,

    cd_inc = 0,
    delay_inc = 0,

    has_heal = 0,
    heal_amount = 0,

    has_bkb = 0,
    bkb_duration = caster:GetTalentValue("modifier_bloodseeker_hero_6", "bkb_duration", true),

    has_health = 0,
    health_steal = 0,
    health_max = caster:GetTalentValue("modifier_bloodseeker_bloodrite_3", "max", true),
    health_duration = caster:GetTalentValue("modifier_bloodseeker_bloodrite_3", "duration", true),
    health_duration_creeps = caster:GetTalentValue("modifier_bloodseeker_bloodrite_3", "duration_creeps", true),
    health_stack = caster:GetTalentValue("modifier_bloodseeker_bloodrite_3", "stack", true),

    has_root = 0,
    radius_inc = 0,
    root_duration = caster:GetTalentValue("modifier_bloodseeker_bloodrite_4", "root", true),
    root_range = caster:GetTalentValue("modifier_bloodseeker_bloodrite_4", "range", true),
    root_knock_duration = caster:GetTalentValue("modifier_bloodseeker_bloodrite_4", "duration", true),

    has_legendary = 0,
    legendary_damage = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "damage", true)/100,
    legendary_damage_inc = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "damage_inc", true)/100,
    legendary_damage_duration = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "duration", true),
    legendary_radius = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "radius", true),
    legendary_damage_type = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "damage_type", true),
    legendary_interval = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "interval", true),
    legendary_cost = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "cost", true)/100,
  }

end

if caster:HasTalent("modifier_bloodseeker_bloodrite_1") then
  self.talents.damage_inc = caster:GetTalentValue("modifier_bloodseeker_bloodrite_1", "damage")/100
end

if caster:HasTalent("modifier_bloodseeker_bloodrite_2") then
  self.talents.cd_inc = caster:GetTalentValue("modifier_bloodseeker_bloodrite_2", "cd")
  self.talents.delay_inc = caster:GetTalentValue("modifier_bloodseeker_bloodrite_2", "delay")
end

if caster:HasTalent("modifier_bloodseeker_hero_2") then
  self.talents.has_heal = 1
  self.talents.heal_amount = caster:GetTalentValue("modifier_bloodseeker_hero_2", "heal")/100
  caster:AddPercentStat({str = caster:GetTalentValue("modifier_bloodseeker_hero_2", "str")/100}, self.tracker)
end

if caster:HasTalent("modifier_bloodseeker_bloodrite_3") then
  self.talents.has_health = 1
  self.talents.health_steal = caster:GetTalentValue("modifier_bloodseeker_bloodrite_3", "health")/self.talents.health_max
  caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_bloodseeker_bloodrite_4") then
  self.talents.has_root = 1
  self.talents.radius_inc = caster:GetTalentValue("modifier_bloodseeker_bloodrite_4", "radius")
end

if caster:HasTalent("modifier_bloodseeker_hero_6") then
  self.talents.has_bkb = 1
end

if caster:HasTalent("modifier_bloodseeker_bloodrite_7") then
  self.talents.has_legendary = 1
end

end

function bloodseeker_blood_bath_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_bloodseeker_blood_bath_custom_tracker"
end

function bloodseeker_blood_bath_custom:GetCastAnimation()
if self.talents.has_bkb == 1 then 
	return 0
end 
return ACT_DOTA_CAST_ABILITY_2
end

function bloodseeker_blood_bath_custom:GetCastPoint()
if self.talents.has_bkb == 1 then 
  return 0
end
return self:GetSpecialValueFor("AbilityCastPoint")
end

function bloodseeker_blood_bath_custom:GetAOERadius()
return (self.radius and self.radius or 0) + (self.talents.radius_inc and self.talents.radius_inc or 0)
end

function bloodseeker_blood_bath_custom:GetCooldown(iLevel)
return self.BaseClass.GetCooldown(self, iLevel) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function bloodseeker_blood_bath_custom:OnSpellStart()
local caster = self:GetCaster()
local point = self:GetCursorPosition()
local delay = self.delay + self.talents.delay_inc

local thinker = CreateModifierThinker( caster, self, "modifier_bloodseeker_blood_bath_custom_thinker", {duration = delay}, point, caster:GetTeamNumber(), false )
thinker:EmitSound("Hero_Bloodseeker.BloodRite.Cast")

if self.talents.has_root == 1 then
	for _,target in pairs(caster:FindTargets(self:GetAOERadius(), point)) do
		if not target:IsDebuffImmune() then
			local target_point = target:GetAbsOrigin()
			if target_point == point then
				target_point = target_point + target:GetForwardVector()*10
			end

			local direction = point - target_point
			local distance = math.min(self.talents.root_range, direction:Length2D())
			direction = direction:Normalized()

			local arc = target:AddNewModifier( target, self, "modifier_generic_arc",
			{ 
				dir_x = direction.x,
				dir_y = direction.y,
				duration = self.talents.root_knock_duration,
				distance = distance,
				fix_end = false,
				isStun = false,
				activity = ACT_DOTA_FLAIL,
			})

			if arc then 
				local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_bloodseeker/bloodseeker_rupture.vpcf", PATTACH_ABSORIGIN_FOLLOW, target)
				ParticleManager:SetParticleControlEnt(particle, 0, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true)
				arc:AddParticle(particle, false, false, -1, false, false)

				arc:SetEndCallback(function()
					target:AddNewModifier(caster, self, "modifier_bloodseeker_blood_mist_custom_root", {duration = (1 - target:GetStatusResistance()*self.talents.root_duration)})
				end)
			end
		end
	end
end


if self.talents.has_bkb == 1 then 
  caster:StartGesture(ACT_DOTA_CAST_ABILITY_4)
end 

end


modifier_bloodseeker_blood_bath_custom_thinker = class(mod_hidden)
function modifier_bloodseeker_blood_bath_custom_thinker:OnCreated( kv )
if not IsServer() then return end

self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()
self.center = self.parent:GetAbsOrigin()

self.radius = self.ability:GetAOERadius()
self.silence_duration = self.ability.silence_duration

AddFOWViewer( self.caster:GetTeamNumber(), self.center, self.radius, 6 + self:GetRemainingTime(), false)

self.particle = ParticleManager:CreateParticle( "particles/units/heroes/hero_bloodseeker/bloodseeker_bloodritual_ring.vpcf", PATTACH_WORLDORIGIN, nil )
ParticleManager:SetParticleControl( self.particle, 0, self.center )
ParticleManager:SetParticleControl( self.particle, 1, Vector( self.radius, self.radius, self.radius ) )
self:AddParticle(self.particle, false, false, -1, false, false)

self.parent:EmitSound("BS.Bloodrite")
end

function modifier_bloodseeker_blood_bath_custom_thinker:OnDestroy( kv )
if not IsServer() then return end

self.damage = self.ability.damage + self.caster:GetMaxHealth()*self.ability.talents.damage_inc
local hit_hero = false

for _,enemy in pairs(self.caster:FindTargets(self.radius, self.center)) do
	if enemy:IsRealHero() and self.caster:GetQuest() == "Blood.Quest_6" then 
		self.caster:UpdateQuest(1)
	end

	if enemy:IsHero() then
		hit_hero = true
	end

	if self.ability.talents.has_legendary == 1 then
		enemy:AddNewModifier(self.caster, self.ability, "modifier_bloodseeker_blood_bath_custom_damage_inc", {duration = self.ability.talents.legendary_damage_duration})
	end

	if self.ability.talents.has_health == 1 then
		enemy:AddNewModifier(self.caster, self.ability, "modifier_bloodseeker_blood_bath_custom_health_change", {stack = self.ability.talents.health_stack, duration = self.ability.talents.health_duration})
	end

	enemy:AddNewModifier( self.caster, self.ability, "modifier_bloodseeker_blood_bath_custom_silence", { duration = self.silence_duration*(1 - enemy:GetStatusResistance()) } )

	DoDamage({ attacker = self.caster, victim = enemy, damage = self.damage, damage_type = DAMAGE_TYPE_PURE, ability = self.ability })

	local particle = ParticleManager:CreateParticle( "particles/units/heroes/hero_bloodseeker/bloodseeker_bloodritual_impact.vpcf", PATTACH_ABSORIGIN_FOLLOW, enemy )
	ParticleManager:ReleaseParticleIndex( particle )
	enemy:EmitSound("hero_bloodseeker.bloodRite.silence")
end

if (self.caster:GetAbsOrigin() - self.center):Length2D() <= self.radius then
	if self.ability.talents.has_legendary == 1 then
		self.caster:AddNewModifier(self.caster, self.ability, "modifier_bloodseeker_blood_bath_custom_legendary_self", {duration = self.ability.talents.legendary_damage_duration})
	end

	if self.ability.talents.has_health == 1 then
		self.caster:AddNewModifier(self.caster, self.ability, "modifier_bloodseeker_blood_bath_custom_health_change", {stack = self.ability.talents.health_stack, duration = hit_hero and self.ability.talents.health_duration or self.ability.talents.health_duration_creeps})
	end

	if self.ability.talents.has_bkb == 1 then 
		self.caster:EmitSound("BS.Bloodrite_purge")
		self.caster:Purge(false, true, false, true, false)
		self.caster:AddNewModifier(self.caster, self.ability, "modifier_generic_debuff_immune", {effect = 2, duration = self.ability.talents.bkb_duration})
	end

	if self.ability.talents.has_heal == 1 then 
		self.caster:GenericHeal(self.caster:GetMaxHealth()*self.ability.talents.heal_amount, self.ability, nil, nil, "modifier_bloodseeker_bloodrite_2")
	end
end

if self.ability.talents.delay_inc < 0 then
	self.parent:StopSound("BS.Bloodrite")
end

UTIL_Remove(self.parent)
end



modifier_bloodseeker_blood_bath_custom_tracker = class(mod_hidden)
function modifier_bloodseeker_blood_bath_custom_tracker:OnCreated()
self.ability  = self:GetAbility()
self.parent   = self:GetParent()
self.ability.tracker = self
self.ability:UpdateTalents()

self.legendary_ability = self.parent:FindAbilityByName("bloodseeker_blood_mist_custom")
if self.legendary_ability then
	self.legendary_ability:UpdateTalents()
end

self.ability.delay = self.ability:GetSpecialValueFor( "delay" )
self.ability.radius = self.ability:GetSpecialValueFor("radius")
self.ability.damage = self.ability:GetSpecialValueFor("damage")
self.ability.silence_duration = self.ability:GetSpecialValueFor("silence_duration")
end

function modifier_bloodseeker_blood_bath_custom_tracker:OnRefresh()
self.ability.damage = self.ability:GetSpecialValueFor("damage")
self.ability.silence_duration = self.ability:GetSpecialValueFor("silence_duration")
end

function modifier_bloodseeker_blood_bath_custom_tracker:AttackEvent_out(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end
if not params.target:IsUnit() then return end

if self.ability.talents.has_health == 1 then
	local target = params.target
	self.parent:AddNewModifier(self.parent, self.ability, "modifier_bloodseeker_blood_bath_custom_health_change", {stack = 1, duration = target:IsCreep() and self.ability.talents.health_duration_creeps or self.ability.talents.health_duration})
	target:AddNewModifier(self.parent, self.ability, "modifier_bloodseeker_blood_bath_custom_health_change", {stack = 1, duration = self.ability.talents.health_duration})
end

end



modifier_bloodseeker_blood_bath_custom_silence = class({})
function modifier_bloodseeker_blood_bath_custom_silence:IsHidden() return true end
function modifier_bloodseeker_blood_bath_custom_silence:IsPurgable() return true end
function modifier_bloodseeker_blood_bath_custom_silence:OnCreated()
if not IsServer() then return end
self.ability = self:GetAbility()
if self.ability.talents.has_legendary == 1 then return end
self:GetParent():GenericParticle("particles/generic_gameplay/generic_silenced.vpcf", self, true)
end

function modifier_bloodseeker_blood_bath_custom_silence:CheckState()
return
{
	[MODIFIER_STATE_SILENCED] = true,
}
end


modifier_bloodseeker_blood_bath_custom_health_change = class(mod_visible)
function modifier_bloodseeker_blood_bath_custom_health_change:GetTexture() return "buffs/bloodseeker/bloodrite_3" end
function modifier_bloodseeker_blood_bath_custom_health_change:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.is_enemy = self.parent:GetTeamNumber() ~= self.caster:GetTeamNumber()
self.max = self.ability.talents.health_max
self.health = self.ability.talents.health_steal
self.model = 20/self.max

if self.is_enemy then
	self.health = self.health*-1
end

if not IsServer() then return end
self:AddStack(table.stack)
end

function modifier_bloodseeker_blood_bath_custom_health_change:OnRefresh(table)
if not IsServer() then return end
self:AddStack(table.stack)
end

function modifier_bloodseeker_blood_bath_custom_health_change:AddStack(stack)
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end

self:SetStackCount(math.min(self.max, (self:GetStackCount() + stack)))

if self:GetStackCount() >= self.max and self.is_enemy then
	self.parent:GenericParticle("particles/items4_fx/spirit_vessel_damage.vpcf", self)
end

if not self.parent:IsHero() then return end
self.parent:CalculateStatBonus(true)
end

function modifier_bloodseeker_blood_bath_custom_health_change:OnDestroy()
if not IsServer() then return end
if not self.parent:IsHero() then return end
self.parent:CalculateStatBonus(true)
end

function modifier_bloodseeker_blood_bath_custom_health_change:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE,
  MODIFIER_PROPERTY_MODEL_SCALE,
}
end

function modifier_bloodseeker_blood_bath_custom_health_change:GetModifierExtraHealthPercentage()
return self.health*self:GetStackCount()
end

function modifier_bloodseeker_blood_bath_custom_health_change:GetModifierModelScale()
if self.is_enemy then return end
return self.model*self:GetStackCount()
end



modifier_bloodseeker_blood_mist_custom_root = class({})
function modifier_bloodseeker_blood_mist_custom_root:IsHidden() return true end
function modifier_bloodseeker_blood_mist_custom_root:IsPurgable() return true end
function modifier_bloodseeker_blood_mist_custom_root:CheckState()
return
{
	[MODIFIER_STATE_ROOTED] = true
}
end
function modifier_bloodseeker_blood_mist_custom_root:OnCreated()
self.parent = self:GetParent()
if not IsServer() then return end
self.parent:EmitSound("BS.Bloodrite_root")
self.parent:GenericParticle("particles/bs_root.vpcf", self)
end




bloodseeker_blood_mist_custom = class({})
bloodseeker_blood_mist_custom.talents = {}

function bloodseeker_blood_mist_custom:CreateTalent()
self:SetHidden(false)
end

function bloodseeker_blood_mist_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init and caster:HasTalent("modifier_bloodseeker_bloodrite_7")  then
  self.init = true
  if IsServer() and not self:IsTrained() then
  	self:SetLevel(1)
  end
  self.talents.legendary_cost = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "cost", true)/100
  self.talents.legendary_radius = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "radius", true)
  self.talents.legendary_damage_inc = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "damage_inc", true)/100
  self.talents.legendary_interval = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "interval", true)
  self.talents.legendary_damage_type = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "damage_type", true)
  self.talents.legendary_damage = caster:GetTalentValue("modifier_bloodseeker_bloodrite_7", "damage", true)/100
end

end

function bloodseeker_blood_mist_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end

PrecacheResource( "particle", "particles/units/heroes/hero_bloodseeker/bloodseeker_scepter_blood_mist_aoe.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_bloodseeker/bloodseeker_scepter_blood_mist_spray_initial.vpcf", context )
PrecacheResource( "particle", "particles/status_fx/status_effect_life_stealer_open_wounds.vpcf", context )
PrecacheResource( "particle", "particles/bloodseeker/bloodrage_shield.vpcf", context )
end

function bloodseeker_blood_mist_custom:GetCastRange()
return (self.talents.legendary_radius and self.talents.legendary_radius or 0) - self:GetCaster():GetCastRangeBonus()
end


function bloodseeker_blood_mist_custom:OnToggle()
local caster = self:GetCaster()
local toggle = self:GetToggleState()
local mod = caster:FindModifierByName("modifier_bloodseeker_blood_mist_custom")

if not mod then
	caster:EmitSound("Hero_Boodseeker.Bloodmist")
  caster:AddNewModifier( caster, self, "modifier_bloodseeker_blood_mist_custom", {} )
  caster:StartGesture(ACT_DOTA_CAST_ABILITY_4)
else
	mod:Destroy()
  caster:StopSound("Hero_Boodseeker.Bloodmist")
end

self:StartCd()
end


modifier_bloodseeker_blood_mist_custom = class(mod_visible)
function modifier_bloodseeker_blood_mist_custom:OnCreated()
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.radius = self.ability.talents.legendary_radius
self.cost = self.ability.talents.legendary_cost
self.damage_inc = self.ability.talents.legendary_damage_inc
self.interval = self.ability.talents.legendary_interval
self.damage = self.ability.talents.legendary_damage

if not IsServer() then return end
self.target_table = {attacker = self.parent, damage_type = self.ability.talents.legendary_damage_type, ability = self.ability}
self.self_table = {attacker = self.parent, victim = self.parent, damage_type = DAMAGE_TYPE_PURE, ability = self.parent:BkbAbility(self.ability, true), damage_flags = DOTA_DAMAGE_FLAG_NO_DAMAGE_MULTIPLIERS + DOTA_DAMAGE_FLAG_NON_LETHAL + DOTA_DAMAGE_FLAG_BYPASSES_PHYSICAL_BLOCK}

local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_bloodseeker/bloodseeker_scepter_blood_mist_aoe.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControl(particle, 0, self.parent:GetAbsOrigin())
ParticleManager:SetParticleControl(particle, 1, Vector(self.radius, self.radius, self.radius))
self:AddParticle(particle, false, false, -1, false, false)

self.parent:GenericParticle("particles/units/heroes/hero_bloodseeker/bloodseeker_scepter_blood_mist_spray_initial.vpcf", self)

self:StartIntervalThink(self.interval)
end

function modifier_bloodseeker_blood_mist_custom:OnIntervalThink()
if not IsServer() then return end

local cost = self.parent:GetMaxHealth()*self.cost*self.interval
self.self_table.damage = cost

if not self.parent:HasModifier("modifier_bloodseeker_blood_bath_custom_legendary_self") then
	DoDamage(self.self_table)
end

local cost = cost*self.damage
for _,target in pairs(self.parent:FindTargets(self.radius)) do
	self.target_table.victim = target
	self.target_table.damage = target:HasModifier("modifier_bloodseeker_blood_bath_custom_damage_inc") and cost*(1 + self.damage_inc) or cost
	DoDamage(self.target_table)
end

end


function modifier_bloodseeker_blood_mist_custom:GetAuraRadius() return self.radius end
function modifier_bloodseeker_blood_mist_custom:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_ENEMY end
function modifier_bloodseeker_blood_mist_custom:GetAuraSearchType() return DOTA_UNIT_TARGET_HERO + DOTA_UNIT_TARGET_BASIC end
function modifier_bloodseeker_blood_mist_custom:GetAuraDuration() return 0 end
function modifier_bloodseeker_blood_mist_custom:GetModifierAura() return "modifier_bloodseeker_blood_mist_custom_effect" end
function modifier_bloodseeker_blood_mist_custom:IsAura() return true end



modifier_bloodseeker_blood_mist_custom_effect = class(mod_hidden)
function modifier_bloodseeker_blood_mist_custom_effect:GetStatusEffectName() return "particles/status_fx/status_effect_life_stealer_open_wounds.vpcf" end
function modifier_bloodseeker_blood_mist_custom_effect:StatusEffectPriority() return MODIFIER_PRIORITY_NORMAL  end



modifier_bloodseeker_blood_bath_custom_damage_inc = class(mod_hidden)
function modifier_bloodseeker_blood_bath_custom_damage_inc:GetEffectName() return "particles/items2_fx/sange_maim.vpcf" end
function modifier_bloodseeker_blood_bath_custom_damage_inc:OnCreated()
self.caster = self:GetCaster()
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.parent:GenericParticle("particles/general/generic_armor_reduction.vpcf", self, true)
end 


modifier_bloodseeker_blood_bath_custom_legendary_self = class(mod_hidden)
function modifier_bloodseeker_blood_bath_custom_legendary_self:GetEffectName() return "particles/bloodseeker/bloodrage_shield.vpcf" end