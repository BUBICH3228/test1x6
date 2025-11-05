LinkLuaModifier("modifier_item_revenants_brooch_custom", "abilities/items/item_revenants_brooch_custom", LUA_MODIFIER_MOTION_NONE)

item_revenants_brooch_custom = class({})

function item_revenants_brooch_custom:GetIntrinsicModifierName()
return "modifier_item_revenants_brooch_custom"
end

function item_revenants_brooch_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle","particles/items_fx/revenant_brooch_projectile.vpcf", context )
end

modifier_item_revenants_brooch_custom	= class(mod_hidden)
function modifier_item_revenants_brooch_custom:GetAttributes() return MODIFIER_ATTRIBUTE_MULTIPLE end
function modifier_item_revenants_brooch_custom:RemoveOnDeath() return false end
function modifier_item_revenants_brooch_custom:OnCreated()
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.bonus_damage = self.ability:GetSpecialValueFor("bonus_damage")
self.crit_chance = self.ability:GetSpecialValueFor("crit_chance")
self.crit_multiplier = self.ability:GetSpecialValueFor("crit_multiplier")
self.spell_lifesteal = self.ability:GetSpecialValueFor("spell_lifesteal")/100   
self.records = {}

if not IsServer() then return end
self.damageTable = {attacker = self.parent, ability = self.ability, damage_type = DAMAGE_TYPE_MAGICAL, damage_flags = DOTA_DAMAGE_FLAG_NO_SPELL_AMPLIFICATION}
self.parent:AddDamageEvent_out(self, true)
self.parent:AddRecordDestroyEvent(self, true)
end

function modifier_item_revenants_brooch_custom:GetCritDamage() return (self.crit_multiplier + 100) end
function modifier_item_revenants_brooch_custom:DeclareFunctions()
return 
{
	MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE,
	MODIFIER_PROPERTY_PREATTACK_CRITICALSTRIKE,
	MODIFIER_PROPERTY_PROCATTACK_FEEDBACK,
}
end

function modifier_item_revenants_brooch_custom:GetModifierPreAttack_BonusDamage()
return self.bonus_damage
end

function modifier_item_revenants_brooch_custom:GetModifierProcAttack_Feedback(params)
if params.attacker ~= self.parent then return end
local target = params.target

if not target:IsUnit() then return end
if not self.records[params.record] then return end
self.damageTable.victim = target

if self.parent.illusion_outgoing_damage then

end

self.damageTable.damage = self.parent:GetAverageTrueAttackDamage(nil)*self.crit_multiplier/100
DoDamage(self.damageTable)
target:SendNumber(4, self.damageTable.damage)

local mainParticle = ParticleManager:CreateParticle("particles/items_fx/revenant_brooch_projectile_explosion.vpcf", PATTACH_POINT_FOLLOW, target)
ParticleManager:SetParticleControlEnt(mainParticle, 3, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true)
ParticleManager:ReleaseParticleIndex(mainParticle)

target:EmitSound("Item.Brooch.Target.Melee")
end

function modifier_item_revenants_brooch_custom:GetModifierPreAttack_CriticalStrike( params )
if not IsServer() then return end
if not params.target:IsUnit() then return end
if not RollPseudoRandomPercentage(self.crit_chance, 1093, self.parent) then return end

self.records[params.record] = true
return 180
end

function modifier_item_revenants_brooch_custom:RecordDestroyEvent(params)
if not IsServer() then return end
self.records[params.record] = nil
end

function modifier_item_revenants_brooch_custom:DamageEvent_out(params)
if not IsServer() then return end
local result = self.parent:CheckLifesteal(params, 1)
if not result then return end

local heal = params.damage*self.spell_lifesteal*result
self.parent:GenericHeal(heal, self.ability, true, "particles/items3_fx/octarine_core_lifesteal.vpcf")
end