LinkLuaModifier( "modifier_tinker_rearm_custom_tracker", "abilities/tinker/tinker_rearm_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_rearm_custom", "abilities/tinker/tinker_rearm_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_rearm_custom_damage_cd", "abilities/tinker/tinker_rearm_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_rearm_custom_damage_cd_creeps", "abilities/tinker/tinker_rearm_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_rearm_custom_mana_bonus", "abilities/tinker/tinker_rearm_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_rearm_custom_auto_cast", "abilities/tinker/tinker_rearm_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_rearm_custom_bkb_cd", "abilities/tinker/tinker_rearm_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_rearm_custom_spell_damage", "abilities/tinker/tinker_rearm_custom", LUA_MODIFIER_MOTION_NONE )
LinkLuaModifier( "modifier_tinker_rearm_custom_quest", "abilities/tinker/tinker_rearm_custom", LUA_MODIFIER_MOTION_NONE )

tinker_rearm_custom = class({})
tinker_rearm_custom.talents = {}

function tinker_rearm_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_tinker/tinker_rearm.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_tinker/tinker_missile.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_tinker/tinker_missile_dud.vpcf", context )
PrecacheResource( "particle", "particles/units/heroes/hero_tinker/tinker_missle_explosion.vpcf", context )
end

function tinker_rearm_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init then
    self.init = true
        
    self.talents = 
    {
        int_health = 0,

        has_damage = 0,
        damage_int = 0,
        damage_int_type = caster:GetTalentValue("modifier_tinker_rearm_1", "damage_type", true),
        damage_cd = caster:GetTalentValue("modifier_tinker_rearm_1", "talent_cd", true),
        damage_radius = caster:GetTalentValue("modifier_tinker_rearm_1", "radius", true),

        has_heal = 0,
        rearm_heal = caster:GetTalentValue("modifier_tinker_rearm_2", "heal", true)/100,
        rearm_mana = 0,

        has_spell = 0,
        channel_inc = 0,
        spell_inc = 0,
        spell_duration = caster:GetTalentValue("modifier_tinker_rearm_3", "duration", true),

        has_cd = 0,
        cd_blink = caster:GetTalentValue("modifier_tinker_rearm_4", "cd_blink", true),
        cd_items = caster:GetTalentValue("modifier_tinker_rearm_4", "cd_items", true),
        mana_duration = caster:GetTalentValue("modifier_tinker_rearm_4", "duration", true),
        mana_bonus = caster:GetTalentValue("modifier_tinker_rearm_4", "mana", true),

        has_bkb = 0,
        damage_reduce = 0,
        bkb_duration = caster:GetTalentValue("modifier_tinker_hero_8", "duration", true),
        bkb_cd = caster:GetTalentValue("modifier_tinker_hero_8", "talent_cd", true),

        legendary_damage = caster:GetTalentValue("modifier_tinker_rearm_7", "damage", true)/100,
        legendary_damage_base = caster:GetTalentValue("modifier_tinker_rearm_7", "damage_base", true),
        legendary_damage_inc = caster:GetTalentValue("modifier_tinker_rearm_7", "damage_inc", true)/100,
        legendary_stun = caster:GetTalentValue("modifier_tinker_rearm_7", "stun", true),
        legendary_stack = caster:GetTalentValue("modifier_tinker_rearm_7", "stack", true),
        legendary_damage_type = caster:GetTalentValue("modifier_tinker_rearm_7", "damage_type", true),
        legendary_cd = caster:GetTalentValue("modifier_tinker_rearm_7", "talent_cd", true),
    }
end

if caster:HasTalent("modifier_tinker_hero_4") then
    caster:AddPercentStat({int = caster:GetTalentValue("modifier_tinker_hero_4", "int")/100}, self.tracker)
    self.talents.int_health = caster:GetTalentValue("modifier_tinker_hero_4", "health")
    if IsServer() then
        caster:CalculateStatBonus(true)
    end
end

