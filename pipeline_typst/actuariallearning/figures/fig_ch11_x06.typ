// 代码截图转录：fig_ch11_x06（R 代码：Bregman 散度损失函数，7 行）
// 原图 1440×229，顶部横线 (1, 56, 1438)，底部横线 (226, 56, 1438)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 229, 56,
  (1, 56, 1438), (226, 56, 1438),
  (
    "Bregman_IG = function(y_true, y_pred) {",
    " k_mean( (k_maximum(y_true[,1]-y_pred[,2],0)*tau0 +",
    "                      k_maximum(y_pred[,2]-y_true[,1],0)*(1-tau0) ) *",
    "       ( 1 + eta1*y_pred[,1]/tau0 + eta2*y_pred[,3]^(-2)/(2*(1-tau0)) ) +",
    "      eta1*(y_true[,1]-y_pred[,1])^2/2 +",
    "      eta2*((y_true[,1]-y_pred[,3])^2/(y_pred[,3]^2*y_true[,1]))/2 ) }",
  ),
)
