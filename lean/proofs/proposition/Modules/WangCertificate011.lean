import WangCore

def certificate011 : WangCertificate :=
  .split 5
    (.split 4
      (.split 3
        (.block 2 0 256)
        (.block 2 0 256)
        (.split 2
          (.block 2 0 272)
          (.block 2 0 256)
          (.block 2 0 272)))
      (.split 3
        (.block 2 0 256)
        (.block 2 1 144)
        (.block 2 1 144))
      (.split 3
        (.split 2
          (.block 2 0 272)
          (.block 2 0 256)
          (.block 2 0 272))
        (.split 2
          (.block 2 0 272)
          (.block 2 0 256)
          (.block 2 1 152))
        (.split 2
          (.block 2 0 272)
          (.block 2 0 256)
          (.split 0
            (.block 2 0 260)
            (.block 2 0 272)
            (.block 2 0 260)))))
    (.split 4
      (.split 3
        (.block 2 1 160)
        (.block 0 1 296)
        (.block 0 1 320))
      (.block 0 1 320)
      (.split 3
        (.block 0 1 288)
        (.block 0 1 288)
        (.block 0 1 288)))
    (.split 4
      (.split 3
        (.split 2
          (.block 2 0 272)
          (.block 2 0 256)
          (.split 0
            (.block 2 0 260)
            (.block 2 0 272)
            (.block 2 0 260)))
        (.split 2
          (.block 2 0 272)
          (.block 2 1 140)
          (.block 2 1 140))
        (.split 2
          (.block 2 0 272)
          (.block 2 1 140)
          (.split 0
            (.block 2 0 260)
            (.block 2 1 168)
            (.split 1
              (.block 2 1 168)
              (.block 0 1 274)
              (.block 2 1 161)))))
      (.split 3
        (.split 2
          (.block 0 1 280)
          (.block 0 1 280)
          (.block 0 1 280))
        (.block 0 1 280)
        (.block 0 1 272))
      (.split 3
        (.split 2
          (.block 2 0 272)
          (.block 2 1 148)
          (.split 0
            (.block 2 0 260)
            (.block 2 1 161)
            (.split 1
              (.block 2 1 161)
              (.block 0 1 266)
              (.block 0 2 265))))
        (.split 2
          (.block 2 1 152)
          (.block 0 1 268)
          (.block 0 1 264))
        (.split 2
          (.split 0
            (.block 2 0 260)
            (.block 2 0 272)
            (.split 1
              (.block 2 0 260)
              (.block 0 1 262)
              (.block 0 2 265)))
          (.block 2 1 168)
          (.split 0
            (.split 1
              (.block 0 2 265)
              (.block 0 1 259)
              (.block 0 2 265))
            (.block 2 1 141)
            (.split 1
              (.block 0 2 265)
              (.block 0 1 258)
              (.block 0 2 265))))))

theorem checked011 : certificate011.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 0)) 7 (some 1)) 6 (some 1)) = true := by
  decide +kernel
