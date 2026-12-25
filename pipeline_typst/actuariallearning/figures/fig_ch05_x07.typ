// 控制台输出转录：fig_ch05_x07（R 的 anova 序贯偏差检验表，23 行）
// 原图 1456×799，顶部横线 (1, 72, 1454)，底部横线 (791, 73, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 799, 72,
  (1, 72, 1454), (791, 73, 1453),
  (
    "Single term deletions",
    "",
    "Model:",
    "ClaimNb ~ VehPowerGLM + VehAgeGLM + DrivAge + log(DrivAge) +",
    "   I(DrivAge^2) + I(DrivAge^3) + I(DrivAge^4) + BonusMalusGLM +",
    "   VehBrand + VehGas + DensityGLM + Region + AreaGLM",
    "          Df Deviance    AIC    LRT  Pr(>Chi)",
    "<none>             147005 192753",
    "VehPowerGLM    5   147087 192825   82.4 2.671e-16  ***",
    "VehAgeGLM      2   147225 192969  220.3 < 2.2e-16  ***",
    "DrivAge        1   147157 192902  151.9 < 2.2e-16  ***",
    "log(DrivAge)   1   147190 192935  184.8 < 2.2e-16  ***",
    "I(DrivAge^2)   1   147123 192869  118.1 < 2.2e-16  ***",
    "I(DrivAge^3)   1   147094 192840   89.0 < 2.2e-16  ***",
    "I(DrivAge^4)   1   147071 192816   65.5 5.687e-16  ***",
    "BonusMalusGLM  1   150907 196653 3902.0 < 2.2e-16  ***",
    "VehBrand      10   147232 192959  226.5 < 2.2e-16  ***",
    "VehGas         1   147148 192893  142.8 < 2.2e-16  ***",
    "DensityGLM     1   147015 192761   10.1  0.001498  **",
    "Region        21   147193 192899  188.0 < 2.2e-16  ***",
    "AreaGLM        1   147009 192755    4.1  0.043123  *",
    "---",
    "Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1",
  ),
)
