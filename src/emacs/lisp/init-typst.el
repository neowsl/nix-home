;;; -*- lexical-binding: t; -*-

;; A superior typesetting language to LaTeX
(use-package typst-ts-mode
  :vc (:url "https://codeberg.org/meow_king/typst-ts-mode.git")
  :mode "\\.typ\\'"
  :config
  (setq typst-ts-mode-indent-offset 2))

;; Live Typst preview
(use-package typst-preview
  :ensure t
  :after typst-ts-mode
  :config
  (setq typst-preview-autostart t
        typst-preview-open-browser-automatically t
        typst-preview-browser "default"
        typst-preview-invert-colors "never"
	typst-preview-partial-rendering t)
  :general
  (my/localleader
    "p" #'typst-preview-mode))

(provide 'init-typst)
