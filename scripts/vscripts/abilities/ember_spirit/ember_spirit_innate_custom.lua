LinkLuaModifier( "modifier_ember_spirit_innate_custom", "abilities/ember_spirit/ember_spirit_innate_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_ember_spirit_innate_custom_burn", "abilities/ember_spirit/ember_spirit_innate_custom", LUA_MODIFIER_MOTION_NONE )

ember_spirit_innate_custom = class({})
ember_spirit_innate_custom.talents = {}

function ember_spirit_innate_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_smolder.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_brewmaster/brewmaster_fire_immolation_child.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/huskar/huskar_2021_immortal/huskar_2021_immortal_burning_spear_debuff.vpcf", context )
PrecacheResource( "soundfile", "soundevents/npc_dota_hero_ember_spirit.vsndevts", context )
dota1x6:PrecacheShopItems("npc_dota_hero_ember_spirit", context)
end

function ember_spirit_innate_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
	self.init = true
	self.talents =
	{
		damage_inc = 0,
		damage_reduce = caster:GetTalentValue("modifier_ember_guard_2", "reduce", true)/100,

		has_legendary = 0,
		legendary_duration = caster:GetTalentValue("modifier_ember_guard_7", "duration", true),
	}
end

if caster:HasTalent("modifier_ember_guard_2") then
	self.talents.damage_inc = (caster:GetTalentValue("modifier_ember_guard_2", "damage")*self.talents.damage_reduce)/100
end

if caster:HasTalent("modifier_ember_guard_7") then
	self.talents.has_legendary = 1
end

end

function ember_spirit_innate_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end 
return "modifier_ember_spirit_innate_custom"
end

modifier_ember_spirit_innate_custom = class(mod_hidden)
function modifier_ember_spirit_innate_custom:RemoveOnDeath() return false end
function modifier_ember_spirit_innate_custom:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.duration = self.ability:GetSpecialValueFor("duration")
self.ability.interval = self.ability:GetSpecialValueFor("interval")
self.ability.damage = self.ability:GetSpecialValueFor("damage")

self.chain_ability = self.parent:FindAbilityByName("ember_spirit_searing_chains_custom")

self.parent:AddAttackEvent_out(self, true)
self.parent:AddAttackCreateEvent(self)
end

function modifier_ember_spirit_innate_custom:OnRefresh(table)
self.ability.damage = self.ability:GetSpecialValueFor("damage")
end


function modifier_ember_spirit_innate_custom:AttackCreateEvent(params)
if not IsServer() then return end
if self.parent ~= params.attacker then return end

local sound = "Hero_EmberSpirit.PreAttack_Custom"
if self.parent:HasModifier("modifier_weapon_sindur_sensei_weapon_custom") or self.parent:HasModifier("modifier_weapon_sindur_sensei_offhand_custom") then
	sound = "Hero_EmberSpirit.PreAttack_Custom.TI9"
end
self.parent:EmitSound(sound)

local target = params.target
if not target:IsUnit() then return end
if not self.chain_ability or not self.chain_ability:IsTrained() or not IsValid(self.chain_ability.tracker) then return end

local mod = self.parent:HasModifier("modifier_searing_chains_custom_legendary_effect") and self.chain_ability.talents.has_legendary == 1

if self.chain_ability.talents.has_stun == 0 and not mod then return end

self.chain_ability.tracker.record = nil

if not mod and target:HasModifier("modifier_searing_chains_custom_stun_cd") then return end
if not RollPseudoRandomPercentage(self.chain_ability.talents.stun_chance, 1291, self.parent) then return end

local cast_pfx = ParticleManager:CreateParticle("particles/ember_spirit/chains_proc_legendary.vpcf", PATTACH_ABSORIGIN, self.parent)
ParticleManager:SetParticleControl(cast_pfx, 0, self.parent:GetAbsOrigin())
ParticleManager:SetParticleControlForward(cast_pfx, 0, self.parent:GetForwardVector())
ParticleManager:ReleaseParticleIndex(cast_pfx)

