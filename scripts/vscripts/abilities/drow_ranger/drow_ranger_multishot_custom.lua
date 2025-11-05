LinkLuaModifier( "modifier_drow_ranger_multishot_custom", "abilities/drow_ranger/drow_ranger_multishot_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_multishot_custom_tracker", "abilities/drow_ranger/drow_ranger_multishot_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_multishot_custom_legendary", "abilities/drow_ranger/drow_ranger_multishot_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_multishot_custom_damage_reduce", "abilities/drow_ranger/drow_ranger_multishot_custom", LUA_MODIFIER_MOTION_NONE )

drow_ranger_multishot_custom = class({})
drow_ranger_multishot_custom.talents = {}
drow_ranger_multishot_custom.cast_data = {}
drow_ranger_multishot_custom.cast_index = 0

function drow_ranger_multishot_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/drow_ranger/multi_cloud.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/multi_proj_scepter.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/multi_scepter_proc_red_low.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/multi_scepter_proc_red.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/multi_refresh.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/multi_legendary_stack.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/multi_block_active.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/multi_block.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/multi_damage_reduce.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/multi_armor.vpcf", context )
PrecacheResource( "particle", "particles/zuus_speed.vpcf", context )

end

function drow_ranger_multishot_custom:UpdateTalents()
local caster = self:GetCaster()

if not self.init then
	self.init = true
	self.talents =
	{
	  damage_inc = 0,

	  has_heal = 0,
	  heal_inc = 0,
	  heal_bonus = caster:GetTalentValue("modifier_drow_multishot_2", "bonus", true),

	  has_proc = 0,
	  proc_damage = 0,
	  proc_max = 0,
	  proc_chance = caster:GetTalentValue("modifier_drow_multishot_3", "chance", true),
	  proc_damage_type = caster:GetTalentValue("modifier_drow_multishot_3", "damage_type", true),

	  has_items = 0,
	  cd_inc = 0,
	  cd_count = 0,
	  cd_items = caster:GetTalentValue("modifier_drow_multishot_4", "cd_items", true),

	  has_dispel = 0,
	  dispel_damage = caster:GetTalentValue("modifier_drow_hero_7", "damage_reduce", true),
	  dispel_duration = caster:GetTalentValue("modifier_drow_hero_7", "duration", true),

	  has_legendary = 0,
	  legendary_cd = caster:GetTalentValue("modifier_drow_multishot_7", "cd", true)/100,
	  legendary_max = caster:GetTalentValue("modifier_drow_multishot_7", "max", true),
	  legendary_damage = caster:GetTalentValue("modifier_drow_multishot_7", "damage", true)/100,
	  legendary_fear = caster:GetTalentValue("modifier_drow_multishot_7", "fear", true),
	  legendary_duration = caster:GetTalentValue("modifier_drow_multishot_7", "duration", true),

	  has_frost_legendary = 0,
	}
end

if caster:HasTalent("modifier_drow_multishot_1") then
	self.talents.damage_inc = caster:GetTalentValue("modifier_drow_multishot_1", "damage")/100
end

if caster:HasTalent("modifier_drow_multishot_2") then
	self.talents.has_heal = 1
	self.talents.heal_inc = caster:GetTalentValue("modifier_drow_multishot_2", "heal")/100
	caster:AddDamageEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_drow_multishot_3") then
	self.talents.has_proc = 1
	self.talents.proc_damage = caster:GetTalentValue("modifier_drow_multishot_3", "damage")/100
	self.talents.proc_max = caster:GetTalentValue("modifier_drow_multishot_3", "max")
end

if caster:HasTalent("modifier_drow_multishot_4") then
	self.talents.has_items = 1
	self.talents.cd_inc = caster:GetTalentValue("modifier_drow_multishot_4", "cd")
	self.talents.cd_count = caster:GetTalentValue("modifier_drow_multishot_4", "count")
end

if caster:HasTalent("modifier_drow_hero_7") then
	self.talents.has_dispel = 1
end

if caster:HasTalent("modifier_drow_multishot_7") then
	self.talents.has_legendary = 1
	caster:AddSpellEvent(self.tracker, true)
end

if caster:HasTalent("modifier_drow_frost_7") then
	self.talents.has_frost_legendary = 1
end

end

function drow_ranger_multishot_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_drow_ranger_arcana_custom") then
    return "drow_ranger_multishot_arcana"
end
if self:GetCaster():HasModifier("modifier_drow_ranger_arcana_custom_v2") then
    return "drow_ranger_multishot_arcana_alt1"
