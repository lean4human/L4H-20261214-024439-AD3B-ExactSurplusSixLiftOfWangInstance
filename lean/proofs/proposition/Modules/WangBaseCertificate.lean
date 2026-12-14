import WangCertificate000
import WangCertificate001
import WangCertificate002
import WangCertificate010
import WangCertificate011
import WangCertificate012
import WangCertificate020
import WangCertificate021
import WangCertificate022
import WangCertificate100
import WangCertificate101
import WangCertificate102
import WangCertificate110
import WangCertificate111
import WangCertificate112
import WangCertificate120
import WangCertificate121
import WangCertificate122
import WangCertificate200
import WangCertificate201
import WangCertificate202
import WangCertificate210
import WangCertificate211
import WangCertificate212
import WangCertificate220
import WangCertificate221
import WangCertificate222

private def wangFullCertificate : WangCertificate :=
  .split 8
    (.split 7
      (.split 6 certificate000 certificate001 certificate002)
      (.split 6 certificate010 certificate011 certificate012)
      (.split 6 certificate020 certificate021 certificate022))
    (.split 7
      (.split 6 certificate100 certificate101 certificate102)
      (.split 6 certificate110 certificate111 certificate112)
      (.split 6 certificate120 certificate121 certificate122))
    (.split 7
      (.split 6 certificate200 certificate201 certificate202)
      (.split 6 certificate210 certificate211 certificate212)
      (.split 6 certificate220 certificate221 certificate222))

private theorem andTrue {a b : Bool} (ha : a = true) (hb : b = true) :
    (a && b) = true := by
  simp [ha, hb]

theorem wangBaseUpper (a : Fin 9 → Fin 3) :
    ∃ i j : Fin 3, ∃ s t : Finset (Fin 9),
      i ≠ j ∧ Disjoint s t ∧ s ⊆ wangBundle a i ∪ wangBundle a j ∧
      t ⊆ wangBundle a i ∪ wangBundle a j ∧
      0 < min (wangValue i s) (wangValue i t) ∧
      88293 * wangValue i (wangBundle a i) ≤ 87151 * min (wangValue i s) (wangValue i t) := by
  apply wangFullCertificate.sound a (fun _ => none) (by simp)
  exact (andTrue (andTrue (andTrue checked000 (andTrue checked001 checked002)) (andTrue (andTrue checked010 (andTrue checked011 checked012)) (andTrue checked020 (andTrue checked021 checked022)))) (andTrue (andTrue (andTrue checked100 (andTrue checked101 checked102)) (andTrue (andTrue checked110 (andTrue checked111 checked112)) (andTrue checked120 (andTrue checked121 checked122)))) (andTrue (andTrue checked200 (andTrue checked201 checked202)) (andTrue (andTrue checked210 (andTrue checked211 checked212)) (andTrue checked220 (andTrue checked221 checked222))))))
