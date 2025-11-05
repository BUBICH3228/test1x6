LinkLuaModifier( "modifier_drow_ranger_wave_of_silence_custom", "abilities/drow_ranger/drow_ranger_wave_of_silence_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_wave_of_silence_custom_silence", "abilities/drow_ranger/drow_ranger_wave_of_silence_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_wave_of_silence_custom_legendary_illusion", "abilities/drow_ranger/drow_ranger_wave_of_silence_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_wave_of_silence_custom_tracker", "abilities/drow_ranger/drow_ranger_wave_of_silence_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_wave_of_silence_custom_speed", "abilities/drow_ranger/drow_ranger_wave_of_silence_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_wave_of_silence_custom_blink", "abilities/drow_ranger/drow_ranger_wave_of_silence_custom", LUA_MODIFIER_MOTION_HORIZONTAL )
LinkLuaModifier( "modifier_drow_ranger_wave_of_silence_custom_attack_speed", "abilities/drow_ranger/drow_ranger_wave_of_silence_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_drow_ranger_wave_of_silence_custom_damage_cd", "abilities/drow_ranger/drow_ranger_wave_of_silence_custom", LUA_MODIFIER_MOTION_NONE )


drow_ranger_wave_of_silence_custom = class({})
drow_ranger_wave_of_silence_custom.talents = {}

function drow_ranger_wave_of_silence_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/drow_ranger/frost_legendary_hit_2.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/silence_legendary_damage.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/silence_legendary_speed.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/silence_legendary_speed_start.vpcf", context )
PrecacheResource( "particle", "particles/zuus_speed.vpcf", context )
PrecacheResource( "particle", "particles/econ/items/drow/drow_arcana/drow_arcana_item_force_staff.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/silence_proc_damage.vpcf", context )
PrecacheResource( "particle", "particles/drow_ranger/silence_burn.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_crystalmaiden/maiden_crystal_clone_movement.vpcf", context )

end

function drow_ranger_wave_of_silence_custom:UpdateTalents()
local caster = self:GetCaster()

if not self.init then
	self.init = true
	self.talents =
	{
	  has_damage = 0,
	  damage_inc = 0,
	  damage_spell = 0,
	  damage_creeps = 0,

	  cd_inc = 0,
	  cast_inc = 0,

	  has_speed = 0,
	  speed_bonus = 0,
	  speed_damage = 0,
	  speed_damage_creeps = 0,
	  speed_cd = caster:GetTalentValue("modifier_drow_gust_3", "talent_cd", true),
	  speed_duration = caster:GetTalentValue("modifier_drow_gust_3", "duration", true),

	  has_move = 0,
	  move_duration = caster:GetTalentValue("modifier_drow_hero_2", "duration", true),

	  has_illusion = 0,
	  illusion_duration = caster:GetTalentValue("modifier_drow_gust_4", "duration", true),
	  illusion_count = caster:GetTalentValue("modifier_drow_gust_4", "count", true),
	  illusion_heal = caster:GetTalentValue("modifier_drow_gust_4", "heal", true)/100,

	  has_stun = 0,
	  stun_knock = 0,
	  stun_range = caster:GetTalentValue("modifier_drow_hero_6", "attack_range", true)/100,

	  has_legendary = 0,
	  legendary_delay = caster:GetTalentValue("modifier_drow_gust_7", "delay", true),
	  legendary_incoming = caster:GetTalentValue("modifier_drow_gust_7", "incoming", true),
	  legendary_outgoing = caster:GetTalentValue("modifier_drow_gust_7", "outgoing", true),
	  legendary_silence = caster:GetTalentValue("modifier_drow_gust_7", "silence", true),
	  legendary_cd = caster:GetTalentValue("modifier_drow_gust_7", "cd_inc", true),
	}
end

if caster:HasTalent("modifier_drow_gust_1") then
	self.talents.has_damage = 1
	self.talents.damage_inc = caster:GetTalentValue("modifier_drow_gust_1", "damage")/100
	self.talents.damage_spell = caster:GetTalentValue("modifier_drow_gust_1", "spell")
	self.talents.damage_creeps = caster:GetTalentValue("modifier_drow_gust_1", "creeps")
end

