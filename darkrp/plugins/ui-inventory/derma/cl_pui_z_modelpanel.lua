-- @CreateCharacter.Model

local CreateCharacterModelPanel = {}
local ANIMATION_DURATION = 1
local OVERLAY_HEIGHT = 500  -- Height of the overlay band at transition edge
local Sequences = {
    "pose_standing_02",
    "pose_standing_01",
    -- "pose_standing_04",
    "idle_all_scared",
    "idle_all_01",
}

function CreateCharacterModelPanel:Init()
    self:SetFOV(9)
    self._nSequence = 1
    self._nAnimationStart = 0

    -- Set up lighting
    self:SetDirectionalLight(BOX_TOP, (Color(71, 172, 255):ToVector() * 1):ToColor())
    self:SetDirectionalLight(BOX_BACK, (Color(0, 0, 0):ToVector() * 1):ToColor())
    self:SetDirectionalLight(BOX_LEFT, (Color(52, 124, 184):ToVector() * 1):ToColor())
    self:SetDirectionalLight(BOX_BOTTOM, (Color(93, 57, 151):ToVector() * 1):ToColor())
    self:SetDirectionalLight(BOX_RIGHT, (Color(44, 104, 71):ToVector() * 1):ToColor())
    self:SetDirectionalLight(BOX_FRONT, (Color(255, 255, 255):ToVector() * 1):ToColor())
end

function CreateCharacterModelPanel:DoClick()
    self._nSequence = self._nSequence + 1
    if self._nSequence > #Sequences then
        self._nSequence = 1
    end
end

function CreateCharacterModelPanel:DrawModel()
    local eEntity = self.Entity

    render.SetStencilWriteMask(0xFF)
    render.SetStencilTestMask(0xFF)
    render.ClearStencil()

    render.SetStencilEnable(true)

    -- Calculate animation progress
    local nAnimationProgress = math.ease.OutQuad(math.Clamp((CurTime() - self._nAnimationStart) / ANIMATION_DURATION, 0, 1))
    -- Adjust Y position to start above screen and end below it
    local nY = (0 - OVERLAY_HEIGHT) + ((ScrH() + OVERLAY_HEIGHT * 2) * nAnimationProgress)

    if self:GetParent()._bCreated then
        self:SetDirectionalLight(BOX_FRONT, (PUI.WHITE:ToVector() * (1 - self:GetParent()._nCreateAnimationProgress)):ToColor())
    else
        self:SetDirectionalLight(BOX_FRONT, (PUI.WHITE:ToVector() * 1):ToColor())
    end

    -- Step 0: Write the outer mask to bit 4
    render.SetStencilCompareFunction(STENCIL_ALWAYS)
    render.SetStencilPassOperation(STENCIL_REPLACE)
    render.SetStencilFailOperation(STENCIL_KEEP)
    render.SetStencilReferenceValue(4)
    render.SetStencilWriteMask(4)

    render.OverrideColorWriteEnable(true, false)
    cam.Start2D()
        if self._bDisplayed then
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawRect(0, nY, self:GetWide(), ScrH() - nY)
        else
            if self._bDeleteNonOverlay then
                surface.SetDrawColor(255, 255, 255, 255)
                surface.DrawRect(0, nY - OVERLAY_HEIGHT, self:GetWide(), nY)
            else
                surface.SetDrawColor(255, 255, 255, 255)
                surface.DrawRect(0, 0, self:GetWide(), nY)
            end
        end
    cam.End2D()
    render.OverrideColorWriteEnable(false)

    -- Step 1: Draw model where mask exists
    render.SetStencilCompareFunction(STENCIL_EQUAL)
    render.SetStencilPassOperation(STENCIL_REPLACE)
    render.SetStencilReferenceValue(5)
    render.SetStencilWriteMask(1)
    render.SetStencilTestMask(4)

    -- if ( ( not self:GetParent()._bCreated ) or not self:GetDisplayed() ) or not self._bKeepAlive then
        -- eEntity:SetupBones()
    eEntity:DrawModel()
    -- end

    render.SetStencilCompareFunction(STENCIL_LESSEQUAL)
    render.SetStencilPassOperation(STENCIL_KEEP)
    render.SetStencilReferenceValue(1)  -- Changed to 1 to match where model was drawn
    render.SetStencilTestMask(1)  -- Changed to 1 to only test for model's bit

    cam.Start2D()
        -- Step 1.5: Ligten up the model a bit
        render.SetStencilCompareFunction(STENCIL_EQUAL)
        render.SetStencilPassOperation(STENCIL_KEEP)
        render.SetStencilReferenceValue(5)
        render.SetStencilTestMask(5)

        PUI.StartOverlay()
            surface.SetDrawColor(self.overlayColor or Color(238, 191, 170))
            surface.DrawRect(0, 0, self:GetWide(), self:GetTall())
        PUI.EndOverlay()

        -- Step 2: Write sliding rectangle to bit 2 where bits 4 and 1 exist
        render.SetStencilCompareFunction(STENCIL_EQUAL)
        render.SetStencilPassOperation(STENCIL_REPLACE)
        render.SetStencilReferenceValue(7)
        render.SetStencilWriteMask(2)
        render.SetStencilTestMask(5)

        if self._bDisplayed then
            -- surface.SetDrawColor(255, 255, 255, 255)
            -- surface.DrawRect(0, nY - OVERLAY_HEIGHT/2, self:GetWide(), OVERLAY_HEIGHT)
        else
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawRect(0, nY - OVERLAY_HEIGHT, self:GetWide(), OVERLAY_HEIGHT)
        end

        -- Step 3: Draw overlay where all bits exist
        render.SetStencilCompareFunction( STENCIL_EQUAL )
        render.SetStencilPassOperation( STENCIL_KEEP )
        render.SetStencilReferenceValue(7)
        render.SetStencilTestMask(7)

        -- local oOverlayMaterial = MAT_OVERLAY
        -- local nX, nY_screen = self:LocalToScreen(0, 0)

        -- surface.SetMaterial(oOverlayMaterial)
        -- surface.SetDrawColor(255, 255, 255, 255)
        -- surface.DrawTexturedRectUV(
        --     0, 0,
        --     self:GetWide(),
        --     self:GetTall(),
        --     nX / oOverlayMaterial:Width(),
        --     nY_screen / oOverlayMaterial:Height(),
        --     (nX + self:GetWide()) / oOverlayMaterial:Width(),
        --     (nY_screen + self:GetTall()) / oOverlayMaterial:Height()
        -- )
    cam.End2D()

    -- Step 4: Draw wireframe in the transition band
    render.SetStencilCompareFunction( STENCIL_EQUAL )
    render.SetStencilPassOperation( STENCIL_KEEP )
    render.SetStencilReferenceValue(7)
    render.SetStencilTestMask(7)

    render.SetBlend(0.1)
    eEntity:SetMaterial("models/wireframe")
    eEntity:DrawModel()
    eEntity:SetMaterial("")
    render.SetBlend(1)

    render.SetStencilEnable(false)
    render.SetBlend(1)
