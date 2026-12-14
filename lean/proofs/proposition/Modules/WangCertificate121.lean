import WangCore

def certificate121 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.split 2
          (.block 2 0 132)
          (.block 0 1 276)
          (.split 0
            (.block 2 0 137)
            (.block 0 1 273)
            (.block 2 1 261)))
        (.block 0 1 272)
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

theorem checked121 : certificate121.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 1)) 7 (some 2)) 6 (some 1)) = true := by
  decide +kernel
