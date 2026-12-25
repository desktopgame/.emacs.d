;;; early-init.el --- before the first frame  -*- lexical-binding: t; -*-

;;; Commentary:

;; Frame-level defaults that take effect earlier and cheaper than
;; doing the same from init.el.

;;; Code:

(add-to-list 'default-frame-alist '(fullscreen . maximized))

(provide 'early-init)
;;; early-init.el ends here
