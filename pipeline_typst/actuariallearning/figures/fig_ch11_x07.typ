// 代码截图转录：fig_ch11_x07（R 代码：注意力局部 GLM 网络，15 行）
// 原图 1456×527，顶部横线 (1, 72, 1454)，底部横线 (525, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 527, 72,
  (1, 72, 1454), (525, 72, 1454),
  (
    "Design  = layer_input(shape = c(42), dtype = 'float32', name = 'Design')",
    "Vol     = layer_input(shape = c(1), dtype = 'float32', name = 'Vol')",
    "#",
    "Attention = Design %>%",
    "      layer_dense(units=20, activation='tanh', name='FNLayer1') %>%",
    "      layer_dense(units=15, activation='tanh', name='FNLayer2') %>%",
    "      layer_dense(units=10, activation='tanh', name='FNLayer3') %>%",
    "      layer_dense(units=42, activation='linear', name='Attention')",
    "#",
    "LocalGLM = list(Design, Attention) %>% layer_dot(name='LocalGLM', axes=1) %>%",
    "      layer_dense(units=1, activation='exponential', name='Balance')",
    "#",
    "Response = list(LocalGLM, Vol) %>% layer_multiply(name='Multiply')",
    "#",
    "keras_model(inputs = c(Design, Vol), outputs = c(Response))",
  ),
)
