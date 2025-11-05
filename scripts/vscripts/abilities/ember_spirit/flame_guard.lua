LinkLuaModifier("modifier_ember_spirit_flame_guard_custom", "abilities/ember_spirit/flame_guard", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_flame_guard_custom_stack", "abilities/ember_spirit/flame_guard", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_flame_guard_custom_silence", "abilities/ember_spirit/flame_guard", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_flame_guard_custom_tracker", "abilities/ember_spirit/flame_guard", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_flame_guard_custom_legendary", "abilities/ember_spirit/flame_guard", LUA_MODIFIER_MOTION_NONE)
LinkLuaModifier("modifier_ember_spirit_flame_guard_custom_armor", "abilities/ember_spirit/flame_guard", LUA_MODIFIER_MOTION_NONE)

ember_spirit_flame_guard_custom = class({})
ember_spirit_flame_guard_custom.talents = {}

function ember_spirit_flame_guard_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_ember_spirit/ember_spirit_flameguard.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/omniknight/hammer_ti6_immortal/ember_shield_heal.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_ogre_magi/ogre_magi_fireblast.vpcf", context )
PrecacheResource( "particle", "particles/ember_spirit/guard_stack.vpcf", context )
PrecacheResource( "particle", "particles/ember_spirit/guard_resist_max.vpcf", context )
end

function ember_spirit_flame_guard_custom:GetAbilityTextureName()
    if self:GetCaster():HasModifier("modifier_ember_spirit_immortal_custom") then
        return "ember_spirit/ti9_immortal_shoulder/ember_spirit_flame_guard_immortal"
    end
    return "ember_spirit_flame_guard"
end

function ember_spirit_flame_guard_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
	self.init = true
	self.talents =
	{
		shield_inc = 0,

		damage_inc = 0,

		has_armor = 0,
		armor_inc = 0,
		magic_inc = 0,
		armor_duration = caster:GetTalentValue("modifier_ember_hero_3", "duration", true),

		has_resist = 0,
		resist_magic = 0,
		resist_damage = 0,
		resist_timer = caster:GetTalentValue("modifier_ember_guard_3", "timer", true),
		resist_duration = caster:GetTalentValue("modifier_ember_guard_3", "duration", true),
		resist_bonus = caster:GetTalentValue("modifier_ember_guard_3", "bonus", true),

		has_silence = 0,
		cd_inc = 0,
		silence_timer = caster:GetTalentValue("modifier_ember_guard_4", "timer", true),
		silence_duration = caster:GetTalentValue("modifier_ember_guard_4", "silence", true),
		silence_miss = caster:GetTalentValue("modifier_ember_guard_4", "miss", true),

		has_attack = 0,
		attack_timer = caster:GetTalentValue("modifier_ember_fist_3", "timer", true),

		has_regen = 0,
		regen_inc = 0,
		regen_end = caster:GetTalentValue("modifier_ember_hero_7", "heal", true)/100,

		has_legendary = 0,
		legendary_block = caster:GetTalentValue("modifier_ember_guard_7", "block", true)/100,
		legendary_duration = caster:GetTalentValue("modifier_ember_guard_7", "effect_duration", true),
		legendary_damage = caster:GetTalentValue("modifier_ember_guard_7", "damage", true)/100,
		legendary_max = caster:GetTalentValue("modifier_ember_guard_7", "max", true),
		legendary_heal = caster:GetTalentValue("modifier_ember_guard_7", "heal", true)/100,

		has_fist_legendary = 0,
	}
end

if caster:HasTalent("modifier_ember_guard_1") then
	self.talents.shield_inc = caster:GetTalentValue("modifier_ember_guard_1", "shield")/100
	caster:AddPercentStat({str = caster:GetTalentValue("modifier_ember_guard_1", "str")/100}, self.tracker)
end

if caster:HasTalent("modifier_ember_guard_2") then
	self.talents.damage_inc = caster:GetTalentValue("modifier_ember_guard_2", "damage")/100
end