end
if self:GetCaster():HasModifier("modifier_drow_eldwurm_head_custom") then
    return "drow_ranger/dragons_touch_ability_icons/drow_ranger_trueshot"
end
return "drow_ranger_multishot"
end

function drow_ranger_multishot_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_drow_ranger_multishot_custom_tracker"
end

function drow_ranger_multishot_custom:GetManaCost(iLevel)
if self:GetCaster():HasShard() then
	return 0
end
return (self.AbilityManaCost and self.AbilityManaCost or 0)
end

function drow_ranger_multishot_custom:GetCooldown(level)
return self.BaseClass.GetCooldown( self, level ) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function drow_ranger_multishot_custom:GetBehavior()
if self:GetCaster():HasShard() then 
	return DOTA_ABILITY_BEHAVIOR_POINT + DOTA_ABILITY_BEHAVIOR_DIRECTIONAL
end 
return DOTA_ABILITY_BEHAVIOR_POINT + DOTA_ABILITY_BEHAVIOR_DIRECTIONAL + DOTA_ABILITY_BEHAVIOR_CHANNELLED
end

function drow_ranger_multishot_custom:GetCastAnimation()
if self:GetCaster():HasShard() then 
	return 0
end 
return ACT_DOTA_CHANNEL_ABILITY_3
end

function drow_ranger_multishot_custom:GetChannelTime()
if self:GetCaster():HasShard() then 
	return 
end 
return (self.duration and self.duration or 0)
end

function drow_ranger_multishot_custom:GetCastRange(vLocation, hTarget)
if not self.arrow_range_multiplier then return end
local caster = self:GetCaster()
return caster:Script_GetAttackRange() * self.arrow_range_multiplier + self.arrow_width - caster:GetCastRangeBonus()
end

function drow_ranger_multishot_custom:OnSpellStart()
local caster = self:GetCaster()
local point = self:GetCursorPosition()

if point == caster:GetAbsOrigin() then 
	point = caster:GetAbsOrigin() + caster:GetForwardVector()*10
end

local duration = self.duration
local dir = (point - caster:GetAbsOrigin()):Normalized()
dir.z = 0

caster:FaceTowards(point)
caster:SetForwardVector(dir)

self.modifier = caster:AddNewModifier(caster, self, "modifier_drow_ranger_multishot_custom", {duration = duration})
end

function drow_ranger_multishot_custom:OnProjectileHit_ExtraData( target, location, data )
local caster = self:GetCaster()
local index = data.index
local hit = false

if not self.cast_data[index] then 
	return 
end

if target and self.cast_data[index].targets[target:entindex()] ~= data.wave then 
	self.cast_data[index].targets[target:entindex()] = data.wave
	local damage = self.arrow_damage_pct + self.talents.damage_inc
	local bonus = 0

	if data.frost == 1 then
		local ability = caster:FindAbilityByName( "drow_ranger_frost_arrows_custom" )
		if ability then
			bonus = bonus + ability.damage
			ability:ApplySlow(target)
		end
	end

	damage = (caster:GetAttackDamage() + bonus)*damage

	local mod = target:FindModifierByName("modifier_drow_ranger_multishot_custom_legendary")
	if mod and mod.max and mod:GetStackCount() >= (mod.max - 1) then 
		if not mod.feared  then
			mod.feared = true
			target:EmitSound("BS.Rupture_fear")
			target:AddNewModifier(caster, nil, "modifier_nevermore_requiem_fear", {duration  = self.talents.legendary_fear * (1 - target:GetStatusResistance())})
		end
		damage = damage * (1 + self.talents.legendary_damage)
		target:EmitSound("Drow.Multi_scepter_proc_damage")	
	end 

	if target:IsCreep() then
		damage = damage*(1 + self.creeps_damage)
	end

	local damageTable = {victim = target, attacker = caster, damage = damage, damage_type = DAMAGE_TYPE_PHYSICAL, ability = self, damage_flags = DOTA_DAMAGE_FLAG_BYPASSES_PHYSICAL_BLOCK }
	DoDamage(damageTable)

	if data.pure_bonus == 1 then
		damageTable.damage = damage*self.talents.proc_damage
		damageTable.damage_type = self.talents.proc_damage_type
		local real_damage = DoDamage(damageTable, "modifier_drow_multishot_3")
		target:SendNumber(6, real_damage)
		target:EmitSound("DOTA_Item.Daedelus.Crit")
	end

	local ulti_mod = caster:FindModifierByName("modifier_drow_ranger_marksmanship_custom_tracker")
	if ulti_mod then
		ulti_mod:ProcAttack(target)
	end

	target:EmitSound("Hero_DrowRanger.ProjectileImpact")
	hit = true
