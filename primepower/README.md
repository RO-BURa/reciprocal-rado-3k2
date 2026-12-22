# 역수 Rado 수: k가 홀수 소수의 거듭제곱일 때

Made with AI assistance.

f₂(k)는 {1, …, n}을 어떻게 2색으로 칠해도 1/x₁ + ⋯ + 1/x_k = 1/y의 단색 해(값 반복 허용)가 생기는 가장 작은 n이다.
k가 홀수 소수의 거듭제곱이 아니면 f₂(k) = 3k²이다(짝수: 공개 Lean, 홀수: `../reciprocal-rado`).
이 폴더는 남은 경우, k = 3, 5, 7, 9, 11, 13, 17, 19, 23, 25, 27, …를 다룬다.
원 논문(Gaiser–Ramezanpour, arXiv 2607.04373)은 이 경우 f₂(k) ≥ 3k² + 1만 보였다(열린 문제 5.2).

**상태 (2026-12-22):** AI Assistant의 계산과 Lean 형식화. 사람 검토 전.

## 결과

### 0. 주 정리 (Lean): 모든 홀수 k ≥ 5에서 3k² ≤ f₂(k) ≤ 3k² + 3k

`RecipRado.f2_odd_bounds` (`lean/RecipRado/PrimePower/Final.lean`, 표준 공리만).
k ≡ 1 (mod 6)이면 상한은 3k² + (k−1)/2이고, k = 13, 19, 25, 31, 37, 43, 61, 67에서 정확한 값과 같다.
짝수 k의 공개 결과와 합치면 모든 k ≥ 4에서 f₂(k) = 3k² + O(k)이다. 증명은 `linear_upper.md`:
환원 정리(경우 H) 위에, k mod 36의 나머지류마다 k의 식으로 된 항등식 13~26개가 w(k)를 칠할 수 없게 만든다.

### 0″. 일반 공식 (`general_formula.md`)

ρ(k)를 1/(3k) = Σ 1/xᵢ (xᵢ ≤ 3k² + T, xᵢ ≠ 3k²)가 풀리는 가장 작은 T로 두면,
p ≥ 5인 모든 소수 거듭제곱에서 **3k² + ρ(k) ≤ f₂(k) ≤ 3k² + 3k**이다(하한 `RecipRado.PP.f2_ge_rho`, Lean).
ρ(k) ≤ k − 2 (k ≡ 1 mod 6이면 (k−1)/2)도 Lean이다. k ≡ 1 (mod 6), k ≥ 49이면 ρ(k) = (k−1)/2일 때 f₂(k) = 3k² + (k−1)/2가 정확히 정해진다(`Cond.lean`). 그래서 f₂(61) = 11193, f₂(67) = 13500도 새로 정해졌다(`rho_research.md`).
지수 m ≥ 2인 소수 거듭제곱에서는 ρ(p^m) ≤ 3p^((m+3)/2)이고 ρ(k)/k → 0이다(Lean `rho_pp_sqrt`, `rho_pp_tendsto`). 그래서 이런 k에서 f₂(k) − 3k²의 하한 ρ(k)는 k보다 훨씬 작다. f₂(k) = 3k² + ρ(k)는 k = 7과 9 ≤ k ≤ 47에서 성립하고,
일반 k의 상한 쪽은 막혀 있다(이유는 `general_formula.md`). ρ 자체에는 닫힌 식이 없어 보인다.

### 0′. 새 하한 (Lean): f₂(k) ≥ 3k² + 3

**정리.** p ≥ 5가 소수이고 m ≥ 1이면 f₂(p^m) ≥ 3p^{2m} + 3. m ≥ 2이면 f₂(3^m) ≥ 3^{2m+1} + 4.
(`RecipRado.PP.lower_pp_ge5`, `RecipRado.PP.lower_pp_3`, 묶음 `f2_pp_bounds`, `f2_pp3_bounds`,
`lean/RecipRado/PrimePower/LowerPP.lean`, `Summary.lean`, 표준 공리만.) k = 3은 f₂(3) = 40이다.

원 논문은 f₂(k) ≥ 3k² + 1까지였다(열린 문제 5.2). 색칠은 파랑 [3, 3k−1] ∪ {3k²}, 빨강 나머지 [1, 3k² + T]이다.
빨강의 y = 3k 경우가 핵심이다: 크기로 Σ(3k² − xᵢ) ≤ T(k − 1)이고, p진 논법으로 k의 배수인 항이 정확히 필요한데
그 항은 많아야 하나이고 3k² − k뿐이라 1/3 − 1/(3k−1) ≡ 0 (mod p), 즉 p | 4가 되어 모순이다.
손증명은 더 강하다: f₂(p^m) ≥ 3p^{2m} + 1 + W(p)이고 W(p) → ∞ (`lower_bound.md`). Lean은 W(p) ≥ 2인 부분만 담았다.

