# Lens registry

Read this file at the lens-selection step. Propose lenses from this table only.

| Lens | Agent | Frameworks | Best for | Skip when | Cost | ID |
|---|---|---|---|---|---|---|
| structure | req-lens-structure | fw-mece, fw-5w2h, fw-minto, fw-scqa | new_feature (short or vague) | A complete PRD already exists | S | ST |
| rootcause | req-lens-rootcause | fw-first-principles, fw-5-whys, fw-fishbone, fw-second-order | incident, system_change | Brand-new feature, no existing problem | M | RC |
| decision | req-lens-decision | fw-eisenhower, fw-swot-pestel, fw-regret-minimization, fw-cynefin | new_feature, solution_exploration (priority, scope) | A single item | S–M | DC |
| creative | req-lens-creative | fw-scamper, fw-six-hats, fw-lateral | solution_exploration | Clarifying only; direction already fixed | M | CV |
| critical | req-lens-critical | fw-paul-elder, fw-ladder-of-inference, fw-toulmin, fw-red-team | vague_high_risk, important new_feature | Small, clear requirement | L | CR |
| logical | req-lens-logical | fw-deductive-inductive, fw-syllogism, fw-abductive, fw-hypothesis-driven | incident, contradictory clauses | No symptom or rule to check | M | LG |
| systems | req-lens-systems | fw-iceberg, fw-feedback-loops, fw-stock-flow | system_change, vague_high_risk | Local change | M | SY |
| probabilistic | req-lens-probabilistic | fw-bayesian, fw-expected-value, fw-black-swan | vague_high_risk, tradeoffs | Clear, low-risk decision | S–M | PB |
| razors | req-lens-razors | fw-occam, fw-hanlon | mixed, over-scoped requirement | Requirement already minimal | S | RZ |

## Routing by requirement_type
- new_feature → structure, critical, decision
- incident → rootcause, logical
- system_change → systems, rootcause
- vague_high_risk → critical, probabilistic, systems
- solution_exploration → creative, decision
- mixed → union of matching rows, dedupe, then apply the preset cap
- other, or no match → structure, critical

## Presets
- quick = core agents only (no lens)
- standard = core + at most 3 lenses (default)
- deep = core + at most 5 lenses; the preset counts as confirmation
