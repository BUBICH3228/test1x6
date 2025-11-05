LinkLuaModifier( "modifier_nyx_assassin_vendetta_custom_tracker", "abilities/nyx_assassin/nyx_assassin_vendetta_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_nyx_assassin_vendetta_custom", "abilities/nyx_assassin/nyx_assassin_vendetta_custom", LUA_MODIFIER_MOTION_NONE )

nyx_assassin_vendetta_custom = class({})
nyx_assassin_vendetta_custom.talents = {}

function nyx_assassin_vendetta_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_nyx_assassin/nyx_assassin_vendetta.vpcf", context )
end

function nyx_assassin_vendetta_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
  self.init = true
  self.talents =
  {
  
  }
end

end

function nyx_assassin_vendetta_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_nyx_assassin_vendetta_custom_tracker"
end

function nyx_assassin_vendetta_custom:OnSpellStart()
local caster = self:GetCaster()
local duration = self.duration

caster:EmitSound("Hero_NyxAssassin.Vendetta")

local effect = ParticleManager:CreateParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_vendetta_start.vpcf", PATTACH_WORLDORIGIN, nil)
ParticleManager:SetParticleControl(effect, 0, caster:GetAbsOrigin()) 
ParticleManager:ReleaseParticleIndex(effect)

caster:RemoveModifierByName("modifier_nyx_assassin_burrow_custom")
caster:AddNewModifier(caster, self, "modifier_nyx_assassin_vendetta_custom", {duration = duration})
end


modifier_nyx_assassin_vendetta_custom_tracker = class(mod_hidden)
function modifier_nyx_assassin_vendetta_custom_tracker:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.duration = self.ability:GetSpecialValueFor("duration")		
self.ability.movement_speed = self.ability:GetSpecialValueFor("movement_speed")		
self.ability.bonus_damage = self.ability:GetSpecialValueFor("bonus_damage")	
self.ability.attack_animation_bonus = self.ability:GetSpecialValueFor("attack_animation_bonus")
self.ability.attack_range_bonus = self.ability:GetSpecialValueFor("attack_range_bonus")
end

function modifier_nyx_assassin_vendetta_custom_tracker:OnRefresh()
self.ability.movement_speed = self.ability:GetSpecialValueFor("movement_speed")		
self.ability.bonus_damage = self.ability:GetSpecialValueFor("bonus_damage")	
end




modifier_nyx_assassin_vendetta_custom = class(mod_visible)
function modifier_nyx_assassin_vendetta_custom:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.move_speed = self.ability.movement_speed
self.damage = self.ability.bonus_damage
self.range = self.ability.attack_range_bonus
self.anim = self.ability.attack_animation_bonus

if not IsServer() then return end
self.ability:EndCd()
self.impale = self.parent:FindAbilityByName("nyx_assassin_impale_custom")
self.parent:GenericParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_vendetta_speed.vpcf", self)

self.allow_abilities =
{
    ["nyx_assassin_spiked_carapace_custom"] = true,
}

self.parent:AddAttackEvent_out(self)
self.parent:AddSpellEvent(self, true)
end

function modifier_nyx_assassin_vendetta_custom:DeclareFunctions()
return 
{
    MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
    MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
    MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT,
    MODIFIER_PROPERTY_ATTACK_RANGE_BONUS,
    MODIFIER_PROPERTY_INVISIBILITY_LEVEL,
}
end

function modifier_nyx_assassin_vendetta_custom:GetActivityTranslationModifiers()
return "vendetta"
end

function modifier_nyx_assassin_vendetta_custom:GetModifierMoveSpeedBonus_Percentage() 
return self.move_speed
end

function modifier_nyx_assassin_vendetta_custom:GetModifierAttackRangeBonus()
return self.range
end

function modifier_nyx_assassin_vendetta_custom:GetModifierAttackSpeedBonus_Constant()
if IsClient() then return end
return 300
end

function modifier_nyx_assassin_vendetta_custom:GetModifierInvisibilityLevel() 
return 1 
end

function modifier_nyx_assassin_vendetta_custom:SpellEvent( params )
if not IsServer() then return end
if self.ended then return end
if self.allow_abilities[params.ability:GetName()] then return end
if params.unit ~= self.parent then return end
self.ended = true
self:Destroy()
end

function modifier_nyx_assassin_vendetta_custom:AttackEvent_out(params)
if not IsServer() then return end
if params.attacker ~= self.parent then return end
if self.ended then return end
local target = params.target

if target:IsUnit() then
	target:EmitSound("Hero_NyxAssassin.Vendetta.Crit")
	local vec = (target:GetAbsOrigin() - self.parent:GetAbsOrigin()):Normalized()
	vec.z = 0
	local effect = ParticleManager:CreateParticle("particles/units/heroes/hero_nyx_assassin/nyx_assassin_vendetta.vpcf", PATTACH_ABSORIGIN, self.parent)
	ParticleManager:SetParticleControl(effect, 0, self.parent:GetAbsOrigin()) 
	ParticleManager:SetParticleControlForward(effect, 0, vec) 
	ParticleManager:SetParticleControlEnt(effect, 1, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), false) 
	ParticleManager:ReleaseParticleIndex(effect)

	local damageTable = {victim = target, attacker = self.parent, ability = self.ability, damage_type = DAMAGE_TYPE_PURE, damage = self.damage}
	local real_damage = DoDamage(damageTable)
	target:SendNumber(6, real_damage)

	if self.impale then
		self.impale:AbilityHit(target)
	end
end

self.ended = true
self:Destroy()
end

function modifier_nyx_assassin_vendetta_custom:CheckState()
local state_table = 
{
    [MODIFIER_STATE_INVISIBLE] = true,
    [MODIFIER_STATE_CANNOT_MISS] = true,
    [MODIFIER_STATE_NO_UNIT_COLLISION] = true
}
return state_table
end

function modifier_nyx_assassin_vendetta_custom:OnDestroy()
if not IsServer() then return end
self.ability:StartCd()
end
