{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE PatternSynonyms #-}

{- | "DearImGui.Raw.Impl.SDL3" over the @sdl3@ package's window and event
types. 'pollEvent' and 'pollEvents' stand in for @sdl3@'s own event polling:
each event reaches Dear ImGui before it is decoded.
-}
module DearImGui.Impl.SDL3
  ( windowPtr
  , initForD3D
  , initForMetal
  , initForOther
  , initForSDLGPU
  , initForSDLRenderer
  , initForVulkan
  , processEvent
  , pollEvent
  , pollEvents
  , Raw.newFrame
  , Raw.shutdown
  ) where

import Control.Monad (void, when)
import Foreign.Marshal.Alloc (alloca)
import Foreign.Marshal.Utils (toBool)
import Foreign.Ptr (Ptr, castPtr)

import SDL3 (SDLRenderer (SDLRenderer), SDLWindow (SDLWindow))
import SDL3.Events
  ( SDLEvent
  , sdlPeepEventsRaw
  , sdlPumpEvents
  , sdlPollEvent
  , pattern SDL_EVENT_FIRST
  , pattern SDL_EVENT_LAST
  , pattern SDL_PEEKEVENT
  )

import DearImGui.Raw.Impl.SDL3 (SDL_Renderer, SDL_Window)
import DearImGui.Raw.Impl.SDL3 qualified as Raw

-- | The raw window handle behind a 'SDLWindow'.
windowPtr :: SDLWindow -> Ptr SDL_Window
windowPtr (SDLWindow window) = castPtr window

rendererPtr :: SDLRenderer -> Ptr SDL_Renderer
rendererPtr (SDLRenderer renderer) = castPtr renderer

initForD3D :: SDLWindow -> IO Bool
initForD3D window = toBool <$> Raw.initForD3D (windowPtr window)

initForMetal :: SDLWindow -> IO Bool
initForMetal window = toBool <$> Raw.initForMetal (windowPtr window)

initForOther :: SDLWindow -> IO Bool
initForOther window = toBool <$> Raw.initForOther (windowPtr window)

initForSDLGPU :: SDLWindow -> IO Bool
initForSDLGPU window = toBool <$> Raw.initForSDLGPU (windowPtr window)

initForSDLRenderer :: SDLWindow -> SDLRenderer -> IO Bool
initForSDLRenderer window renderer =
  toBool <$> Raw.initForSDLRenderer (windowPtr window) (rendererPtr renderer)

initForVulkan :: SDLWindow -> IO Bool
initForVulkan window = toBool <$> Raw.initForVulkan (windowPtr window)

-- | Forward one raw @SDL_Event@ to Dear ImGui; 'True' when the backend
-- consumed it.
processEvent :: Ptr SDLEvent -> IO Bool
processEvent event = toBool <$> Raw.processEvent (castPtr event)

-- | 'SDL3.Events.sdlPollEvent', with every polled event forwarded to Dear
-- ImGui first.
pollEvent :: IO (Maybe SDLEvent)
pollEvent = alloca pollEventInto

-- | Drain the event queue like 'pollEvent'.
pollEvents :: IO [SDLEvent]
pollEvents = alloca drain
  where
    drain event =
      pollEventInto event >>= \case
        Nothing -> pure []
        Just polled -> (polled :) <$> drain event

pollEventInto :: Ptr SDLEvent -> IO (Maybe SDLEvent)
pollEventInto event = do
  sdlPumpEvents
  -- Peek the next event without removing it, so ImGui sees it before the
  -- poll takes it away.
  pending <- sdlPeepEventsRaw event 1 SDL_PEEKEVENT SDL_EVENT_FIRST SDL_EVENT_LAST
  when (pending > 0) $ void (processEvent event)
  sdlPollEvent
