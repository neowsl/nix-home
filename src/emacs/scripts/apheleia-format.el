;;; -*- lexical-binding: t; -*-

(require 'package)
(package-initialize)
(require 'use-package)
(add-to-list 'load-path
             (expand-file-name "../lisp" (file-name-directory load-file-name)))
(require 'init-evil)
(require 'apheleia)

(defun my/format-file-with-apheleia (file)
  "Format FILE with the formatter Apheleia selects for its major mode."
  (let ((buffer (find-file-noselect file))
        (done nil)
        (format-error nil))
    (unwind-protect
        (progn
          (with-current-buffer buffer
            (let ((formatters (apheleia--get-formatters)))
              (unless formatters
                (error "No Apheleia formatter configured for %s (%s)"
                       file major-mode))
              (apheleia-format-buffer
               formatters nil
               :callback
               (lambda (&key error)
                 (setq format-error error)
                 (unless error
                   (condition-case err
                       (with-current-buffer buffer
                         (save-buffer))
                     (error (setq format-error err))))
                 (setq done t)))))
          ;; Apheleia formats asynchronously, so wait for its callback before
          ;; moving on to the next file or exiting batch Emacs.
          (while (not done)
            (accept-process-output nil 0.1))
          (when format-error
            (error "Apheleia failed for %s: %s" file format-error)))
      (when (buffer-live-p buffer)
        (kill-buffer buffer)))))

(when (equal (car command-line-args-left) "--")
  (setq command-line-args-left (cdr command-line-args-left)))
(dolist (file command-line-args-left)
  (my/format-file-with-apheleia file))
(setq command-line-args-left nil)
