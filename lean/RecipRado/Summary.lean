import RecipRado.K15
import RecipRado.K21
import RecipRado.K33
import RecipRado.K35
import RecipRado.K39
import RecipRado.K45
import RecipRado.K51
import RecipRado.K55
import RecipRado.K57
import RecipRado.K63
import RecipRado.K65
import RecipRado.K69
import RecipRado.K75
import RecipRado.K77
import RecipRado.K85
import RecipRado.K87
import RecipRado.K91
import RecipRado.K93
import RecipRado.K95
import RecipRado.K99
import RecipRado.K105
import RecipRado.K111
import RecipRado.K115
import RecipRado.K117
import RecipRado.K119
import RecipRado.K123
import RecipRado.K129
import RecipRado.K133
import RecipRado.K135
import RecipRado.K141
import RecipRado.K143
import RecipRado.K145
import RecipRado.K147
import RecipRado.K153
import RecipRado.K155
import RecipRado.K159
import RecipRado.K161
import RecipRado.K165
import RecipRado.K171
import RecipRado.K175
import RecipRado.K177
import RecipRado.K183
import RecipRado.K185
import RecipRado.K187
import RecipRado.K189
import RecipRado.K195
import RecipRado.K201
import RecipRado.K203
import RecipRado.K205
import RecipRado.K207
import RecipRado.K209
import RecipRado.K213
import RecipRado.K215
import RecipRado.K217
import RecipRado.K219
import RecipRado.K221
import RecipRado.K225
import RecipRado.K231
import RecipRado.K235
import RecipRado.K237
import RecipRado.K245
import RecipRado.K247
import RecipRado.K249
import RecipRado.K253
import RecipRado.K255
import RecipRado.K259
import RecipRado.K261
import RecipRado.K265
import RecipRado.K267
import RecipRado.K273
import RecipRado.K275
import RecipRado.K279
import RecipRado.K285
import RecipRado.K287
import RecipRado.K291
import RecipRado.K295
import RecipRado.K297
import RecipRado.K299
import RecipRado.K301
import RecipRado.K303
import RecipRado.K305
import RecipRado.K309
import RecipRado.K315
import RecipRado.K319
import RecipRado.K321
import RecipRado.K323
import RecipRado.K325
import RecipRado.K327
import RecipRado.K329
import RecipRado.K333
import RecipRado.K335
import RecipRado.K339
import RecipRado.K341
import RecipRado.K345
import RecipRado.K351
import RecipRado.K355
import RecipRado.K357
import RecipRado.K363
import RecipRado.K365
import RecipRado.K369
import RecipRado.K371
import RecipRado.K375
import RecipRado.K377
import RecipRado.K381
import RecipRado.K385
import RecipRado.K387
import RecipRado.K391
import RecipRado.K393
import RecipRado.K395
import RecipRado.K399
import RecipRado.K403
import RecipRado.K405
import RecipRado.K407
import RecipRado.K411
import RecipRado.K413
import RecipRado.K415
import RecipRado.K417
import RecipRado.K423
import RecipRado.K425
import RecipRado.K427
import RecipRado.K429
import RecipRado.K435
import RecipRado.K437
import RecipRado.K441
import RecipRado.K445
import RecipRado.K447
import RecipRado.K451
import RecipRado.K453
import RecipRado.K455
import RecipRado.K459
import RecipRado.K465
import RecipRado.K469
import RecipRado.K471
import RecipRado.K473
import RecipRado.K475
import RecipRado.K477
import RecipRado.K481
import RecipRado.K483
import RecipRado.K485
import RecipRado.K489
import RecipRado.K493
import RecipRado.K495
import RecipRado.K497
import RecipRado.K501
import RecipRado.K505
import RecipRado.K507
import RecipRado.K511
import RecipRado.K513
import RecipRado.K515
import RecipRado.K517
import RecipRado.K519
import RecipRado.K525
import RecipRado.K527
import RecipRado.K531
import RecipRado.K533
import RecipRado.K535
import RecipRado.K537
import RecipRado.K539
import RecipRado.K543
import RecipRado.K545
import RecipRado.K549

