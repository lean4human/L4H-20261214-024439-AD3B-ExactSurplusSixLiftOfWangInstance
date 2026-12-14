import WangCore

def certificate122 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.split 2
          (.split 0
            (.block 1 0 265)
            (.block 1 0 265)
            (.block 1 0 272))
          (.split 0
            (.split 1
              (.block 0 2 160)
              (.block 0 2 153)
              (.block 0 2 160))
            (.split 1
              (.block 0 2 160)
              (.block 0 1 265)
              (.block 0 2 160))
            (.block 1 2 261))
          (.block 1 2 260))
        (.split 2
          (.split 0
            (.block 1 0 265)
            (.split 1
              (.block 0 2 150)
              (.block 0 1 265)
              (.block 0 1 261))
            (.block 1 2 265))
          (.split 0
            (.split 1
              (.block 0 1 265)
              (.block 0 1 265)
              (.block 0 1 261))
            (.block 2 1 320)
            (.block 1 2 384))
          (.block 1 2 268))
        (.split 2
          (.block 0 2 156)
          (.block 0 2 152)
          (.block 0 2 156)))
      (.split 3
        (.split 2
          (.split 0
            (.block 0 1 261)
            (.block 0 1 261)
            (.block 0 1 260))
          (.block 0 1 260)
          (.block 1 2 276))
        (.block 0 1 256)
        (.block 0 1 256))
      (.split 3
        (.block 0 2 152)
        (.block 0 2 144)
        (.block 0 2 152)))
    (.split 4
      (.block 0 1 256)
      (.block 0 1 256)
      (.block 0 1 256))
    (.split 4
      (.block 0 2 144)
      (.block 0 2 128)
      (.block 0 2 144))

theorem checked122 : certificate122.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 1)) 7 (some 2)) 6 (some 2)) = true := by
  decide +kernel
