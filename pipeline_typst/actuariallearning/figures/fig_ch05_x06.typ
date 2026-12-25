// 控制台输出转录：fig_ch05_x06（R 的 anova 序贯偏差检验表，18 行）
// 原图 1456×632，顶部横线 (1, 72, 1454)，底部横线 (625, 73, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 632, 72,
  (1, 72, 1454), (625, 73, 1453),
  (
    "Single term deletions",
    "",
    "Model:",
    "ClaimNb ~ VehPowerGLM + VehAgeGLM + DrivAgeGLM + BonusMalusGLM +",
    "   VehBrand + VehGas + DensityGLM + Region + AreaGLM",
    "          Df Deviance    AIC    LRT  Pr(>Chi)",
    "<none>             147069 192818",
    "VehPowerGLM    5   147152 192892   83.4 < 2.2e-16  ***",
    "VehAgeGLM      2   147283 193028  214.1 < 2.2e-16  ***",
    "DrivAgeGLM     6   147603 193341  534.5 < 2.2e-16  ***",
    "BonusMalusGLM  1   150970 196718 3901.5 < 2.2e-16  ***",
    "VehBrand      10   147298 193027  228.9 < 2.2e-16  ***",
    "VehGas         1   147213 192961  144.5 < 2.2e-16  ***",
    "DensityGLM     1   147079 192826   10.1  0.001459  **",
    "Region        21   147259 192967  190.7 < 2.2e-16  ***",
    "AreaGLM        1   147073 192820    4.1  0.042180  *",
    "---",
    "Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1",
  ),
)
