LinkLuaModifier( "modifier_tinker_laser_custom_tracker", "abilities/tinker/tinker_laser_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_laser_custom_blind", "abilities/tinker/tinker_laser_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_laser_custom_legendary", "abilities/tinker/tinker_laser_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_laser_custom_slow", "abilities/tinker/tinker_laser_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_laser_custom_damage_inc", "abilities/tinker/tinker_laser_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_laser_custom_legendary_stack", "abilities/tinker/tinker_laser_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_laser_custom_disarm", "abilities/tinker/tinker_laser_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_laser_custom_vision", "abilities/tinker/tinker_laser_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_laser_custom_root", "abilities/tinker/tinker_laser_custom", LUA_MODIFIER_MOTION_NONE )

tinker_laser_custom = class({})
tinker_laser_custom.talents = {}

function tinker_laser_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_tinker/tinker_laser.vpcf", context )
PrecacheResource( "particle", "particles/tinker/laser_legendary_radius.vpcf", context )
PrecacheResource( "particle", "amir4an/particles/heroes/tinker/amir4an_1x6/amir4an_1x6_tinker_laser.vpcf", context )
PrecacheResource( "particle", "particles/tinker/laser_legendary_hit.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_terrorblade/terrorblade_reflection_slow.vpcf", context )
PrecacheResource( "particle", "particles/tinker/laser_stun.vpcf", context )
PrecacheResource( "particle", "particles/laser/stun_stack.vpcf", context )
PrecacheResource( "particle", "particles/tinker/laser_legendary_red.vpcf", context )
PrecacheResource( "particle", "particles/tinker/laser_mark.vpcf", context )
PrecacheResource( "particle", "particles/tinker/laser_proc_damage.vpcf", context )
end

function tinker_laser_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
    self.init = true
        
    self.talents =
    {
        mana_bonus = 0,

        damage_inc = 0,

        has_slow = 0,
        slow = 0,
        cast_bonus = 0,
        slow_duration = caster:GetTalentValue("modifier_tinker_laser_2", "duration", true),

        has_damage_stack = 0,
        damage_stack = 0,
        heal = caster:GetTalentValue("modifier_tinker_laser_3", "heal", true)/100,
        damage_duration = caster:GetTalentValue("modifier_tinker_laser_3", "duration", true),
        damage_stack_type = caster:GetTalentValue("modifier_tinker_laser_3", "damage_type", true),

        has_stun = 0,
        cd_inc = 0,
        cast_inc = 0,
        stun = caster:GetTalentValue("modifier_tinker_laser_4", "stun", true),
        stun_max = caster:GetTalentValue("modifier_tinker_laser_4", "max", true),
        stun_duration = caster:GetTalentValue("modifier_tinker_laser_4", "duration", true),

        has_disarm = 0,
        disarm_duration = caster:GetTalentValue("modifier_tinker_hero_5", "disarm", true),
        disarm_heal_reduce = caster:GetTalentValue("modifier_tinker_hero_5", "heal_reduce", true),
        disarm_vision = caster:GetTalentValue("modifier_tinker_hero_5", "duration", true),

        has_legendary = 0,
        legendary_duration = caster:GetTalentValue("modifier_tinker_laser_7", "duration", true),
        legendary_attacks = caster:GetTalentValue("modifier_tinker_laser_7", "attacks", true),
        legendary_damage = caster:GetTalentValue("modifier_tinker_laser_7", "damage", true),
        legendary_damage_inc = caster:GetTalentValue("modifier_tinker_laser_7", "damage_inc", true),
        legendary_range = caster:GetTalentValue("modifier_tinker_laser_7", "range", true),
    }
end

if caster:HasTalent("modifier_tinker_hero_1") then
    self.talents.mana_bonus = caster:GetTalentValue("modifier_tinker_hero_1", "mana")
end

if caster:HasTalent("modifier_tinker_laser_1") then
    self.talents.damage_inc = caster:GetTalentValue("modifier_tinker_laser_1", "damage")/100
end

