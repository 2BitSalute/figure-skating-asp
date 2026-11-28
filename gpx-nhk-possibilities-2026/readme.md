**Concepts to review [from Claude]**

1. **Choice rules with bounds.** `1 { p(X,R) : rank(R) } 1 :- skater(X).` means "pick exactly one." Your unknown is the NHK result: each of the 12 skaters gets exactly one rank, and each rank goes to exactly one skater. The inverse direction (one skater per rank) is a second choice rule or a constraint, so look at how you'd state both.
2. **Conditional literals.** You just did these. The `: rank(R)` in point 1 is one. You'll use them again inside aggregates.
3. **Integrity constraints.** `:- body.` rules out answer sets. Useful for "no two skaters share a rank" and similar.
4. **Arithmetic in rule bodies.** Computing `Prior + NewPoints` with `=` and `+`. Remember that clingo only evaluates this once the variables are bound by other literals.
5. **Anonymous variable `_`.** Your facts have 6 fields, and most rules only need a few. `completed_skater(S,_,_,_,P,_)` saves a lot of typing.
6. **Aggregates, especially `#count` and `#sum`.** They work on sets of tuples, which is a classic trap. `#sum { V : ... }` collapses duplicate values, so include a distinguishing term, like `#sum { V,I : ... }`. You'll want `#count` to compute "how many skaters rank above me."
7. **Defining a total ordering.** You'll need a `beats(A,B)` relation built from points first, then tiebreakers, so that overall rank is derivable. Pin down the real ISU tiebreak order before you encode it. I haven't checked it, and I can look it up if you'd like.
8. **Deriving finalists.** Once you have an overall position per skater, `final_spots(N)` plus a comparison gives qualification. Alternates are probably just the next few positions, so check the rules for how they're chosen.
9. **`#show`.** Hide everything except the finalists, or the output will be unreadable.
10. **Projection and brave/cautious reasoning.** This is the most important one for "what's possible?" Without it you'll enumerate every rank permutation that leads to the same six finalists, and there are millions. Look at `--project` (so you only count distinct shown atoms) and `--enum-mode=brave` / `--enum-mode=cautious`. Brave tells you who can qualify in at least one scenario. Cautious tells you who qualifies in every one. Those may be more useful than a full list.

**Toy example on a different problem**

Choose exactly 2 of 4 items to maximize total value:

```clingo
item(a;b;c;d).
val(a,3). val(b,5). val(c,5). val(d,1).

2 { pick(I) : item(I) } 2.
#maximize { V,I : pick(I), val(I,V) }.
#show pick/1.
```

This uses a bounded choice rule, a conditional literal and `#maximize`, and shows why `I` belongs in the tuple. Both `b` and `c` have value 5, so without `I` they'd collapse into a single element of the set.

If you want, I can look up the ISU's tiebreak and alternate rules so your encoding follows the real ones.

Review Checklist [From Gemini]

1. Core Generator & Constraint Syntax

• Choice Rules with Exact Cardinalities (1 { ... } 1): You will need this twice: once to assign every NHK competitor exactly one rank (1..12), and once to ensure each rank (1..12) is assigned to exactly one competitor. Remember that forgetting the reverse cardinality constraint allows two skaters to tie for 1st place.
• Integrity Constraints (:- ... .): Headless rules used to prune invalid worlds (e.g., enforcing your threshold-crossing monotonicity so an NHK skater ranked higher can't cross a higher score threshold while a lower-ranked skater crosses a lower one).
• Conditional Literals (: inside aggregates or heads): Syntax like 1 { rank(S, R) : valid_rank(R) } 1 :- nhk_skater(S). Notice how the colon separates the generated atom from the domain condition.

2. Aggregates & Tuple Deduplication (The #1 Clingo Trap)

• #count, #min, #max, #sum:
	• You will use #min to compute BestRank (since 1 is better than 4), and #count to check how many eligible skaters strictly beat a given skater (beats(Other, Target))—if #count { Other : beats(Other, S) } < 6, then S qualifies!
	• Crucial Gotcha (Set Semantics): Clingo aggregates operate over sets of tuples, not multisets! For example, #sum { P : points(S, E, P) } will silently drop duplicate values if a skater scored 13 points in both events (#sum { 13; 13 } evaluates to 13, not 26!). Always include a distinguishing key in the tuple before the comma, like #sum { P, E : points(S, E, P) }.

3. Lexicographic Ordering & Negation as Failure (not)

• Strict Dominance (beats/2) vs. Sorting: In ASP, you rarely sort a list into indices 1..N. Instead, you define a strict partial/total order relation beats(A, B) using layered rules:
	1. A beats B if Points(A) > Points(B).
	2. A beats B if Points(A) == Points(B) and BestRank(A) < BestRank(B).
	3. A beats B if Points(A) == Points(B) and BestRank(A) == BestRank(B) and A wins the score tiebreaker.
• Default Negation (not): Useful for filtering out ineligible single-assignment skaters or defining "does not qualify" once you know who is in the top 6. Remember safety rules: every variable in a negated literal (not p(X)) must also appear in a positive body literal in the same rule so Clingo can ground it.

4. Performance & Control Features You Might Want

• Pools / Interval Notation (1..12): Shorthand for generating integer domains cleanly without writing 12 separate facts.
• Projective Solution Enumeration (#show + --project): If you only care about which sets of 6 skaters qualify (or specifically whether adam_siao_him_fa qualifies) rather than enumerating all 12! permutations of 8th through 12th place, put #show qualifies/1. in your file and run clingo --project 0 your_file.lp. Without --project, Clingo will output millions of duplicate answer sets that only differ in irrelevant bottom-table placements.
• Symmetry Breaking / Domain Pruning: Even with --project, grounding 12! permutations is slow (~479 million states). Review how to collapse irrelevant ranks (e.g., places 9..12 all award 0 points and cannot break ties for top 6, or skaters with ≤5 prior points can never reach 24 points) so Clingo solves in milliseconds instead of minutes.
