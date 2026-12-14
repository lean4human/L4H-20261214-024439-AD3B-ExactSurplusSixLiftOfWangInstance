import WangCore

def certificate210 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.split 2
          (.block 1 0 168)
          (.block 2 0 288)
          (.block 1 0 160))
        (.split 2
          (.block 1 0 168)
          (.split 0
            (.block 1 0 192)
            (.block 2 0 272)
            (.block 1 0 168))
          (.split 0
            (.block 1 0 153)
            (.block 1 0 153)
            (.block 1 0 160)))
        (.split 2
          (.block 1 0 148)
          (.split 0
            (.block 1 0 176)
            (.block 2 0 288)
            (.block 1 0 148))
          (.split 0
            (.block 1 0 160)
            (.block 1 0 160)
            (.block 1 0 160))))
      (.split 3
        (.split 2
          (.block 1 0 168)
          (.split 0
            (.block 1 0 192)
            (.block 2 0 264)
            (.block 2 0 265))
          (.split 0
            (.block 1 0 153)
            (.block 1 0 153)
            (.block 1 0 160)))
        (.split 2
          (.block 2 0 260)
          (.block 2 1 260)
          (.split 0
            (.block 1 0 153)
            (.block 2 1 265)
            (.block 1 2 273)))
        (.split 2
          (.block 1 0 148)
          (.split 0
            (.block 2 0 265)
            (.block 2 1 265)
            (.split 1
              (.block 1 0 162)
              (.block 2 1 280)
              (.block 0 2 266)))
          (.split 0
            (.block 1 0 160)
            (.split 1
              (.block 1 0 160)
              (.block 1 0 160)
              (.block 0 2 266))
            (.block 1 2 273))))
      (.split 3
        (.split 2
          (.block 1 0 160)
          (.split 0
            (.block 1 0 168)
            (.block 2 0 288)
            (.block 1 0 160))
          (.split 0
            (.block 1 0 160)
            (.block 1 0 160)
            (.block 1 0 160)))
        (.split 2
          (.block 1 0 160)
          (.split 0
            (.block 1 0 168)
            (.block 2 1 265)
            (.split 1
              (.block 1 0 142)
              (.block 0 2 272)
              (.block 0 2 273)))
          (.split 0
            (.block 1 0 160)
            (.block 1 2 273)
            (.block 1 2 273)))
        (.split 2
          (.block 1 0 160)
          (.split 0
            (.block 1 0 133)
            (.split 1
              (.block 0 2 274)
              (.block 0 2 272)
              (.block 0 2 274))
            (.block 1 2 273))
          (.block 1 2 280))))
    (.split 4
      (.split 3
        (.split 2
          (.block 2 0 260)
          (.block 2 1 260)
          (.split 0
            (.block 2 0 273)
            (.block 2 1 288)
            (.split 1
              (.block 1 2 288)
              (.block 0 1 160)
              (.block 0 1 152))))
        (.split 2
          (.block 0 1 156)
          (.block 0 1 156)
          (.block 0 1 152))
        (.split 2
          (.split 0
            (.block 1 0 176)
            (.block 2 0 260)
            (.split 1
              (.block 0 1 150)
              (.block 0 1 150)
              (.block 0 1 148)))
          (.split 0
            (.block 2 1 288)
            (.block 2 1 268)
            (.block 2 1 268))
          (.split 0
            (.split 1
              (.block 0 1 147)
              (.block 0 1 147)
              (.block 0 1 145))
            (.split 1
              (.block 0 1 147)
              (.block 0 1 147)
              (.block 0 1 145))
            (.block 1 2 261))))
      (.split 3
        (.block 0 1 152)
        (.block 0 1 152)
        (.block 0 1 144))
      (.split 3
        (.split 2
          (.split 0
            (.block 1 0 168)
            (.block 2 0 260)
            (.block 0 2 264))
          (.split 0
            (.block 2 1 288)
            (.block 2 1 261)
            (.block 0 2 264))
          (.block 0 2 264))
        (.block 0 2 256)
        (.block 0 2 264)))
    (.split 4
      (.split 3
        (.split 2
          (.block 1 0 132)
          (.split 0
            (.block 1 0 140)
            (.split 1
              (.block 0 2 274)
              (.block 0 2 272)
              (.block 0 2 274))
            (.block 1 2 288))
          (.block 0 2 276))
        (.block 0 2 272)
        (.block 0 2 272))
      (.split 3
        (.block 0 2 264)
        (.block 0 2 256)
        (.block 0 2 264))
      (.block 0 2 272))

theorem checked210 : certificate210.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 2)) 7 (some 1)) 6 (some 0)) = true := by
  decide +kernel