end

function CreateCharacterModelPanel:SetDisplayed(bDisplayed, bIgnoreAnimation)
    self._bDisplayed = bDisplayed

    if not bIgnoreAnimation then
        self._nAnimationStart = CurTime()
    end
end

function CreateCharacterModelPanel:LayoutEntity( eEntity )
    if not self.sequence then
        if self:GetParent()._bCreated then
            eEntity:SetSequence( eEntity:LookupSequence( "pose_standing_04" ) )
        else
            eEntity:SetSequence( eEntity:LookupSequence( Sequences[ self._nSequence ] ) )
        end
    else
        eEntity:SetSequence(eEntity:LookupSequence(self.sequence))
    end

    if not self.Entity:LookupBone( "ValveBiped.Bip01_Head1" ) then return end
    if not self.Entity:LookupBone( "ValveBiped.Bip01_Spine" ) then return end

    if not self.SpecialPos then
        local vHeadPos = self.Entity:GetBonePosition( self.Entity:LookupBone( "ValveBiped.Bip01_Head1" ) )
        local vSpinePos = self.Entity:GetBonePosition( self.Entity:LookupBone( "ValveBiped.Bip01_Spine" ) )
        self:SetLookAt( vSpinePos - Vector( 0, 0, -8 ) )
        self:SetCamPos( vSpinePos - Vector( -90 * 4, -50 * 4, 0 ) )
        self.Entity:SetEyeTarget( vHeadPos + Vector( 16, 1, 0 ) )
    else
        self:SetLookAt( self.SpecialPos.lookat )
        self:SetCamPos( self.SpecialPos.pos )
    end
end

function CreateCharacterModelPanel:Think()

end

function CreateCharacterModelPanel:GetDisplayed()
    return self._bDisplayed
end

vgui.Register( "Palomino.CreateCharacter.Model", CreateCharacterModelPanel, "DModelPanel" )