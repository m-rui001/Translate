// 控制台输出转录：fig_ch05_x03（R 的 poisson glm 摘要输出，29 行）
// 原图 1456×992，顶部横线 (1, 72, 1454)，底部横线 (990, 72, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 992, 72,
  (1, 72, 1454), (990, 72, 1453),
  (
    "Call:",
    "glm(formula = ClaimNb ~ VehPowerGLM + VehAgeGLM + DrivAgeGLM +",
    "          BonusMalusGLM + VehBrand + VehGas + DensityGLM + Region +",
    "          AreaGLM, family = poisson(), data = learn, offset = log(Exposure))",
    "",
    "Deviance Residuals:",
    "   Min       1Q   Median       3Q      Max",
    "-1.4728  -0.3256  -0.2456  -0.1383   7.7971",
    "",
    "Coefficients:",
    "             Estimate Std. Error z value Pr(>|z|)",
    "(Intercept)     -4.8175439  0.0579296 -83.162  < 2e-16  ***",
    "VehPowerGLM5     0.0604293  0.0229841   2.629 0.008559  **",
    "VehPowerGLM6     0.0868252  0.0225509   3.850 0.000118  ***",
    ".                        .          .",
    ".                        .          .",
    "RegionR93        0.1388160  0.0294901   4.707 2.51e-06  ***",
    "RegionR94        0.1918538  0.0938250   2.045 0.040874  *",
    "AreaGLM          0.0407973  0.0200818   2.032 0.042199  *",
    "---",
    "Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1",
    "",
    "(Dispersion parameter for poisson family taken to be 1)",
    "",
    "   Null deviance: 153852  on 610205  degrees of freedom",
    "Residual deviance: 147069  on 610157  degrees of freedom",
    "AIC: 192818",
    "",
    "Number of Fisher Scoring iterations: 6",
  ),
)
