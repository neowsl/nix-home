;;; -*- lexical-binding: t; -*-

;; Wow so many colours
(use-package rainbow-delimiters
  :ensure t
  :hook (prog-mode . rainbow-delimiters-mode))

;; Relative line numbers, absolute in insert state
(setopt display-line-numbers-type 'relative)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

(defun my/line-numbers-absolute ()
  (when display-line-numbers (setq-local display-line-numbers t)))
(defun my/line-numbers-relative ()
  (when display-line-numbers (setq-local display-line-numbers 'relative)))

(add-hook 'evil-insert-state-entry-hook #'my/line-numbers-absolute)
(add-hook 'evil-insert-state-exit-hook #'my/line-numbers-relative)

;; No more long lines
(setopt fill-column 80)
(add-hook 'prog-mode-hook #'display-fill-column-indicator-mode)

;; Auto-close brackets and quotes
(electric-pair-mode)

;; Refresh if file changes on disk
(global-auto-revert-mode)

;; Too lazy to type yes/no
(setopt use-short-answers t)

;; Trim whitespace
(use-package ws-butler
  :ensure t
  :hook (prog-mode . ws-butler-mode))

;; Highlight stuff that never gets done
(use-package hl-todo
  :ensure t
  :config
  (global-hl-todo-mode))

(provide 'init-editing-utils)
