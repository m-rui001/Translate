// 代码截图转录：fig_ch05_x01（R 代码，10 行）
// 原图 1456×367：顶部横线 (1, 72, 1453)，底部横线 (359, 72, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 367, 72,
  (1, 72, 1453), (359, 72, 1453),
  (
    "dat$AreaGLM     <- as.integer(dat$Area)",
    "dat$VehPowerGLM <- as.factor(pmin(dat$VehPower, 9))",
    "dat$VehAgeGLM   <- as.factor(cut(dat$VehAge, c(0,5,12,101),",
    "               labels = c(\"0-5\",\"6-12\",\"12+\"),",
    "               include.lowest = TRUE))",
    "dat$DrivAgeGLM  <- as.factor(cut(dat$DrivAge, c(18,20,25,30,40,50,70,101),",
    "               labels = c(\"18-20\",\"21-25\",\"26-30\",\"31-40\",\"41-50\",",
    "                       \"51-70\",\"71+\"), include.lowest = TRUE))",
    "dat$BonusMalusGLM <- pmin(dat$BonusMalus, 150)",
    "dat$DensityGLM  <- log(dat$Density)",
  ),
)
