;;; early-init.el --- Pre-frame UI setup -*- lexical-binding: t; -*-

;; Runs before the first frame is created, so suppressing chrome here
;; avoids a visible flash of the menu/tool/scroll bars at startup.
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq inhibit-startup-screen t)

;; The libgccjit bundled with Emacs.app (GCC 14) derives the deployment
;; target from the Darwin kernel version and gets it wrong on macOS 26+
;; (Darwin 27 -> "18.0"), which Apple's assembler rejects, so every
;; native compile fails with "error invoking gcc driver".  Pin a valid one.
(when (and (eq system-type 'darwin) (featurep 'native-compile))
  ;; comp.el isn't loaded yet; its defcustom keeps this value.  "-Wl,-w"
  ;; is the stock darwin default, kept so linker warnings stay quiet.
  (setq native-comp-driver-options '("-Wl,-w" "-mmacosx-version-min=11.0")))

;;; early-init.el ends here