if caster:HasTalent("modifier_tinker_rearm_1") then
    self.talents.has_damage = 1
    self.talents.damage_int = caster:GetTalentValue("modifier_tinker_rearm_1", "damage")/100
    caster:AddDamageEvent_out(self.tracker, true)
end

if caster:HasTalent("modifier_tinker_rearm_2") then
    self.talents.has_heal = 1
    self.talents.rearm_mana = caster:GetTalentValue("modifier_tinker_rearm_2", "mana")/100
end

if caster:HasTalent("modifier_tinker_rearm_3") then
    self.talents.has_spell = 1
    self.talents.channel_inc = caster:GetTalentValue("modifier_tinker_rearm_3", "cast")/100
    self.talents.spell_inc = caster:GetTalentValue("modifier_tinker_rearm_3", "damage")
end

if caster:HasTalent("modifier_tinker_rearm_4") then
    self.talents.has_cd = 1
    self.talents.cd_inc = caster:GetTalentValue("modifier_tinker_rearm_4", "cd")
end

if caster:HasTalent("modifier_tinker_hero_8") then
    self.talents.has_bkb = 1
    self.talents.damage_reduce = caster:GetTalentValue("modifier_tinker_hero_8", "damage_reduce")
end

end

function tinker_rearm_custom:GetIntrinsicModifierName()
if not self:GetCaster():IsRealHero() or self:GetCaster():IsCreepHero() then return end
return "modifier_tinker_rearm_custom_tracker"
end

function tinker_rearm_custom:GetAbilityTextureName()
if self.talents.has_bkb == 1 and not self:GetCaster():HasModifier("modifier_tinker_rearm_custom_bkb_cd") then
    return "rearm_bkb"
end
return "tinker_rearm"
end

function tinker_rearm_custom:GetChannelTime()
return self.channel_time*(1 + self.talents.channel_inc)
end

function tinker_rearm_custom:GetBehavior()
local bonus = 0
if self.talents.has_bkb == 1 and not self:GetCaster():HasModifier("modifier_tinker_rearm_custom_bkb_cd") then
  bonus = DOTA_ABILITY_BEHAVIOR_AUTOCAST
end
return DOTA_ABILITY_BEHAVIOR_NO_TARGET + DOTA_ABILITY_BEHAVIOR_CHANNELLED + bonus
end

function tinker_rearm_custom:GetCooldown(iLevel)
return self.BaseClass.GetCooldown(self, iLevel)
end

function tinker_rearm_custom:GetManaCost(level)
if not self.mana_cost then return end
return self.mana_cost*self:GetCaster():GetMaxMana()
end

function tinker_rearm_custom:CheckToggle()
local caster = self:GetCaster()
if caster:HasModifier("modifier_tinker_rearm_custom_bkb_cd") then
    return false
end
return true
end

function tinker_rearm_custom:OnSpellStart()
local caster = self:GetCaster()

local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_tinker/tinker_rearm.vpcf", PATTACH_ABSORIGIN_FOLLOW, caster)
ParticleManager:SetParticleControlEnt(particle, 0, caster, PATTACH_POINT_FOLLOW, "attach_attack2", caster:GetAbsOrigin(), true)
ParticleManager:SetParticleControlEnt(particle, 1, caster, PATTACH_POINT_FOLLOW, "attach_attack3", caster:GetAbsOrigin(), true)
ParticleManager:ReleaseParticleIndex(particle)

caster:EmitSound("Hero_Tinker.Rearm")
local bkb = self.use_bkb and 1 or 0
self.use_bkb = nil
caster:AddNewModifier(caster, self, "modifier_tinker_rearm_custom", {duration = self:GetChannelTime(), bkb = bkb})
end

function tinker_rearm_custom:OnChannelFinish(interrupted)
local caster = self:GetCaster()

caster:StopSound("Hero_Tinker.Rearm")

if interrupted then
    caster:RemoveModifierByName("modifier_tinker_rearm_custom")
    return
end

