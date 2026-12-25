// 代码截图转录：fig_ch07_x06（R 代码：带正则化与批归一化的 keras 网络，10 行）
// 原图 1456×367，顶部横线 (1, 72, 1454)，底部横线 (359, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 367, 72,
  (1, 72, 1454), (359, 72, 1454),
  (
    "Network = list(Design,BrandEmb,RegionEmb) %>%",
    "  layer_concatenate(name='concate') %>%",
    "  layer_dense(units=20, activation='tanh', name='FNLayer1') %>%",
    "  layer_dropout (rate = 0.01) %>%",
    "  layer_dense(units=15, kernel_regularizer=regularizer_l2(0.0001),",
    "                  activation='tanh', name='FNLayer2') %>%",
    "  layer_batch_normalization() %>%",
    "  layer_dense(units=10, activation='tanh', name='FNLayer3') %>%",
    "  layer_dense(units=1, activation='exponential', name='Network',",
    "         weights=list(array(0, dim=c(10,1)), array(log(lambda0), dim=c(1))))",
  ),
)