if caster:HasTalent("modifier_tinker_laser_2") then
    self.talents.has_slow = 1
    self.talents.slow = caster:GetTalentValue("modifier_tinker_laser_2", "slow")
    self.talents.cast_bonus = caster:GetTalentValue("modifier_tinker_laser_2", "range")
end

if caster:HasTalent("modifier_tinker_laser_3") then
    self.talents.has_damage_stack = 1
    self.talents.damage_stack = caster:GetTalentValue("modifier_tinker_laser_3", "damage")/100
end

if caster:HasTalent("modifier_tinker_laser_4") then
    self.talents.has_stun = 1
    self.talents.cd_inc = caster:GetTalentValue("modifier_tinker_laser_4", "cd")
    self.talents.cast_inc = caster:GetTalentValue("modifier_tinker_laser_4", "cast")
end

if caster:HasTalent("modifier_tinker_hero_5") then
    self.talents.has_disarm = 1
end

if caster:HasTalent("modifier_tinker_laser_7") then
    self.talents.has_legendary = 1
end

end

function tinker_laser_custom:GetAbilityTextureName()
if self:GetCaster():HasModifier("modifier_tinker_ti10_immortal_laser_custom") then
    return "tinker/tinker_ti10_immortal_ability_icons/tinker_laser_ti10"
end
return "tinker_laser"
end

function tinker_laser_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() or self:GetCaster():IsCreepHero() then return end
return "modifier_tinker_laser_custom_tracker"
end

function tinker_laser_custom:GetAOERadius()
return self.aoe_radius
end

function tinker_laser_custom:GetCastPoint(iLevel)
return self.BaseClass.GetCastPoint(self) + self.talents.cast_inc
end

function tinker_laser_custom:GetCooldown(iLevel)
return self.BaseClass.GetCooldown(self, iLevel) + (self.talents.cd_inc and self.talents.cd_inc or 0)
end

function tinker_laser_custom:GetCastRange(vLocation, hTarget)
return self.BaseClass.GetCastRange(self , vLocation , hTarget)
end

function tinker_laser_custom:OnAbilityPhaseStart()
local caster = self:GetCaster()
if caster.items_data_custom and caster.items_data_custom["weapon"] then
    caster.items_data_custom["weapon"]:StartGesture(ACT_DOTA_CAST_ABILITY_1)
end
if caster.other_model_backup and caster.other_model_backup["weapon"] then
    caster.other_model_backup["weapon"]:StartGesture(ACT_DOTA_CAST_ABILITY_1)
end
return true
end

function tinker_laser_custom:OnAbilityPhaseInterrupted()
local caster = self:GetCaster()
if caster.items_data_custom and caster.items_data_custom["weapon"] then
    caster.items_data_custom["weapon"]:RemoveGesture(ACT_DOTA_CAST_ABILITY_1)
end
if caster.other_model_backup and caster.other_model_backup["weapon"] then
    caster.other_model_backup["weapon"]:RemoveGesture(ACT_DOTA_CAST_ABILITY_1)
end

end

function tinker_laser_custom:OnSpellStart()
local caster = self:GetCaster()
local target = self:GetCursorTarget()

if target:TriggerSpellAbsorb(self) then return end
local point = target:GetAbsOrigin()

local attachment = (caster:ScriptLookupAttachment("attach_attack2") ~= 0 and self.talents.has_legendary == 0) and "attach_attack2" or "attach_attack1"
local radius = self.aoe_radius
local mod_name = self.talents.has_disarm == 1 and "modifier_tinker_laser_custom_disarm" or "modifier_tinker_laser_custom_blind"
local duration = self.talents.has_disarm == 1 and self.talents.disarm_duration or self.blind_duration
local root_duration = false

local scepter_mod = caster:FindModifierByName("modifier_tinker_innate_custom_scepter")
if scepter_mod then
    scepter_mod:Proc()
    root_duration = scepter_mod.root_duration
end

