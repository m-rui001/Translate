// 控制台输出转录：fig_ch05_x09（R 的 anova 单变量删除检验表，23 行）
// 原图 1456×799，顶部横线 (1, 72, 1454)，底部横线 (790, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 799, 72,
  (1, 72, 1454), (791, 72, 1454),
  (
    "Single term deletions",
    "",
    "Model:",
    "ClaimNb/Exposure ~ VehPowerGLM + VehAgeGLM + DrivAge + log(DrivAge) +",
    "   I(DrivAge^2) + I(DrivAge^3) + I(DrivAge^4) + BonusMalusGLM *",
    "   DrivAge + BonusMalusGLM * I(DrivAge^2) + BonusMalusGLM +",
    "   VehBrand + VehGas + DensityGLM + Region + AreaGLM",
    "                   Df Deviance    AIC scaled dev.  Pr(>Chi)",
    "<none>                          126446 171064",
    "VehPowerGLM                 5   126524 171102      48.266 3.134e-09  ***",
    "VehAgeGLM                   2   126655 171190     130.070 < 2.2e-16  ***",
    "log(DrivAge)                1   126592 171153      91.057 < 2.2e-16  ***",
    "I(DrivAge^3)                1   126527 171112      50.483 1.202e-12  ***",
    "I(DrivAge^4)                1   126508 171100      38.381 5.820e-10  ***",
    "VehBrand                   10   126658 171176     132.098 < 2.2e-16  ***",
    "VehGas                      1   126583 171147      85.232 < 2.2e-16  ***",
    "DensityGLM                  1   126456 171068       6.137   0.01324  *",
    "Region                     21   126622 171132     109.838 5.042e-14  ***",
    "AreaGLM                     1   126450 171064       2.411   0.12049",
    "DrivAge:BonusMalusGLM       1   126484 171085      23.481 1.262e-06  ***",
    "I(DrivAge^2):BonusMalusGLM  1   126490 171089      27.199 1.836e-07  ***",
    "---",
    "Signif. codes:  0 *** 0.001 ** 0.01 * 0.05 . 0.1   1",
  ),
)
