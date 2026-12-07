;;; -*- lexical-binding: t; -*-

;; Dynamic directory environments
(use-package envrc
  :ensure t
  :hook (after-init . envrc-global-mode))

(provide 'init-direnv)