local particle_name = "particles/units/heroes/hero_tinker/tinker_laser.vpcf"
local sound_start = "Hero_Tinker.Laser"
local sound_impact = "Hero_Tinker.LaserImpact"
if caster:HasModifier("modifier_tinker_ti10_immortal_laser_custom") then
    particle_name = "particles/econ/items/tinker/tinker_ti10_immortal_laser/tinker_ti10_immortal_laser.vpcf"
end

local particle = ParticleManager:CreateParticle(particle_name, PATTACH_ABSORIGIN_FOLLOW, caster)
ParticleManager:SetParticleControlEnt(particle, 1, target, PATTACH_POINT_FOLLOW, "attach_hitloc", Vector(0, 0, 0), true)
ParticleManager:SetParticleControlEnt(particle, 9, caster, PATTACH_POINT_FOLLOW, attachment, Vector(0, 0, 0), true)
ParticleManager:ReleaseParticleIndex(particle)

caster:EmitSound(sound_start)
target:EmitSound(sound_impact)

local damage = self.laser_damage + self.talents.damage_inc*caster:GetAverageTrueAttackDamage(nil)
local damageTable = {attacker = caster, damage = damage, damage_type = DAMAGE_TYPE_PURE, ability = self,}

for _,enemy in pairs(caster:FindTargets(radius, point)) do
    damageTable.victim = enemy
    enemy:AddNewModifier(caster, self, mod_name, {duration = (1 - enemy:GetStatusResistance()) * duration})

    if self.talents.has_disarm == 1 then
        enemy:AddNewModifier(caster, self, "modifier_tinker_laser_custom_vision", {duration = self.talents.disarm_vision})
    end

    if root_duration then
        enemy:AddNewModifier(caster, self, "modifier_tinker_laser_custom_root", {duration = (1 - enemy:GetStatusResistance())*root_duration})
    end

    if self.talents.has_slow == 1 then
        enemy:AddNewModifier(caster, self, "modifier_tinker_laser_custom_slow", {duration = self.talents.slow_duration})
    end

    if self.talents.has_damage_stack == 1 and not enemy:HasModifier("modifier_tinker_laser_custom_damage_inc") then
        enemy:AddNewModifier(caster, self, "modifier_tinker_laser_custom_damage_inc", {main = enemy == target and 1 or 0, duration = self.talents.damage_duration})
    end

    DoDamage(damageTable)

end

if self.talents.has_legendary == 1 then
    local mod = target:FindModifierByName("modifier_tinker_laser_custom_legendary_stack")
    local stack = mod and mod:GetStackCount() or 0

    caster:RemoveModifierByName("modifier_tinker_laser_custom_legendary")
    caster:AddNewModifier(caster, self, "modifier_tinker_laser_custom_legendary", {target = target:entindex(), stack = stack})
end

if self.talents.has_stun == 1 or self.talents.has_legendary == 1 then
    target:AddNewModifier(caster, self, "modifier_tinker_laser_custom_legendary_stack", {duration = self.talents.stun_duration})
end

end


modifier_tinker_laser_custom_blind = class({})
function modifier_tinker_laser_custom_blind:IsHidden() return false end
function modifier_tinker_laser_custom_blind:IsPurgable() return true end
function modifier_tinker_laser_custom_blind:OnCreated(params)
self.ability = self:GetAbility()
self.miss_chance = self:GetParent():IsCreep() and self.ability.miss_rate_creeps or self.ability.miss_rate
end

function modifier_tinker_laser_custom_blind:DeclareFunctions()
return 
{
    MODIFIER_PROPERTY_MISS_PERCENTAGE,
}
end

function modifier_tinker_laser_custom_blind:GetModifierMiss_Percentage(params)
if params.target and params.target:IsBuilding() then return end
return self.miss_chance
end



modifier_tinker_laser_custom_tracker = class(mod_hidden)
function modifier_tinker_laser_custom_tracker:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.blind_duration = self.ability:GetSpecialValueFor("duration")
self.ability.laser_damage = self.ability:GetSpecialValueFor("laser_damage")
self.ability.aoe_radius = self.ability:GetSpecialValueFor("radius")
self.ability.miss_rate = self.ability:GetSpecialValueFor("miss_rate")
self.ability.miss_rate_creeps = self.ability:GetSpecialValueFor("miss_rate_creeps")
end

