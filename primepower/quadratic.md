# 홀수 k의 이차 상한 f₂(k) ≤ 6k²

작성: AI Assistant, 2026-12-22

## 정리

k ≥ 3이 홀수이면 {1, …, 6k²}를 어떻게 2색으로 칠해도 1/x₁ + ⋯ + 1/x_k = 1/y의 단색 해(값 반복 허용)가 있다.
즉 f₂(k) ≤ 6k²이다. k가 홀수 소수의 거듭제곱이어도 성립한다.

Lean: `RecipRado.f2_odd_le_six` (`lean/RecipRado/Quadratic.lean`), `#print axioms` = propext, Classical.choice, Quot.sound.

짝수 k ≥ 4는 공개 Lean 결과(Cameron-Lyons/formal-math-lab, number-theory/unit-fractions)가 f₂(k) = 3k²를 준다.
합치면 **모든 k ≥ 3에서 f₂(k) ≤ 6k²**이다. 이것은 Gaiser–Ramezanpour(arXiv 2607.04373)의 열린 문제 5.3
("모든 k ≥ 4에서 f₂(k)의 이차 상한을 찾아라")과 Gaiser–Zavhorodko(arXiv 2612.02949)가 다시 적은 질문에 답한다.
지금까지 알려진 일반 상한은 삼차식 6k(k+1)(k+2)였다.

## 증명

**환원 정리** (reciprocal-rado/odd_structure.md, Lean `RecipRado.Gen.reduce`).
홀수 k ≥ 9이고 c : [1, 3k²] → {R, B}에 단색 해가 없으면 c(1) = c(2) ≠ c(3) = c(4)이다.
이 정리의 증명은 k의 소인수 구조를 쓰지 않으므로 소수 거듭제곱에도 그대로 성립한다.

**2배 축소.** c가 [1, 2M]에서 단색 해가 없으면 c'(v) = c(2v)도 [1, M]에서 단색 해가 없다.
c'의 단색 해 (y; x₁, …, x_k)에 2를 곱한 (2y; 2x₁, …, 2x_k)는 c의 단색 해이기 때문이다.

**증명.** c : [1, 6k²] → {R, B}에 단색 해가 없다고 하자.
- c를 [1, 3k²]로 제한하면 환원 정리에서 c(2) = c(1) ≠ c(4).
- c'(v) = c(2v)는 [1, 3k²]에서 단색 해가 없으므로 환원 정리에서 c'(2) = c'(1), 즉 c(4) = c(2).

두 결론이 모순이다. ∎

큰 k(매개변수 항등식)에서는 환원 정리가 쓰는 수가 3k(k−1) 이하라서 같은 논법으로 f₂(k) ≤ 6k(k−1)도 나오지만,
Lean에서는 6k²로 적었다.

## Lean 구성

- `General/Reduction.lean`: 환원 정리. 원래 Lean 판은 k ≥ 5001이었는데, 매개변수 항등식 파일
  `General/Red1.lean`(k ≡ 1 mod 4, k ≥ 49), `General/Red3.lean`(k ≡ 3 mod 4, k ≥ 35)을
  `code/lean_gen/gen_red.py`로 다시 생성해 **k ≥ 49**로 낮췄다. 사다리 경우(`Ladder.lean`)는 원래 모든 홀수 k ≥ 5.
- `General/Double.lean`: `NoSol.mono`, `NoSol.double`(2배 축소), `forces_six`(홀수 k ≥ 49).
- `Small/S{k}.lean`: 홀수 소수 거듭제곱 9 ≤ k ≤ 47은 환원 핵심 항등식과 그것을 2배 한 항등식으로 만든
  증명서(`Forces k (6k²)`), k = 3, 5, 7은 정확한 값 `Forces k f₂(k)`.
- `K15`, `K21`, `K33`, `K35`, `K39`, `K45`: 이전 작업의 증명서(`Forces k (3k²)`), 그대로 복사.
- `Quadratic.lean`: k < 49는 위 증명서, k ≥ 49는 `forces_six`로 `f2_odd_le_six`.

빌드: `lake exe cache get && lake build RecipRado` (toolchain v4.37.0-rc2, Mathlib f5b7d335).