if caster:HasTalent("modifier_drow_gust_2") then
	self.talents.cd_inc = caster:GetTalentValue("modifier_drow_gust_2", "cd")
	self.talents.cast_inc = caster:GetTalentValue("modifier_drow_gust_2", "cast")
end

if caster:HasTalent("modifier_drow_hero_2") then
	self.talents.has_move = 1
end

if caster:HasTalent("modifier_drow_gust_3") then
	self.talents.has_speed = 1
	self.talents.speed_bonus = caster:GetTalentValue("modifier_drow_gust_3", "speed")
	self.talents.speed_damage = caster:GetTalentValue("modifier_drow_gust_3", "damage")/100
	self.talents.speed_damage_creeps = caster:GetTalentValue("modifier_drow_gust_3", "damage_creeps")
	caster:AddAttackEvent_out(self.tracker, true)
	caster:AddAttackStartEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_drow_gust_4") then
	self.talents.has_illusion = 1
	caster:AddAttackEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_drow_hero_6") then
	self.talents.has_stun = 1
	self.talents.stun_knock = caster:GetTalentValue("modifier_drow_hero_6", "duration")
end

if caster:HasTalent("modifier_drow_gust_7") then
	self.talents.has_legendary = 1
	caster:AddAttackEvent_out(self.tracker, true)
	caster:AddAttackStartEvent_out(self.tracker, true)
end

end

function drow_ranger_wave_of_silence_custom:GetAbilityTextureName()
local caster = self:GetCaster()
if caster:HasModifier("modifier_drow_ranger_ti6_cape_custom") then
    return "drow_ranger/immortal/drow_ranger_wave_of_silence"
end
if caster:HasModifier("modifier_drow_ranger_ti6_cape_custom_golden") then
    return "drow_ranger/immortal_gold/drow_ranger_wave_of_silence"
end
if caster:HasModifier("modifier_drow_ranger_ti6_cape_custom_witness") then
    return "drow_ranger/immortal/drow_ranger_wave_of_silence"
end
if caster:HasModifier("modifier_drow_ranger_arcana_custom") then
    return "drow_ranger_silence_arcana"
end
if caster:HasModifier("modifier_drow_ranger_arcana_custom_v2") then
    return "drow_ranger_silence_arcana_alt1"
end
if caster:HasModifier("modifier_drow_eldwurm_head_custom") then
    return "drow_ranger/dragons_touch_ability_icons/drow_ranger_wave_of_silence"
end
return "drow_ranger_wave_of_silence"
end

function drow_ranger_wave_of_silence_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() then return end
return "modifier_drow_ranger_wave_of_silence_custom_tracker"
end

function drow_ranger_wave_of_silence_custom:GetCooldown(level) 
return self.BaseClass.GetCooldown( self, level ) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function drow_ranger_wave_of_silence_custom:GetCastPoint()
return self.BaseClass.GetCastPoint(self)  + (self.talents.cast_inc and self.talents.cast_inc or 0)
end

function drow_ranger_wave_of_silence_custom:OnSpellStart(new_caster, new_point, source)
local caster = self:GetCaster()
local point = self:GetCursorPosition()
local illusion = 0
local visual_caster = caster

if new_caster then
	visual_caster = new_caster
	point = new_point
else
	if self.talents.has_illusion == 1 then
		self:SpawnIllusion("modifier_drow_gust_4")
	end
end

local origin = visual_caster:GetAbsOrigin()

if self.talents.has_move == 1 then
	caster:RemoveModifierByName("modifier_drow_ranger_wave_of_silence_custom_speed")
	caster:AddNewModifier(caster, self, "modifier_drow_ranger_wave_of_silence_custom_speed", {duration = self.talents.move_duration})
end

if point == origin then 
	point = origin + visual_caster:GetForwardVector()*10
end 

local speed = self.wave_speed
local width = self.wave_width

local projectile_distance = self:GetCastRange( point, nil )
local projectile_direction = point-origin
projectile_direction.z = 0
projectile_direction = projectile_direction:Normalized()

local proj_particle = "particles/units/heroes/hero_drow/drow_silence_wave.vpcf"
if caster:HasModifier("modifier_drow_ranger_arcana_custom") then
    proj_particle = "particles/econ/items/drow/drow_arcana/drow_arcana_silence_wave.vpcf"