### 1. 이차 상한 (Lean, 일반 정리, 주 정리보다 약함)

**정리.** 모든 홀수 k ≥ 3에서 f₂(k) ≤ 6k². (`RecipRado.f2_odd_le_six`, 표준 공리만.)

짝수 k의 공개 결과와 합치면 모든 k ≥ 3에서 f₂(k) ≤ 6k²이고, 원 논문의 열린 문제 5.3(이차 상한)에 답한다.
증명은 환원 정리를 색칠 c와 v ↦ c(2v)에 함께 쓰는 두 줄 논법이다. 자세한 내용은 `quadratic.md`.

### 2. 정확한 값

| k | f₂(k) | f₂ − 3k² | 상한 | 하한 |
|---|---|---|---|---|
| 3 | 40 | 13 | Lean `S3` | 전수 열거 + SAT |
| 5 | 80 | 5 | Lean `S5` | 전수 열거 + SAT |
| 7 | 150 | 3 | Lean `S7` | 전수 열거 + SAT |
| 9 | 252 | 9 | Lean `E9` | 완전 탐색 |
| 11 | 372 | 9 | Lean `E11` | 완전 탐색 |
| 13 | 513 | 6 | Lean `E13` | 완전 탐색 |
| 17 | 880 | 13 | Lean `E17` | 완전 탐색 |
| 19 | 1092 | 9 | Lean `E19` | 완전 탐색 |
| 23 | 1608 | 21 | Lean `E23` | 완전 탐색 |
| 25 | 1887 | 12 | Lean `E25` | 완전 탐색 |
| 27 | 2200 | 13 | Lean `E27` | 완전 탐색 |
| 29 | 2550 | 27 | Lean `E29` | 완전 탐색 |
| 31 | 2898 | 15 | Lean `E31` | 완전 탐색 |
| 37 | 4125 | 18 | Lean `E37` | 완전 탐색 |
| 41 | 5070 | 27 | Lean `E41` | 완전 탐색 |
| 43 | 5568 | 21 | Lean `E43` | 완전 탐색 |
| 47 | 6647 | 20 | Lean `E47` | 완전 탐색 |
| 61 | 11193 | 30 | Lean `Cond` (3k² + (k−1)/2) | ρ(61) = 30 계산 + Lean `f2_ge_rho` |
| 67 | 13500 | 33 | Lean `Cond` (3k² + (k−1)/2) | ρ(67) = 33 계산 + Lean `f2_ge_rho` |

k ≤ 25 값은 원 논문 표(증명서 없는 SAT 계산)와 모두 같다. k = 27, 29, 31, 37, 41, 43, 47, 61, 67은 새 값이다.
Lean 상한 증명서(`E{k}`)는 환원 정리를 가정으로 두지 않고 항등식 목록과 결정 트리만으로 `Forces k f₂(k)`를 보인다.
하한은 f₂(k) − 1까지의 색칠을 실제로 주고 단색 해가 없음을 완전 탐색(`code/valsearch.py`)으로 확인했다. k별 정확한 하한은 아직 Lean이 아니고, Lean 하한은 아래 0′의 일반 정리(3k² + 3, 3k² + 4)까지다.

### 3. 하한만 확인한 값

| k | 49 | 53 | 59 | 71 | 73 |
|---|---|---|---|---|---|
| f₂(k) − 3k² ≥ | 17 | 28 | 26 | 35 | 21 |

### 4. 규칙: f₂(k) = 3k² + ρ(k)

N = 3k²로 두고, **ρ(k)** = 1/(3k) = 1/x₁ + ⋯ + 1/x_k가 x_i ∈ [3k, N+t] \ {N}에서 처음 풀리는 t (N+t를 반드시 씀).

- **하한 f₂(k) ≥ N + ρ(k)** (ρ(k) ≤ k일 때, 모든 k에서 확인): 파랑 = [3, 3k−1] ∪ {N}, 빨강 = 나머지 ≤ N+ρ−1.
  파랑은 원 논문 정리 3.1(p진 논법), 빨강은 y ∈ {1, 2}와 y ≥ 3k+1이 크기로 불가능하고 y = 3k는 ρ의 정의로 불가능.
