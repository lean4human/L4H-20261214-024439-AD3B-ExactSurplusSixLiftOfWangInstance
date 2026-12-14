import WangCore

def certificate202 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.block 1 0 136)
        (.split 2
          (.block 1 0 152)
          (.block 1 0 152)
          (.block 1 0 136))
        (.block 1 0 128))
      (.split 3
        (.split 2
          (.block 1 0 152)
          (.block 1 0 152)
          (.block 1 0 136))
        (.split 2
          (.block 1 0 152)
          (.block 1 2 280)
          (.block 1 0 136))
        (.block 1 2 264))
      (.split 3
        (.block 1 0 128)
        (.block 0 2 320)
        (.block 0 2 296)))
    (.split 4
      (.split 3
        (.split 2
          (.block 1 0 152)
          (.split 0
            (.block 1 0 132)
            (.block 1 2 288)
            (.block 1 2 288))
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

theorem checked202 : certificate202.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 2)) 7 (some 0)) 6 (some 2)) = true := by
  decide +kernel