function modifier_tinker_laser_custom_tracker:OnRefresh(table)
self.ability.laser_damage = self.ability:GetSpecialValueFor("laser_damage")
self.ability.blind_duration = self.ability:GetSpecialValueFor("duration")
end

function modifier_tinker_laser_custom_tracker:DeclareFunctions()
return
{
    MODIFIER_PROPERTY_CAST_RANGE_BONUS_STACKING,
    MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING
}
end

function modifier_tinker_laser_custom_tracker:GetModifierCastRangeBonusStacking()
return self.ability.talents.cast_bonus
end

function modifier_tinker_laser_custom_tracker:GetModifierPercentageManacostStacking()
return self.ability.talents.mana_bonus
end



modifier_tinker_laser_custom_legendary = class(mod_hidden)
function modifier_tinker_laser_custom_legendary:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.range = self.ability.talents.legendary_range + self.parent:GetCastRangeBonus()
self.radius = self.ability.aoe_radius
self.duration = self.ability.talents.legendary_duration
self.damage = self.ability.talents.legendary_damage - 100
self.damage_inc = self.ability.talents.legendary_damage_inc

if not IsServer() then return end
self.ability:SetActivated(false)

self.max = self.ability.talents.legendary_attacks
self.count = 0

self.interval = self.duration/self.max
self:SetStackCount(table.stack)

self.target = EntIndexToHScript(table.target)
local particle_name = self.parent:HasModifier("modifier_tinker_ti10_immortal_laser_custom") and "particles/tinker/matrix_legendary_red.vpcf" or "particles/tinker/matrix_legendary_laser.vpcf"
local particle = ParticleManager:CreateParticle(particle_name, PATTACH_ABSORIGIN_FOLLOW, self.parent)
ParticleManager:SetParticleControlEnt(particle, 1, self.target, PATTACH_POINT_FOLLOW, "attach_hitloc", Vector(0, 0, 0), true)
ParticleManager:SetParticleControlEnt(particle, 9, self.parent, PATTACH_POINT_FOLLOW, "attach_attack1", Vector(0, 0, 0), true)
self:AddParticle(particle, false, false, -1, false, false)

self.parent:EmitSound("Tinker.Laser_legendary_cast")
self.target:EmitSound("Tinker.Laser_legendary_cast2")

