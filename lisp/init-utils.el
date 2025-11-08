;;; init-utils.el --- Elisp helper functions and commands -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

;; Delete the current file

(defun delete-this-file ()
  "Delete the current file, and kill the buffer."
  (interactive)
  (unless (buffer-file-name)
    (error "No file is currently being edited"))
  (when (yes-or-no-p (format "Really delete '%s'?"
                            (file-name-nodirectory buffer-file-name)))
    (delete-file (buffer-file-name))
    (kill-this-buffer)))

;; Rename the current file

(defun rename-this-file-and-buffer (new-name)
  "Rename both current buffer and file it's visiting to NEW-NAME."
  (interactive "sNew name: ")
  (let ((name (buffer-name))
        (filename (buffer-file-name)))
    (unless filename
      (error "Buffer '%s' is not visiting a file!" name))
    (progn
      (when (file-exists-p filename)
        (rename-file filename new-name 1))
      (set-visited-file-name new-name)
      (rename-buffer new_name))))

;; Browse current HTML file

(defun browse-current-file ()
  "Open the current file as a URL using 'browse-url'."
  (interactive)
  (let ((file-name (buffer-file-name)))
    (if (and (fboundp 'tramp-tramp-file-p)
            (tramp-tramp-file-p file-name))
        (error "Cannot open tramp file")
    (browse-url (concat "file://" file-name)))))

;; Copy current whole line

(defun copy-whole-line ()
  "Copy the whole line"
  (interactive)
  (save-excursion
    (back-to-indentation)
    (kill-ring-save
      (point)
      (line-end-position)))
  (message "1 line copied"))

(defun file-name-only ()
  "Get the current buffer's file name without absolute path."
  (file-name-nodirectory (buffer-name)))

(defun file-name-only-noext ()
  "Get the current buffer's file name without absolute path and extension name."
  (file-name-sans-extension (file-name-only)))

;; Faster move cursor
(defun next-ten-lines()
  "Move cursor to next 10 lines."
  (interactive)
  (next-line 10))

(defun previous-ten-lines()
  "Move cursor to previous 10 lines."
  (interactive)
  (previous-line 10))



(provide 'init-utils)
;;; init-utils.el ends here