local count = 0
for i = 0, caster:GetAbilityCount() - 1 do
    local ability = caster:GetAbilityByIndex(i)
    if ability then
        if ability:GetCooldownTimeRemaining() > 0 then
            count = count + 1
        end
        ability:EndCooldown()
        ability:RefreshCharges()
    end
end

local tp_scroll = caster:FindItemInInventory("item_tpscroll_custom")
if tp_scroll then
	tp_scroll:EndCooldown()
end

if self.talents.has_heal == 1 then
    local mana = caster:GetMaxMana()*self.talents.rearm_mana*count
    local heal = mana*self.talents.rearm_heal
    caster:GenericHeal(heal, self, false, "particles/items3_fx/octarine_core_lifesteal.vpcf", "modifier_tinker_rearm_2")
    caster:GiveMana(mana)
    caster:SendNumber(OVERHEAD_ALERT_MANA_ADD, mana)
end

if self.talents.has_cd == 1 then
    caster:CdItems(self.talents.cd_items)
    local blink_cd = self.talents.cd_items - self.talents.cd_blink
    local blink_name = 
    {
        ["item_blink"] = true,
        ["item_overwhelming_blink"] = true,
        ["item_arcane_blink"] = true,
        ["item_swift_blink"] = true,
    }

    for i = 0, 8 do
        local current_item = caster:GetItemInSlot(i)
        if current_item and blink_name[current_item:GetName()] then  
          local cd = current_item:GetCooldownTimeRemaining()

          current_item:EndCooldown()

          if cd > math.abs(blink_cd) then 
            current_item:StartCooldown(cd - math.abs(blink_cd))
          end
        end
    end
    caster:AddNewModifier(caster, self, "modifier_tinker_rearm_custom_mana_bonus", {duration = self.talents.mana_duration})
end

if self.talents.has_spell == 1 and count > 0 then
    caster:AddNewModifier(caster, self, "modifier_tinker_rearm_custom_spell_damage", {duration = self.talents.spell_duration, stack = count})
end

if caster:HasModifier("modifier_tinker_rearm_custom_quest") and caster:GetQuest() == "Tinker.Quest_8" then
    caster:UpdateQuest(1)
end

caster:RemoveModifierByName("modifier_tinker_rearm_custom_damage_cd")
caster:RemoveModifierByName("modifier_tinker_rearm_custom_damage_cd_creeps")
end



modifier_tinker_rearm_custom = class(mod_hidden)
function modifier_tinker_rearm_custom:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

self.damage_reduce = self.ability.talents.damage_reduce

if not IsServer() then return end
self.channel_time = self.ability:GetChannelTime()
self.anim = ACT_DOTA_TINKER_REARM2
self.anim_k = 1
if self.channel_time < 1.9 then
    self.anim = ACT_DOTA_TINKER_REARM3
end
if self.channel_time <= 1.2 then
    self.anim_k = 1.2/self.channel_time
end
self.parent:StartGestureWithPlaybackRate(self.anim, self.anim_k)

if table.bkb == 1 then 
    self.parent:EmitSound("Tinker.Rearm_bkb")
    self.bkb_mod = self.parent:AddNewModifier(self.parent, self.ability, "modifier_generic_debuff_immune", {effect = 2})
    self.parent:AddNewModifier(self.parent, self.ability, "modifier_tinker_rearm_custom_bkb_cd", {duration = self.ability.talents.bkb_cd})
elseif self.ability.talents.has_bkb == 1 then
    self.parent:GenericParticle("particles/items2_fx/vindicators_axe_armor.vpcf", self)
end

end

function modifier_tinker_rearm_custom:DeclareFunctions()
return
{
    MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE
}
end

function modifier_tinker_rearm_custom:GetModifierIncomingDamage_Percentage()
return self.damage_reduce
end

function modifier_tinker_rearm_custom:OnDestroy()
if not IsServer() then return end
self.parent:FadeGesture(self.anim)

