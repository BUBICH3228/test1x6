modifier_cm_screeauk_shoulder = class({})
function modifier_cm_screeauk_shoulder:IsHidden() return true end
function modifier_cm_screeauk_shoulder:IsPurgable() return false end
function modifier_cm_screeauk_shoulder:IsPurgeException() return false end
function modifier_cm_screeauk_shoulder:RemoveOnDeath() return false end
function modifier_cm_screeauk_shoulder:OnCreated()
    if not IsServer() then return end
    self.caster = self:GetParent()
    if self.caster:HasModifier("modifier_crystal_maiden_arcana_custom") then
        if self.caster ~= nil and self.caster.particles_items_data_custom ~= nil and self.caster.particles_items_data_custom["back"] ~= nil then
            for _, particle in pairs(self.caster.particles_items_data_custom["back"]) do
                ParticleManager:DestroyParticle(particle, true)
            end
        end
        if self.caster.items_data_custom ~= nil then
            if self.caster.items_data_custom["back"] ~= nil then
                self.caster.items_data_custom["back"]:SetModel("models/items/crystal_maiden/cm_screeauk/cm_screeauk_back.vmdl")
                self.caster.items_data_custom["back"]:SetOriginalModel("models/items/crystal_maiden/cm_screeauk/cm_screeauk_back.vmdl")
                local new_fx = ParticleManager:CreateParticle("particles/econ/items/crystal_maiden/cm_screeauk/cm_screeauk_arcana_body_ambient.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.caster.items_data_custom["back"])
                table.insert(self.caster.particles_items_data_custom["back"], new_fx)
            end
        end
    end
end
function modifier_cm_screeauk_shoulder:OnDestroy()
    if not IsServer() then return end
    if self.caster:HasModifier("modifier_crystal_maiden_arcana_custom") then
        if self.caster ~= nil and self.caster.particles_items_data_custom ~= nil and self.caster.particles_items_data_custom["back"] ~= nil then
            for _, particle in pairs(self.caster.particles_items_data_custom["back"]) do
                ParticleManager:DestroyParticle(particle, true)
            end
        end
        if self.caster.items_data_custom ~= nil then
            if self.caster.items_data_custom["back"] ~= nil then
                self.caster.items_data_custom["back"]:SetModel("models/heroes/crystal_maiden/crystal_maiden_arcana_back.vmdl")
                self.caster.items_data_custom["back"]:SetOriginalModel("models/heroes/crystal_maiden/crystal_maiden_arcana_back.vmdl")
                local new_fx = ParticleManager:CreateParticle("particles/econ/items/crystal_maiden/crystal_maiden_maiden_of_icewrack/maiden_arcana_body_ambient.vpcf", PATTACH_ABSORIGIN_FOLLOW, self.caster.items_data_custom["back"])
                table.insert(self.caster.particles_items_data_custom["back"], new_fx)
            end
        end
    end
end