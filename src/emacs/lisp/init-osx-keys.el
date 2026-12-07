;;; -*- lexical-binding: t; -*-

;; Bind modifier keys to same ones as a Linux/Windows keyboard
(when (eq system-type 'darwin)
  (setq mac-command-modifier 'meta
	mac-option-modifier 'super))

(provide 'init-osx-keys)
