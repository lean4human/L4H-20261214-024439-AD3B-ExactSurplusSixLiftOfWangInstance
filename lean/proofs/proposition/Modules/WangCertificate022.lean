import WangCore

def certificate022 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.block 1 0 256)
        (.split 2
          (.block 1 0 272)
          (.block 1 0 272)
          (.block 1 0 256))
        (.block 1 0 256))
      (.split 3
        (.split 2
          (.block 1 0 272)
          (.block 1 0 272)
          (.block 1 0 256))
        (.split 2
          (.block 1 0 272)
          (.block 1 2 132)
          (.block 1 0 256))
        (.block 1 2 144))
      (.split 3
        (.block 1 0 256)
        (.block 1 2 144)
        (.block 1 2 144)))
    (.split 4
      (.split 3
        (.split 2
          (.block 1 0 272)
          (.split 0
            (.block 1 0 265)
            (.block 1 2 133)
            (.block 1 2 133))
          (.block 1 2 160))
        (.split 2
          (.split 0
            (.block 1 0 265)
            (.block 1 0 265)
            (.block 1 0 272))
          (.split 0
            (.block 1 2 160)
            (.split 1
              (.block 1 2 168)
              (.block 1 2 168)
              (.block 0 2 274))
            (.block 1 2 168))
          (.block 1 2 160))
        (.split 2
          (.block 1 0 272)
          (.block 1 2 160)
          (.block 1 2 160)))
      (.split 3
        (.split 2
          (.split 0
            (.block 1 0 265)
            (.block 1 0 265)
            (.block 1 0 272))
          (.split 0
            (.block 1 2 148)
            (.split 1
              (.block 1 2 176)
              (.block 0 1 265)
              (.block 0 2 266))
            (.block 1 2 176))
          (.block 1 2 148))
        (.split 2
          (.split 0
            (.block 1 0 265)
            (.block 1 2 153)
            (.block 1 0 272))
          (.split 0
            (.block 1 2 168)
            (.block 2 1 141)
            (.block 1 2 192))
          (.block 1 2 168))
        (.split 2
          (.block 1 2 160)
          (.block 0 2 264)
          (.block 0 2 268)))
      (.split 3
        (.split 2
          (.block 0 2 280)
          (.block 0 2 280)
          (.block 0 2 280))
        (.block 0 2 272)
        (.block 0 2 280)))
    (.split 4
      (.split 3
        (.block 1 2 160)
        (.block 0 2 320)
        (.block 0 2 296))
      (.split 3
        (.block 0 2 288)
        (.block 0 2 288)
        (.block 0 2 288))
      (.block 0 2 320))

theorem checked022 : certificate022.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 0)) 7 (some 2)) 6 (some 2)) = true := by
  decide +kernel
