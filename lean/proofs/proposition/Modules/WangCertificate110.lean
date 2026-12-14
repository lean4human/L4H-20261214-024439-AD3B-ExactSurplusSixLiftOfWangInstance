import WangCore

def certificate110 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.block 2 0 64)
        (.block 2 0 64)
        (.split 2
          (.block 2 0 80)
          (.block 2 0 64)
          (.block 2 0 80)))
      (.split 3
        (.block 2 0 64)
        (.block 0 1 296)
        (.block 0 1 320))
      (.split 3
        (.split 2
          (.block 2 0 80)
          (.block 2 0 64)
          (.block 2 0 80))
        (.split 2
          (.block 0 1 288)
          (.block 0 1 288)
          (.block 0 1 288))
        (.split 2
          (.block 2 0 80)
          (.block 2 1 260)
          (.split 0
            (.block 2 0 68)
            (.block 2 0 80)
            (.block 2 1 265)))))
    (.split 4
      (.block 0 1 320)
      (.block 0 1 320)
      (.block 0 1 288))
    (.split 4
      (.split 3
        (.split 2
          (.block 2 0 80)
          (.block 0 1 280)
          (.split 0
            (.block 0 1 280)
            (.block 0 1 280)
            (.block 0 1 280)))
        (.block 0 1 280)
        (.block 0 1 272))
      (.block 0 1 272)
      (.split 3
        (.block 0 1 264)
        (.block 0 1 264)
        (.block 0 1 256)))

theorem checked110 : certificate110.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 1)) 7 (some 1)) 6 (some 0)) = true := by
  decide +kernel
