import WangCore

def certificate101 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.block 2 0 136)
        (.block 2 1 256)
        (.split 2
          (.block 2 0 132)
          (.block 2 0 136)
          (.block 2 0 132)))
      (.split 3
        (.block 2 1 256)
        (.block 0 1 296)
        (.block 0 1 320))
      (.split 3
        (.split 2
          (.block 2 0 132)
          (.block 2 0 136)
          (.block 2 0 132))
        (.block 2 1 264)
        (.split 2
          (.block 2 0 132)
          (.block 2 1 260)
          (.block 2 1 260))))
    (.split 4
      (.block 0 1 320)
      (.block 0 1 320)
      (.block 0 1 288))
    (.split 4
      (.split 3
        (.split 2
          (.block 2 0 132)
          (.block 0 1 280)
          (.block 2 1 260))
        (.block 0 1 280)
        (.block 0 1 272))
      (.block 0 1 272)
      (.split 3
        (.block 0 1 264)
        (.block 0 1 264)
        (.block 0 1 256)))

theorem checked101 : certificate101.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 1)) 7 (some 0)) 6 (some 1)) = true := by
  decide +kernel
