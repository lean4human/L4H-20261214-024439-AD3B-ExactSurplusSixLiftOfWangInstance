import WangCore

def certificate220 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.block 1 0 64)
        (.split 2
          (.block 1 0 80)
          (.block 1 0 80)
          (.block 1 0 64))
        (.block 1 0 64))
      (.split 3
        (.split 2
          (.block 1 0 80)
          (.block 1 0 80)
          (.block 1 0 64))
        (.split 2
          (.block 1 0 80)
          (.block 1 2 280)
          (.block 1 0 64))
        (.block 1 2 264))
      (.split 3
        (.block 1 0 64)
        (.block 0 2 320)
        (.block 0 2 296)))
    (.split 4
      (.split 3
        (.split 2
          (.block 1 0 80)
          (.split 0
            (.block 0 2 280)
            (.block 0 2 280)
            (.block 0 2 280))
          (.block 0 2 280))
        (.block 0 2 272)
        (.block 0 2 280))
      (.split 3
        (.block 0 2 264)
        (.block 0 2 256)
        (.block 0 2 264))
      (.block 0 2 272))
    (.split 4
      (.block 0 2 320)
      (.block 0 2 288)
      (.block 0 2 320))

theorem checked220 : certificate220.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 2)) 7 (some 2)) 6 (some 0)) = true := by
  decide +kernel
