LinkLuaModifier( "modifier_bristleback_innate_custom", "abilities/bristleback/bristleback_innate_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_bristleback_innate_custom_shield", "abilities/bristleback/bristleback_innate_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_bristleback_innate_custom_shield_timer", "abilities/bristleback/bristleback_innate_custom", LUA_MODIFIER_MOTION_NONE )

bristleback_innate_custom = class({})
bristleback_innate_custom.talents = {}

function bristleback_innate_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end 
return "modifier_bristleback_innate_custom"
end

function bristleback_innate_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "soundfile", "soundevents/npc_dota_hero_bristleback.vsndevts", context )
PrecacheResource( "particle", "particles/bristleback/back_shield.vpcf", context )
dota1x6:PrecacheShopItems("npc_dota_hero_bristleback", context)
end

function bristleback_innate_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
	self.talents =
	{
		shield_inc = 0,

		has_cd = 0,

		has_lowhp = 0,
		lowhp_cd = caster:GetTalentValue("modifier_bristle_hero_6", "cd_inc", true),
		lowhp_health = caster:GetTalentValue("modifier_bristle_hero_6", "health", true),
		lowhp_heal = caster:GetTalentValue("modifier_bristle_hero_6", "heal", true)/100,

		has_break = 0,
	}
end

if caster:HasTalent("modifier_bristle_hero_3") then
  self.talents.shield_inc = caster:GetTalentValue("modifier_bristle_hero_3", "shield")/100
end

if caster:HasTalent("modifier_bristle_hero_6") then
  self.talents.has_lowhp = 1
  caster:AddSpellEvent(self.tracker, true)
end

if caster:HasTalent("modifier_bristle_spray_3") then
  self.talents.has_cd = 1
end

if caster:HasTalent("modifier_bristle_hero_7") then
  self.talents.has_break = 1
end

end


modifier_bristleback_innate_custom = class(mod_hidden)
function modifier_bristleback_innate_custom:OnCreated(table)
self.ability  = self:GetAbility()
self.parent   = self:GetParent()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.shield = self.ability:GetSpecialValueFor("shield")/100
self.ability.cd = self.ability:GetSpecialValueFor("cd")
self.back_angle = self.ability:GetSpecialValueFor("back_angle")
self.side_angle = self.ability:GetSpecialValueFor("side_angle")

self.parent:AddDamageEvent_inc(self, true)
self.interval = 0.3
self:StartIntervalThink(self.interval)
end

function modifier_bristleback_innate_custom:SpellEvent(params)
if not IsServer() then return end
if self.ability.talents.has_lowhp == 0 then return end
if self.parent ~= params.unit then return end
if params.ability:IsItem() then return end
if self.parent:PassivesDisabled() then return end
if self.parent:GetHealthPercent() > self.ability.talents.lowhp_health then return end

self.parent:GenericHeal(self.parent:GetMaxHealth()*self.ability.talents.lowhp_heal, self.ability, true, nil, "modifier_bristle_hero_6")
end

function modifier_bristleback_innate_custom:OnIntervalThink()
if not IsServer() then return end

if self.ability.talents.has_cd == 1 or self.ability.talents.has_lowhp == 1 then
  if not self.particle and self.parent:GetHealthPercent() <= self.ability.talents.lowhp_health then 
    self.parent:EmitSound("Lc.Moment_Lowhp")
    self.particle = self.parent:GenericParticle("particles/lc_lowhp.vpcf", self)
  end
  if self.particle and self.parent:GetHealthPercent() > (self.ability.talents.lowhp_health + 5) then
    ParticleManager:DestroyParticle(self.particle, false)
    ParticleManager:ReleaseParticleIndex(self.particle)
    self.particle = nil
  end
end

if not self.parent:IsAlive() then return end
if self.parent:HasModifier("modifier_bristleback_innate_custom_shield") then return end
if self.parent:HasModifier("modifier_bristleback_innate_custom_shield_timer") then return end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_innate_custom_shield", {})
end

function modifier_bristleback_innate_custom:GetFacing(attacker)
if not IsServer() then return end

local forwardVector = self.parent:GetForwardVector()
local forwardAngle = math.deg(math.atan2(forwardVector.x, forwardVector.y))
    
local reverseEnemyVector = (self.parent:GetAbsOrigin() - attacker:GetAbsOrigin()):Normalized()
local reverseEnemyAngle = math.deg(math.atan2(reverseEnemyVector.x, reverseEnemyVector.y))

