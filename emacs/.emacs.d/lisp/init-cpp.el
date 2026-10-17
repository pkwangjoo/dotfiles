;;; init-cpp.el --- C++17 -*- lexical-binding: t; -*-

;; Depends on the shared packages in init-prog (eglot, apheleia).
;;
;; Compiler is Apple clang++ (Homebrew GCC lacks sanitizers on Apple
;; Silicon).  <bits/stdc++.h> resolves via a shim in /usr/local/include,
;; which both clang++ and clangd search by default.

(defvar my/cpp-compiler "clang++")

;; Sanitizers turn out-of-bounds / overflow UB into a loud crash with a
;; line number instead of silently corrupting memory.
(defvar my/cpp-flags
  "-std=c++17 -O2 -g -Wall -Wextra -Wshadow -fsanitize=address,undefined")

(defvar my/cpp-build-dir (expand-file-name "cpp-build" temporary-file-directory)
  "Where binaries go, so source directories don't fill up with them.")

(defun my/cpp-run ()
  "Save, compile, and run the current C++ file.
If FILE.in exists next to the source, it is fed to stdin; otherwise the
program runs interactively in the compilation buffer (type input there)."
  (interactive)
  (save-buffer)
  (let* ((src (file-name-nondirectory buffer-file-name))
         (exe (expand-file-name (file-name-base src) my/cpp-build-dir))
         (in  (concat (file-name-sans-extension src) ".in"))
         (has-input (file-exists-p in)))
    (make-directory my/cpp-build-dir t)
    ;; Second arg to `compile' = comint mode, so stdin is typeable.
    (compile (format "%s %s %s -o %s && %s%s"
                     my/cpp-compiler my/cpp-flags
                     (shell-quote-argument src)
                     (shell-quote-argument exe)
                     (shell-quote-argument exe)
                     (if has-input (concat " < " (shell-quote-argument in)) ""))
             (not has-input))))

(use-package cc-mode
  :ensure nil                      ; built-in
  :hook (c++-mode . eglot-ensure)
  :bind (:map c++-mode-map
              ("C-c C-r" . my/cpp-run))
  :config
  ;; Default "gnu" style indents braces by 2; use 4-space K&R-ish.
  (setf (alist-get 'c++-mode c-default-style) "stroustrup"))

;; clangd: with no compile_commands.json (single-file programs),
;; fallbackFlags are the only flags it sees, so set the standard there.
;; Header insertion off: it would add #include <vector> etc. on
;; completion, redundant under bits/stdc++.h.
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '((c++-mode c-mode)
                 . ("clangd" "--header-insertion=never"
                    :initializationOptions (:fallbackFlags ["-std=c++17"])))))

;; apheleia already maps c++-mode to clang-format.  clang-format's own
;; default (LLVM) indents by 2, which would undo the 4-space cc-mode
;; style on every save, so pass a 4-space style -- but only when no
;; .clang-format is found, so a project's own style still wins.
;; (--fallback-style can't do this: it only takes predefined style names.)
(with-eval-after-load 'apheleia
  (setf (alist-get 'clang-format apheleia-formatters)
        '("clang-format" "-assume-filename" filepath
          (unless (locate-dominating-file default-directory ".clang-format")
            "--style={BasedOnStyle: LLVM, IndentWidth: 4}"))))

;; clangd's on-type formatting reindents on RET in its own 2-space LLVM
;; style, overriding the cc-mode style above.  Let cc-mode indent alone.
(add-hook 'c++-mode-hook
          (lambda ()
            (setq-local eglot-ignored-server-capabilities
                        '(:documentOnTypeFormattingProvider))))

(provide 'init-cpp)
;;; init-cpp.el ends here
