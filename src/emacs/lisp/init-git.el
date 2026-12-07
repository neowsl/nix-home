;;; -*- lexical-binding: t; -*-

;; Superior Git interface
(use-package magit
  :ensure t
  :general
  (my/leader
    "g" '(:ignore t :wk "git")
    "g g" #'magit-status))

;; Highlight that I'm indeed the problem
(use-package diff-hl
  :ensure t
  :config
  (global-diff-hl-mode)
  (add-hook 'magit-pre-refresh-hook #'diff-hl-magit-pre-refresh)
  (add-hook 'magit-post-refresh-hook #'diff-hl-magit-post-refresh))

(provide 'init-git)