/-! Summary: for every odd k with 15 ≤ k ≤ 549 that is not a prime power,
f₂(k) = 3k², i.e. every 2-colouring of [1,N] has a monochromatic solution of
1/x₁+⋯+1/x_k = 1/y iff N ≥ 3k².  Author: AI Assistant -/

set_option maxRecDepth 100000

namespace RecipRado

/-- The odd non-prime-power k in [15, 549]. -/
def oddNonPP : List ℕ := [15, 21, 33, 35, 39, 45, 51, 55, 57, 63, 65, 69, 75, 77, 85, 87, 91, 93, 95, 99, 105, 111, 115, 117, 119, 123, 129, 133, 135, 141, 143, 145, 147, 153, 155, 159, 161, 165, 171, 175, 177, 183, 185, 187, 189, 195, 201, 203, 205, 207, 209, 213, 215, 217, 219, 221, 225, 231, 235, 237, 245, 247, 249, 253, 255, 259, 261, 265, 267, 273, 275, 279, 285, 287, 291, 295, 297, 299, 301, 303, 305, 309, 315, 319, 321, 323, 325, 327, 329, 333, 335, 339, 341, 345, 351, 355, 357, 363, 365, 369, 371, 375, 377, 381, 385, 387, 391, 393, 395, 399, 403, 405, 407, 411, 413, 415, 417, 423, 425, 427, 429, 435, 437, 441, 445, 447, 451, 453, 455, 459, 465, 469, 471, 473, 475, 477, 481, 483, 485, 489, 493, 495, 497, 501, 505, 507, 511, 513, 515, 517, 519, 525, 527, 531, 533, 535, 537, 539, 543, 545, 549]