end

if hit == true or not target then
	self.cast_data[index].count = self.cast_data[index].count + 1
end

self:CheckData(index)
return hit
end

function drow_ranger_multishot_custom:CheckData(index)
if not IsServer() then return end
if not self.cast_data[index] then return end
local caster = self:GetCaster()
if self.cast_data[index].count >= self.cast_data[index].max then

	if self.talents.has_legendary == 1 then
		for entindex,_ in pairs(self.cast_data[index].targets) do
			local target = EntIndexToHScript(entindex)
			if IsValid(target) then
				target:AddNewModifier(caster, self, "modifier_drow_ranger_multishot_custom_legendary", {duration = self.talents.legendary_duration})
			end 
		end
	end

	self.cast_data[index] = nil
end

end

function drow_ranger_multishot_custom:OnChannelFinish( bInterrupted )

if not self.modifier:IsNull() then 
	self.modifier:Destroy() 
end

end


modifier_drow_ranger_multishot_custom = class(mod_visible)
function modifier_drow_ranger_multishot_custom:OnCreated( kv )
self.parent = self:GetCaster()
self.ability = self:GetAbility()

local range = self.ability.arrow_range_multiplier
self.width = self.ability.arrow_width
self.speed = self.ability.arrow_speed
self.wave = self.ability.wave_count + self.ability.talents.proc_max
self.arrows = self.ability.arrow_count_per_wave + self.ability.talents.cd_count
self.duration = self.ability.duration
self.scepter_count = self.ability.scepter_count
self.shard_slow = self.ability.shard_slow

local delay = 0.1
self.angle = self.arrows*8.33

if not IsServer() then return end
self.index = self.ability.cast_index + 1
self.ability.cast_index = self.index
if self.ability.cast_index >= 10 then
	self.ability.cast_index = 0
end

self.ability.cast_data[self.index] = {}
self.ability.cast_data[self.index].count = 0
self.ability.cast_data[self.index].max = self.wave*self.arrows
self.ability.cast_data[self.index].targets = {}

self.ability:EndCd()

local anim_k = 0.9 + 0.05*(self.wave - self.ability.wave_count)

self.parent:StartGestureWithPlaybackRate(ACT_DOTA_CHANNEL_ABILITY_3, anim_k)
self.wave_delay = (self.duration - delay)/self.wave

self.current_wave = 0
self.real_max = 0
self.frost = false

self.pure_bonus = 0
self.pure_proced = false

local ability = self.parent:FindAbilityByName( "drow_ranger_frost_arrows_custom" )
if ability and ability:GetLevel()>0 then
	self.frost = true
end

self.gust_mod = self.parent:FindModifierByName("modifier_drow_ranger_wave_of_silence_custom_tracker")
self.ulti_ability = self.parent:FindAbilityByName("drow_ranger_marksmanship_custom")

self.parent:RemoveModifierByName("modifier_drow_ranger_multishot_custom_damage_reduce")
if self.ability.talents.has_dispel == 1 then
	self.damage_mod = self.parent:AddNewModifier(self.parent, self.ability, "modifier_drow_ranger_multishot_custom_damage_reduce", {})
end

self.info = {
	Source = self.parent,
	Ability = self.ability,

    bDeleteOnHit = true,
    
    iUnitTargetTeam = self.ability:GetAbilityTargetTeam(),
    iUnitTargetType = self.ability:GetAbilityTargetType(),
    iUnitTargetFlags = DOTA_UNIT_TARGET_FLAG_MAGIC_IMMUNE_ENEMIES,

    fDistance = self.parent:Script_GetAttackRange() * range,
    fStartRadius = self.width,
    fEndRadius = self.width,

	bProvidesVision = true,
	iVisionRadius = self.width,
	iVisionTeamNumber = self.parent:GetTeamNumber()
}

self:StartIntervalThink( delay )
self.parent:EmitSound("Hero_DrowRanger.Multishot.Channel")
end

function modifier_drow_ranger_multishot_custom:OnDestroy()
if not IsServer() then return end

if self.ability.cast_data[self.index] then
	self.ability.cast_data[self.index].max = self.real_max
	self.ability:CheckData(index)
end

if IsValid(self.damage_mod) then
	self.damage_mod:SetDuration(self.ability.talents.dispel_duration, true)
	self.parent:Purge(false, true, false, true, false)
	self.parent:GenericParticle("particles/units/heroes/hero_brewmaster/brewmaster_dispel_magic.vpcf")
end

