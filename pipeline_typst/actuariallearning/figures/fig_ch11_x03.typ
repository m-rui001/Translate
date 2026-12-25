// 代码截图转录：fig_ch11_x03（R 代码：累积分布网络 q1..q5，22 行）
// 原图 1456×760，顶部横线 (1, 72, 1454)，底部横线 (757, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 760, 72,
  (1, 72, 1454), (757, 72, 1454),
  (
    "Design  = layer_input(shape = c(q0), dtype = 'float32', name = 'Design')",
    "#",
    "Network = Design %>%",
    "         layer_dense(units=20, activation='tanh', name='FNLayer1') %>%",
    "         layer_dense(units=15, activation='tanh', name='FNLayer2') %>%",
    "         layer_dense(units=10, activation='tanh', name='FNLayer3')",
    "#",
    "q1  = Network %>% layer_dense(units=1, activation='exponential')",
    "#",
    "q20 = Network %>%  layer_dense(units=1, activation='exponential')",
    "q2  = list(q1,q20) %>% layer_add()",
    "#",
    "q30 = Network %>%  layer_dense(units=1, activation='exponential')",
    "q3  = list(q2,q30) %>% layer_add()",
    "#",
    "q40 = Network %>% layer_dense(units=1, activation='exponential')",
    "q4  = list(q3,q40) %>% layer_add()",
    "#",
    "q50 = Network %>% layer_dense(units=1, activation='exponential')",
    "q5  = list(q4,q50) %>% layer_add()",
    "#",
    "model = keras_model(inputs = list(Design), outputs = c(q1,q2,q3,q4,q5))",
  ),
)