if not IsValid(self.bkb_mod) then return end
self.bkb_mod:SetDuration(self.ability.talents.bkb_duration, true)
end



modifier_tinker_rearm_custom_tracker = class(mod_hidden)
function modifier_tinker_rearm_custom_tracker:OnCreated()
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability.tracker = self
self.ability:UpdateTalents()

self.ability.channel_time = self.ability:GetSpecialValueFor("AbilityChannelTime")
self.ability.mana_cost = self.ability:GetSpecialValueFor("mana_cost")/100

self.legendary_ability = self.parent:FindAbilityByName("tinker_heat_seeking_missile_custom")
if self.legendary_ability then
    self.legendary_ability:UpdateTalents()
end

end

function modifier_tinker_rearm_custom_tracker:OnRefresh(table)
self.ability.channel_time = self.ability:GetSpecialValueFor("AbilityChannelTime")
end

function modifier_tinker_rearm_custom_tracker:DamageEvent_out(params)
if not IsServer() then return end
if self.ability.talents.has_damage == 0 then return end
if not params.unit:IsUnit() then return end
if self.parent ~= params.attacker then return end
if not self.parent:IsAlive() then return end

local unit = params.unit

local mod_name = "modifier_tinker_rearm_custom_damage_cd_creeps"
if unit:IsHero() then
    mod_name = "modifier_tinker_rearm_custom_damage_cd"
end

if self.parent:HasModifier(mod_name) then return end
if not params.inflictor or params.inflictor:IsItem() then return end
if params.custom_flag == CUSTOM_FLAG_TINKER_REARM then return end

local damage = self.ability.talents.damage_int*self.parent:GetIntellect(false)
local damageTable = {attacker = self.parent, damage = damage, ability = self.ability, damage_type = self.ability.talents.damage_int_type, custom_flag = CUSTOM_FLAG_TINKER_REARM}

for _,aoe_target in pairs(self.parent:FindTargets(self.ability.talents.damage_radius, unit:GetAbsOrigin())) do
    damageTable.victim = aoe_target
    local real_damage = DoDamage(damageTable, "modifier_tinker_rearm_1")
    aoe_target:SendNumber(4, real_damage)
    for i = 1,2 do
        local particle = ParticleManager:CreateParticle("particles/tinker/laser_legendary_hit.vpcf", PATTACH_CUSTOMORIGIN_FOLLOW, aoe_target)
        ParticleManager:SetParticleControlEnt(particle, 0, aoe_target, PATTACH_POINT_FOLLOW, "attach_hitloc", Vector(0, 0, 0), true)
        ParticleManager:ReleaseParticleIndex(particle)
    end
end

unit:EmitSound("Tinker.Rearm_damage")

self.parent:AddNewModifier(self.parent, self.ability, mod_name, {duration = self.ability.talents.damage_cd})
end

function modifier_tinker_rearm_custom_tracker:DeclareFunctions()
return
{
    MODIFIER_PROPERTY_HEALTH_BONUS
}
end

function modifier_tinker_rearm_custom_tracker:GetModifierHealthBonus()
return self.parent:GetIntellect(false)*self.ability.talents.int_health
end



tinker_heat_seeking_missile_custom = class({})
tinker_heat_seeking_missile_custom.talents = {}

function tinker_heat_seeking_missile_custom:CreateTalent()
self:SetHidden(false)
end

function tinker_heat_seeking_missile_custom:UpdateTalents()
local caster = self:GetCaster()
if not self.init and caster:HasTalent("modifier_tinker_rearm_7") then
    self.init = true
    if IsServer() and not self:IsTrained() then
        self:SetLevel(1)
    end
  self.radius = self:GetSpecialValueFor("AbilityCastRange")
  self.speed = self:GetSpecialValueFor("speed")
  self.targets = self:GetSpecialValueFor("targets")
  
  self.talents.talent_cd = caster:GetTalentValue("modifier_tinker_rearm_7", "talent_cd", true)
  self.talents.legendary_damage =  caster:GetTalentValue("modifier_tinker_rearm_7", "damage", true)/100
  self.talents.legendary_damage_base = caster:GetTalentValue("modifier_tinker_rearm_7", "damage_base", true)
  self.talents.legendary_damage_inc = caster:GetTalentValue("modifier_tinker_rearm_7", "damage_inc", true)/100
  self.talents.legendary_stack = caster:GetTalentValue("modifier_tinker_rearm_7", "stack", true)
  self.talents.legendary_stun = caster:GetTalentValue("modifier_tinker_rearm_7", "stun", true)
  self.talents.legendary_damage_type = caster:GetTalentValue("modifier_tinker_rearm_7", "damage_type", true)
