;;; my-lang-c.el --- C/C++ development -*- lexical-binding: t; -*-

;;; Code:

(require 'my-packages)

;; LSP (clangd)
(use-package cc-mode
  :ensure nil
  :hook
  ((c-mode . eglot-ensure)
   (c++-mode . eglot-ensure)))

;; Formatting (clang-format)
(use-package apheleia
  :ensure t
  :config
  (setf (alist-get 'c-mode apheleia-mode-alist)
        '(clang-format))
  (setf (alist-get 'c++-mode apheleia-mode-alist)
        '(clang-format))
  :hook
  ((c-mode . apheleia-mode)
   (c++-mode . apheleia-mode)))

(provide 'my-lang-c)
;;; my-lang-c.el ends here
