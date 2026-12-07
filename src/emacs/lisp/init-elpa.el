;;; -*- lexical-binding: t; -*-

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; No ~ files
(use-package no-littering
  :ensure t
  :config
  (no-littering-theme-backups))

(provide 'init-elpa)