end
if caster:HasModifier("modifier_drow_ranger_arcana_custom_v2") then
    proj_particle = "particles/econ/items/drow/drow_arcana/drow_arcana_silence_wave_v2.vpcf"
end
if caster:HasModifier("modifier_drow_ranger_ti6_cape_custom") or caster:HasModifier("modifier_drow_ranger_ti6_cape_custom_witness") then
    proj_particle = "particles/econ/items/drow/drow_ti6/drow_ti6_silence_wave.vpcf"
end
if caster:HasModifier("modifier_drow_ranger_ti6_cape_custom_golden") then
    proj_particle = "particles/econ/items/drow/drow_ti6_gold/drow_ti6_silence_gold_wave.vpcf"
end

local info = {
	Source = visual_caster,
	Ability = self,
	vSpawnOrigin = origin,

	bDeleteOnHit = false,

	iUnitTargetTeam = DOTA_UNIT_TARGET_TEAM_ENEMY,
	iUnitTargetFlags = DOTA_UNIT_TARGET_FLAG_NONE,
	iUnitTargetType = DOTA_UNIT_TARGET_HERO + DOTA_UNIT_TARGET_BASIC,

	EffectName = proj_particle,
	fDistance = projectile_distance,
	fStartRadius = width,
	fEndRadius = width,
	vVelocity = projectile_direction * speed,
	
	ExtraData = {
		x = origin.x,
		y = origin.y,
		source = source,
	}
}
ProjectileManager:CreateLinearProjectile(info)
visual_caster:EmitSound("Hero_DrowRanger.Silence")
end


function drow_ranger_wave_of_silence_custom:OnProjectileHit_ExtraData( target, location, data )
if not target then return end

local caster = self:GetCaster()
local silence = self.silence_duration
local duration = self.knockback_duration + self.talents.stun_knock
local max_dist = self.knockback_distance_max
local damage = self.damage
local damage_ability = data.source
local stun = self.talents.has_stun == 1

if self.talents.has_damage == 1 then
	if target:IsCreep() then
		damage = damage + self.talents.damage_creeps
	else
		damage = damage + target:GetMaxHealth()*self.talents.damage_inc
	end
end

if damage_ability == "modifier_drow_gust_7" then
	silence = silence/self.talents.legendary_silence
end

silence = silence*(1 - target:GetStatusResistance())
duration = duration*(1 - target:GetStatusResistance())

local vec = target:GetOrigin()-Vector(data.x,data.y,0)
vec.z = 0
local distance = vec:Length2D()
distance = (1- distance/self:GetCastRange( Vector(0,0,0), nil ))*max_dist

if max_dist<0 then 
	distance = 0 
end

vec = vec:Normalized()

if damage_ability ~= "modifier_drow_gust_7"  then
	if stun then
		target:AddNewModifier(caster, self, "modifier_stunned", {duration = duration})
	end

	if not target:IsDebuffImmune() then 
		local mod = target:AddNewModifier( caster, self, "modifier_generic_knockback",
		{	
			direction_x = vec.x,
			direction_y = vec.y,
			distance = distance,
			height = 0,	
			duration = duration,
			IsStun = false,
			IsFlail = true,
			Purgable = 1,
		})
	end
end

self:PlayEffects( target )

local mod = target:FindModifierByName("modifier_drow_ranger_wave_of_silence_custom_silence")
if mod then
	silence = math.max(mod:GetRemainingTime(), silence)
end
target:AddNewModifier(caster, self, "modifier_drow_ranger_wave_of_silence_custom_silence", {duration = silence})
DoDamage({victim = target, attacker = caster, ability = self, damage_type = DAMAGE_TYPE_MAGICAL, damage = damage}, damage_ability)
end

function drow_ranger_wave_of_silence_custom:PlayEffects( target )
local caster = self:GetCaster()
local effect_silence = "particles/units/heroes/hero_drow/drow_hero_silence.vpcf"
if caster:HasModifier("modifier_drow_ranger_ti6_cape_custom") then
    effect_silence = "particles/econ/items/drow/drow_ti6/drow_hero_silence_ti6.vpcf"
end
if caster:HasModifier("modifier_drow_ranger_ti6_cape_custom_golden") then
    effect_silence = "particles/econ/items/drow/drow_ti6/drow_hero_silence_ti6.vpcf"