self.radius_visual = ParticleManager:CreateParticleForPlayer("particles/tinker/laser_legendary_radius.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.parent, self.parent:GetPlayerOwner())
ParticleManager:SetParticleControl(self.radius_visual, 0, self.parent:GetAbsOrigin())
ParticleManager:SetParticleControl(self.radius_visual, 1, Vector(self.range, 0, 0))
self:AddParticle(self.radius_visual, false, false, -1, false, false)

self:GiveVision()
self:StartIntervalThink(self.interval)
end

function modifier_tinker_laser_custom_legendary:OnIntervalThink()
if not IsServer() then return end

if not IsValid(self.target) or not self.target:IsAlive() or (self.target:GetAbsOrigin() - self.parent:GetAbsOrigin()):Length2D() >= self.range then 
    self:Destroy()
    return
end

self.count = self.count + 1
self:GiveVision()
for _,enemy in pairs(self.parent:FindTargets(self.radius, self.target:GetAbsOrigin())) do
    local particle = ParticleManager:CreateParticle("particles/tinker/laser_legendary_hit.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, enemy)
    ParticleManager:SetParticleControlEnt(particle, 0, enemy, PATTACH_POINT_FOLLOW, "attach_hitloc", Vector(0, 0, 0), true)
    ParticleManager:ReleaseParticleIndex(particle)

    enemy:EmitSound("Tinker.Laser_legendary_hit")
    self.parent:PerformAttack(enemy, true, true, true, true, false, false, false)
end

if self.count >= self.max then
    self:SetDuration(0.2, true)
    self:StartIntervalThink(-1)
    return
end

end

function modifier_tinker_laser_custom_legendary:DeclareFunctions()
return
{
    MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE
}
end

function modifier_tinker_laser_custom_legendary:GetModifierDamageOutgoing_Percentage()
return self.damage + self.damage_inc*self:GetStackCount()
end

function modifier_tinker_laser_custom_legendary:CheckState()
return
{
    [MODIFIER_STATE_DISARMED] = true
}
end

function modifier_tinker_laser_custom_legendary:OnDestroy()
if not IsServer() then return end
self.ability:SetActivated(true)
self.parent:StopSound("Tinker.Laser_legendary_cast")
self.target:StopSound("Tinker.Laser_legendary_cast2")
end

function modifier_tinker_laser_custom_legendary:GiveVision()
if not IsServer() then return end
AddFOWViewer(self.target:GetTeamNumber(), self.parent:GetAbsOrigin(), 10, self.interval, false)
AddFOWViewer(self.parent:GetTeamNumber(), self.target:GetAbsOrigin(), 10, self.interval, false)
end




modifier_tinker_laser_custom_slow = class(mod_hidden)
function modifier_tinker_laser_custom_slow:IsPurgable() return true end
function modifier_tinker_laser_custom_slow:OnCreated()
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.slow  = self.ability.talents.slow
if not IsServer() then return end
self.parent:GenericParticle("particles/units/heroes/hero_terrorblade/terrorblade_reflection_slow.vpcf", self)
end

function modifier_tinker_laser_custom_slow:DeclareFunctions()
return
{
    MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE,
}
end

function modifier_tinker_laser_custom_slow:GetModifierMoveSpeedBonus_Percentage()
return self.slow
end


modifier_tinker_laser_custom_damage_inc = class(mod_visible)
function modifier_tinker_laser_custom_damage_inc:GetTexture() return "buffs/tinker/laser_3" end
function modifier_tinker_laser_custom_damage_inc:OnCreated(table)
self.ability = self:GetAbility()
self.parent = self:GetParent()
self.caster = self:GetCaster()

self.damage = self.ability.talents.damage_stack

if not IsServer() then return end
self.main = table.main
self.duration = self:GetRemainingTime()

self.parent:GenericParticle("particles/tinker/laser_mark.vpcf", self, true)
self.parent:AddDamageEvent_inc(self, true)

if self.main == 0 then return end
self:OnIntervalThink()
self:StartIntervalThink(0.1)
end

function modifier_tinker_laser_custom_damage_inc:OnIntervalThink()
if not IsServer() then return end
self.caster:UpdateUIshort({max_time = self.duration, time = self:GetRemainingTime(), stack = self:GetStackCount(), priority = 1, style = "TinkerLaser"})
end

function modifier_tinker_laser_custom_damage_inc:DamageEvent_inc(params)
if not IsServer() then return end
if self.parent ~= params.unit then return end
if self.caster ~= params.attacker then return end

self:SetStackCount(self:GetStackCount() + self.damage*params.original_damage)
end

function modifier_tinker_laser_custom_damage_inc:OnDestroy()
if not IsServer() then return end

if self.main == 1 then
    self.caster:UpdateUIshort({hide = 1, hide_full = 1, priority = 1, style = "TinkerLaser"})
end

if self:GetStackCount() <= 0 then return end

self.parent:EmitSound("Tinker.Laser_damage_stack")

local effect_cast = ParticleManager:CreateParticle( "particles/tinker/laser_proc_damage.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, self.parent )
ParticleManager:SetParticleControlEnt(effect_cast, 0, self.parent, PATTACH_POINT_FOLLOW, "attach_hitloc", self.parent:GetOrigin(),true)
ParticleManager:ReleaseParticleIndex(effect_cast)

local damageTable = {victim = self.parent, attacker = self.caster, ability = self.ability, damage_type = self.ability.talents.damage_stack_type, damage_flags = DOTA_DAMAGE_FLAG_NO_SPELL_AMPLIFICATION, damage = self:GetStackCount()}
local real_damage = DoDamage(damageTable, "modifier_tinker_laser_3")
local result = self.caster:CanLifesteal(self.parent)
self.parent:SendNumber(6, real_damage)
if result then
    self.caster:GenericHeal(real_damage*result, self.ability, false, false, "modifier_tinker_laser_3")
end

end





modifier_tinker_laser_custom_legendary_stack = class(mod_hidden)
function modifier_tinker_laser_custom_legendary_stack:OnCreated()
self.parent = self:GetParent()
self.caster = self:GetCaster()
self.ability = self:GetAbility()

self.max = self.ability.talents.stun_max
self.stun = self.ability.talents.stun

if not IsServer() then return end
self.particle = self.parent:GenericParticle("particles/laser/stun_stack.vpcf", self, true)

self:SetStackCount(1)
end

function modifier_tinker_laser_custom_legendary_stack:OnRefresh()
if not IsServer() then return end
self:IncrementStackCount()

if self:GetStackCount() >= self.max then

    if self.ability.talents.has_stun == 1 then
        local mod = self.parent:AddNewModifier(self.caster, self.ability, "modifier_stunned", {duration = (1 - self.parent:GetStatusResistance())*self.stun})
        self.parent:EmitSound("Tinker.Laser_stun")
        if mod then
            self.parent:GenericParticle("particles/tinker/laser_stun.vpcf", mod)
        end
    end
    self:Destroy()
end

end

function modifier_tinker_laser_custom_legendary_stack:OnStackCountChanged(iStackCount)
if not self.particle then return end
ParticleManager:SetParticleControl( self.particle, 1, Vector( 0, self:GetStackCount(), 0 ) )
end

modifier_tinker_laser_custom_disarm = class(mod_hidden)
function modifier_tinker_laser_custom_disarm:IsPurgable() return true end
function modifier_tinker_laser_custom_disarm:OnCreated()
if not IsServer() then return end
self.parent = self:GetParent()
self.particle = self.parent:GenericParticle("particles/zeus/bolt_disarm.vpcf", self, true)
end

function modifier_tinker_laser_custom_disarm:CheckState()
return
{
    [MODIFIER_STATE_DISARMED] = true
}
end


modifier_tinker_laser_custom_vision = class(mod_visible)
function modifier_tinker_laser_custom_vision:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.caster = self:GetCaster()

self.heal_reduce = self.ability.talents.disarm_heal_reduce
if not IsServer() then return end
if not self.parent:IsHero() then return end

self.interval = 0.2
self:StartIntervalThink(self.interval)
end

function modifier_tinker_laser_custom_vision:OnIntervalThink()
if not IsServer() then return end
AddFOWViewer(self.caster:GetTeamNumber(), self.parent:GetAbsOrigin(), 10, self.interval*2, false)
end

function modifier_tinker_laser_custom_vision:DeclareFunctions()
return
{
    MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET,
    MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE,
    MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE 
}
end

function modifier_tinker_laser_custom_vision:GetModifierLifestealRegenAmplify_Percentage() 
return self.heal_reduce
end

function modifier_tinker_laser_custom_vision:GetModifierHealAmplify_PercentageTarget() 
return self.heal_reduce
end

function modifier_tinker_laser_custom_vision:GetModifierHPRegenAmplify_Percentage() 
return self.heal_reduce
end


modifier_tinker_laser_custom_root = class(mod_hidden)
function modifier_tinker_laser_custom_root:IsPurgable() return true end
function modifier_tinker_laser_custom_root:OnCreated()
if not IsServer() then return end
self.parent = self:GetParent()
self.particle = self.parent:GenericParticle("particles/tinker/laser_stun.vpcf", self)
end

function modifier_tinker_laser_custom_root:CheckState()
return
{
    [MODIFIER_STATE_ROOTED] = true
}
end




