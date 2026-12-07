;;; -*- lexical-binding: t; -*-

;; Completion engine
(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)
  (corfu-popupinfo-delay '(0.5 . 0.2))
  :config
  (global-corfu-mode)
  (corfu-popupinfo-mode)
  (evil-define-key 'insert corfu-map (kbd "C-k") #'corfu-insert)
  (keymap-unset corfu-map "RET" t)
  (keymap-unset corfu-map "<return>" t)
  (keymap-unset corfu-map "TAB" t)
  (keymap-unset corfu-map "<tab>" t))

;; Cool icons in Corfu popups
(use-package nerd-icons-corfu
  :ensure t
  :after corfu
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(provide 'init-corfu)