end

end


function tinker_heat_seeking_missile_custom:GetCooldown()
return self.talents.talent_cd
end

function tinker_heat_seeking_missile_custom:OnSpellStart()
local caster = self:GetCaster()
local radius = self.radius + caster:GetCastRangeBonus()
local speed = self.speed

local heroes = FindUnitsInRadius(caster:GetTeamNumber(), caster:GetAbsOrigin(), nil, radius, DOTA_UNIT_TARGET_TEAM_ENEMY, DOTA_UNIT_TARGET_HERO, DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE, FIND_CLOSEST, false)
local targets = self.targets

local result = {}
for _,hero in pairs(heroes) do
    if #result < targets then
        table.insert(result, hero)
    end
end

if #result < targets then
    local creeps = FindUnitsInRadius(caster:GetTeamNumber(), caster:GetAbsOrigin(), nil, radius, DOTA_UNIT_TARGET_TEAM_ENEMY, DOTA_UNIT_TARGET_BASIC, DOTA_UNIT_TARGET_FLAG_FOW_VISIBLE, FIND_CLOSEST, false)
    for _,creep in pairs(creeps) do
        if #result < targets then
            table.insert(result, creep)
        end
    end
end

if #result <= 0 then
    caster:EmitSound("Hero_Tinker.Heat-Seeking_Missile_Dud")

    local attach = caster:ScriptLookupAttachment( "attach_attack3" ) ~=0 and "attach_attack3" or "attach_attack1"
    local point = caster:GetAttachmentOrigin(caster:ScriptLookupAttachment( attach ))

    local effect_cast = ParticleManager:CreateParticle( "particles/units/heroes/hero_tinker/tinker_missile_dud.vpcf", PATTACH_WORLDORIGIN, caster )
    ParticleManager:SetParticleControl( effect_cast, 0, point )
    ParticleManager:SetParticleControlForward( effect_cast, 0, caster:GetForwardVector() )
    ParticleManager:ReleaseParticleIndex( effect_cast )
    return
end

caster:EmitSound("Hero_Tinker.Heat-Seeking_Missile")

local count = 0
for i = 0, 6 do
    local current_ability = caster:GetAbilityByIndex(i)
    if current_ability and current_ability ~= self and current_ability:GetCooldownTimeRemaining() > 0 then
        count = count + 1
    end
end

local info = 
{
  EffectName = "particles/units/heroes/hero_tinker/tinker_missile.vpcf",
  Ability = self,
  iMoveSpeed = speed,
  Source = caster,
  bDodgeable = true,
  iSourceAttachment = DOTA_PROJECTILE_ATTACHMENT_ATTACK_3, 
  ExtraData = {count = count}
}

for _,target in pairs(result) do
    info.Target = target
    ProjectileManager:CreateTrackingProjectile(info)
end

end

function tinker_heat_seeking_missile_custom:OnProjectileHit_ExtraData(target, vLocation, table)
if not target then return end
local caster = self:GetCaster()
local count = table.count
local damage = self.talents.legendary_damage_base + caster:GetIntellect(false)*self.talents.legendary_damage
damage = damage*(1 + count*self.talents.legendary_damage_inc)

local damage_table = {victim = target, damage = damage, attacker = caster, ability = self, damage_type = self.talents.legendary_damage_type}
local real_damage = DoDamage(damage_table)
target:SendNumber(24, real_damage)

