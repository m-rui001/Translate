// 代码截图转录：fig_ch11_x11（R 代码：Poisson 偏差损失函数，3 行）
// 原图 1440×135，顶部横线 (1, 56, 1438)，底部横线 (127, 57, 1437)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 135, 56,
  (1, 56, 1438), (127, 57, 1437),
  (
    "Poisson.reg <- function(y_true, y_pred){k_mean(",
    "  y_pred[,1]-y_true[,1] + y_true[,1]*k_log((y_true[,1]/y_pred[,1]+.00000001))",
    "                          + y_pred[,2] ) }",
  ),
)
