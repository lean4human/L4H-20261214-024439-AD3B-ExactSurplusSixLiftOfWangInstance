import WangCore

def certificate201 : WangCertificate :=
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
            (.block 2 0 288))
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
            (.block 2 1 273)
            (.block 1 2 273)))
        (.split 2
          (.block 1 0 148)
          (.split 0
            (.block 2 0 265)
            (.block 2 1 273)
            (.split 1
              (.block 2 1 273)
              (.block 2 1 282)
              (.block 2 1 282)))
          (.split 0
            (.block 1 0 160)
            (.split 1
              (.block 1 0 160)
              (.block 1 2 275)
              (.block 1 2 275))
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
            (.block 2 1 273)
            (.split 1
              (.block 1 0 142)
              (.block 2 1 282)
              (.block 0 2 274)))
          (.split 0
            (.block 1 0 160)
            (.block 1 2 273)
            (.block 1 2 273)))
        (.split 2
          (.block 1 0 160)
          (.split 0
            (.block 1 0 133)
            (.split 1
              (.block 2 1 273)
              (.block 2 1 282)
              (.block 0 2 280))
            (.block 1 2 273))
          (.block 1 2 280))))
    (.split 4
      (.split 3
        (.split 2
          (.block 2 0 260)
          (.block 2 1 260)
          (.split 0
            (.block 2 0 265)
            (.block 2 1 288)
            (.split 1
              (.block 1 2 288)
              (.block 0 1 160)
              (.block 1 2 290))))
        (.split 2
          (.split 0
            (.block 0 1 157)
            (.block 0 1 157)
            (.block 0 1 156))
          (.block 0 1 156)
          (.block 0 1 152))
        (.split 2
          (.split 0
            (.block 2 0 265)
            (.block 2 0 260)
            (.split 1
              (.block 2 0 280)
              (.block 0 1 150)
              (.block 0 2 263)))
          (.split 0
            (.block 2 1 288)
            (.block 2 1 268)
            (.block 2 1 268))
          (.split 0
            (.split 1
              (.block 0 2 263)
              (.block 0 1 147)
              (.block 0 2 263))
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
            (.block 2 0 265)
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
            (.split 1
              (.block 0 2 280)
              (.block 0 2 280)
              (.block 0 2 280))
            (.split 1
              (.block 0 2 280)
              (.block 0 2 280)
              (.block 0 2 280))
            (.block 1 2 288))
          (.block 0 2 280))
        (.block 0 2 272)
        (.block 0 2 280))
      (.split 3
        (.block 0 2 264)
        (.block 0 2 256)
        (.block 0 2 264))
      (.block 0 2 272))

theorem checked201 : certificate201.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 2)) 7 (some 0)) 6 (some 1)) = true := by
  decide +kernel
