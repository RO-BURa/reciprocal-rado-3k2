# 역수 Rado 수 f₂(k): 3k²와 소수 거듭제곱

Made with AI assistance.

**상태 (2026-12-22):** 홀수 k 전체를 Lean 4 + Mathlib으로 형식화했다.
최종 정리 `RecipRado.f2_odd`: 홀수 k ≥ 4이고 소수 거듭제곱이 아니면, 모든 N에 대해 `Forces k N ↔ 3k² ≤ N`.
`sorry`, `native_decide`, 추가 공리 없음(`#print axioms`: propext, Classical.choice, Quot.sound).
짝수 k는 공개 Lean 결과(아래)를 인용한다. 두 저장소의 `Forces` 정의는 같다.
AI 독립 검토 1회를 거쳤고, 사람 검토 전이다.

**소수 거듭제곱 k (`primepower/`, 2026-12-22 추가):** 홀수 k ≥ 5 전부에서 3k² ≤ f₂(k) ≤ 3k² + 3k를 Lean으로 증명했다
(`RecipRado.f2_odd_bounds`, 표준 공리만). k ≡ 1 (mod 6)이면 상한은 3k² + (k−1)/2이다.
짝수 결과와 합치면 모든 k ≥ 4에서 f₂(k) = 3k² + O(k)이다(원 논문 열린 문제 5.3, 이차 상한).
하한도 올렸다: p ≥ 5면 f₂(p^m) ≥ 3p^{2m} + 3, m ≥ 2면 f₂(3^m) ≥ 3^{2m+1} + 4 (Lean `RecipRado.PP.f2_pp_bounds`, `f2_pp3_bounds`, 원 논문은 3k² + 1, 열린 문제 5.2).
손증명으로는 f₂(p^m) − 3p^{2m}이 p → ∞에서 한없이 커진다(`primepower/lower_bound.md`).
일반 하한 f₂(k) ≥ 3k² + ρ(k)도 Lean이다(p ≥ 5, `RecipRado.PP.f2_ge_rho`). f₂(k) = 3k² + ρ(k)의 상한 쪽은 일반 k에서 열려 있다(`primepower/general_formula.md`).
정확한 값은 k ≤ 47의 소수 거듭제곱에서 Lean 상한 + 완전 탐색 하한으로 구했다(27, 29, 31, 37, 41, 43, 47은 새 값).
계산한 모든 k에서 f₂(k) = 3k² + ρ(k) (ρ: 3k² 위 첫 '빨강 막힘' 수)이고, 이것을 추측으로 남긴다. 자세한 내용은 `primepower/README.md`.
이 작업에서 환원 정리의 Lean 임계값을 5001에서 49로 낮췄다(`General/Red1.lean`, `Red3.lean`, `Reduction.lean`).

## English summary

f₂(k) is the 2-colour Rado number of 1/x₁ + ⋯ + 1/x_k = 1/y (values may repeat).
Gaiser and Ramezanpour (arXiv 2607.04373, Conjecture 1.3) conjectured f₂(k) = 3k² for every k ≥ 4
that is not an odd prime power. Even k ≥ 4 was formalised in Lean by Cameron-Lyons/formal-math-lab
(number-theory/unit-fractions). This repository gives a computer-assisted proof of the remaining odd case
(`full_proof.md`): a reduction to one colour pattern, an infinite family k = 3m, a general lemma for
k = q·m with a coprime factor q ≥ 19, residue-class tables for q ∈ {5, 7, 9, 11, 13, 17}, and SAT checks
for 15 exceptional k. All 161 odd non-prime-power k with 15 ≤ k ≤ 549 have per-k certificates in Lean 4 + Mathlib
(`decide +kernel`, no `sorry`, no `native_decide`). The whole odd case is now formalised: `RecipRado.f2_odd` states that for odd k ≥ 4 that is not a
prime power, every N satisfies `Forces k N ↔ 3k² ≤ N`, with no `sorry`, no `native_decide` and only
the standard axioms (k ≤ 549 by per-k certificates, k > 549 by the general argument in
`lean/RecipRado/General`). Not yet reviewed by a human.

Odd prime powers (`primepower/`): `RecipRado.f2_odd_bounds` proves 3k² ≤ f₂(k) ≤ 3k² + 3k for every odd k ≥ 5
(3k² + (k−1)/2 when k ≡ 1 mod 6), so with the even case f₂(k) = 3k² + O(k) for all k ≥ 4, answering the
quadratic-upper-bound question (Problem 5.3 of arXiv 2607.04373). The proof combines the reduction theorem
(now formalised for odd k ≥ 49) with k-parametric identity families, one per residue class mod 36.
The lower bound is raised to f₂(p^m) ≥ 3p^{2m} + 3 for primes p ≥ 5 and f₂(3^m) ≥ 3^{2m+1} + 4 for m ≥ 2
(Lean `RecipRado.PP.f2_pp_bounds`, `f2_pp3_bounds`; the paper had 3k² + 1, Problem 5.2), and by a hand proof
f₂(p^m) − 3p^{2m} → ∞ as p → ∞ (`primepower/lower_bound.md`). Lean also proves f₂(k) ≥ 3k² + ρ(k) for p ≥ 5
(`RecipRado.PP.f2_ge_rho`), where ρ(k) is the least T with a solution of 1/(3k) = Σ 1/xᵢ in xᵢ ≤ 3k² + T, xᵢ ≠ 3k²;
the matching upper bound is open in general (`primepower/general_formula.md`).
Exact values for odd prime powers k ≤ 47 are computed (Lean upper bounds, complete-search lower bounds);
in every computed case f₂(k) = 3k² + ρ(k) for an explicit arithmetic quantity ρ(k), conjectured in general.

