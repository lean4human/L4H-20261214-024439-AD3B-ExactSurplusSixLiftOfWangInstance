import WangCore

def certificate102 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.split 2
          (.block 1 0 276)
          (.block 2 0 152)
          (.block 1 0 280))
        (.split 2
          (.block 1 0 276)
          (.block 2 1 264)
          (.split 0
            (.block 1 0 288)
            (.block 1 0 288)
            (.block 1 0 280)))
        (.split 2
          (.block 1 0 288)
          (.split 0
            (.block 1 0 261)
            (.block 2 0 152)
            (.block 1 0 288))
          (.split 0
            (.block 1 0 273)
            (.block 1 0 273)
            (.block 1 0 272))))
      (.split 3
        (.split 2
          (.block 1 0 276)
          (.block 2 1 272)
          (.split 0
            (.block 1 0 288)
            (.block 1 0 288)
            (.block 1 0 280)))
        (.split 2
          (.block 2 0 160)
          (.block 2 1 260)
          (.split 0
            (.block 1 0 288)
            (.block 2 1 273)
            (.block 1 2 273)))
        (.split 2
          (.block 1 0 288)
          (.split 0
            (.block 2 0 160)
            (.block 2 1 273)
            (.block 2 1 273))
          (.split 0
            (.block 1 0 273)
            (.split 1
              (.block 1 0 275)
              (.block 0 1 274)
              (.block 1 2 275))
            (.block 1 2 273))))
      (.split 3
        (.split 2
          (.block 1 0 268)
          (.split 0
            (.block 1 0 261)
            (.block 2 0 152)
            (.block 1 0 268))
          (.split 0
            (.block 1 0 265)
            (.block 1 0 265)
            (.block 1 0 264)))
        (.split 2
          (.block 1 0 268)
          (.split 0
            (.block 1 0 261)
            (.block 2 1 273)
            (.block 2 1 273))
          (.split 0
            (.block 1 0 265)
            (.split 1
              (.block 1 0 267)
              (.block 1 2 275)
              (.block 1 2 275))
            (.block 1 2 273)))
        (.split 2
          (.block 1 0 260)
          (.split 0
            (.block 1 0 288)
            (.block 2 1 273)
            (.split 1
              (.block 1 0 262)
              (.block 1 2 275)
              (.block 1 2 275)))
          (.block 1 2 280))))
    (.split 4
      (.split 3
        (.split 2
          (.block 2 0 152)
          (.block 0 1 280)
          (.split 0
            (.block 2 0 140)
            (.block 2 1 288)
            (.split 1
              (.block 0 1 280)
              (.block 0 1 280)
              (.block 0 1 280))))
        (.block 0 1 280)
        (.block 0 1 272))
      (.block 0 1 272)
      (.split 3
        (.block 0 1 264)
        (.block 0 1 264)
        (.block 0 1 256)))
    (.split 4
      (.split 3
        (.split 2
          (.block 1 0 280)
          (.split 0
            (.split 1
              (.block 1 0 275)
              (.block 1 0 275)
              (.block 0 2 160))
            (.block 2 1 288)
            (.block 1 2 288))
          (.block 1 2 260))
        (.split 2
          (.split 0
            (.block 1 0 273)
            (.split 1
              (.block 1 0 275)
              (.block 0 1 263)
              (.block 0 1 264))
            (.block 1 0 280))
          (.split 0
            (.block 2 1 288)
            (.block 2 1 268)
            (.block 1 2 261))
          (.block 1 2 268))
        (.split 2
          (.split 0
            (.block 0 2 157)
            (.block 0 2 156)
            (.block 0 2 157))
          (.block 0 2 152)
          (.block 0 2 156)))
      (.split 3
        (.split 2
          (.split 0
            (.block 1 0 273)
            (.block 0 1 264)
            (.block 1 0 280))
          (.block 0 1 264)
          (.block 1 2 288))
        (.block 0 1 264)
        (.block 0 1 256))
      (.split 3
        (.block 0 2 152)
        (.block 0 2 144)
        (.block 0 2 152)))

theorem checked102 : certificate102.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 1)) 7 (some 0)) 6 (some 2)) = true := by
  decide +kernel
