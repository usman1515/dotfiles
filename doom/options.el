;;; ~/.config/doom/options.el -*- lexical-binding: t; -*-

;; Tab
(setq-default tab-width 4)              ; set number of spaces for a tab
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






;; 4-Space Indentation

;; C / C++ & Bash / Sh (both classic and tree-sitter modes)
(setq-default c-basic-offset 4          ; C/C++ (cc-mode)
              c-ts-mode-indent-offset 4 ; C/C++ (tree-sitter)
              sh-basic-offset 4)        ; Bash / sh / shell scripts

;; Python, Lua, Rust
(setq-default python-indent-offset 4    ; Python
              lua-indent-level 4        ; Lua (lua-mode)
              lua-ts-indent-offset 4    ; Lua (tree-sitter)
              rust-indent-offset 4      ; Rust (rust-mode)
              rust-ts-mode-indent-offset 4) ; Rust (tree-sitter)

;; JSON & XML
(after! json-mode
  (setq json-reformat:indent-width 4))
(after! json-ts-mode
  (setq json-ts-mode-indent-offset 4))

(setq-default nxml-child-indent 4       ; XML (nxml-mode)
              nxml-attribute-indent 4)

;; TCL
(after! tcl
  (setq tcl-indent-level 4
        tcl-continued-indent-level 4))

;; VHDL, Verilog, SystemVerilog
;; Note: Variable names depend on which HDL mode/package is active in your Doom setup
(after! vhdl-mode
  (setq vhdl-basic-offset 4))
(after! verilog-mode
  (setq verilog-indent-level 4
        verilog-indent-level-module 4
        verilog-indent-level-declaration 4
        verilog-indent-level-behavioral 4
        verilog-indent-level-cexpression 4
        verilog-case-indent 4))
(after! sv-mode
  (setq sv-indent-offset 4))

;; Make (Note: Makefiles conventionally require real tab characters; use `make-mode` hook if needed)
(add-hook 'makefile-mode-hook
          (lambda ()
            (setq-local indent-tabs-mode t
                        tab-width 4)))

;; 2-Space Indentation

;; YAML
(after! yaml-mode
  (setq yaml-indent-offset 2))
(after! yaml-ts-mode
  (setq yaml-ts-mode-indent-offset 2))

;; Chisel / Scala
(after! scala-mode
  (setq scala-indent:step 2))
(after! scala-ts-mode
  (setq scala-ts-mode-indent-offset 2))

;; Typst
(after! typst-ts-mode
  (setq typst-ts-mode-indent-offset 2))

;; LaTeX
(after! tex-mode
  (setq tex-indent-basic 2
        tex-indent-item 2
        tex-indent-arg 4))
(after! latex
  (setq LaTeX-indent-level 2
        LaTeX-item-indent 0))

;; Markdown
(after! markdown-mode
  (setq markdown-list-indent-width 2))
