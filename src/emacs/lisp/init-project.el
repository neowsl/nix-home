;;; -*- lexical-binding: t; -*-

;; Project management
(use-package project
  :config
  (project-remember-project (project-current nil "~/.config/home-manager"))
  (project-remember-projects-under "~/dev"))

;; Blazingly-fast navigation
(use-package harpoon
  :ensure t
  :config
  (my/leader
    "j" '(:ignore t :wk "harpoon")

    "j j" #'harpoon-add-file
    "j f" #'harpoon-toggle-file

    "1" #'harpoon-go-to-1
    "2" #'harpoon-go-to-2
    "3" #'harpoon-go-to-3
    "4" #'harpoon-go-to-4
    "5" #'harpoon-go-to-5
    "6" #'harpoon-go-to-6
    "7" #'harpoon-go-to-7
    "8" #'harpoon-go-to-8
    "9" #'harpoon-go-to-9))

(provide 'init-project)