self.ability:StartCd()
self.parent:FadeGesture(ACT_DOTA_CHANNEL_ABILITY_3)
self.parent:StopSound("Hero_DrowRanger.Multishot.Channel")

end

function modifier_drow_ranger_multishot_custom:GetEffect()
if not IsServer() then return end 

local projectile_name = "particles/drow_ranger/multi_proj_scepter.vpcf"
if self.parent:HasModifier("modifier_drow_ranger_arcana_custom") then
    projectile_name = "particles/drow_ranger/multi_proj_scepter_arcana.vpcf"
end
if self.parent:HasModifier("modifier_drow_ranger_arcana_custom_v2") then
    projectile_name = "particles/drow_ranger/multi_proj_scepter_arcana_v2.vpcf"
end
if self.pure_bonus == 1 then 
	projectile_name = "particles/drow_ranger/multi_scepter_proc_red_low.vpcf"
end
return projectile_name
end

function modifier_drow_ranger_multishot_custom:OnIntervalThink()
if not IsServer() then return end 
if self.current_wave >= self.wave then return end

self.current_wave = self.current_wave + 1

if self.ability.talents.has_proc == 1 then
	self.pure_bonus = RollPseudoRandomPercentage(self.ability.talents.proc_chance, 6912, self.parent) and 1 or 0
	if self.pure_bonus == 1 then
		self.pure_proced = true
	elseif (self.pure_proced == false and self.current_wave >= self.wave) then
		self.pure_bonus = 1
	end
end

if self.ability.talents.has_items == 1 then
	self.parent:CdItems(self.ability.talents.cd_items)
end

if self.gust_mod then
	self.gust_mod:AttackStartEvent_out({auto = 1})
end

if self.ulti_ability then
	self.ulti_ability:LegendaryStack()
end

for i = 1,self.arrows do 
	local info = self.info
	local step = self.angle/(self.arrows-1)
	local angle = -self.angle/2 + (i - 1)*step

	local sound = "Hero_DrowRanger.Multishot.Attack"
	if self.pure_bonus == 1 then 
		sound = "Drow.Multi_scepter_proc"
	end 

	self.direction = self.parent:GetForwardVector()
	self.direction.z = 0

	local projectile_direction = RotatePosition( Vector(0,0,0), QAngle( 0, angle, 0 ), self.direction )

	info.EffectName = self:GetEffect()
	info.vSpawnOrigin = self.parent:GetAttachmentOrigin( self.parent:ScriptLookupAttachment( "attach_hitloc" ) )
	if self.parent:HasModifier("modifier_drow_ranger_arcana_custom") or self.parent:HasModifier("modifier_drow_ranger_arcana_custom_v2") then
		info.vSpawnOrigin = info.vSpawnOrigin + Vector(0, 0, -30)
	end

	info.vVelocity = projectile_direction * self.speed
	info.ExtraData = 
	{
		wave = self.current_wave,
		frost = self.frost,
		pure_bonus = self.pure_bonus,
		index = self.index
	}

	ProjectileManager:CreateLinearProjectile(info)
	self.real_max = self.real_max + 1
	self.parent:EmitSound(sound)
end
self:StartIntervalThink( self.wave_delay - FrameTime() )
end

function modifier_drow_ranger_multishot_custom:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_DISABLE_TURNING,
	MODIFIER_PROPERTY_IGNORE_CAST_ANGLE,
	MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
	MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS
}
end

function modifier_drow_ranger_multishot_custom:GetModifierIgnoreCastAngle()
return 1
end

function modifier_drow_ranger_multishot_custom:GetModifierDisableTurning()
return 1
end

function modifier_drow_ranger_multishot_custom:GetActivityTranslationModifiers()
return "sidestep"
end

function modifier_drow_ranger_multishot_custom:GetModifierMoveSpeedBonus_Percentage()
if not self.parent:HasShard() then return end 
return self.shard_slow
end

function modifier_drow_ranger_multishot_custom:CheckState()
return
{
	[MODIFIER_STATE_DISARMED] = true
}
end


modifier_drow_ranger_multishot_custom_tracker = class(mod_hidden)
function modifier_drow_ranger_multishot_custom_tracker:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.duration = self.ability:GetSpecialValueFor("duration")              
self.ability.wave_count = self.ability:GetSpecialValueFor("wave_count")          
self.ability.creeps_damage = self.ability:GetSpecialValueFor("creeps_damage")/100

