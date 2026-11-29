# Marked circle surgeries on the Baumslag–Solitar manifold

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex. Exact serving variant and reasoning effort unavailable. Planning baseline `57fe917a5a72`. The family is SP4-WGT. This is a setup record. The [opening choice](../brainstorm/notes/OPENING_20261129.md), [Claude’s §4](../../brainstorm/notes/claude/SMOOTH_INVARIANTS_FILTER_AND_CONSTRUCTIONS_20261128.md) and [28 November assessment](../../reviews/ASSESSMENT_OF_CLAUDE_REVIEW_20261128.md) identify the inputs and their evidence levels.

## The common manifold and its markings

Work in the oriented smooth category with closed four-manifolds. Circle surgery, its markings and all recognition statements use the smooth category. Metric, chirality and spin data enter only if a receiving investigation specifies them. Use the original signed generators $x,y$ of $Y=\#^2(S^1\times S^3)$, the first circle $r_1=x^{-1}y^2xy^{-3}$ and its given normal framing. Write $N_1=Y[r_1]$. Then
\[
G=\pi_1N_1=\langle x,y\mid x^{-1}y^2x=y^3\rangle,\qquad \varepsilon(x)=1,\quad\varepsilon(y)=0.
\]
A weight element normally generates $G$. In the construction of §4, an element with $\varepsilon(g)=\pm1$ has this property. Surgery removes $S^1\times\operatorname{int}D^3$ around a smooth representative and glues $D^2\times S^2$ through the specified framing, with opposite outward boundary orientations on the two faces. Killing the normal generator and increasing Euler characteristic from zero to two gives a closed homotopy four-sphere $\Sigma(g)$. The argument and its smooth identifications are inherited from the brainstorm. An input for this branch also specifies the orientation, first and second attaching maps and inverses, belt $\{0\}\times S^2$, and a coordinate ball in the common exterior with its outward boundary chart. [Original handle and attachment conventions](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Source and inspection record](../references/README.md)

Conjugacy, inversion and reflection $y\mapsto y^{-1}$ organize the unmarked family. The translation length $\ell$ counts stable letters in a cyclically Britton-reduced representative. A representative of $\varepsilon=-1$ fixes the enumeration convention. A different framing, reflection or inversion used in a marked comparison must say what it does to the chart and normal frame. Distinct word classes may yield diffeomorphic spheres.

## Finite opening catalog

| Circle or class | Inherited evidence and use |
| --- | --- |
| Meridian $x$ (or $x^{-1}$ in the enumeration) | $\Sigma(x)\cong S^4$. Standard comparator for both a signed diagram and any closed invariant. |
| Length three and alternating length five | Two classes at length three and four alternating classes at length five have supplied short AC paths. One convenient replay control is $x^{-2}yxy$. The previous assessment reran the short checks. |
| Two block-pattern mirror pairs at length five | The minus pair includes $r_2=x^{-1}yx^2y^{-1}x^{-2}$ and the symmetric presentation $P_1$. Minus and plus have separately reported links to $\mathrm{AK}(3)$. Unmarked recognition via those links is conditional. Series 05 prioritizes the missing minus $n=2$ moves. |
| Four further block-pattern mirror pairs | Previously matched to the following entries in Fagan et al.’s Table 2. “Unsolved” describes that search. A marked diagram and a decision by Master-2 would be needed to promote one as a new candidate. |

For $g(a,c)=x^{-3}y^a x y^{-1}x y^c$ use the ordered labels for $g$ and its reflection.

| $a$ | $c$ | $g$ | Reflection |
| ---: | ---: | ---: | ---: |
| $+1$ | $+1$ | $15_8$ | $15_5$ |
| $+1$ | $-1$ | $15_9$ | $15_3$ |
| $-1$ | $+1$ | $15_4$ | $15_7$ |
| $-1$ | $-1$ | $15_2$ | $15_6$ |

The counts before mirror identification at lengths $1,3,5$ are $1,2,16$. The first geometric comparison uses only the meridian and the last row, selected by lowest table label. Success is an independently readable four-dimensional marked diagram for the surgery and its standard comparator. If a specific exterior or attaching identification cannot be recovered, identify where and what the algebra already decides. [Word-to-table comparison](../../reviews/ASSESSMENT_OF_CLAUDE_REVIEW_20261128.md) · [Research plan](../research-plan/PLAN.md) · [Sole register](../research-progress/REGISTER.md)
