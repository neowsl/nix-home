;;; -*- lexical-binding: t; -*-

;; Simple text markup language
(use-package markdown-mode
  :ensure t
  :custom
  (markdown-fontify-code-blocks-natively t))

(provide 'init-markdown)
