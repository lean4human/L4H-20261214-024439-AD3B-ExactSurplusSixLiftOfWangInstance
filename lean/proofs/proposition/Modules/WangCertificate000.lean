import WangCore

def certificate000 : WangCertificate :=
  .split 5
    (.block 1 0 288)
    (.split 4
      (.block 1 0 384)
      (.split 3
        (.block 1 0 320)
        (.block 2 0 256)
        (.block 1 0 384))
      (.split 3
        (.block 1 0 296)
        (.block 1 0 296)
        (.block 1 0 288)))
    (.split 4
      (.block 1 0 272)
      (.split 3
        (.block 1 0 280)
        (.block 1 0 280)
        (.block 1 0 272))
      (.split 3
        (.block 1 0 264)
        (.block 1 0 264)
        (.block 1 0 256)))

theorem checked000 : certificate000.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 0)) 7 (some 0)) 6 (some 0)) = true := by
  decide +kernel
