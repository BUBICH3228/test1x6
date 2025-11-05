modifier_ogre_magi_arcana_custom_2 = class({})

function modifier_ogre_magi_arcana_custom_2:IsHidden() return true end
function modifier_ogre_magi_arcana_custom_2:IsPurgable() return false end
function modifier_ogre_magi_arcana_custom_2:IsPurgeException() return false end
function modifier_ogre_magi_arcana_custom_2:RemoveOnDeath() return false end
function modifier_ogre_magi_arcana_custom_2:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS,
    }
end

function modifier_ogre_magi_arcana_custom_2:GetActivityTranslationModifiers()
    return "arcana"
end

function modifier_ogre_magi_arcana_custom_2:OnCreated()
    if not IsServer() then return end
    if self:GetParent():HasModifier("modifier_ogre_magi_cosmic_head") then
        self:GetParent():SetBodygroupByName("mount", 1)
        self:GetParent():SetBodygroupByName("heads", 1)
        if self:GetParent().items_data_custom ~= nil and self:GetParent().items_data_custom["head"] ~= nil then
            self:GetParent().items_data_custom["head"]:SetOriginalModel("models/items/ogre_magi/ogre_cosmic/ogre_cosmic_head_arcana_refit.vmdl")
            self:GetParent().items_data_custom["head"]:SetModel("models/items/ogre_magi/ogre_cosmic/ogre_cosmic_head_arcana_refit.vmdl")
            self:GetParent().items_data_custom["head"]:SetBodygroupByName("arcana", 2)
        end
        if self:GetParent().other_model_backup ~= nil and self:GetParent().other_model_backup["head"] ~= nil then
            self:GetParent().other_model_backup["head"]:SetOriginalModel("models/items/ogre_magi/ogre_cosmic/ogre_cosmic_head_arcana_refit.vmdl")
            self:GetParent().other_model_backup["head"]:SetModel("models/items/ogre_magi/ogre_cosmic/ogre_cosmic_head_arcana_refit.vmdl")
            self:GetParent().other_model_backup["head"]:SetBodygroupByName("arcana", 2)
        end
    end
end

function modifier_ogre_magi_arcana_custom_2:OnDestroy()
    if not IsServer() then return end
    self:GetParent():SetBodygroupByName("mount", 0)
    self:GetParent():SetBodygroupByName("heads", 0)
    if self:GetParent().items_data_custom ~= nil and self:GetParent().items_data_custom["head"] ~= nil then
        if self:GetParent():HasModifier("modifier_ogre_magi_cosmic_head") then
            self:GetParent().items_data_custom["head"]:SetOriginalModel("models/items/ogre_magi/ogre_cosmic/ogre_cosmic_head.vmdl")
            self:GetParent().items_data_custom["head"]:SetModel("models/items/ogre_magi/ogre_cosmic/ogre_cosmic_head.vmdl")
            self:GetParent().items_data_custom["head"]:SetBodygroupByName("arcana", 0)
        end
    end
    if self:GetParent().other_model_backup ~= nil and self:GetParent().other_model_backup["head"] ~= nil then
        if self:GetParent():HasModifier("modifier_ogre_magi_cosmic_head") then
            self:GetParent().other_model_backup["head"]:SetOriginalModel("models/items/ogre_magi/ogre_cosmic/ogre_cosmic_head.vmdl")
            self:GetParent().other_model_backup["head"]:SetModel("models/items/ogre_magi/ogre_cosmic/ogre_cosmic_head.vmdl")
            self:GetParent().other_model_backup["head"]:SetBodygroupByName("arcana", 0)
        end
    end
end