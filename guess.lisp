;;; -------------------------------
;;; Number Guessing Game in Lisp
;;; -------------------------------

(defun guess-game ()
  (let ((number (+ 1 (random 100)))
        (guess nil)
        (tries 0))
    (format t "~%I’m thinking of a number between 1 and 100.~%")
    (loop
      (format t "Enter your guess: ")
      (setf guess (read))
      (incf tries)
      (cond
        ((= guess number)
         (format t "🎉 Correct! You guessed it in ~a tries.~%" tries)
         (return))
        ((< guess number)
         (format t "Too low! Try again.~%"))
        ((> guess number)
         (format t "Too high! Try again.~%"))))))