local difference = math.abs(forwardAngle - reverseEnemyAngle)

if self.parent:HasModifier("modifier_bristleback_bristleback_custom_legendary_active") 
	or (self.ability.talents.has_break == 1 and self.parent:HasModifier("modifier_bristleback_innate_custom_shield")) then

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

function modifier_bristleback_innate_custom:DamageEvent_inc(params)
if not IsServer() then return end
if self.parent ~= params.unit then return end
if self.parent:HasModifier("modifier_bristleback_innate_custom_shield") then return end
if self:GetFacing(params.attacker) ~= 3 then return end

self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_innate_custom_shield_timer", {})
end

function modifier_bristleback_innate_custom:OnDestroy()
if not IsServer() then return end
self.parent:RemoveModifierByName("modifier_bristleback_innate_custom_shield")
end


modifier_bristleback_innate_custom_shield = class(mod_hidden)
function modifier_bristleback_innate_custom_shield:DeclareFunctions()
return 
{
    MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT,
}
end

function modifier_bristleback_innate_custom_shield:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end
self.parent:EmitSound("BB.Innate_shield")
self.parent:EmitSound("BB.Innate_shield2")
self.parent:GenericParticle("particles/bristleback/back_shield.vpcf", self)

self.mod = self.parent:FindModifierByName("modifier_bristleback_bristleback_custom_tracker")
self.tracker = self.parent:FindModifierByName("modifier_bristleback_innate_custom")

self:SetHasCustomTransmitterData(true)

self.max_shield = (self.ability.shield + self.ability.talents.shield_inc)*self.parent:GetMaxHealth()
self:SetStackCount(self.max_shield)
self:SendBuffRefreshToClients()
end

function modifier_bristleback_innate_custom_shield:AddCustomTransmitterData() 
return 
{
  max_shield = self.max_shield,
} 
end

function modifier_bristleback_innate_custom_shield:HandleCustomTransmitterData(data)
self.max_shield = data.max_shield
end

function modifier_bristleback_innate_custom_shield:GetModifierIncomingDamageConstant( params )

if IsClient() then 
  if params.report_max then 
    return self.max_shield
  else 
    return self:GetStackCount()
  end 
end

if not IsServer() then return end
local attacker = params.attacker
if attacker and attacker == self.parent then return end
if not self.tracker then return end

local damage = params.damage
local facing = self.tracker:GetFacing(attacker)
local damage_k = 1

if self.mod then
	damage_k = (1 + self.mod:GetReduction(facing)/100)
end

local block_damage = math.min(damage, self:GetStackCount()/damage_k)
local real_damage = block_damage*damage_k

if facing == 1 and self.mod then
	self.mod:IncStacks(real_damage)
end

self.parent:AddShieldInfo({shield_mod = self, healing = real_damage, healing_type = "shield"})

self:SetStackCount(self:GetStackCount() - real_damage)
self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_innate_custom_shield_timer", {})
if self:GetStackCount() <= 0 then
  self:Destroy()
end

return -block_damage
end


modifier_bristleback_innate_custom_shield_timer = class(mod_cd)
function modifier_bristleback_innate_custom_shield_timer:OnCreated()
if not IsServer() then return end
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_innate_custom_shield", {})
self.interval = 1
self:SetStackCount(self.ability.cd)
self:StartIntervalThink(self:GetInterval())
end

function modifier_bristleback_innate_custom_shield_timer:OnRefresh()
if not IsServer() then return end
self:SetStackCount(self.ability.cd)
self:StartIntervalThink(self:GetInterval())
end

function modifier_bristleback_innate_custom_shield_timer:OnIntervalThink()
if not IsServer() then return end
self:DecrementStackCount()
if self:GetStackCount() <= 0 then
	self:Destroy()
	return
end
self:StartIntervalThink(self:GetInterval())
end

function modifier_bristleback_innate_custom_shield_timer:GetInterval()
if not IsServer() then return end
local interval = self.interval

if self.ability.talents.has_lowhp == 1 then
	if self.parent:GetHealthPercent() <= self.ability.talents.lowhp_health and not self.parent:PassivesDisabled() then
		interval = interval/self.ability.talents.lowhp_cd
	end
end
return interval
end

function modifier_bristleback_innate_custom_shield_timer:OnDestroy()
if not IsServer() then return end
self.parent:RemoveModifierByName("modifier_bristleback_innate_custom_shield")
self.parent:AddNewModifier(self.parent, self.ability, "modifier_bristleback_innate_custom_shield", {})
end