;;; -*- lexical-binding: t; -*-

;; Show completion candidates as a vertical list
(use-package vertico
  :ensure t
  :config
  (vertico-mode))

;; Fuzzy-find words
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic)))

;; Adds notes beside each candidate
(use-package marginalia
  :ensure t
  :config
  (marginalia-mode))

;; Better versions of built-in commands
(use-package consult
  :ensure t
  :bind
  ([remap switch-to-buffer] . consult-buffer)
  :general
  (my/leader
    "," #'consult-buffer
    "/" #'consult-ripgrep))

;; Mini icons next to candidates
(use-package nerd-icons-completion
  :ensure t
  :after marginalia
  :config
  (nerd-icons-completion-mode)
  (add-hook 'marginalia-mode-hook #'nerd-icons-completion-marginalia-setup))

(provide 'init-minibuffer)
