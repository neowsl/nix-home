;;; -*- lexical-binding: t; -*-

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(setq inhibit-startup-screen t)
(setq initial-scratch-message nil)

(add-to-list 'default-frame-alist '(alpha-background . 95))

(provide 'init-gui-frames)