end
if caster:HasModifier("modifier_drow_ranger_ti6_cape_custom_witness") then
    effect_silence = "particles/econ/items/drow/drow_ti6/drow_hero_silence_ti6.vpcf"
end
if caster:HasModifier("modifier_drow_ranger_arcana_custom") then
    effect_silence = "particles/econ/items/drow/drow_arcana/drow_arcana_silence_impact_dust.vpcf"
end
if caster:HasModifier("modifier_drow_ranger_arcana_custom_v2") then
    effect_silence = "particles/econ/items/drow/drow_arcana/drow_arcana_silence_impact_v2_dust.vpcf"
end
target:GenericParticle(effect_silence)
end

function drow_ranger_wave_of_silence_custom:SpawnIllusion(source)
local caster = self:GetCaster()
local illusion_damage = self.talents.legendary_outgoing - 100
local illusion_incoming = self.talents.legendary_incoming - 100
local padding = source == "modifier_drow_gust_4" and 100 or 0
local life_duration = source == "modifier_drow_gust_4" and self.talents.illusion_duration or self.talents.legendary_delay
local count = source == "modifier_drow_gust_4" and self.talents.illusion_count or 1

ProjectileManager:ProjectileDodge(caster)

local illusions = CreateIllusions( caster, caster, {duration= life_duration + 0.3, outgoing_damage= illusion_damage,incoming_damage= illusion_incoming}, count, padding, source == "modifier_drow_gust_4", source == "modifier_drow_gust_4")  
for _,illusion in pairs(illusions) do

	for _,mod in pairs(caster:FindAllModifiers()) do
	    if mod.StackOnIllusion ~= nil and mod.StackOnIllusion == true then
	        illusion:UpgradeIllusion(mod:GetName(), mod:GetStackCount() )
	    end
	end
	illusion.owner = caster

	if source == "modifier_drow_gust_7" then
		illusion:SetHealth(illusion:GetMaxHealth())
	end
	if source == "modifier_drow_gust_4" and self.talents.has_move == 1 then
		illusion:AddNewModifier(caster, self, "modifier_drow_ranger_wave_of_silence_custom_speed", {duration = self.talents.move_duration})
	end
	illusion:AddNewModifier(caster, self, "modifier_drow_ranger_wave_of_silence_custom_legendary_illusion", {duration = life_duration, source = source})
end

end


modifier_drow_ranger_wave_of_silence_custom_tracker = class(mod_hidden)
function modifier_drow_ranger_wave_of_silence_custom_tracker:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.legendary_ability = self.parent:FindAbilityByName("drow_ranger_wave_of_silence_custom_legendary")
self.frost_ability = self.parent:FindAbilityByName("drow_ranger_frost_arrows_custom")

if self.legendary_ability then 
	self.legendary_ability:UpdateTalents()
end

self.ability.wave_speed = self.ability:GetSpecialValueFor("wave_speed")            
self.ability.wave_width = self.ability:GetSpecialValueFor("wave_width")               
self.ability.knockback_distance_max = self.ability:GetSpecialValueFor("knockback_distance_max")
self.ability.silence_duration = self.ability:GetSpecialValueFor("silence_duration")   
self.ability.knockback_duration = self.ability:GetSpecialValueFor("knockback_duration")    
self.ability.wave_length = self.ability:GetSpecialValueFor("wave_length")          
self.ability.damage = self.ability:GetSpecialValueFor("damage")         

self.damageTable = {attacker = self.parent, ability = self.ability, damage_type = self.parent:GetTalentValue("modifier_drow_gust_3", "damage_type", true)}
end

function modifier_drow_ranger_wave_of_silence_custom_tracker:OnRefresh()
self.ability.silence_duration = self.ability:GetSpecialValueFor("silence_duration")   
self.ability.knockback_duration = self.ability:GetSpecialValueFor("knockback_duration")       
self.ability.damage = self.ability:GetSpecialValueFor("damage")
end

function modifier_drow_ranger_wave_of_silence_custom_tracker:DeclareFunctions()
return 
{
	MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE
}
end

function modifier_drow_ranger_wave_of_silence_custom_tracker:GetModifierSpellAmplify_Percentage()
return self.ability.talents.damage_spell
end

