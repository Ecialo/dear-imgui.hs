{- | "DearImGui.Raw.Impl.SDLRenderer3" over the @sdl3@ package's
'SDL3.SDLRenderer'. Pair it with "DearImGui.Impl.SDL3": the platform backend
is initialised with 'DearImGui.Impl.SDL3.initForSDLRenderer'.
-}
module DearImGui.Impl.SDLRenderer3
  ( init
  , newFrame
  , renderDrawData
  , shutdown
  ) where

import Prelude hiding (init)

import Foreign.Marshal.Utils (toBool)
import Foreign.Ptr (Ptr, castPtr)

import SDL3 (SDLRenderer (SDLRenderer))

import DearImGui.Raw.ImDrawData (ImDrawData)
import DearImGui.Raw.Impl.SDLRenderer3 qualified as Raw

-- | Initialise the backend for the renderer the platform backend was
-- initialised with.
init :: SDLRenderer -> IO Bool
init (SDLRenderer renderer) = toBool <$> Raw.init (castPtr renderer)

newFrame :: IO ()
newFrame = Raw.newFrame

-- | Record the frame's draws into the renderer, after 'newFrame' and
-- @ImGui.Render@.
renderDrawData :: Ptr ImDrawData -> SDLRenderer -> IO ()
renderDrawData drawData (SDLRenderer renderer) =
  Raw.renderDrawData drawData (castPtr renderer)

shutdown :: IO ()
shutdown = Raw.shutdown