## 결과

**정리.** k ≥ 4이고 k가 홀수 소수의 거듭제곱이 아니면 f₂(k) = 3k².

- 하한 f₂(k) ≥ 3k² (k ≥ 3): 원 논문 Theorem 1.1, `lean/RecipRado/Lower.lean`.
- 짝수 k ≥ 4: 공개 Lean 저장소 Cameron-Lyons/formal-math-lab, number-theory/unit-fractions
  (folder 마지막 변경 커밋 8699f07, 2026-12-05). 그 `Forces` 정의는 이 저장소의 정의와 항목별로 같다
  (2색, 값 반복 허용, y와 xᵢ 모두 1 이상 N 이하). 그 저장소 파일은 여기에 넣지 않았다.
- 홀수 k: `full_proof.md`.

## 홀수 k 증명의 구조

1. **환원** (`odd_structure.md`): 홀수 k ≥ 9에서 단색 해 없는 색칠은 1, 2가 한 색, 3, 4가 다른 색(경우 H)뿐이다.
2. **k = 3m, 3 ∤ m** (`proof_3m.md`): 9, 27, 54, m, 2m, 4m을 강제하고 m mod 30240별 마지막 항등식 12벌.
3. **보조정리 G** (`full_proof.md` 4절): k = q·m, gcd(q, m) = 1, q ≥ 19, m > q면 경우 H가 모순. 손 증명.
4. **작은 q** (5절): q = 5, 7, 11, 13, 17은 m mod 2q² 나머지류 표, q = 7은 강제 사슬, q = 9는 분할 하나 추가.
5. **덮기** (6절): 위로 덮이지 않는 k > 713은 15개(모두 17·m)이고 각각 SAT와 Lean으로 확인.

## Lean 형식화 (`lean/CHECK.txt`)

- k ≤ 549: k별 증명서 161개. (처음에는 k ≤ 10001, 3733개였다. 일반 논법의 크기 조건을 다듬어 줄였다: 아래.)
- k > 549: 일반 논법을 그대로 형식화했다(`lean/RecipRado/General`). 환원 정리, 보조정리 G(q ≥ 13으로 낮춤),
  q = 11, 9, 7, 5 전용 구성(나머지류 표 없이 s = q − 1 등 한 가지 구성), k = 3m 가족(m mod 270 전수 decide).
  서로소 분해 k = a·b (a < b)의 작은 쪽 a로 경우를 나눈다: a ≥ 13이면 보조정리 G, a ∈ {3, 5, 7, 9, 11}이면 전용 정리.
  전용 정리의 조건은 b ≥ 130 (a = 3), 30 (a = 5), 72 (a = 7), 14 (a = 9), 50 (a = 11)이다.
  예전에는 2000, 1000, 1000, 14, 455였고, 크기 부등식을 정확히 잡아 낮췄다. k > 549이면 이 조건이 모두 성립한다.

## 검증 수준

- 손 증명: 사다리 경우, 빨강 엔진, 보조정리 G.
- 기호 검산(sympy): 환원의 k mod 4별 항등식, 3m 가족, q = 7 사슬.
- 유한 계산(Python, SAT): 작은 k, 나머지류 표, 예외 15개.
- Lean: 홀수 k 전체 (`RecipRado.f2_odd`, `lean/CHECK.txt`).

## 파일

- `full_proof.md`: 홀수 k 전체 증명.
- `odd_structure.md`, `proof_3m.md`, `general_H.md`: 각 부분의 자세한 설명.
- `proof_pow2.md`: k = 2^m 증명(짝수 k 공개 결과에 포함되는 별도 논법).
- `code/`: 탐색과 검산 스크립트. 주요 검산 진입점:
  - `verify_param.py data/paramcore_201_4.json` 등: 환원의 매개변수 항등식.
  - `check_odd_ladder.py`, `generic_small.py`: 사다리 경우, 작은 k.
  - `check_3m.py`: 3m 가족.
  - `lemmaG.py 301 3001`, `lemmaG2.py`: 보조정리 G.
  - `smallq.py 5 7 11 13 17`, `smallq9.py 20000`: 작은 q.
  - `coverage.py 715 765765`, `general_H.py`: 덮기와 예외 k.
  - C 생성기 `gen.c`, `gen4.c`는 실행 가능한 위치로 컴파일해서 쓴다(`gcc -O2 -o /tmp/rr/gen code/gen.c`).
- `data/`: 항등식 목록(`cores/k*.json`: SAT로 찾은 것, `cores_struct/k*.json`: `code/struct_cert.py`로 만든 구조화 목록), 매개변수 코어, 나머지류 표, 덮기 결과.
- `lean/`: Lean 4 + Mathlib 프로젝트(toolchain v4.37.0-rc2). `RecipRado/Basic.lean`(정의, 검사기, 건전성),
  `Lower.lean`(하한), `K*.lean`(각 k 증명서), `Summary.lean`(묶음 정리 `f2_oddNonPP`).
  빌드: `lake exe cache get && lake build RecipRado`.

Python 의존성: sympy, python-sat.