if count >= self.talents.legendary_stack then
    target:AddNewModifier(caster, self, "modifier_stunned", {duration = (1 - target:GetStatusResistance())*self.talents.legendary_stun})
end

local particle = ParticleManager:CreateParticle("particles/units/heroes/hero_tinker/tinker_missle_explosion.vpcf", PATTACH_POINT_FOLLOW, target)
ParticleManager:SetParticleControlEnt( particle, 0, target, PATTACH_POINT_FOLLOW, "attach_hitloc", target:GetAbsOrigin(), true)
ParticleManager:ReleaseParticleIndex(particle)

target:EmitSound("Hero_Tinker.Heat-Seeking_Missile.Impact")
end


modifier_tinker_rearm_custom_damage_cd = class(mod_hidden)
modifier_tinker_rearm_custom_damage_cd_creeps = (mod_hidden)

modifier_tinker_rearm_custom_mana_bonus = class(mod_visible)
function modifier_tinker_rearm_custom_mana_bonus:GetTexture() return "buffs/tinker/rearm_4" end
function modifier_tinker_rearm_custom_mana_bonus:OnCreated()
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.mana_bonus = self.ability.talents.mana_bonus
self.parent:AddSpellEvent(self)
end

function modifier_tinker_rearm_custom_mana_bonus:SpellEvent(params)
if not IsServer() then return end
if self.parent ~= params.unit then return end

self:Destroy()
end

function modifier_tinker_rearm_custom_mana_bonus:DeclareFunctions()
return
{
    MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING
}
end

function modifier_tinker_rearm_custom_mana_bonus:GetModifierPercentageManacostStacking(params)
if not params.ability or params.ability == self.ability then return end
return self.ability.talents.mana_bonus
end


modifier_tinker_rearm_custom_auto_cast = class(mod_hidden)
function modifier_tinker_rearm_custom_auto_cast:RemoveOnDeath() return false end


modifier_tinker_rearm_custom_auto_cast = class(mod_hidden)
function modifier_tinker_rearm_custom_auto_cast:OnCreated()
if not IsServer() then return end
self.parent = self:GetParent()
self.ability = self:GetAbility()
self.ability:ToggleAutoCast()

self.ability.use_bkb = true
self.parent:CastAbilityNoTarget(self.ability, 1)
self:Destroy()
end

modifier_tinker_rearm_custom_bkb_cd = class(mod_cd)
function modifier_tinker_rearm_custom_bkb_cd:GetTexture() return "buffs/tinker/hero_8" end


modifier_tinker_rearm_custom_spell_damage = class(mod_visible)
function modifier_tinker_rearm_custom_spell_damage:GetTexture() return "buffs/tinker/rearm_3" end
function modifier_tinker_rearm_custom_spell_damage:OnCreated(table)
self.ability = self:GetAbility()
self.parent = self:GetParent()

self.duration = self.ability.talents.spell_duration
self.damage = self.ability.talents.spell_inc

if not IsServer() then return end
self:AddStack(table.stack)
end

function modifier_tinker_rearm_custom_spell_damage:OnRefresh(table)
if not IsServer() then return end 
self:AddStack(table.stack)
end 

function modifier_tinker_rearm_custom_spell_damage:AddStack(stack)
if not IsServer() then return end

for i = 1, stack do
    Timers:CreateTimer(self.duration, function() 
        if IsValid(self) then 
            self:DecrementStackCount()
            if self:GetStackCount() <= 0 then 
                self:Destroy()
            end 
        end 
    end)
    self:IncrementStackCount()
end

end 

function modifier_tinker_rearm_custom_spell_damage:DeclareFunctions()
return
{
    MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE,
}
end

function modifier_tinker_rearm_custom_spell_damage:GetModifierSpellAmplify_Percentage()
return self.damage*self:GetStackCount()
end

modifier_tinker_rearm_custom_quest = class(mod_hidden)