{-# LANGUAGE CApiFFI #-}

-- | Raw bindings to the SDL GPU backend (@imgui_impl_sdlgpu3@) over
-- C-level handles. "DearImGui.Impl.SDLGPU3" layers the @sdl3@ package's GPU
-- types over this module.
--
-- The backend splits a frame in two: 'prepareDrawData' uploads the frame's
-- vertex and index buffers through a copy pass on the given command buffer,
-- before any render pass is opened; 'renderDrawData' records the draws into
-- an open render pass, whose colour target must have the format passed to
-- 'init'.
module DearImGui.Raw.Impl.SDLGPU3
  ( SDL_GPUCommandBuffer
  , SDL_GPUDevice
  , SDL_GPUGraphicsPipeline
  , SDL_GPURenderPass
  , createDeviceObjects
  , destroyDeviceObjects
  , init
  , newFrame
  , prepareDrawData
  , renderDrawData
  , shutdown
  ) where

import Prelude hiding (init)

import Foreign.C.Types (CBool (..), CInt (..))
import Foreign.Ptr (Ptr)

import DearImGui.Raw.ImDrawData (ImDrawData)


-- structs (opaque)

-- | @SDL_GPUDevice@: an opaque handle at this level.
data SDL_GPUDevice

-- | @SDL_GPUCommandBuffer@: an opaque handle at this level.
data SDL_GPUCommandBuffer

-- | @SDL_GPURenderPass@: an opaque handle at this level.
data SDL_GPURenderPass

-- | @SDL_GPUGraphicsPipeline@: an opaque handle at this level.
data SDL_GPUGraphicsPipeline

-- functions

-- C: bool ImGui_ImplSDLGPU3_Init(const ImGui_ImplSDLGPU3_InitInfo* info)
-- The wrapper takes the three integration-relevant members of the init info.
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLGPU3_Init"
  init
    :: Ptr SDL_GPUDevice -- ^ device
    -> CInt -- ^ color_target_format
    -> CInt -- ^ msaa_samples
    -> IO CBool

-- C: void ImGui_ImplSDLGPU3_Shutdown()
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLGPU3_Shutdown"
  shutdown :: IO ()

-- C: void ImGui_ImplSDLGPU3_NewFrame()
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLGPU3_NewFrame"
  newFrame :: IO ()

-- C: void ImGui_ImplSDLGPU3_PrepareDrawData(ImDrawData* draw_data, SDL_GPUCommandBuffer* command_buffer)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLGPU3_PrepareDrawData"
  prepareDrawData
    :: Ptr ImDrawData -- ^ draw_data
    -> Ptr SDL_GPUCommandBuffer -- ^ command_buffer
    -> IO ()

-- C: void ImGui_ImplSDLGPU3_RenderDrawData(ImDrawData* draw_data, SDL_GPUCommandBuffer* command_buffer, SDL_GPURenderPass* render_pass, SDL_GPUGraphicsPipeline* pipeline)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLGPU3_RenderDrawData"
  renderDrawData
    :: Ptr ImDrawData -- ^ draw_data
    -> Ptr SDL_GPUCommandBuffer -- ^ command_buffer
    -> Ptr SDL_GPURenderPass -- ^ render_pass
    -> Ptr SDL_GPUGraphicsPipeline -- ^ pipeline
    -> IO ()

-- C: void ImGui_ImplSDLGPU3_CreateDeviceObjects()
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLGPU3_CreateDeviceObjects"
  createDeviceObjects :: IO ()

-- C: void ImGui_ImplSDLGPU3_DestroyDeviceObjects()
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLGPU3_DestroyDeviceObjects"
  destroyDeviceObjects :: IO ()
