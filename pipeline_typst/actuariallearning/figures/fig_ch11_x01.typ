// 代码截图转录：fig_ch11_x01（R 代码：多输出共享网络，21 行）
// 原图 1456×727，顶部横线 (1, 72, 1454)，底部横线 (724, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 727, 72,
  (1, 72, 1454), (724, 72, 1454),
  (
    "Design  = layer_input(shape = c(q0), dtype = 'float32', name = 'Design')",
    "#",
    "Network = Design %>%",
    "        layer_dense(units=20, activation='tanh', name='FNLayer1') %>%",
    "        layer_dense(units=15, activation='tanh', name='FNLayer2') %>%",
    "        layer_dense(units=10, activation='tanh', name='FNLayer3')",
    "#",
    "Output1 = Network %>%",
    "        layer_dense(units=1, activation='exponential', name='Output1')",
    "#",
    "Output2 = Network %>%",
    "        layer_dense(units=1, activation='exponential', name='Output2')",
    "#",
    "Output3 = Network %>%",
    "        layer_dense(units=1, activation='exponential', name='Output3')",
    "",
    "#",
    "keras_model(inputs = c(Design), outputs = c(Output1, Output2, Output3))",
    "#",
    "model %>% compile(loss = list(loss1, loss2, loss3),",
    "             loss_weights=list(eta1, eta2, eta3), optimizer = 'nadam')",
  ),
)
