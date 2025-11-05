modifier_void_spirit_cosmic_body_group = class({})
function modifier_void_spirit_cosmic_body_group:IsHidden() return true end
function modifier_void_spirit_cosmic_body_group:IsPurgable() return false end
function modifier_void_spirit_cosmic_body_group:IsPurgeException() return false end
function modifier_void_spirit_cosmic_body_group:RemoveOnDeath() return false end
function modifier_void_spirit_cosmic_body_group:OnCreated()
    if not IsServer() then return end
    self:GetParent():SetBodygroupByName("upper_body", 1)
end
function modifier_void_spirit_cosmic_body_group:OnDestroy()
    if not IsServer() then return end
    self:GetParent():SetBodygroupByName("upper_body", 0)
end