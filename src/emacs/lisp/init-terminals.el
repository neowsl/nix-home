;;; -*- lexical-binding: t; -*-

;; Best terminal emulator
(use-package ghostel
  :ensure t)

;; Ships with Ghostel
(use-package ghostel-compile
  :after ghostel
  :config
  (ghostel-compile-global-mode 1))

;; Better Evil bindings in a Ghostel terminal
(use-package evil-ghostel
  :ensure t
  :after (ghostel evil)
  :hook (ghostel-mode . evil-ghostel-mode)
  :config
  (add-hook 'compilation-start-hook
	    (lambda (_proc)
	      (when-let* ((win (get-buffer-window "*compilation*" t)))
		(select-window win)))))

(provide 'init-terminals)
