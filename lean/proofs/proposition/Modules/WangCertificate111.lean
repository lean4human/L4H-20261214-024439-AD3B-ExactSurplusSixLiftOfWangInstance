import WangCore

def certificate111 : WangCertificate :=
  .split 5
    (.split 4
      (.block 0 1 320)
      (.block 0 1 320)
      (.block 0 1 288))
    (.block 0 1 288)
    (.block 0 1 256)

theorem checked111 : certificate111.check (Function.update (Function.update (Function.update (fun _ : Fin 9 => (none : Option (Fin 3))) 8 (some 1)) 7 (some 1)) 6 (some 1)) = true := by
  decide +kernel
