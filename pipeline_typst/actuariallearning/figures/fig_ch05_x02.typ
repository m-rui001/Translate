// 代码截图转录：fig_ch05_x02（R 代码：数据划分，5 行）
// 原图 1440×198，顶部横线 (1, 56, 1438)，底部横线 (193, 56, 1437)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 198, 56,
  (1, 56, 1438), (193, 56, 1437),
  (
    "RNGversion(\"3.5.0\")    # we use R version 3.5.0 for this partition",
    "set.seed(500)",
    "ll    <- sample(c(1:nrow(dat)), round(0.9*nrow(dat)), replace = FALSE)",
    "learn <- dat[ll,]",
    "test  <- dat[-ll,]",
  ),
)
