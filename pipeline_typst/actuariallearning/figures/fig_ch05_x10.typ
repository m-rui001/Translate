// 代码截图转录：fig_ch05_x10（R 代码：零膨胀 Poisson 模型拟合，7 行）
// 原图 1440×264，顶部横线 (1, 56, 1438)，底部横线 (259, 56, 1438)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 264, 56,
  (1, 56, 1438), (259, 56, 1438),
  (
    "d.ZIP <- zeroinfl(ClaimNb ~ VehPowerGLM + VehAgeGLM",
    "             + log(DrivAge) + I(DrivAge^3) + I(DrivAge^4)",
    "             + BonusMalusGLM*DrivAge + BonusMalusGLM*I(DrivAge^2)",
    "             + VehBrand + VehGas + DensityGLM + Region",
    "             + AreaGLM | 1,",
    "             data=learn, offset=log(Exposure), dist='poisson', link='logit',",
    "             start=list(count=glm3$coefficients, zero=c(-0.4153)) )",
  ),
)
