LinkLuaModifier( "modifier_nyx_assassin_spiked_carapace_custom_tracker", "abilities/nyx_assassin/nyx_assassin_spiked_carapace_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_spiked_carapace_custom", "abilities/nyx_assassin/nyx_assassin_spiked_carapace_custom", LUA_MODIFIER_MOTION_NONE )

nyx_assassin_spiked_carapace_custom = class({})
nyx_assassin_spiked_carapace_custom.talents = {}

function nyx_assassin_spiked_carapace_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_nyx_assassin/nyx_assassin_spiked_carapace_hit.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_nyx_assassin/nyx_assassin_spiked_carapace.vpcf", context )
end

function nyx_assassin_spiked_carapace_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
  self.talents =
  {
  	has_cdr = 0,
    cd_items = caster:GetTalentValue("modifier_nyx_hero_5", "cd_items", true),
  }
end

if caster:HasTalent("modifier_nyx_hero_5") then
  self.talents.has_cdr = 1
end

end

function nyx_assassin_spiked_carapace_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_nyx_assassin_spiked_carapace_custom_tracker"
end

function nyx_assassin_spiked_carapace_custom:OnSpellStart()
local caster = self:GetCaster()
local duration = self.reflect_duration

caster:EmitSound("Hero_NyxAssassin.SpikedCarapace")
caster:AddNewModifier(caster, self, "modifier_nyx_assassin_spiked_carapace_custom", {duration = duration})
end


modifier_nyx_assassin_spiked_carapace_custom_tracker = class(mod_hidden)
function modifier_nyx_assassin_spiked_carapace_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.reflect_duration = self.ability:GetSpecialValueFor("reflect_duration")
self.ability.stun_duration = self.ability:GetSpecialValueFor("stun_duration" )
self.ability.damage_reflect_pct = self.ability:GetSpecialValueFor("damage_reflect_pct")/100
end

function modifier_nyx_assassin_spiked_carapace_custom_tracker:OnRefresh()
self.ability.stun_duration = self.ability:GetSpecialValueFor("stun_duration")
end


modifier_nyx_assassin_spiked_carapace_custom = class(mod_visible)
function modifier_nyx_assassin_spiked_carapace_custom:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.stun = self.ability.stun_duration
self.damage = self.ability.damage_reflect_pct

if not IsServer() then return end
self.impale = self.parent:FindAbilityByName("nyx_assassin_impale_custom")
self.parent:GenericParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_spiked_carapace.vpcf", self)

self.damageTable = {attacker = self.parent, ability = self.ability, damage_flags = DOTA_DAMAGE_FLAG_REFLECTION}
self.targets = {}
end

function modifier_nyx_assassin_spiked_carapace_custom:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PHYSICAL,
	MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_MAGICAL,
	MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PURE,
}
end

function modifier_nyx_assassin_spiked_carapace_custom:GetAbsoluteNoDamagePhysical(params)
return self:ReflectDamage(params)
end

function modifier_nyx_assassin_spiked_carapace_custom:GetAbsoluteNoDamagePure(params)
return self:ReflectDamage(params)
end

function modifier_nyx_assassin_spiked_carapace_custom:GetAbsoluteNoDamageMagical(params)
return self:ReflectDamage(params)
end

function modifier_nyx_assassin_spiked_carapace_custom:ReflectDamage(params)
if not IsServer() then return end
local attacker = params.attacker
if not attacker then return end
if params.damage == 0 then return end

if not attacker:IsUnit() then return end
if self.targets[attacker] then return end
if params.target ~= self.parent then return end
if bit.band(params.damage_flags, DOTA_DAMAGE_FLAG_REFLECTION) == DOTA_DAMAGE_FLAG_REFLECTION then return end

attacker:EmitSound("Hero_NyxAssassin.SpikedCarapace.Stun")

self.damageTable.damage_type = params.damage_type
self.damageTable.damage = params.damage*self.damage
self.damageTable.victim = attacker

self.targets[attacker] = true

local stun = self.stun*(1 - attacker:GetStatusResistance())
attacker:AddNewModifier(self.parent, self.ability, "modifier_stunned", {duration = stun})

local stun_effect = ParticleManager:CreateParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_spiked_carapace_hit.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, attacker)
ParticleManager:SetParticleControlEnt(stun_effect, 1, attacker, PATTACH_POINT_FOLLOW, "attach_hitloc", attacker:GetAbsOrigin(), false) 
ParticleManager:SetParticleControl(stun_effect, 2, Vector(stun, 0, 0)) 
ParticleManager:ReleaseParticleIndex(stun_effect)

if self.impale then
	self.impale:AbilityHit(attacker)
	if attacker:IsRealHero() then
  	self.parent:AddNewModifier(self.parent, self.impale, "modifier_nyx_assassin_impale_custom_cdr", {})
	end
end

if self.ability.talents.has_cdr == 1 and not self.items_proc then
	self.items_proc = true
	self.parent:CdItems(self.ability.talents.cd_items)
end

DoDamage(self.damageTable)
return 1
end
