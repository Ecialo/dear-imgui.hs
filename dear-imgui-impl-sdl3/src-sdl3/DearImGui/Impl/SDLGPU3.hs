{- | "DearImGui.Raw.Impl.SDLGPU3" over the @sdl3@ package's GPU handles. Pair
it with "DearImGui.Impl.SDL3": the platform backend is initialised with
'DearImGui.Impl.SDL3.initForSDLGPU'.
-}
module DearImGui.Impl.SDLGPU3
  ( init
  , newFrame
  , prepareDrawData
  , renderDrawData
  , shutdown
  , Raw.createDeviceObjects
  , Raw.destroyDeviceObjects
  ) where

import Prelude hiding (init)

import Foreign.Marshal.Utils (toBool)
import Foreign.Ptr (Ptr, castPtr, nullPtr)

import SDL3
  ( SDLGPUCommandBuffer (SDLGPUCommandBuffer)
  , SDLGPUDevice (SDLGPUDevice)
  , SDLGPUGraphicsPipeline (SDLGPUGraphicsPipeline)
  , SDLGPURenderPass (SDLGPURenderPass)
  , SDLGPUSampleCount (SDLGPUSampleCount)
  , SDLGPUTextureFormat (SDLGPUTextureFormat)
  )

import DearImGui.Raw.ImDrawData (ImDrawData)
import DearImGui.Raw.Impl.SDLGPU3 qualified as Raw

{- | Initialise the backend for a device.

The colour target format is the format of every render pass 'renderDrawData'
records into (a swapchain's format when drawing to the screen).
-}
init :: SDLGPUDevice -> SDLGPUTextureFormat -> SDLGPUSampleCount -> IO Bool
init (SDLGPUDevice device) (SDLGPUTextureFormat format) (SDLGPUSampleCount samples) =
  toBool <$> Raw.init (castPtr device) format samples

newFrame :: IO ()
newFrame = Raw.newFrame

-- | Upload the frame's vertex and index buffers through a copy pass on the
-- command buffer, before any render pass is opened on it.
prepareDrawData :: Ptr ImDrawData -> SDLGPUCommandBuffer -> IO ()
prepareDrawData drawData (SDLGPUCommandBuffer commandBuffer) =
  Raw.prepareDrawData drawData (castPtr commandBuffer)

-- | Record the frame's draws into an open render pass. 'Nothing' binds the
-- backend's own pipeline; a given pipeline stands in for it, e.g. to match
-- the pass's target.
renderDrawData
  :: Ptr ImDrawData
  -> SDLGPUCommandBuffer
  -> SDLGPURenderPass
  -> Maybe SDLGPUGraphicsPipeline
  -> IO ()
renderDrawData drawData (SDLGPUCommandBuffer commandBuffer) (SDLGPURenderPass renderPass) pipeline =
  Raw.renderDrawData
    drawData
    (castPtr commandBuffer)
    (castPtr renderPass)
    (maybe nullPtr (\(SDLGPUGraphicsPipeline p) -> castPtr p) pipeline)

shutdown :: IO ()
shutdown = Raw.shutdown
