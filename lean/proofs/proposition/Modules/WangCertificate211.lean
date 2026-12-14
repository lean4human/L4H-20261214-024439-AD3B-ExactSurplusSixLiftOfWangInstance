import WangCore

def certificate211 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.split 2
          (.split 0
            (.block 2 0 260)
            (.block 2 0 272)
            (.block 2 0 260))
          (.block 2 1 260)
          (.split 0
            (.split 1
              (.block 0 1 160)
              (.block 0 1 160)
              (.block 0 1 153))
            (.block 2 1 261)
            (.split 1
              (.block 0 1 160)
              (.block 0 1 160)
              (.block 0 1 152))))
        (.split 2
          (.block 0 1 156)
          (.block 0 1 156)
          (.block 0 1 152))
        (.split 2
          (.split 0
            (.block 2 0 260)
            (.block 2 1 265)
            (.split 1
              (.block 0 1 150)
              (.block 0 1 150)
              (.block 0 1 148)))
          (.block 2 1 268)
          (.split 0
            (.split 1
              (.block 0 1 147)
              (.block 0 1 147)
              (.block 0 1 145))
            (.block 2 1 320)
            (.split 1
              (.block 0 1 146)
              (.block 0 1 146)
              (.block 0 1 144)))))
      (.split 3
        (.block 0 1 152)
        (.block 0 1 152)
        (.block 0 1 144))
      (.split 3
        (.split 2
          (.split 0
            (.block 0 2 261)
            (.block 0 2 260)
            (.block 0 2 261))
          (.split 0
            (.block 0 2 257)
            (.block 0 2 256)
            (.block 0 2 257))
          (.block 0 2 260))
        (.block 0 1 136)
        (.block 0 2 256)))
    (.split 4
      (.block 0 1 144)
      (.block 0 1 144)
      (.block 0 1 128))
    (.split 4
      (.block 0 2 256)
      (.block 0 1 128)
      (.block 0 1 128))

theorem checked211 : certificate211.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 2)) 7 (some 1)) 6 (some 1)) = true := by
  decide +kernel
