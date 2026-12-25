// 代码截图转录：fig_ch11_x02（R 代码：共享网络多输出模型，14 行）
// 原图 1456×496，顶部横线 (1, 72, 1454)，底部横线 (492, 72, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 496, 72,
  (1, 72, 1454), (492, 72, 1453),
  (
    "Design  = layer_input(shape = c(q0), dtype = 'float32', name = 'Design')",
    "#",
    "Network = Design %>%",
    "        layer_dense(units=20, activation='tanh', name='FNLayer1') %>%",
    "        layer_dense(units=15, activation='tanh', name='FNLayer2') %>%",
    "        layer_dense(units=10, activation='tanh', name='FNLayer3')",
    "#",
    "Output = Network %>%",
    "        layer_dense(units=1, activation='exponential', name='Output')",
    "#",
    "keras_model(inputs = c(Design), outputs = c(Output, Output, Output))",
    "#",
    "model %>% compile(loss = list(loss1, loss2, loss3),",
    "             loss_weights=list(eta1, eta2, eta3), optimizer = 'nadam')",
  ),
)
