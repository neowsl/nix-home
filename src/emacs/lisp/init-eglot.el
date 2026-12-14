;;; -*- lexical-binding: t; -*-

;; Language servers
(use-package eglot
  :hook ((bash-ts-mode
	  c-ts-mode
	  c++-ts-mode
	  go-ts-mode
	  java-ts-mode
	  lua-ts-mode
	  python-ts-mode
	  rust-ts-mode
	  typescript-ts-mode
	  tsx-ts-mode
	  yaml-ts-mode
	  zig-ts-mode)
	 . eglot-ensure)
  :general
  (my/leader
    "c a" #'eglot-code-actions
    "c r" #'eglot-rename))

;; Floating documentation box
(use-package eldoc-box
  :ensure t
  :after eglot
  :config
  (evil-define-key 'normal eglot-mode-map "K" #'eldoc-box-help-at-point))

(provide 'init-eglot)
