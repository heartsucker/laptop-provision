import XMonad
import XMonad.Hooks.ManageDocks

main = do
        xmonad $ defaultConfig
                { manageHook = manageDocks <+> manageHook defaultConfig
                , layoutHook = avoidStruts $ layoutHook defaultConfig
                }
