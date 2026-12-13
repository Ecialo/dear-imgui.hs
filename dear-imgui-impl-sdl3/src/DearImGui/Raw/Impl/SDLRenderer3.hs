{-# LANGUAGE CApiFFI #-}

-- | Raw bindings to the SDL_Renderer backend (@imgui_impl_sdlrenderer3@)
-- over C-level handles. "DearImGui.Impl.SDLRenderer3" layers the @sdl3@
-- package's renderer type over this module.
module DearImGui.Raw.Impl.SDLRenderer3
  ( SDL_Renderer
  , init
  , newFrame
  , renderDrawData
  , shutdown
  ) where

import Prelude hiding (init)

import Foreign.C.Types (CBool (..))
import Foreign.Ptr (Ptr)

import DearImGui.Raw.ImDrawData (ImDrawData)


-- structs (opaque)

-- | @SDL_Renderer@: an opaque handle at this level.
data SDL_Renderer

-- functions

-- C: bool ImGui_ImplSDLRenderer3_Init(SDL_Renderer* renderer)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLRenderer3_Init"
  init
    :: Ptr SDL_Renderer -- ^ renderer
    -> IO CBool

-- C: void ImGui_ImplSDLRenderer3_NewFrame()
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLRenderer3_NewFrame"
  newFrame :: IO ()

-- C: void ImGui_ImplSDLRenderer3_RenderDrawData(ImDrawData* draw_data, SDL_Renderer* renderer)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLRenderer3_RenderDrawData"
  renderDrawData
    :: Ptr ImDrawData -- ^ draw_data
    -> Ptr SDL_Renderer -- ^ renderer
    -> IO ()

-- C: void ImGui_ImplSDLRenderer3_Shutdown()
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDLRenderer3_Shutdown"
  shutdown :: IO ()
