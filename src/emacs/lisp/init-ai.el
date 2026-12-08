;;; -*- lexical-binding: t; -*-

;; Native Emacs frontend for ACP with Opencode
(use-package agent-shell
  :ensure t
  :commands (agent-shell agent-shell-opencode-start-agent)
  :general
  (my/leader
    "a" '(:ignore t :wk "ai")
    "a a" #'agent-shell
    "a n" #'agent-shell-opencode-start-agent)
  :config
  (setq agent-shell-preferred-agent-config 'opencode)

  ;; https://github.com/xenodium/agent-shell#evil
  ;; Evil state-specific RET behavior: insert mode = newline, normal mode = send
  (evil-define-key 'insert agent-shell-mode-map (kbd "RET") #'newline)
  (evil-define-key 'normal agent-shell-mode-map (kbd "RET") #'comint-send-input)

  ;; Configure *agent-shell-diff* buffers to start in Emacs state
  (add-hook 'diff-mode-hook
            (lambda ()
              (when (string-match-p "\\*agent-shell-diff\\*" (buffer-name))
                (evil-emacs-state)))))

(provide 'init-ai)
