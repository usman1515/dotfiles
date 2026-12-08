;;; ~/.config/doom/options.el -*- lexical-binding: t; -*-

;; Tab / Indentation
(setq-default tab-width 4)              ; set number of spaces for a tab
(setq-default c-basic-offset 4          ; spaces for each level of indentation (C/C++)
              sh-basic-offset 4         ; spaces for each level of indentation (shell)
              js-indent-level 4         ; spaces for each level of indentation (JS)
              css-indent-offset 4)      ; spaces for each level of indentation (CSS)
(setq-default tab-always-indent t)      ; how tab behaves in insert/edit mode (no direct softtabstop equivalent)
(setq-default indent-tabs-mode nil)     ; converts tabs to spaces
(electric-indent-mode 1)                ; use indent from previous line & insert smart indent
(after! cc-mode
  (setq c-default-style "k&r"))         ; configurable to different indent styles (CC Mode)
(global-visual-line-mode 1)             ; set line wrapping around long lines
(setq-default fill-column 100)          ; enable line wrapping after N char
(add-hook 'text-mode-hook #'auto-fill-mode)
(add-hook 'prog-mode-hook #'auto-fill-mode)
(setq-default fill-column 98)           ; move to the next line N char before margin (100 - 2)
