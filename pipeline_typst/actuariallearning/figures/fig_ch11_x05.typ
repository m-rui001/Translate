// 代码截图转录：fig_ch11_x05（R 代码：分位数损失函数，13 行）
// 原图 1456×464，顶部横线 (1, 72, 1454)，底部横线 (458, 73, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 464, 72,
  (1, 72, 1454), (458, 73, 1453),
  (
    "Q_loss1 = function(y_true, y_pred) {k_mean(k_maximum(y_true - y_pred, 0) * 0.1",
    "                   + k_maximum(y_pred - y_true, 0) * (1 - 0.1))}",
    "Q_loss2 = function(y_true, y_pred) {k_mean(k_maximum(y_true - y_pred, 0) * 0.25",
    "                   + k_maximum(y_pred - y_true, 0) * (1 - 0.25))}",
    "Q_loss3 = function(y_true, y_pred) {k_mean(k_maximum(y_true - y_pred, 0) * 0.5",
    "                   + k_maximum(y_pred - y_true, 0) * (1 - 0.5))}",
    "Q_loss4 = function(y_true, y_pred) {k_mean(k_maximum(y_true - y_pred, 0) * 0.75",
    "                   + k_maximum(y_pred - y_true, 0) * (1 - 0.75))}",
    "Q_loss5 = function(y_true, y_pred) {k_mean(k_maximum(y_true - y_pred, 0) * 0.9",
    "                   + k_maximum(y_pred - y_true, 0) * (1 - 0.9))}",
    "#",
    "model %>% compile(loss = list(Q_loss1,Q_loss2,Q_loss3,Q_loss4,Q_loss5),",
    "                                      optimizer = 'nadam')",
  ),
)