function modifier_drow_ranger_wave_of_silence_custom_tracker:AttackEvent_out(params)
if not IsServer() then return end 
local attacker = params.attacker
local target = params.target

if not target:IsUnit() then return end
if attacker ~= self.parent and (not attacker.owner or attacker.owner ~= self.parent or not attacker:IsIllusion()) then return end

if self.ability.talents.has_speed == 1 and target:HasModifier("modifier_drow_ranger_wave_of_silence_custom_silence")
	and not target:HasModifier("modifier_drow_ranger_wave_of_silence_custom_damage_cd") then

	target:AddNewModifier(self.parent, self.ability, "modifier_drow_ranger_wave_of_silence_custom_damage_cd", {duration = self.ability.talents.speed_cd})
	self.damageTable.damage = target:IsCreep() and self.ability.talents.speed_damage_creeps or self.ability.talents.speed_damage*target:GetMaxHealth()
	self.damageTable.victim = target

	local real_damage = DoDamage(self.damageTable, "modifier_drow_gust_3")
	target:SendNumber(6, real_damage)
	target:EmitSound("Drow.Silence_damage")
	target:GenericParticle("particles/drow_ranger/silence_proc_damage.vpcf")
end

if self.ability.talents.has_illusion == 0 then return end
if not attacker:IsIllusion() or not attacker.owner or attacker.owner ~= self.parent then return end
if not self.frost_ability or not self.frost_ability:IsTrained() then return end

if self.parent:IsAlive() then
	self.parent:GenericHeal(self.parent:GetMaxHealth()*self.ability.talents.illusion_heal, self.ability, true, "", "modifier_drow_gust_4")
end

self.frost_ability:ApplySlow(target, true)
end 

function modifier_drow_ranger_wave_of_silence_custom_tracker:AttackStartEvent_out(params)
if not IsServer() then return end
local attacker = params.attacker

if attacker and attacker.owner and attacker.owner == self.parent and attacker:IsIllusion() and self.ability.talents.has_speed == 1 and params.target:HasModifier("modifier_drow_ranger_wave_of_silence_custom_silence") then
	attacker:AddNewModifier(self.parent, self.ability, "modifier_drow_ranger_wave_of_silence_custom_attack_speed", {duration = self.ability.talents.speed_duration})
end

if not params.auto then
	if self.parent ~= params.attacker then return end
	if not params.target:IsUnit() then return end
	if params.no_attack_cooldown then return end
end

if self.ability.talents.has_legendary == 0 then return end
if not self.legendary_ability then return end

self.parent:CdAbility(self.legendary_ability, self.ability.talents.legendary_cd)
end



drow_ranger_wave_of_silence_custom_legendary = class({})

function drow_ranger_wave_of_silence_custom_legendary:CreateTalent()
self:SetHidden(false)
end

function drow_ranger_wave_of_silence_custom_legendary:UpdateTalents()
local caster = self:GetCaster()

if not self.init and caster:HasTalent("modifier_drow_gust_7") then
	self.init = true
	if IsServer() and not self:IsTrained() then
		self:SetLevel(1)
	end
	self.range = caster:GetTalentValue("modifier_drow_gust_7", "range", true)
	self.cd = caster:GetTalentValue("modifier_drow_gust_7", "talent_cd", true)
	self.duration = caster:GetTalentValue("modifier_drow_gust_7", "duration", true)
	self.mana = caster:GetTalentValue("modifier_drow_gust_7", "mana", true)
end

end

function drow_ranger_wave_of_silence_custom_legendary:GetCastRange(vLocation, hTarget)
if IsServer() then return 99999 end
return (self.range and self.range or 0) - self:GetCaster():GetCastRangeBonus()
end

function drow_ranger_wave_of_silence_custom_legendary:GetManaCost(iLevel)
return self.mana and self.mana or 0
end

function drow_ranger_wave_of_silence_custom_legendary:GetCooldown()
return self.cd and self.cd or 0
end

function drow_ranger_wave_of_silence_custom_legendary:OnSpellStart()
local caster = self:GetCaster()

local point = self:GetCursorPosition()
local dir = (point - caster:GetAbsOrigin()):Normalized()
if point == caster:GetAbsOrigin() then
  dir = caster:GetForwardVector()
end
dir.z = 0

