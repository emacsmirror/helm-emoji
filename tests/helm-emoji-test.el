;; Testing helm-emoji

(gif-screencast)
(helm-emoji)
(gif-screencast-stop)

(progn
	(find-file "../helm-emoji.el")
	(tl/perform-code-checks-in-buffer))

(progn
	(find-file "../helm-emoji-data.el")
	(tl/perform-code-checks-in-buffer))
