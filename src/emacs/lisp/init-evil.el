;;; -*- lexical-binding: t; -*-

;; vi keybindings
(use-package evil
  :ensure t
  :init
  (setq evil-want-keybinding nil
	evil-undo-system 'undo-redo
	evil-want-Y-yank-to-eol t
	evil-split-window-below t
	evil-vsplit-window-right t)
  :config
  (evil-mode 1)
  (evil-define-key '(normal visual motion) 'global
    "j" #'evil-next-visual-line
    "k" #'evil-previous-visual-line))

;; Better default keybindings for Evil
(use-package evil-collection
  :ensure t
  :after evil
  :config
  (evil-collection-init))

;; More convenient way to define keybinds
(use-package general
  :ensure t
  :config
  (general-create-definer my/leader
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC")
  (general-create-definer my/localleader
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC m")
  (my/leader
    "h" '(:keymap help-map :wk "help")
    "w" '(:keymap evil-window-map :wk "window")

    "p" '(:keymap project-prefix-map :wk "project")

    "c" '(:ignore t :wk "code")

    "." #'find-file
    "SPC" #'project-find-file))

;; Helps find and displays info about keybindings
(use-package which-key
  :config
  (which-key-mode))

;; gc to comment
(use-package evil-nerd-commenter
  :ensure t
  :after evil
  :config
  (evil-define-key '(normal visual) 'global "gc" #'evilnc-comment-operator))

;; Multiple cursors
(use-package evil-mc
  :ensure t
  :after evil
  :config
  (global-evil-mc-mode))

;; Visual undo tree
(use-package vundo
  :ensure t
  :general
  (my/leader "s u" #'vundo))

;; Persist undo tree between sessions
(use-package undo-fu-session
  :ensure t
  :custom
  (undo-fu-session-incompatible-files '("/COMMIT_EDITMSG\\'" "/git-rebase-todo\\'"))
  :config
  (undo-fu-session-global-mode))

(provide 'init-evil)