point = caster:GetAbsOrigin() + dir*self.range

caster:EmitSound("Drow.Silence_blink")
caster:EmitSound("Drow.Silence_blink2")

local ability = caster:FindAbilityByName("drow_ranger_wave_of_silence_custom")
if ability then
	ability:SpawnIllusion("modifier_drow_gust_7")
end

caster:AddNewModifier(caster, self, "modifier_drow_ranger_wave_of_silence_custom_blink", {duration = self.duration, x = point.x, y = point.y})
end



modifier_drow_ranger_wave_of_silence_custom_blink = class(mod_hidden)
function modifier_drow_ranger_wave_of_silence_custom_blink:OnCreated(params)
if not IsServer() then return end

self.parent = self:GetParent()
self.ability = self:GetAbility()

self.parent:StartGesture(ACT_DOTA_CAST_ABILITY_1)

self.parent:EmitSound("Hero_Crystal.CrystalClone.Cast")
self.parent:GenericParticle("particles/units/heroes/hero_crystalmaiden/maiden_crystal_clone_movement.vpcf", self)
self.point = GetGroundPosition(Vector(params.x, params.y, 0), nil)

self.dir = (self.point - self.parent:GetAbsOrigin())
self.dir.z = 0
self.distance = self.dir:Length2D() / self:GetDuration()

if self:ApplyHorizontalMotionController() == false then
  self:Destroy()
end

end

function modifier_drow_ranger_wave_of_silence_custom_blink:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_DISABLE_TURNING
}
end

function modifier_drow_ranger_wave_of_silence_custom_blink:GetModifierDisableTurning() return 1 end
function modifier_drow_ranger_wave_of_silence_custom_blink:GetStatusEffectName() return "particles/status_fx/status_effect_forcestaff.vpcf" end
function modifier_drow_ranger_wave_of_silence_custom_blink:StatusEffectPriority() return MODIFIER_PRIORITY_HIGH end

function modifier_drow_ranger_wave_of_silence_custom_blink:OnDestroy()
if not IsServer() then return end
self.parent:InterruptMotionControllers( true )
local dir = self.parent:GetForwardVector()
dir.z = 0
self.parent:SetForwardVector(dir)
self.parent:FaceTowards(self.parent:GetAbsOrigin() + dir*10)

ResolveNPCPositions(self.parent:GetAbsOrigin(), 128)
end

function modifier_drow_ranger_wave_of_silence_custom_blink:UpdateHorizontalMotion( me, dt )
if not IsServer() then return end
local pos = self.parent:GetAbsOrigin()
GridNav:DestroyTreesAroundPoint(pos, 80, false)
self.parent:SetAbsOrigin(GetGroundPosition(pos + self.dir:Normalized() * self.distance * dt,self.parent))
end

function modifier_drow_ranger_wave_of_silence_custom_blink:OnHorizontalMotionInterrupted()
self:Destroy()
end




modifier_drow_ranger_wave_of_silence_custom_legendary_illusion = class(mod_hidden)
function modifier_drow_ranger_wave_of_silence_custom_legendary_illusion:OnCreated(table)
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

if not IsServer() then return end
self.radius = 1000
self.source = table.source

self.frost_ability = self.caster:FindAbilityByName("drow_ranger_frost_arrows_custom")
if self.frost_ability then 
	self.parent:SetRangedProjectileName(self.frost_ability:GetProj())
end

self.target = nil
self:OnIntervalThink()
self:StartIntervalThink(0.2)
end

function modifier_drow_ranger_wave_of_silence_custom_legendary_illusion:OnIntervalThink()
if not IsServer() then return end
local target = self.parent:RandomTarget(self.radius)
if not target then return end

self.target = target
self.parent:SetForceAttackTarget(self.target)
self.parent:MoveToTargetToAttack(self.target)
end

function modifier_drow_ranger_wave_of_silence_custom_legendary_illusion:CheckState()
return
{
	[MODIFIER_STATE_COMMAND_RESTRICTED] = true,
}
end

