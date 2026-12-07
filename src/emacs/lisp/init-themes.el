;;; -*- lexical-binding: t; -*-

;; Best colour theme
(use-package catppuccin-theme
  :ensure t
  :config
  (load-theme 'catppuccin t))

(add-to-list 'default-frame-alist '(font . "Cascadia Code NF-18"))

;; Awesome squiggly lines
(use-package ligature
  :ensure t
  :config
  (ligature-set-ligatures t '("|||>" "<|||" "<==>" "<!--" "####" "~~>" "***" "||=" "||>"
                              ":::" "::=" "=:=" "===" "==>" "=!=" "=>>" "=<<" "=/=" "!=="
                              "!!." ">=>" ">>=" ">>>" ">>-" ">->" "->>" "-->" "---" "-<<"
                              "<~~" "<~>" "<*>" "<||" "<|>" "<$>" "<==" "<=>" "<=<" "<->"
                              "<--" "<-<" "<<=" "<<-" "<<<" "<+>" "</>" "###" "#_(" "..<"
                              "..." "+++" "/==" "///" "_|_" "www" "&&" "^=" "~~" "~@" "~="
                              "~>" "~-" "**" "*>" "*/" "||" "|}" "|]" "|=" "|>" "|-" "{|"
                              "[|" "]#" "::" ":=" ":>" ":<" "$>" "==" "=>" "!=" "!!" ">:"
                              ">=" ">>" ">-" "-~" "-|" "->" "--" "-<" "<~" "<*" "<|" "<:"
                              "<$" "<=" "<>" "<-" "<<" "<+" "</" "#{" "#[" "#:" "#=" "#!"
                              "##" "#(" "#?" "#_" "%%" ".=" ".-" ".." ".?" "+>" "++" "?:"
                              "?=" "?." "??" ";;" "/*" "/=" "/>" "//" "__" "~~" "(*" "*)"
                              "\\\\" "://"))
  (global-ligature-mode t))

;; Fancy symbols
(use-package nerd-icons
  :ensure t
  :custom
  (nerd-icons-font-family "CaskaydiaCove Nerd Font"))

;; Snazzy modeline
(use-package doom-modeline
  :ensure t
  :config
  (doom-modeline-mode))

(provide 'init-themes)
