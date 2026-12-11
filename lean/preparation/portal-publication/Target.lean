import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let respectsEdges {V : Type} (adj : V → V → Prop) (f : Fin 6 → V) : Prop :=
    adj (f 0) (f 1) ∧ adj (f 0) (f 2) ∧ adj (f 1) (f 2) ∧
      adj (f 2) (f 3) ∧ adj (f 3) (f 4) ∧ adj (f 3) (f 5)
  let edgeDensity (n : ℕ) (H : SimpleGraph (Fin n)) : ℝ :=
    let orderedEdges := Finset.univ.filter (fun p : Fin n × Fin n => H.Adj p.1 p.2)
    (orderedEdges.card : ℝ) / (n : ℝ) ^ 2
  let homDensity (n : ℕ) (H : SimpleGraph (Fin n)) : ℝ :=
    let homomorphisms := Finset.univ.filter (respectsEdges H.Adj)
    (homomorphisms.card : ℝ) / (n : ℝ) ^ 6
  let profile : Set (ℝ × ℝ) :=
    closure {p | ∃ (n : ℕ) (_hn : 0 < n) (H : SimpleGraph (Fin n)),
      p = (edgeDensity n H, homDensity n H)}
  let weight (beta q : ℝ) (a : Fin 3) : ℝ :=
    let yellow := Real.sqrt beta * q
    let nonred := Real.sqrt (1 - beta * (1 - q ^ 2))
    if a = 0 then 1 - nonred else if a = 1 then yellow else nonred - yellow
  let classAllowed (a b : Fin 3) : Prop :=
    a = 0 ∨ b = 0 ∨ (a = 1 ∧ b = 1)
  let tDensity (beta q : ℝ) : ℝ :=
    (Finset.univ.filter (respectsEdges classAllowed)).sum
      (fun f => Finset.univ.prod (fun i => weight beta q (f i)))
  let attains (beta q : ℝ) : Prop :=
    IsGreatest {d : ℝ | (beta, d) ∈ profile} (tDensity beta q)
  exact ∃ gamma ∈ Set.Ioo (0 : ℝ) 1,
    (∀ beta ∈ Set.Icc (0 : ℝ) gamma,
      ∃ q ∈ Set.Ioo (0 : ℝ) 1, attains beta q) ∧
    (∀ beta ∈ Set.Icc gamma (1 : ℝ), attains beta 1)
