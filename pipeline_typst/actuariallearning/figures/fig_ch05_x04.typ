// 控制台输出转录：fig_ch05_x04（R 的偏差分析表，20 行）
// 原图 1456×693，顶部横线 (1, 72, 1454)，底部横线 (691, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 693, 72,
  (1, 72, 1454), (691, 72, 1454),
  (
    "Analysis of Deviance Table",
    "",
    "Model: poisson, link: log",
    "",
    "Response: ClaimNb",
    "",
    "Terms added sequentially (first to last)",
    "",
    "",
    "          Df Deviance Resid. Df Resid. Dev",
    "NULL                         610205     153852",
    "VehPowerGLM    5     73.7    610200     153779",
    "VehAgeGLM      2    179.7    610198     153599",
    "DrivAgeGLM     6   1199.4    610192     152400",
    "BonusMalusGLM  1   4300.6    610191     148099",
    "VehBrand      10    240.3    610181     147859",
    "VehGas         1     82.4    610180     147776",
    "DensityGLM     1    512.1    610179     147264",
    "Region        21    191.3    610158     147073",
    "AreaGLM        1      4.1    610157     147069",
  ),
)
