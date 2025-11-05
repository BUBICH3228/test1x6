LinkLuaModifier( "modifier_nyx_assassin_innate_custom", "abilities/nyx_assassin/nyx_assassin_innate_custom", LUA_MODIFIER_MOTION_NONE )

nyx_assassin_innate_custom = class({})
nyx_assassin_innate_custom.talents = {}

function nyx_assassin_innate_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end

PrecacheResource( "soundfile", "soundevents/npc_dota_hero_nyx_assassin.vsndevts", context )
dota1x6:PrecacheShopItems("npc_dota_hero_nyx_assassin", context)
end

function nyx_assassin_innate_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
  self.talents =
  {
    mana_inc = 0,
  }
end

if caster:HasTalent("modifier_nyx_hero_2") then
    self.talents.mana_inc = caster:GetTalentValue("modifier_nyx_hero_2", "mana")/100
    if IsServer() then
        local stats = caster:GetTalentValue("modifier_nyx_hero_2", "stats")/100
        caster:AddPercentStat({agi = stats, str = stats, int = stats}, self.tracker)
    end
end

end

function nyx_assassin_innate_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_nyx_assassin_innate_custom"
end

modifier_nyx_assassin_innate_custom = class(mod_hidden)
function modifier_nyx_assassin_innate_custom:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.mana_burn = self.ability:GetSpecialValueFor("mana_burn")/100      
self.mana_add = self.ability:GetSpecialValueFor("mana_add")/100
self.parent:AddDamageEvent_out(self, true)
end

function modifier_nyx_assassin_innate_custom:OnRefresh()
self.mana_burn = self.ability:GetSpecialValueFor("mana_burn")/100     
self.mana_add = self.ability:GetSpecialValueFor("mana_add")/100   
end


function modifier_nyx_assassin_innate_custom:DamageEvent_out(params)
if not IsServer() then return end
local unit = params.unit
if not unit:IsUnit() then return end

local attacker_owner = params.attacker:FindOwner()
if attacker_owner ~= self.parent then return end
if self.parent:PassivesDisabled() then return end

local mana_add = params.damage*(self.mana_add + self.ability.talents.mana_inc)
local mana_burn = params.damage*self.mana_burn

if unit:GetMaxMana() ~= 0 then
    if not params.inflictor or not params.inflictor:IsItem() then
        unit:GenericParticle("particles/generic_gameplay/generic_manaburn.vpcf")
    end
    unit:Script_ReduceMana(mana_burn, self.ability) 
end

local result = self.parent:CanLifesteal(unit)
if not result then return end
self.parent:GiveMana(mana_add*result)
end