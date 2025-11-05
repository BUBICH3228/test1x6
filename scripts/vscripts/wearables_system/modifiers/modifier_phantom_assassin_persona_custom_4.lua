modifier_phantom_assassin_persona_custom_4 = class({})
function modifier_phantom_assassin_persona_custom_4:IsHidden() return true end
function modifier_phantom_assassin_persona_custom_4:IsPurgable() return false end
function modifier_phantom_assassin_persona_custom_4:IsPurgeException() return false end
function modifier_phantom_assassin_persona_custom_4:RemoveOnDeath() return false end

function modifier_phantom_assassin_persona_custom_4:OnCreated()
    if not IsServer() then return end
    self.original_size = self:GetParent():GetModelScale()
    self.item_scale = 0.950000
    local items = 
    {
        "models/items/phantom_assassin/veilstrider_armor/veilstrider_armor.vmdl",
        "models/items/phantom_assassin/veilstrider_head/veilstrider_head.vmdl",
        "models/items/phantom_assassin/veilstrider_legs/veilstrider_legs.vmdl",
        "models/items/phantom_assassin/veilstrider_weapon/veilstrider_weapon.vmdl",
    }
    self.items = {}
    for _, item_model in pairs(items) do
        local item = wearables_system:CreateWearable(self:GetParent(), item_model)
        if item_model == "models/items/phantom_assassin/veilstrider_weapon/veilstrider_weapon.vmdl" then
            local particle = ParticleManager:CreateParticle("particles/econ/items/phantom_assassin_persona/veilstrider/veilstrider_weapon_ambient.vpcf", PATTACH_ABSORIGIN_FOLLOW, item)
            self:AddParticle(particle, false, false, -1, false, false)
        end
        table.insert(self.items, item)
    end
    local modifier_hero_donate_hex_checking = self:GetParent():FindModifierByName("modifier_hero_donate_hex_checking")
    if modifier_hero_donate_hex_checking then
        modifier_hero_donate_hex_checking:UpdatePlayerItems()
    end
end

function modifier_phantom_assassin_persona_custom_4:OnIntervalThink()
    if not IsServer() then return end
    if self:GetParent():GetModelScale() ~= self.item_scale then
        self:GetParent():SetModelScale(self.item_scale)
    end
end

function modifier_phantom_assassin_persona_custom_4:OnDestroy()
    if not IsServer() then return end
    for _, item in pairs(self.items) do
        if item and not item:IsNull() then
            item:AddEffects(EF_NODRAW)
            item:Destroy()
        end
    end
    local modifier_hero_donate_hex_checking = self:GetParent():FindModifierByName("modifier_hero_donate_hex_checking")
    if modifier_hero_donate_hex_checking then
        modifier_hero_donate_hex_checking:UpdatePlayerItems()
    end
end

function modifier_phantom_assassin_persona_custom_4:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ATTACK_SOUND
    }
end

function modifier_phantom_assassin_persona_custom_4:GetAttackSound()
    return "Hero_PhantomAssassin.Attack.Persona"
end