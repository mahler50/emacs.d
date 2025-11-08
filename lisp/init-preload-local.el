;;; init-preload-local -- Configure some basic function and keyboard shortcuts
;;; Commentary:
;;; Code:

(setq confirm-kill-emacs #'yes-or-no-p)

(setq-default tab-width 4)
(electric-pair-mode t)
(add-hook 'prog-mode-hook #'show-paren-mode)
(column-number-mode t)
(global-auto-revert-mode t)
(delete-selection-mode t)
(setq inhibit-startup-message t)
(setq-default python-indent 4)
(setq c-basic-offset 4)
(setq make-backup-files nil)
(add-hook 'prog-mode-hook #'hs-minor-mode)
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)
(tool-bar-mode -1)
(when (display-graphic-p) (toggle-scroll-bar -1))

(put 'scroll-left 'disabled nil)

(savehist-mode 1)
(setq savehist-file "~/.emacs.d/.savehist")
(setq history-length t)
(setq history-delete-duplicates t)
(setq savehist-additional-variables
    '(kill-ring
      search-ring
      regexp-search-ring))
(setq enable-remote-dir-locals t)

;;; keyboard setting
(global-set-key (kbd "RET") 'newline-and-indent)

(global-set-key (kbd "<home>") nil)
(define-key function-key-map (kbd "<home>") 'event-apply-hyper-modifier)

;; Set end to super
(global-set-key (kbd "<end>") nil)
(define-key function-key-map (kbd "<end>") 'event-apply-super-modifier)

;; Shortcuts
(global-set-key (kbd "C-j") nil)
(global-set-key (kbd "M-w") 'kill-region)
(global-set-key (kbd "C-w") 'kill-ring-save)
(global-set-key (kbd "C-c '") 'comment-or-uncomment-region)
(global-set-key (kbd "C-a") 'back-to-indentation) ;; swap C-a and M-m
(global-set-key (kbd "M-m") 'move-beginning-of-line)
(global-set-key (kbd "H-h") 'hs-hide-block)
(global-set-key (kbd "H-s") 'hs-show-block)

;; Faster move cursor
(global-set-key (kbd "M-n") 'next-ten-lines)
(global-set-key (kbd "M-p") 'previous-ten-lines)

;; bookmark
(global-set-key (kbd "H-x m") 'bookmark-set)
(global-set-key (kbd "H-x b") 'bookmark-jump)
(global-set-key (kbd "H-x l") 'bookmark-bmenu-list)

(provide 'init-preload-local)
;;; init-preload-local.el ends here