if caster:HasTalent("modifier_ember_hero_3") then
	self.talents.has_armor = 1
	self.talents.armor_inc = caster:GetTalentValue("modifier_ember_hero_3", "armor")
	self.talents.magic_inc = caster:GetTalentValue("modifier_ember_hero_3", "magic")
end

if caster:HasTalent("modifier_ember_guard_3") then
	self.talents.has_resist = 1
	self.talents.resist_magic = caster:GetTalentValue("modifier_ember_guard_3", "resist")
	self.talents.resist_damage = caster:GetTalentValue("modifier_ember_guard_3", "damage")
end

if caster:HasTalent("modifier_ember_fist_3") then
	self.talents.has_attack = 1
end

if caster:HasTalent("modifier_ember_guard_4") then
	self.talents.has_silence = 1
	self.talents.cd_inc = caster:GetTalentValue("modifier_ember_guard_4", "cd")
end

if caster:HasTalent("modifier_ember_hero_7") then
	self.talents.has_regen = 1
	self.talents.regen_inc = caster:GetTalentValue("modifier_ember_hero_7", "regen")
end

if caster:HasTalent("modifier_ember_guard_7") then
	self.talents.has_legendary = 1
end

if caster:HasTalent("modifier_ember_fist_7") then
	self.talents.has_fist_legendary = 1
end

end

function ember_spirit_flame_guard_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_ember_spirit_flame_guard_custom_tracker"
end

function ember_spirit_flame_guard_custom:GetCooldown(iLevel)
return self.BaseClass.GetCooldown(self, iLevel) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function ember_spirit_flame_guard_custom:OnSpellStart()
local caster = self:GetCaster()
local duration = self.duration

caster:EmitSound("Hero_EmberSpirit.FlameGuard.Cast")
caster:RemoveModifierByName("modifier_ember_spirit_flame_guard_custom")
caster:AddNewModifier(caster, self, "modifier_ember_spirit_flame_guard_custom", {duration = duration})
end

modifier_ember_spirit_flame_guard_custom = class(mod_visible)
function modifier_ember_spirit_flame_guard_custom:IsPurgable() return self.ability.talents.has_legendary == 0 end
function modifier_ember_spirit_flame_guard_custom:OnCreated(keys)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.max_shield = self.ability.absorb_amount + self.ability.talents.shield_inc*self.parent:GetMaxHealth()

self.interval = self.ability.tick_interval
self.active_radius = self.ability.radius
self.damage_per_second = self.ability.damage_per_second
self.block_amount = self.ability.damage_block
self.shield = self.max_shield 

if self.ability.talents.has_legendary == 1 then
	self.block_amount = self.ability.talents.legendary_block
end

if not IsServer() then return end

self.fist_ability = self.parent:FindAbilityByName("ember_spirit_sleight_of_fist_custom")

if self.ability.talents.has_armor == 1 then
	self.parent:RemoveModifierByName("modifier_ember_spirit_flame_guard_custom_armor")
	self.armor_mod = self.parent:AddNewModifier(self.parent, self.ability, "modifier_ember_spirit_flame_guard_custom_armor", {})
end

self.damageTable = {attacker = self.parent, ability = self.ability, damage_type = DAMAGE_TYPE_MAGICAL}

