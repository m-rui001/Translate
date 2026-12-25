// 代码截图转录：fig_ch07_x08（R 代码：局部回归预测，2 行）
// 原图 1440×96，顶部横线 (1, 56, 1438)，底部横线 (93, 56, 1438)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 96, 56,
  (1, 56, 1438), (93, 56, 1438),
  (
    "z    <- learn$pred",
    "mu.BC <- predict(locfit(learn$N ~ learn$pred, alpha=0.05, deg=2), newdata=z)",
  ),
)
