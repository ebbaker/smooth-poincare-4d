# Smooth inverse test amplitudes from the physical cometric and chiral Gram entries

30 November 2026, New York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input a3373c7d, pinned libraries, compact row inverse and direction cutoff. Lead selected GPT-6.2 Astra/ultra, bounded E helper configured GPT-6.2 Sol/ultra. Actual serving settings unavailable.

Own CompactHodgeSymbolAmplitude.lean and matching return. Define compactHodgeSymbolAmplitude (G : PoleModel → Matrix (Fin 4) (Fin 4) ℝ) (N : PoleModel → Fin 4 → Fin 4 → ℝ) (j : Fin 4) (z : PoleModel × PoleModel) : ℝ :=
(G z.1)⁻¹.mulVec (fun i => (∑ n : Fin 4, z.2 n * N z.1 n i) / (∑ k : Fin 4, ∑ n : Fin 4, z.2 k * z.2 n * G z.1 k n)) j.
Prove joint ContDiffAt at arbitrary (x,θ) where G,N entries are smooth in x, det G(x)≠0 and the stated nonzero denominator holds. Use a determinant/adjugate polynomial expression or continuous linear inverse on free modules; use the original Matrix nonsingular inverse, or equivalent explicitly proved formula. No assumed smoothness of the inverse. Apply your existing nested cutoff theorem to these amplitudes or leave integration to lead. Communicate exact definition / type quickly. Geometry and Fourier consumption are root owned. If convenient also provide a compact-support common bound for all j, but scalar theorem suffices.
