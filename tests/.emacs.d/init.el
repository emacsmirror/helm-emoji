(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(dolist (package '(helm))
  (unless (package-installed-p package)
    (package-refresh-contents)
    (package-install package)))

(tool-bar-mode 0)
(setq inhibit-startup-screen t
			helm-move-to-line-cycle-in-source nil)

(use-package package-build
	:ensure t)
(require 'package-recipe-mode)

(use-package flycheck
	:ensure t
	;; :config
	;; (global-flycheck-mode t)
	)

(use-package package-lint
	:ensure t)

(defun tl/perform-code-checks-in-buffer ()
	"Perform several code checks in the current buffer."
	(interactive)
	(let ((byte-compile-warnings t)
				(buf (current-buffer)))
		(switch-to-buffer buf)
		(flycheck-mode)
		(call-interactively 'flycheck-buffer)
		(call-interactively 'flycheck-list-errors)
		(switch-to-buffer buf)
		(call-interactively 'checkdoc)
		(switch-to-buffer buf)
		(call-interactively 'package-lint-current-buffer)
		(switch-to-buffer buf)
		(elisp-byte-compile-file)
		(progn 
			(delete-other-windows)
			(dotimes (i 5)
				(split-window-vertically)
				(balance-windows))			
			(let ((buffers '("*compilation*" "*Compile-Log*" "*Package-Lint*" "*Checkdoc Status*" "*Flycheck errors*")))
				(dotimes (i 5)
					(other-window 1)
					(switch-to-buffer (nth i buffers))))
			(other-window 1)
			(switch-to-buffer buf))))

(use-package gif-screencast
	:ensure t)

(use-package keycast
	:ensure t
	:config
	(keycast-mode-line-mode 1))

(use-package helm-emoji
  :load-path "../../../helm-emoji"
  )

;; Reset emoji--recent
(require 'multisession)
(when (multisession-value emoji--recent)
	(setf (multisession-value emoji--recent) (slot-value emoji--recent 'initial-value)))

;; Start helm-elfeed 
(find-file "helm-emoji-test.el")
(helm-emoji)
