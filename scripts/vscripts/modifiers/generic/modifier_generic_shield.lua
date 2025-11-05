modifier_generic_shield = class(mod_visible)
function modifier_generic_shield:GetTexture() return "buffs/generic/shield" end
function modifier_generic_shield:OnCreated(table)
self.parent = self:GetParent()
self.ability = self:GetAbility()

if not IsServer() then return end
self.hit_func = nil
self.max_shield = table.max_shield
self.shield = 0

if table.start_full == 1 then
	self.shield = self.max_shield 
end

self.shield_talent = table.shield_talent

self:SetHasCustomTransmitterData(true)
end

function modifier_generic_shield:AddCustomTransmitterData() 
return 
{	
	shield = self.shield,
	max_shield = self.max_shield,
}
end

function modifier_generic_shield:HandleCustomTransmitterData(data)
self.shield = data.shield
self.max_shield = data.max_shield
end

function modifier_generic_shield:SetHitFunction( func )
self.hit_func = func
end

function modifier_generic_shield:DeclareFunctions()
return
{
	MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT,
}
end

function modifier_generic_shield:GetModifierIncomingDamageConstant( params )

if IsClient() then 
  if params.report_max then 
  	return self.max_shield
  else 
	  return self.shield
	end 
end

if not IsServer() then return end

local damage = math.min(params.damage, self.shield)
self.parent:AddShieldInfo({shield_mod = self, healing = damage, healing_type = "shield"})

if self.hit_func then
	self.hit_func(damage)
end

self.shield = self.shield - damage
self:SendBuffRefreshToClients()

if self.shield <= 0 then
  self:Destroy()
end
return -damage
end
