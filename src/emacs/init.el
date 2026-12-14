;;; -*- lexical-binding: t; -*-

(setq custom-file (make-temp-file "emacs-custom-"))

(add-to-list 'load-path (locate-user-emacs-file "lisp"))

(require 'init-elpa)

(require 'init-evil)
(require 'init-osx-keys)

(require 'init-gui-frames)
(require 'init-windows)
(require 'init-sessions)
(require 'init-minibuffer)
(require 'init-themes)

(require 'init-treesitter)
(require 'init-eglot)
(require 'init-corfu)
(require 'init-format)
(require 'init-editing-utils)
(require 'init-project)
(require 'init-git)
(require 'init-terminals)
(require 'init-ai)

(require 'init-lisp)
(require 'init-markdown)
(require 'init-nix)
(require 'init-typst)
(require 'init-zig)

(require 'init-leetcode)

(require 'init-direnv)
