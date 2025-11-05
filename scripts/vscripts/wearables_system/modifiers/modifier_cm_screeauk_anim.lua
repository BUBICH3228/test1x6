modifier_cm_screeauk_anim = class({})
function modifier_cm_screeauk_anim:IsHidden() return true end
function modifier_cm_screeauk_anim:IsPurgable() return false end
function modifier_cm_screeauk_anim:IsPurgeException() return false end
function modifier_cm_screeauk_anim:RemoveOnDeath() return false end
function modifier_cm_screeauk_anim:DeclareFunctions()
    return
    {
        MODIFIER_PROPERTY_TRANSLATE_ACTIVITY_MODIFIERS, 
    }
end

function modifier_cm_screeauk_anim:GetActivityTranslationModifiers()
    return "screeauk"
end