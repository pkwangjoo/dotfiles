;;; init-org.el --- Org mode -*- lexical-binding: t; -*-

(use-package org
  :ensure nil
  :preface
  (defun my/org-reading-setup ()
    (display-line-numbers-mode -1)
    (auto-fill-mode 1)
    (setq-local fill-column 80)
    (setq-local line-spacing 0.3)
    (text-scale-set 1)
    (setq-local visual-fill-column-width 94)
    (setq-local visual-fill-column-adjust-for-text-scale nil)
    (setq-local visual-fill-column-fringes-outside-margins nil)
    (visual-fill-column-mode 1))
  :custom
  (org-directory "~/org")
  (org-todo-keywords (quote ((sequence "TODO" "PENDING" "|" "DONE"))))
  (org-agenda-files (list org-directory))
  (org-hide-emphasis-markers t)
  (org-ellipsis "…")
  :bind ("C-c a" . org-agenda)
  :config
  (add-to-list 'org-src-lang-modes '("typescript" . typescript-ts))
  (add-to-list 'org-src-lang-modes '("tsx" . tsx-ts))
  (set-face-attribute 'org-level-1 nil :height 1.3 :weight 'bold)
  (set-face-attribute 'org-level-2 nil :height 1.2 :weight 'bold)
  (set-face-attribute 'org-level-3 nil :height 1.1 :weight 'bold)
  :hook (org-mode . my/org-reading-setup))

(use-package mixed-pitch
  :hook (org-mode . mixed-pitch-mode))

(use-package org-modern
  :custom
  (org-modern-todo-faces (quote (("PENDING" :inherit org-modern-todo :foreground "#E5C07B"))))
  :hook ((org-mode . org-modern-mode)
         (org-agenda-finalize . org-modern-agenda)))

(provide 'init-org)
