;;; -*- lexical-binding: t; -*-

;; Formatting engine
(use-package apheleia
  :ensure t
  :config
  (apheleia-global-mode)
  (dolist (entry '((python-ts-mode     . ruff)
                   (js-ts-mode         . biome)
                   (typescript-ts-mode . biome)
                   (tsx-ts-mode        . biome)
                   (json-ts-mode       . biome)
                   (css-ts-mode        . biome)
                   (astro-ts-mode      . biome)))
    (setf (alist-get (car entry) apheleia-mode-alist) (cdr entry))))

(provide 'init-format)
