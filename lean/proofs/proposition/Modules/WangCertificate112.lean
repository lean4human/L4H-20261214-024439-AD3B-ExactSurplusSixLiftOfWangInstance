import WangCore

def certificate112 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.split 2
          (.split 0
            (.block 0 1 280)
            (.block 0 1 280)
            (.block 0 1 280))
          (.block 0 1 280)
          (.block 0 1 280))
        (.block 0 1 280)
        (.block 0 1 272))
      (.block 0 1 272)
      (.split 3
        (.block 0 1 264)
        (.block 0 1 264)
        (.block 0 1 256)))
    (.block 0 1 256)
    (.split 4
      (.block 0 1 256)
      (.block 0 1 256)
      (.block 0 1 256))

theorem checked112 : certificate112.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 1)) 7 (some 1)) 6 (some 2)) = true := by
  decide +kernel
