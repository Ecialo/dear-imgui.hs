{-# LANGUAGE CApiFFI #-}

-- | Raw bindings to the SDL3 platform backend (@imgui_impl_sdl3@) over
-- C-level handles. "DearImGui.Impl.SDL3" layers the @sdl3@ package's window
-- and event types over this module.
module DearImGui.Raw.Impl.SDL3
  ( SDL_Event
  , SDL_Renderer
  , SDL_Window
  , initForD3D
  , initForMetal
  , initForOpenGL
  , initForOther
  , initForSDLGPU
  , initForSDLRenderer
  , initForVulkan
  , newFrame
  , processEvent
  , shutdown
  ) where

import Foreign.C.Types (CBool (..))
import Foreign.Ptr (Ptr)


-- structs (opaque)

-- | @SDL_Window@: an opaque handle at this level.
data SDL_Window

-- | @SDL_Renderer@: an opaque handle at this level.
data SDL_Renderer

-- | @SDL_Event@: an opaque handle at this level.
data SDL_Event

-- functions

-- C: bool ImGui_ImplSDL3_InitForD3D(SDL_Window* window)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_InitForD3D"
  initForD3D
    :: Ptr SDL_Window -- ^ window
    -> IO CBool

-- C: bool ImGui_ImplSDL3_InitForMetal(SDL_Window* window)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_InitForMetal"
  initForMetal
    :: Ptr SDL_Window -- ^ window
    -> IO CBool

-- C: bool ImGui_ImplSDL3_InitForOpenGL(SDL_Window* window, void* sdl_gl_context)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_InitForOpenGL"
  initForOpenGL
    :: Ptr SDL_Window -- ^ window
    -> Ptr () -- ^ sdl_gl_context
    -> IO CBool

-- C: bool ImGui_ImplSDL3_InitForOther(SDL_Window* window)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_InitForOther"
  initForOther
    :: Ptr SDL_Window -- ^ window
    -> IO CBool

-- C: bool ImGui_ImplSDL3_InitForSDLGPU(SDL_Window* window)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_InitForSDLGPU"
  initForSDLGPU
    :: Ptr SDL_Window -- ^ window
    -> IO CBool

-- C: bool ImGui_ImplSDL3_InitForSDLRenderer(SDL_Window* window, SDL_Renderer* renderer)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_InitForSDLRenderer"
  initForSDLRenderer
    :: Ptr SDL_Window -- ^ window
    -> Ptr SDL_Renderer -- ^ renderer
    -> IO CBool

-- C: bool ImGui_ImplSDL3_InitForVulkan(SDL_Window* window)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_InitForVulkan"
  initForVulkan
    :: Ptr SDL_Window -- ^ window
    -> IO CBool

-- C: void ImGui_ImplSDL3_NewFrame()
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_NewFrame"
  newFrame :: IO ()

-- C: bool ImGui_ImplSDL3_ProcessEvent(const SDL_Event* event)
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_ProcessEvent"
  processEvent
    :: Ptr SDL_Event -- ^ event
    -> IO CBool

-- C: void ImGui_ImplSDL3_Shutdown()
foreign import capi unsafe "dear_imgui_impl_sdl3.h cImGui_ImplSDL3_Shutdown"
  shutdown :: IO ()
