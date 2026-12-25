// 代码截图转录：fig_ch07_x01（R 代码：keras 神经网络模型定义，17 行）
// 原图 1456×595，顶部横线 (1, 72, 1454)，底部横线 (591, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 595, 72,
  (1, 72, 1454), (591, 72, 1454),
  (
    "library(keras)",
    "#",
    "Design  = layer_input(shape = c(40), dtype = 'float32', name = 'Design')",
    "Vol     = layer_input(shape = c(1), dtype = 'float32', name = 'Vol')",
    "#",
    "Network = Design %>%",
    "     layer_dense(units=20, activation='tanh', name='FNLayer1') %>%",
    "     layer_dense(units=15, activation='tanh', name='FNLayer2') %>%",
    "     layer_dense(units=10, activation='tanh', name='FNLayer3') %>%",
    "     layer_dense(units=1, activation='exponential', name='Network',",
    "         weights=list(array(0, dim=c(10,1)), array(log(lambda0), dim=c(1))))",
    "#",
    "Response = list(Network, Vol) %>% layer_multiply(name='Multiply')",
    "#",
    "model = keras_model(inputs = c(Design, Vol), outputs = c(Response))",
    "#",
    "summary(model)",
  ),
)
