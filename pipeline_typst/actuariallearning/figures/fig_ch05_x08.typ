// 代码截图转录：fig_ch05_x08（R 代码：负二项 GLM 拟合，6 行）
// 原图 1440×229，顶部横线 (1, 56, 1438)，底部横线 (226, 56, 1438)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 229, 56,
  (1, 56, 1438), (226, 56, 1438),
  (
    "d.glmnb <- glm(ClaimNb/Exposure ~ VehPowerGLM + VehAgeGLM",
    "                 + log(DrivAge) + I(DrivAge^3) + I(DrivAge^4)",
    "                 + BonusMalusGLM*DrivAge + BonusMalusGLM*I(DrivAge^2)",
    "                 + VehBrand + VehGas + DensityGLM + Region + AreaGLM,",
    "                 data=learn, weights=Exposure,",
    "                 family=negative.binomial(alpha, link=\"log\") )",
  ),
)
