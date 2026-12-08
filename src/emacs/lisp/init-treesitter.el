;;; -*- lexical-binding: t; -*-

(setopt treesit-enabled-modes t)

;; External Treesitter grammars
(add-to-list 'treesit-language-source-alist
             '(nix "https://github.com/nix-community/tree-sitter-nix"))
(add-to-list 'treesit-language-source-alist
             '(typst "https://github.com/uben0/tree-sitter-typst"))

(provide 'init-treesitter)
