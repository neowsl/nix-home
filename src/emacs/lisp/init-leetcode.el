;;; -*- lexical-binding: t; -*-

;; We're passing the interview this time boys
(use-package leetcode
  :ensure t
  :commands leetcode
  :custom
  (leetcode-prefer-language "python3")
  (leetcode-save-solutions t)
  (leetcode-directory "~/dev/leetcode/solutions"))

(provide 'init-leetcode)
