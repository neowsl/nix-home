;;; -*- lexical-binding: t; -*-

;; Learning about Elisp
(use-package helpful
  :ensure t
  :bind
  ([remap describe-function] . helpful-callable)
  ([remap describe-variable] . helpful-variable)
  ([remap describe-key]      . helpful-key)
  ([remap describe-command]  . helpful-command)
  ([remap describe-symbol]   . helpful-symbol))

(evil-define-key 'normal emacs-lisp-mode-map "K" #'helpful-at-point)

(provide 'init-lisp)
