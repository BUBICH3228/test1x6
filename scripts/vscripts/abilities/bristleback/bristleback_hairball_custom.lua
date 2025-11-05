bristleback_hairball_custom = class({})
bristleback_hairball_custom.talents = {}

function bristleback_hairball_custom:Precache(context)
if self:GetCaster() and self:GetCaster():IsIllusion() then return end
PrecacheResource( "particle", "particles/units/heroes/hero_bristleback/bristleback_hairball.vpcf", context )
end

function bristleback_hairball_custom:GetAOERadius() 
return self:GetSpecialValueFor("radius") + (self.talents.range_bonus and self.talents.range_bonus or 0)
end

function bristleback_hairball_custom:OnSpellStart()
local caster = self:GetCaster()
local point = self:GetCursorPosition()
local origin = caster:GetAbsOrigin()
local vec = point - origin
local speed = self:GetSpecialValueFor("projectile_speed")

if not IsValid(self.spray) then
  self.spray = caster:FindAbilityByName("bristleback_quill_spray_custom")
end

if not IsValid(self.goo) then
  self.goo = caster:FindAbilityByName("bristleback_viscous_nasal_goo_custom")
end

caster:EmitSound("Hero_Bristleback.Hairball.Cast")

local projectile =
{
  Ability              = self,
  EffectName           = "particles/units/heroes/hero_bristleback/bristleback_hairball.vpcf",
  vSpawnOrigin        = caster:GetAttachmentOrigin(caster:ScriptLookupAttachment("attach_hitloc")),
  fDistance            = vec:Length2D(),
  fStartRadius        = 0,
  fEndRadius            = 0,
  Source                = caster,
  bHasFrontalCone        = false,
  bReplaceExisting    = false,
  iUnitTargetTeam        = DOTA_UNIT_TARGET_TEAM_NONE,
  iUnitTargetFlags    = DOTA_UNIT_TARGET_FLAG_NONE,
  iUnitTargetType        = DOTA_UNIT_TARGET_NONE,
  fExpireTime         = GameRules:GetGameTime() + 5.0,
  bDeleteOnHit        = false,
  vVelocity            = vec:Normalized()*speed*(Vector(1,1,0)),
  bProvidesVision        = false,
}
ProjectileManager:CreateLinearProjectile(projectile)
end

function bristleback_hairball_custom:OnProjectileHit(hTarget, vLocation)
if not IsServer() then return end
local caster = self:GetCaster()
local quill_count = self:GetSpecialValueFor("quill_count")
local radius = self:GetSpecialValueFor("radius") + (self.talents.range_bonus and self.talents.range_bonus or 0)

AddFOWViewer(caster:GetTeamNumber(), vLocation, radius, 2, false)

local sound_name = "Hero_Bristleback.ViscousGoo.Cast"
if caster:HasModifier("modifier_bristleback_immortal_custom_1") or caster:HasModifier("modifier_bristleback_immortal_custom_2") then
  sound_name = "Hero_Bristleback.ViscousGoo.Cast.Immortal"
end
EmitSoundOnLocationWithCaster(vLocation, sound_name, caster)

for i = 1,quill_count do
  if self.spray and self.spray:IsTrained() then 
    self.spray:MakeSpray(GetGroundPosition(vLocation, nil))
  end
end

end

