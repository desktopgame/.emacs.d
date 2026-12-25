;;; my-gui.el --- graphical interface -*- lexical-binding: t; -*-

(require 'my-packages)

(when (display-graphic-p)
  (use-package neotree
    :ensure t
    :bind ("<f8>" . neotree-toggle)
    :custom
    (neo-theme 'classic)
    (neo-window-position 'left)
    (neo-window-width 30)
    (neo-window-fixed-size nil)
    (neo-toggle-window-keep-p t)
    (neo-smart-open t)
    :hook
    (window-setup . neotree-show)))

(when (display-graphic-p)
  (setq inhibit-startup-screen t)
  (global-tab-line-mode 1))

(provide 'my-gui)
