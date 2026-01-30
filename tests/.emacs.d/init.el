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
(switch-to-buffer "*scratch*")
(helm-emoji)