- **상한**: 계산한 모든 k (9 ≤ k ≤ 43)에서 f₂(k) = N + ρ(k). 수 N + ρ는 빨강이면 위 해, 파랑이면 작은 수와의 해
  (예: k = 13에서 6, 27, 38과 513으로 1/3을 만드는 해, `data/rho_table*.jsonl`의 `blue`)가 생긴다.
  나머지 수의 색은 경우 H에서 강제된다(증명서가 이 강제를 담고 있다).

**추측.** 모든 홀수 소수 거듭제곱 k ≥ 7에서 f₂(k) = 3k² + ρ(k). 하한 쪽은 p ≥ 5에서 Lean 정리다(`f2_ge_rho`).

ρ(k)의 명시적 상한 (빨강 해를 직접 줌):
- k ≡ 1 (mod 6): w = (3k−1)(2k+1)/2 = 3k² + (k−1)/2이고 1/(3k) = ((k−1)/3)·1/(k(3k−1)) + ((2k+1)/3)·1/w.
  그래서 ρ(k) ≤ (k−1)/2. (k = 13, 19, 25, 31, 37, 43, 61, 67에서 등호.)
- k ≡ 5 (mod 6): w = (3k−2)(k+1) = 3k² + k − 2이고 1/(3k) = ((k−2)/3)·1/(k(3k−2)) + ((2k+2)/3)·1/w.
  그래서 ρ(k) ≤ k − 2. (k = 11, 23, 29에서 등호, 17, 41, 47, 53, 59, 71은 더 작다.)

ρ 자체는 k마다 불규칙하다(예: k = 49에서 17, 73에서 21). 단순한 닫힌 식은 없어 보인다.

## 방법

- `code/valsearch.py`: 한 색 안에서 단색 해가 있는지 **완전 탐색**. 남은 합 a/q의 분모에 p^e가 있으면
  남은 항 중 하나는 p^e의 배수라는 사실로 가지를 고른다(무순서 탐색 + 상태 기억).
  작은 k에서 전수 열거(`code/enum.c`)와 무작위 색칠 500개로 대조했다(`code/validate3.py`).
- `code/cegar.py`: [1, n] 전체에서 반례 유도 SAT (k ≥ 9는 환원 정리로 1, 2 빨강, 3, 4 파랑을 가정).
- `code/scegar.py`: 작은 집합 S 위의 반례 유도 SAT. 살아남은 색칠은 틀(빨강/파랑 기본값)로 [1, n]에 확장해
  완전 탐색하고, 찾은 해의 수를 S에 더한다. k = 43에서 몇 분이 걸린다.
- `code/framecegar.py`: 틀 모형(빨강 {1,2} ∪ [3k, 3k²−3k−1], 파랑 [3, 3k−1], 나머지 자유)으로 하한 색칠을 찾는다.
- `code/rho_fast.py`: ρ(k)와 N+ρ의 파랑 막힘.
- `code/lean_gen/`: Lean 생성기 (`gen_red.py` 환원 항등식, `smallcert.py` 작은 k, `exactcert.py` 정확한 상한).
- `code/param/`: 매개변수 증명서 탐색(`pfam.py`), 기호 검산(`verify_pfam.py`), Lean 생성(`gen_pfam.py`, `gen_wrap.py`, `gen_final.py`).

## 파일

- `linear_upper.md`: 주 정리 3k² ≤ f₂(k) ≤ 3k² + 3k.
- `rho_research.md`: ρ(k) 연구(조건부 정확한 값, 두 값 해 보조정리, 매끄러운 수와의 관계, 추측).
- `general_formula.md`: 일반 공식 f₂(k) = 3k² + ρ(k)의 현황(증명한 하한, 막힌 상한).
- `lower_bound.md`: 새 하한 f₂(p^m) ≥ 3p^{2m} + 1 + W(p)의 손증명.
- `quadratic.md`: 이차 상한 증명(2배 축소).
- `data/`: `cegar_k*.json`(전체 CEGAR), `scegar_k*.json`(작은 집합 CEGAR, 경우 H), `frame_k*.json`(하한 색칠),
  `exactcert_k*.json`·`smallcert_k*.json`(Lean에 들어간 항등식), `rho_table*.jsonl`.
- Lean 파일은 저장소의 `lean/RecipRado/PrimePower/`(`Final.lean`, `Summary.lean`, `LowerPP.lean`, `Rho.lean`, `Cond.lean`, `PInt.lean`, `Upper.lean`, `Fam/`, `Quadratic.lean`, `Small/`, `Exact/`)와
  `lean/RecipRado/General/`(`Reduction.lean` 임계값 49, `Red1.lean`, `Red3.lean`, `Double.lean`)에 있다.

Python 의존성: python-sat, sympy.