self.ability.arrow_count_per_wave = self.ability:GetSpecialValueFor("arrow_count_per_wave")   
self.ability.arrow_damage_pct = self.ability:GetSpecialValueFor("arrow_damage_pct")/100     
self.ability.arrow_slow_duration = self.ability:GetSpecialValueFor("arrow_slow_duration")    
self.ability.arrow_width = self.ability:GetSpecialValueFor("arrow_width")            
self.ability.arrow_speed = self.ability:GetSpecialValueFor("arrow_speed")            
self.ability.arrow_range_multiplier = self.ability:GetSpecialValueFor("arrow_range_multiplier") 
self.ability.arrow_angle = self.ability:GetSpecialValueFor("arrow_angle")              
self.ability.shard_slow = self.ability:GetSpecialValueFor("shard_slow")   
self.ability.AbilityManaCost = self.ability:GetSpecialValueFor("AbilityManaCost")       
end

function modifier_drow_ranger_multishot_custom_tracker:OnRefresh()
self.ability.arrow_damage_pct = self.ability:GetSpecialValueFor("arrow_damage_pct")/100      
self.ability.arrow_slow_duration = self.ability:GetSpecialValueFor("arrow_slow_duration")  
self.ability.AbilityManaCost = self.ability:GetSpecialValueFor("AbilityManaCost")  
end

function modifier_drow_ranger_multishot_custom_tracker:DamageEvent_out( params )
if not IsServer() then return end
if self.ability.talents.has_heal == 0 then return end
local result = self.parent:CheckLifesteal(params)
if not result then return end

local effect = ""
local heal = params.damage*self.ability.talents.heal_inc*result
if params.inflictor and params.inflictor == self.ability then
	heal = heal*self.ability.talents.heal_bonus
	effect = "particles/items3_fx/octarine_core_lifesteal.vpcf"
end

self.parent:GenericHeal(heal, self.ability, true, effect, "modifier_drow_multishot_2")
end

function modifier_drow_ranger_multishot_custom_tracker:SpellEvent( params )
if not IsServer() then return end
if self.ability.talents.has_legendary == 0 then return end
if params.unit ~= self.parent then return end
if self.ability == params.ability then return end

if self.ability:GetCooldownTimeRemaining() <= 0 then return end
local cd = self.parent:CdAbility(self.ability, self.ability:GetEffectiveCooldown(self.ability:GetLevel())*self.ability.talents.legendary_cd)

if cd then
	local particle = ParticleManager:CreateParticle("particles/drow_ranger/multi_refresh.vpcf", PATTACH_CUSTOMORIGIN, self.parent)
	ParticleManager:SetParticleControlEnt( particle, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetOrigin(), true )
	ParticleManager:ReleaseParticleIndex(particle)
end

end



modifier_drow_ranger_multishot_custom_legendary = class(mod_visible)
function modifier_drow_ranger_multishot_custom_legendary:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.max = self.ability.talents.legendary_max
self.feared = false

if not IsServer() then return end
if self.ability.talents.has_frost_legendary == 0 then
	self.effect_cast = self.parent:GenericParticle("particles/crystal_maiden/frostbite_legendary_stack.vpcf", self, true)
end
self:SetStackCount(1)
end

function modifier_drow_ranger_multishot_custom_legendary:OnRefresh()
if not IsServer() then return end
self:IncrementStackCount()

if self:GetStackCount() >= self.max then
	self:Destroy()
end

end

function modifier_drow_ranger_multishot_custom_legendary:OnStackCountChanged(iStackCount)
if not self.effect_cast then return end
ParticleManager:SetParticleControl( self.effect_cast, 1, Vector( 0, self:GetStackCount(), 0 ) )
end

function modifier_drow_ranger_multishot_custom_legendary:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_TOOLTIP
}
end

function modifier_drow_ranger_multishot_custom_legendary:OnTooltip()
return self.max
end




modifier_drow_ranger_multishot_custom_damage_reduce = class(mod_hidden)
function modifier_drow_ranger_multishot_custom_damage_reduce:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.damage_reduce = self.ability.talents.dispel_damage
end

function modifier_drow_ranger_multishot_custom_damage_reduce:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE,
}
end

function modifier_drow_ranger_multishot_custom_damage_reduce:GetModifierIncomingDamage_Percentage()
return self.damage_reduce
end

function modifier_drow_ranger_multishot_custom_damage_reduce:GetEffectName()
return "particles/drow_ranger/multi_damage_reduce.vpcf"
end

function modifier_drow_ranger_multishot_custom_damage_reduce:GetStatusEffectName()
return "particles/econ/items/drow/drow_ti9_immortal/status_effect_drow_ti9_frost_arrow.vpcf"
end

function modifier_drow_ranger_multishot_custom_damage_reduce:StatusEffectPriority()
return MODIFIER_PRIORITY_HIGH 
end