function modifier_drow_ranger_wave_of_silence_custom_legendary_illusion:OnDestroy()
if not IsServer() then return end
if not self.parent:IsAlive() then return end
if self.source == "modifier_drow_gust_7" then 
	local point = self.parent:GetAbsOrigin() + self.parent:GetForwardVector()*100
	if self.target then
		point = self.target:GetAbsOrigin()
	end

	local effect_cast = ParticleManager:CreateParticle( "particles/drow_ranger/silence_legendary_damage.vpcf", PATTACH_WORLDORIGIN, nil )
	ParticleManager:SetParticleControl(effect_cast, 0, self.parent:GetAbsOrigin())
	ParticleManager:SetParticleControl(effect_cast, 1, Vector(250, 0, 0))
	ParticleManager:ReleaseParticleIndex( effect_cast )

	self.parent:EmitSound("Drow.Silence_legendary_damage")
	self.parent:EmitSound("Drow.Silence_legendary_damage2")

	self.ability:OnSpellStart(self.parent, point, self.source)
end

self.parent:Kill(nil, nil)
end



modifier_drow_ranger_wave_of_silence_custom_speed = class(mod_visible)
function modifier_drow_ranger_wave_of_silence_custom_speed:GetTexture() return "buffs/drow_ranger/hero_2" end
function modifier_drow_ranger_wave_of_silence_custom_speed:OnCreated() 
self.parent = self:GetParent()
self.parent:GenericParticle("particles/drow_ranger/silence_legendary_speed.vpcf", self )
self.parent:GenericParticle("particles/drow_ranger/silence_legendary_speed_start.vpcf")
end



modifier_drow_ranger_wave_of_silence_custom_silence = class({})
function modifier_drow_ranger_wave_of_silence_custom_silence:IsHidden() return false end
function modifier_drow_ranger_wave_of_silence_custom_silence:IsPurgable() return true end
function modifier_drow_ranger_wave_of_silence_custom_silence:OnCreated(table)
self.caster = self:GetCaster()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.attack_range = self.ability.talents.stun_range

if not IsServer() then return end
local particle = "particles/generic_gameplay/generic_silenced.vpcf"
if self.caster:HasModifier("modifier_drow_ranger_arcana_custom") then
	particle = "particles/econ/items/drow/drow_arcana/drow_arcana_silenced.vpcf"
end
if self.caster:HasModifier("modifier_drow_ranger_arcana_custom_v2") then
	particle = "particles/econ/items/drow/drow_arcana/drow_arcana_silenced_v2.vpcf"
end

self.particle = self.parent:GenericParticle(particle, self, true)

if not self.ability.talents.has_stun == 0 then return end

self:SetHasCustomTransmitterData(true)
self:OnIntervalThink() 
self:StartIntervalThink(0.5)
end

function modifier_drow_ranger_wave_of_silence_custom_silence:CheckState()
return
{
	[MODIFIER_STATE_SILENCED] = true,
}
end

function modifier_drow_ranger_wave_of_silence_custom_silence:OnIntervalThink()
if not IsServer() then return end 
self.range = 0
self.range = self.parent:Script_GetAttackRange()*self.attack_range
self:SendBuffRefreshToClients()
end

function modifier_drow_ranger_wave_of_silence_custom_silence:DeclareFunctions()
return
{
  	MODIFIER_PROPERTY_ATTACK_RANGE_BONUS
}
end

function modifier_drow_ranger_wave_of_silence_custom_silence:GetModifierAttackRangeBonus()
if self.ability.talents.has_stun == 0 then return end
return self.range
end

function modifier_drow_ranger_wave_of_silence_custom_silence:AddCustomTransmitterData() 
return 
{
    range = self.range,
} 
end

function modifier_drow_ranger_wave_of_silence_custom_silence:HandleCustomTransmitterData(data)
self.range = data.range
end



modifier_drow_ranger_wave_of_silence_custom_attack_speed = class(mod_visible)
function modifier_drow_ranger_wave_of_silence_custom_attack_speed:GetTexture() return "buffs/drow_ranger/gust_3" end
function modifier_drow_ranger_wave_of_silence_custom_attack_speed:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.speed = self.ability.talents.speed_bonus
end

function modifier_drow_ranger_wave_of_silence_custom_attack_speed:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT
}
end

function modifier_drow_ranger_wave_of_silence_custom_attack_speed:GetModifierAttackSpeedBonus_Constant()
return self.speed
end


modifier_drow_ranger_wave_of_silence_custom_damage_cd = class(mod_hidden)