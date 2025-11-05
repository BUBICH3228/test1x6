LinkLuaModifier( "modifier_bloodseeker_sanguivore_custom", "abilities/bloodseeker/bloodseeker_innate_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_bloodseeker_sanguivore_custom_shield", "abilities/bloodseeker/bloodseeker_innate_custom", LUA_MODIFIER_MOTION_NONE )

bloodseeker_innate_custom = class({})

function bloodseeker_innate_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end 
return "modifier_bloodseeker_sanguivore_custom"
end

function bloodseeker_innate_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "soundfile", "soundevents/npc_dota_hero_bloodseeker.vsndevts", context )
PrecacheResource( "particle", "particles/bloodseeker/shard_shield.vpcf", context )
dota1x6:PrecacheShopItems("npc_dota_hero_bloodseeker", context)
end

function bloodseeker_innate_custom:OnInventoryContentsChanged()
if not IsServer() then return end
local mod = self:GetCaster():FindModifierByName("modifier_bloodseeker_sanguivore_custom")
if mod then
	mod:InitShard()
end

end



modifier_bloodseeker_sanguivore_custom = class(mod_hidden)
function modifier_bloodseeker_sanguivore_custom:RemoveOnDeath() return false end
function modifier_bloodseeker_sanguivore_custom:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.parent:AddDeathEvent(self, true)

self.ability.shard_shield = self.ability:GetSpecialValueFor("shard_shield")
self.base_heal = self.ability:GetSpecialValueFor("base_heal")
self.heal_pct = self.ability:GetSpecialValueFor("heal_pct")/100
self:InitShard()
end

function modifier_bloodseeker_sanguivore_custom:InitShard()
if not IsServer() then return end
if self.init_shard then return end
if not self.parent:HasShard() then return end

self.init_shard = true
self.parent:AddHealEvent_inc(self, true)
end

function modifier_bloodseeker_sanguivore_custom:HealEvent_inc(params)
if not IsServer() then return end
if not self.parent:HasShard() then return end
if params.unit ~= self.parent then return end
if not params.inflictor then return end
if params.inflictor:IsItem() then return end

local final = params.prev_health + params.gain

if final <= self.parent:GetMaxHealth() then return end
local above = final - self.parent:GetMaxHealth()

self.parent:AddNewModifier(self.parent, self.ability, "modifier_bloodseeker_sanguivore_custom_shield", {shield = above})
end

function modifier_bloodseeker_sanguivore_custom:DeathEvent(params)
if not IsServer() then return end 
if self.parent:PassivesDisabled() then return end
if not params.attacker then return end
if params.attacker ~= self.parent then return end
if not params.unit:IsUnit() then return end
if params.unit:IsIllusion() then return end

local heal = self.base_heal + params.unit:GetMaxHealth()*self.heal_pct*self.parent:GetLevel()
local effect = "particles/units/heroes/hero_bloodseeker/bloodseeker_bloodbath.vpcf"
if self.parent:HasModifier("modifier_immortal_bloodseeker_weapon_custom") or self.parent:HasModifier("modifier_immortal_bloodseeker_offhand_custom") then
  effect = ""
  local particle = ParticleManager:CreateParticle("particles/econ/items/bloodseeker/bloodseeker_eztzhok_weapon/bloodseeker_bloodbath_eztzhok.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, self.parent)
  ParticleManager:SetParticleControlEnt( particle, 0, self.parent, PATTACH_ABSORIGIN_FOLLOW, nil, self.parent:GetAbsOrigin(), true )
  ParticleManager:SetParticleControlEnt( particle, 1, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true )
  ParticleManager:ReleaseParticleIndex(particle)
end
self.parent:GenericHeal(heal, self.ability, false, effect)
end





modifier_bloodseeker_sanguivore_custom_shield = class(mod_hidden)
function modifier_bloodseeker_sanguivore_custom_shield:DeclareFunctions()
return 
{
    MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT,
}
end

function modifier_bloodseeker_sanguivore_custom_shield:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.shield_talent = "shard"
self.shield = self.ability.shard_shield
self.max_shield = self.shield*self.parent:GetMaxHealth()/100

if not IsServer() then return end
self.parent:GenericParticle("particles/bloodseeker/shard_shield.vpcf", self)

self:SetHasCustomTransmitterData(true)
self:AddShield(table.shield)
end

function modifier_bloodseeker_sanguivore_custom_shield:OnRefresh(table)
if not IsServer() then return end

self:AddShield(table.shield)
end

function modifier_bloodseeker_sanguivore_custom_shield:AddShield(shield)
if not IsServer() then return end
self.max_shield = self.shield*self.parent:GetMaxHealth()/100

self:SetStackCount(math.min(self.max_shield, self:GetStackCount() + shield))
self:SendBuffRefreshToClients()
end

function modifier_bloodseeker_sanguivore_custom_shield:AddCustomTransmitterData() 
return 
{
  max_shield = self.max_shield,
} 
end

function modifier_bloodseeker_sanguivore_custom_shield:HandleCustomTransmitterData(data)
self.max_shield = data.max_shield
end

function modifier_bloodseeker_sanguivore_custom_shield:GetModifierIncomingDamageConstant( params )
if self:GetStackCount() == 0 then return end

if IsClient() then 
  if params.report_max then 
    return self.max_shield
  else 
    return self:GetStackCount()
  end 
end

if not IsServer() then return end

local damage = math.min(params.damage, self:GetStackCount())
self.parent:AddShieldInfo({shield_mod = self, healing = damage, healing_type = "shield"})

self:SetStackCount(self:GetStackCount() - damage)
if self:GetStackCount() <= 0 then
  self:Destroy()
end

return -damage
end
