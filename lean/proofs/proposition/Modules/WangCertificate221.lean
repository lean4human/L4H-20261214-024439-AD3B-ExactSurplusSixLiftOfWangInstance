import WangCore

def certificate221 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.split 2
          (.split 0
            (.block 0 2 280)
            (.block 0 2 280)
            (.block 0 2 280))
          (.block 0 2 280)
          (.block 0 2 280))
        (.block 0 2 272)
        (.block 0 2 280))
      (.split 3
        (.block 0 2 264)
        (.block 0 2 256)
        (.block 0 2 264))
      (.block 0 2 272))
    (.split 4
      (.block 0 2 256)
      (.block 0 1 64)
      (.block 0 1 64))
    (.block 0 2 256)

theorem checked221 : certificate221.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 2)) 7 (some 2)) 6 (some 1)) = true := by
  decide +kernel
