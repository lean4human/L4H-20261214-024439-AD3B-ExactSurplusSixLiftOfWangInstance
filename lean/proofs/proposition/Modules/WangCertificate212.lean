import WangCore

def certificate212 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.split 2
          (.split 0
            (.block 1 0 132)
            (.block 1 0 132)
            (.block 0 2 277))
          (.split 0
            (.split 1
              (.block 0 2 275)
              (.block 0 2 273)
              (.block 0 2 275))
            (.split 1
              (.block 0 2 274)
              (.block 0 2 272)
              (.block 0 2 274))
            (.block 0 2 273))
          (.block 0 2 276))
        (.block 0 2 272)
        (.block 0 2 272))
      (.split 3
        (.block 0 2 264)
        (.block 0 1 136)
        (.block 0 2 264))
      (.block 0 2 272))
    (.split 4
      (.block 0 2 256)
      (.block 0 1 128)
      (.block 0 1 128))
    (.block 0 2 256)

theorem checked212 : certificate212.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 2)) 7 (some 1)) 6 (some 2)) = true := by
  decide +kernel