params.target:EmitSound("Ember.Chains_Proc") 
self.parent:StartGesture(ACT_DOTA_CAST_ABILITY_1)

self.chain_ability.tracker.record = params.record
end 

function modifier_ember_spirit_innate_custom:AttackEvent_out(params)
if not IsServer() then return end
if self.parent:PassivesDisabled() then return end
if self.parent ~= params.attacker then return end
local target = params.target
if not target:IsUnit() then return end

target:AddNewModifier(self.parent, self.ability, "modifier_ember_spirit_innate_custom_burn", {})
end



modifier_ember_spirit_innate_custom_burn = class(mod_visible)
function modifier_ember_spirit_innate_custom_burn:IsPurgable() return true end
function modifier_ember_spirit_innate_custom_burn:OnCreated()
self.caster = self:GetCaster()
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.interval = self.ability.interval
self.damage = self.ability.damage
if not IsServer() then return end

self.max = self.ability.duration/self.interval
if self.ability.talents.has_legendary == 1 then
	self.max = self.ability.talents.legendary_duration/self.interval
end

self.count = 0

self.particle_index = ParticleManager:CreateParticle("particles/units/heroes/hero_brewmaster/brewmaster_fire_immolation_child.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(self.particle_index, 0, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControlEnt(self.particle_index, 1, self.caster, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.caster:GetAbsOrigin(), true)
self:AddParticle(self.particle_index, false, false, -1, false, false ) 

self.damageTable = {victim = self.parent, attacker = self.caster, ability = self.ability, damage_type = DAMAGE_TYPE_MAGICAL}
self:StartIntervalThink(self.interval)
end

function modifier_ember_spirit_innate_custom_burn:OnRefresh()
if not IsServer() then return end
self.count = 0
end

function modifier_ember_spirit_innate_custom_burn:OnDestroy()
if not IsServer() then return end
self.parent:StopSound("Ember.Guard_legendary_loop")
end

function modifier_ember_spirit_innate_custom_burn:OnIntervalThink()
if not IsServer() then return end

self.count = self.count + 1

local damage = self.damage + self.ability.talents.damage_inc*self.caster:GetMaxHealth()
local mod = self.parent:FindModifierByName("modifier_ember_spirit_flame_guard_custom_legendary")
if mod and mod.damage then
	damage = damage*(1 + mod:GetStackCount()*mod.damage)
	if mod:GetStackCount() >= mod.max/2 then
		self.parent:EmitSound("Ember.Guard_legendary_damage")
		if not self.effect then
			self.parent:EmitSound("Ember.Guard_legendary_loop")
			self.effect = self.parent:GenericParticle("particles/econ/items/huskar/huskar_2021_immortal/huskar_2021_immortal_burning_spear_debuff.vpcf", self)
		end
	end
else
	if self.effect then
		self.parent:StopSound("Ember.Guard_legendary_loop")
		ParticleManager:DestroyParticle(self.effect, false)
		ParticleManager:ReleaseParticleIndex(self.effect)
		self.effect = nil
	end
end

self.damageTable.damage = damage*self.interval
local real_damage = DoDamage(self.damageTable)

local shield_mod = self.caster:FindModifierByName("modifier_ember_spirit_flame_guard_custom")
if shield_mod and self.ability.talents.has_legendary == 1 then
	local result = self.caster:CanLifesteal(self.parent)
	if result then
		shield_mod:LegendaryHeal(result*real_damage)
	end
end

if self.count >= self.max then
	self:Destroy()
	return
end

end

function modifier_ember_spirit_innate_custom_burn:GetStatusEffectName()
return "particles/status_fx/status_effect_burn.vpcf"
end

function modifier_ember_spirit_innate_custom_burn:StatusEffectPriority()
return MODIFIER_PRIORITY_NORMAL 
end