theorem f2_oddNonPP_all :
    oddNonPP.Forall (fun k => ∀ N : ℕ, Forces k N ↔ 3 * k * k ≤ N) :=
  ⟨RecipRado.K15.f2, RecipRado.K21.f2, RecipRado.K33.f2, RecipRado.K35.f2, RecipRado.K39.f2, RecipRado.K45.f2, RecipRado.K51.f2, RecipRado.K55.f2, RecipRado.K57.f2, RecipRado.K63.f2, RecipRado.K65.f2, RecipRado.K69.f2, RecipRado.K75.f2, RecipRado.K77.f2, RecipRado.K85.f2, RecipRado.K87.f2, RecipRado.K91.f2, RecipRado.K93.f2, RecipRado.K95.f2, RecipRado.K99.f2, RecipRado.K105.f2, RecipRado.K111.f2, RecipRado.K115.f2, RecipRado.K117.f2, RecipRado.K119.f2, RecipRado.K123.f2, RecipRado.K129.f2, RecipRado.K133.f2, RecipRado.K135.f2, RecipRado.K141.f2, RecipRado.K143.f2, RecipRado.K145.f2, RecipRado.K147.f2, RecipRado.K153.f2, RecipRado.K155.f2, RecipRado.K159.f2, RecipRado.K161.f2, RecipRado.K165.f2, RecipRado.K171.f2, RecipRado.K175.f2, RecipRado.K177.f2, RecipRado.K183.f2, RecipRado.K185.f2, RecipRado.K187.f2, RecipRado.K189.f2, RecipRado.K195.f2, RecipRado.K201.f2, RecipRado.K203.f2, RecipRado.K205.f2, RecipRado.K207.f2, RecipRado.K209.f2, RecipRado.K213.f2, RecipRado.K215.f2, RecipRado.K217.f2, RecipRado.K219.f2, RecipRado.K221.f2, RecipRado.K225.f2, RecipRado.K231.f2, RecipRado.K235.f2, RecipRado.K237.f2, RecipRado.K245.f2, RecipRado.K247.f2, RecipRado.K249.f2, RecipRado.K253.f2, RecipRado.K255.f2, RecipRado.K259.f2, RecipRado.K261.f2, RecipRado.K265.f2, RecipRado.K267.f2, RecipRado.K273.f2, RecipRado.K275.f2, RecipRado.K279.f2, RecipRado.K285.f2, RecipRado.K287.f2, RecipRado.K291.f2, RecipRado.K295.f2, RecipRado.K297.f2, RecipRado.K299.f2, RecipRado.K301.f2, RecipRado.K303.f2, RecipRado.K305.f2, RecipRado.K309.f2, RecipRado.K315.f2, RecipRado.K319.f2, RecipRado.K321.f2, RecipRado.K323.f2, RecipRado.K325.f2, RecipRado.K327.f2, RecipRado.K329.f2, RecipRado.K333.f2, RecipRado.K335.f2, RecipRado.K339.f2, RecipRado.K341.f2, RecipRado.K345.f2, RecipRado.K351.f2, RecipRado.K355.f2, RecipRado.K357.f2, RecipRado.K363.f2, RecipRado.K365.f2, RecipRado.K369.f2, RecipRado.K371.f2, RecipRado.K375.f2, RecipRado.K377.f2, RecipRado.K381.f2, RecipRado.K385.f2, RecipRado.K387.f2, RecipRado.K391.f2, RecipRado.K393.f2, RecipRado.K395.f2, RecipRado.K399.f2, RecipRado.K403.f2, RecipRado.K405.f2, RecipRado.K407.f2, RecipRado.K411.f2, RecipRado.K413.f2, RecipRado.K415.f2, RecipRado.K417.f2, RecipRado.K423.f2, RecipRado.K425.f2, RecipRado.K427.f2, RecipRado.K429.f2, RecipRado.K435.f2, RecipRado.K437.f2, RecipRado.K441.f2, RecipRado.K445.f2, RecipRado.K447.f2, RecipRado.K451.f2, RecipRado.K453.f2, RecipRado.K455.f2, RecipRado.K459.f2, RecipRado.K465.f2, RecipRado.K469.f2, RecipRado.K471.f2, RecipRado.K473.f2, RecipRado.K475.f2, RecipRado.K477.f2, RecipRado.K481.f2, RecipRado.K483.f2, RecipRado.K485.f2, RecipRado.K489.f2, RecipRado.K493.f2, RecipRado.K495.f2, RecipRado.K497.f2, RecipRado.K501.f2, RecipRado.K505.f2, RecipRado.K507.f2, RecipRado.K511.f2, RecipRado.K513.f2, RecipRado.K515.f2, RecipRado.K517.f2, RecipRado.K519.f2, RecipRado.K525.f2, RecipRado.K527.f2, RecipRado.K531.f2, RecipRado.K533.f2, RecipRado.K535.f2, RecipRado.K537.f2, RecipRado.K539.f2, RecipRado.K543.f2, RecipRado.K545.f2, RecipRado.K549.f2⟩

/-- Small coprime split test (the smaller factor of a coprime split of `k ≤ 549` is `≤ 23`). -/
def ppFreeSmall (k : ℕ) : Bool :=
  (List.range 24).any (fun a => decide (1 < a) && k % a == 0 && Nat.gcd a (k / a) == 1 &&
    decide (1 < k / a) && decide (a < k / a))

theorem oddNonPP_eq : oddNonPP = (List.range 550).filter
    (fun k => k % 2 == 1 && decide (15 ≤ k) && ppFreeSmall k) := by decide +kernel

theorem f2_oddNonPP (k : ℕ) (hk : k ∈ oddNonPP) (N : ℕ) : Forces k N ↔ 3 * k * k ≤ N :=
  (List.forall_iff_forall_mem.mp f2_oddNonPP_all) k hk N

end RecipRado