local pfx_name = self.parent:HasModifier("modifier_ember_spirit_immortal_custom") and "particles/econ/items/ember_spirit/ember_ti9/ember_ti9_flameguard.vpcf" or "particles/units/heroes/hero_ember_spirit/ember_spirit_flameguard.vpcf"
self.particle_index = ParticleManager:CreateParticle(pfx_name, PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(self.particle_index, 0, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControlEnt(self.particle_index, 1, self.parent, PATTACH_ABSORIGIN_FOLLOW, "attach_hitloc", self.parent:GetAbsOrigin(), true)
ParticleManager:SetParticleControl(self.particle_index, 2, Vector(self.active_radius,0,0))
ParticleManager:SetParticleControl(self.particle_index, 3, Vector(140,0,0))
self:AddParticle(self.particle_index, false, false, -1, false, false ) 

self.ability:EndCd()
self.RemoveForDuel = true
self.silence_targets = {}
self.attack_timer = 0

self:SetHasCustomTransmitterData(true)

self.parent:EmitSound("Hero_EmberSpirit.FlameGuard.Loop")
self:StartIntervalThink(self.interval)
end

function modifier_ember_spirit_flame_guard_custom:OnIntervalThink()
if not IsServer() then return end

self.damageTable.damage = (self.damage_per_second + self.ability.talents.damage_inc*self.parent:GetMaxHealth())*self.interval
local targets = self.parent:FindTargets(self.active_radius)

for _,enemy in pairs(targets) do

	if self.ability.talents.has_legendary == 1 then
		enemy:AddNewModifier(self.parent, self.ability, "modifier_ember_spirit_flame_guard_custom_legendary", {duration = self.ability.talents.legendary_duration})
	end

	if self.ability.talents.has_resist == 1 then
		enemy:AddNewModifier(self.parent, self.ability, "modifier_ember_spirit_flame_guard_custom_stack", {duration = self.ability.talents.resist_duration})
	end

	if self.ability.talents.has_silence == 1 and (not self.silence_targets[enemy] or self.silence_targets[enemy] < 10) and not enemy:IsDebuffImmune() then 
		if not self.silence_targets[enemy] then
			self.silence_targets[enemy] = 0
		end

		self.silence_targets[enemy] = self.silence_targets[enemy] + self.interval

		if self.silence_targets[enemy] >= self.ability.talents.silence_timer - FrameTime() then
			self.silence_targets[enemy] = 10
			local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_ogre_magi/ogre_magi_fireblast.vpcf", PATTACH_ABSORIGIN_FOLLOW, enemy)
			ParticleManager:SetParticleControlEnt( particle, 0, enemy, PATTACH_POINT_FOLLOW, "attach_hitloc", Vector(0,0,0), true )
			ParticleManager:SetParticleControl( particle, 1, enemy:GetOrigin() )
			ParticleManager:ReleaseParticleIndex( particle )
			enemy:EmitSound("Ember.Guard_silence")
			enemy:EmitSound("Ember.Guard_silence2")

			enemy:AddNewModifier(self.parent, self.ability, "modifier_ember_spirit_flame_guard_custom_silence", {duration = self.ability.talents.silence_duration*(1 - enemy:GetStatusResistance())})
		end
	end 
	self.damageTable.victim = enemy
	DoDamage(self.damageTable)
end

if self.ability.talents.has_attack == 1 and self.fist_ability then
	self.attack_timer = self.attack_timer + self.interval
	if self.attack_timer >= self.ability.talents.attack_timer - FrameTime() then
		self.attack_timer = 0
		self.fist_ability:ProcAttack(targets)
	end
end

end

function modifier_ember_spirit_flame_guard_custom:OnDestroy()
if not IsServer() then return end

self.ability:StartCd()
self.parent:StopSound("Hero_EmberSpirit.FlameGuard.Loop")

if IsValid(self.armor_mod) then
	self.armor_mod:SetDuration(self.ability.talents.armor_duration, true)
end

if self.ability.talents.has_regen == 1 and self.parent:IsAlive() then 
	self.parent:GenericHeal(self.parent:GetMaxHealth()*self.ability.talents.regen_end, self.ability, nil, nil, "modifier_ember_hero_7")
	self.parent:EmitSound("Ember.Guard_Lowhp")

	local effect_target = ParticleManager:CreateParticle( "particles/econ/items/omniknight/hammer_ti6_immortal/ember_shield_heal.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent )
	ParticleManager:SetParticleControl( effect_target, 1, Vector( 200, 100, 100 ) )
	ParticleManager:ReleaseParticleIndex( effect_target )
	self.parent:Purge(false, true, false, true, false)
end

end

function modifier_ember_spirit_flame_guard_custom:AddCustomTransmitterData() 
return 
{	
	shield = self.shield,
}
end

function modifier_ember_spirit_flame_guard_custom:HandleCustomTransmitterData(data)
self.shield = data.shield
end

function modifier_ember_spirit_flame_guard_custom:LegendaryHeal(heal)
if not IsServer() then return end
local heal = heal*self.ability.talents.legendary_heal
self.shield = math.min(self.max_shield, self.shield + heal)
self:SendBuffRefreshToClients()
end

function modifier_ember_spirit_flame_guard_custom:DeclareFunctions()
return 
{
	MODIFIER_PROPERTY_HEALTH_REGEN_PERCENTAGE,
	MODIFIER_PROPERTY_INCOMING_SPELL_DAMAGE_CONSTANT,
	MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT,
}
end

function modifier_ember_spirit_flame_guard_custom:GetModifierHealthRegenPercentage()
return self.ability.talents.regen_inc
end

function modifier_ember_spirit_flame_guard_custom:ShieldLogic(params)
if self.parent:HasModifier("modifier_generic_shield") then return end

if IsClient() then 
	if params.report_max then 
		return self.max_shield
	else 
		return self.shield
	end 
end

if not IsServer() then return end 

local damage = math.min(params.damage*self.block_amount, self.shield)

if self.parent:GetQuest() == "Ember.Quest_7" and params.attacker:IsRealHero() then 
	self.parent:UpdateQuest(damage)
end

self.parent:AddShieldInfo({shield_mod = self, healing = damage, healing_type = "shield"})

self.shield = self.shield - damage
self:SendBuffRefreshToClients()

if self.shield <= 0 then
  self:Destroy()
end
return -damage
end


function modifier_ember_spirit_flame_guard_custom:GetModifierIncomingSpellDamageConstant(params)
if self.ability.talents.has_legendary == 1 then return end
return self:ShieldLogic(params)
end

function modifier_ember_spirit_flame_guard_custom:GetModifierIncomingDamageConstant(params)
if self.ability.talents.has_legendary == 0 then return end
return self:ShieldLogic(params)
end


modifier_ember_spirit_flame_guard_custom_tracker = class(mod_hidden)
function modifier_ember_spirit_flame_guard_custom_tracker:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.duration = self.ability:GetSpecialValueFor("duration")			
self.ability.radius = self.ability:GetSpecialValueFor("radius")			
self.ability.absorb_amount = self.ability:GetSpecialValueFor("absorb_amount")		
self.ability.tick_interval = self.ability:GetSpecialValueFor("tick_interval")		
self.ability.damage_block = self.ability:GetSpecialValueFor("damage_block")/100
self.ability.damage_per_second = self.ability:GetSpecialValueFor("damage_per_second")
end

function modifier_ember_spirit_flame_guard_custom_tracker:OnRefresh()
self.ability.absorb_amount = self.ability:GetSpecialValueFor("absorb_amount")		
self.ability.damage_per_second = self.ability:GetSpecialValueFor("damage_per_second")
end




modifier_ember_spirit_flame_guard_custom_stack = class(mod_visible)
function modifier_ember_spirit_flame_guard_custom_stack:GetTexture() return "buffs/ember_spirit/guard_3" end
function modifier_ember_spirit_flame_guard_custom_stack:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.timer = self.ability.talents.resist_timer
self.resist = self.ability.talents.resist_magic
self.damage = self.ability.talents.resist_damage
self.bonus = self.ability.talents.resist_bonus
self.interval = self.ability.tick_interval
self.count = 0
end

function modifier_ember_spirit_flame_guard_custom_stack:OnRefresh()
if not IsServer() then return end
self:AddStack()
end

function modifier_ember_spirit_flame_guard_custom_stack:AddStack()
if not IsServer() then return end
if self:GetStackCount() > 0 then return end
self.count = self.count + self.interval

if self.count >= self.timer - FrameTime() then 
	self.parent:EmitSound("Ember.Guard_resist")
	self:SetStackCount(self.bonus)
	self.parent:GenericParticle("particles/ember_spirit/guard_resist_max.vpcf", self)
end

end

function modifier_ember_spirit_flame_guard_custom_stack:DeclareFunctions()
return
{
  MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS,
  MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
  MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE
}
end

function modifier_ember_spirit_flame_guard_custom_stack:GetModifierSpellAmplify_Percentage()
return self.damage*(self:GetStackCount() == 0 and 1 or self.bonus)
end

function modifier_ember_spirit_flame_guard_custom_stack:GetModifierDamageOutgoing_Percentage()
return self.damage*(self:GetStackCount() == 0 and 1 or self.bonus)
end

function modifier_ember_spirit_flame_guard_custom_stack:GetModifierMagicalResistanceBonus()
return self.resist*(self:GetStackCount() == 0 and 1 or self.bonus)
end


modifier_ember_spirit_flame_guard_custom_silence = class({})
function modifier_ember_spirit_flame_guard_custom_silence:IsHidden() return true end
function modifier_ember_spirit_flame_guard_custom_silence:IsPurgable() return true end
function modifier_ember_spirit_flame_guard_custom_silence:GetEffectName() return "particles/generic_gameplay/generic_silenced.vpcf" end
function modifier_ember_spirit_flame_guard_custom_silence:ShouldUseOverheadOffset() return true end
function modifier_ember_spirit_flame_guard_custom_silence:GetEffectAttachType() return PATTACH_OVERHEAD_FOLLOW end
function modifier_ember_spirit_flame_guard_custom_silence:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.miss = self.ability.talents.silence_miss
self.parent:GenericParticle("particles/ember_spirit/attack_slow.vpcf", self)
end

function modifier_ember_spirit_flame_guard_custom_silence:CheckState()
return
{
	[MODIFIER_STATE_SILENCED] = true
}
end

function modifier_ember_spirit_flame_guard_custom_silence:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_MISS_PERCENTAGE,
}
end

function modifier_ember_spirit_flame_guard_custom_silence:GetModifierMiss_Percentage()
return self.miss
end



modifier_ember_spirit_flame_guard_custom_legendary = class(mod_visible)
function modifier_ember_spirit_flame_guard_custom_legendary:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.count = 0
self.max = self.ability.talents.legendary_max
self.damage = self.ability.talents.legendary_damage
self.interval = self.ability.tick_interval
end

function modifier_ember_spirit_flame_guard_custom_legendary:OnRefresh()
if not IsServer() then return end
self:AddStack()
end

function modifier_ember_spirit_flame_guard_custom_legendary:AddStack()
if not IsServer() then return end
if self:GetStackCount() >= self.max then return end

self.count = self.count + self.interval
if self.count >= 1 - FrameTime() then
	self.count = 0
	self:IncrementStackCount()
end

end

function modifier_ember_spirit_flame_guard_custom_legendary:OnStackCountChanged(iStackCount)
if not IsServer() then return end
if self.ability.talents.has_fist_legendary == 1 then return end

if self:GetStackCount() >= 10 then
	if self.effect_cast then
		ParticleManager:DestroyParticle(self.effect_cast, true)
		ParticleManager:ReleaseParticleIndex(self.effect_cast)
		self.effect_cast = nil
	end

	if not self.effect_cast_max then
		self.effect_cast_max = self.parent:GenericParticle("particles/ember_spirit/guard_stack.vpcf", self, true)
	end
	ParticleManager:SetParticleControl( self.effect_cast_max, 1, Vector( math.floor(self:GetStackCount()/10), self:GetStackCount() - 10, 0 ) )
else
	if not self.effect_cast then
		self.effect_cast = self.parent:GenericParticle("particles/units/heroes/hero_marci/marci_unleash_stack.vpcf", self, true)
	end
	ParticleManager:SetParticleControl( self.effect_cast, 1, Vector( 0, self:GetStackCount(), 0 ) )
end

end



modifier_ember_spirit_flame_guard_custom_armor = class(mod_visible)
function modifier_ember_spirit_flame_guard_custom_armor:GetTexture() return "buffs/ember_spirit/hero_3" end
function modifier_ember_spirit_flame_guard_custom_armor:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.armor = self.ability.talents.armor_inc
self.magic = self.ability.talents.magic_inc
end

function modifier_ember_spirit_flame_guard_custom_armor:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS,
	MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS
}
end

function modifier_ember_spirit_flame_guard_custom_armor:GetModifierMagicalResistanceBonus()
return self.magic
end

function modifier_ember_spirit_flame_guard_custom_armor:GetModifierPhysicalArmorBonus()
return self.armor
end
