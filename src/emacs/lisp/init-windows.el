;;; -*- lexical-binding: t; -*-

;;; The following code is sourced from Doom Emacs to enable universal
;;; ESC-to-quit.
;;; https://github.com/doomemacs/core

(require 'cl-lib)

(declare-function evil-normal-state "evil-states")
(declare-function evil-force-normal-state "evil-commands")

(setopt help-window-select t)

;;; Universal escape

(defvar my/escape-hook nil
  "Hook run by `my/escape' (C-g, or ESC in Evil normal state).
Functions run in order until one returns non-nil.")

(defun my/escape (&optional interactive)
  "Run `my/escape-hook'.
Leave the minibuffer first, then run the hook, then `keyboard-quit'."
  (interactive (list 'interactive))
  (let ((inhibit-quit t))
    (cond ((minibuffer-window-active-p (minibuffer-window))
           (when interactive
             (setq this-command 'abort-recursive-edit))
           (abort-recursive-edit))
          ;; run all escape hooks. If any returns non-nil, stop there.
          ((run-hook-with-args-until-success 'my/escape-hook))
          ;; don't abort macros.
          ((or defining-kbd-macro executing-kbd-macro) nil)
          ((unwind-protect (keyboard-quit)
             (when interactive
               (setq this-command 'keyboard-quit)))))))

(keymap-global-set "<remap> <keyboard-quit>" #'my/escape)

(defun my/evil-escape-a (&rest _)
  "Run `my/escape-hook' when ESC is pressed in normal state.
Unlike Doom's `+evil-escape-a', this skips the `keyboard-quit' fallback,
so a bare ESC doesn't echo \"Quit\"."
  (when (called-interactively-p 'any)
    (run-hook-with-args-until-success 'my/escape-hook)))

(with-eval-after-load 'evil
  (advice-add #'evil-force-normal-state :after #'my/evil-escape-a))

;;; Popups

(dolist (param '(popup quit))
  (add-to-list 'window-persistent-parameters (cons param 'writable)))

(defun my/popup-window-p (&optional window)
  "Return WINDOW if it is a popup window. Defaults to the selected window."
  (let ((window (or window (selected-window))))
    (and (window-live-p window)
         (window-parameter window 'popup)
         window)))

(defun my/popup-windows ()
  "Return all popup windows on the selected frame."
  (cl-remove-if-not #'my/popup-window-p (window-list nil 'no-minibuf)))

(defun my/popup--init (window)
  "Set up popup WINDOW. The `body-function' of every popup rule."
  (with-selected-window window
    (window-preserve-size
     window (memq (window-parameter window 'window-side) '(left right)) t)
    (when (bound-and-true-p evil-local-mode)
      (evil-normal-state))))

(cl-defun my/set-popup-rule (predicate &key (side 'bottom) (size 0.25) select (quit t))
  "Show buffers matching PREDICATE in a popup side window.
PREDICATE is anything `buffer-match-p' accepts.

SIDE    `bottom', `top', `left' or `right'.
SIZE    height (width for left/right), as a fraction of the frame or lines.
SELECT  if non-nil, focus the popup once the command finishes.
QUIT    whether ESC closes it: t (from anywhere), `current' (only from
        inside it), `other' (only from outside it), or nil (never)."
  (setq display-buffer-alist
        (cl-remove predicate display-buffer-alist :key #'car :test #'equal))
  (push `(,predicate
          (display-buffer-in-side-window)
          (side . ,side)
          (,(if (memq side '(left right)) 'window-width 'window-height) . ,size)
          (post-command-select-window . ,select)
          (body-function . my/popup--init)
          (window-parameters (popup . t)
                             (quit . ,quit)
                             (no-other-window . t)))
        display-buffer-alist))

(defun my/set-popup-rules (&rest rulesets)
  "Apply each (PREDICATE . PLIST) rule in RULESETS with `my/set-popup-rule'."
  (dolist (rules rulesets)
    (dolist (rule rules)
      (apply #'my/set-popup-rule rule))))

(defun my/popup-close (&optional window force-p)
  "Close WINDOW if it is a popup whose `quit' parameter allows it.
With FORCE-P (prefix arg), ignore `quit'."
  (interactive (list (selected-window) current-prefix-arg))
  (let ((window (or window (selected-window))))
    (when (and (my/popup-window-p window)
               (or force-p
                   (memq (window-parameter window 'quit) '(t current))))
      (delete-window window)
      t)))

(defun my/popup-close-all (&optional force-p)
  "Close every popup whose `quit' parameter allows it.
With FORCE-P (prefix arg), ignore `quit'."
  (interactive "P")
  (when-let* ((targets (cl-remove-if-not
                        (lambda (window)
                          (or force-p
                              (memq (window-parameter window 'quit) '(t other))))
                        (my/popup-windows))))
    (mapc #'delete-window targets)
    t))

(defun my/popup-close-on-escape-h ()
  "Inside a popup, close it.  Outside, close all popups."
  (if (my/popup-window-p)
      (my/popup-close)
    (my/popup-close-all)))

(add-hook 'my/escape-hook #'my/popup-close-on-escape-h 'append)

;;; Rules (sizes follow Doom's defaults)

(my/set-popup-rules
 '(("^\\*\\(?:Shell Command Output\\|Async Shell Command\\)"
    :size 0.3 :select t)
   ("^\\*compilation" :size 0.3 :select t)
   ("^\\*\\([Hh]elp\\|Apropos\\)" :size 0.42 :select t)
   ("^\\*Warnings" :size 0.25)
   ("^\\*Backtrace" :size 0.4 :quit nil)))

(provide 'init-windows)
