import WangCore

def certificate200 : WangCertificate :=
  .split 5
    (.split 4
      (.block 1 0 160)
      (.split 3
        (.block 1 0 160)
        (.block 1 0 160)
        (.block 1 0 160))
      (.split 3
        (.block 1 0 160)
        (.block 1 0 160)
        (.block 1 0 160)))
    (.split 4
      (.split 3
        (.split 2
          (.block 1 0 168)
          (.block 1 0 168)
          (.block 1 0 160))
        (.split 2
          (.block 1 0 168)
          (.split 0
            (.block 1 0 192)
            (.block 1 0 192)
            (.block 1 0 168))
          (.block 1 0 160))
        (.split 2
          (.block 1 0 148)
          (.block 1 0 148)
          (.block 1 0 160)))
      (.split 3
        (.split 2
          (.block 1 0 168)
          (.split 0
            (.block 1 0 192)
            (.block 1 0 192)
            (.block 1 0 168))
          (.block 1 0 160))
        (.split 2
          (.block 1 0 168)
          (.split 0
            (.block 1 0 192)
            (.block 2 1 260)
            (.block 1 0 168))
          (.split 0
            (.block 1 0 153)
            (.block 1 0 153)
            (.block 1 0 160)))
        (.split 2
          (.block 1 0 148)
          (.split 0
            (.block 1 0 176)
            (.block 2 1 260)
            (.block 1 0 148))
          (.split 0
            (.block 1 0 160)
            (.block 1 0 160)
            (.block 1 0 160))))
      (.split 3
        (.split 2
          (.block 1 0 160)
          (.block 1 0 160)
          (.block 1 0 160))
        (.split 2
          (.block 1 0 160)
          (.split 0
            (.block 1 0 168)
            (.block 2 1 260)
            (.block 1 0 160))
          (.split 0
            (.block 1 0 160)
            (.block 1 0 160)
            (.block 1 0 160)))
        (.split 2
          (.block 1 0 160)
          (.split 0
            (.block 1 0 133)
            (.block 1 0 133)
            (.block 1 0 160))
          (.block 1 2 272))))
    (.split 4
      (.split 3
        (.block 1 0 144)
        (.block 1 0 144)
        (.block 1 0 144))
      (.split 3
        (.block 1 0 144)
        (.split 2
          (.block 1 0 132)
          (.block 1 0 132)
          (.block 1 0 144))
        (.split 2
          (.block 1 0 132)
          (.block 1 0 132)
          (.block 0 2 288)))
      (.split 3
        (.block 1 0 136)
        (.block 0 2 320)
        (.block 0 2 296)))

theorem checked200 : certificate200.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 2)) 7 (some 0)) 6 (some 0)) = true := by
  decide +kernel
