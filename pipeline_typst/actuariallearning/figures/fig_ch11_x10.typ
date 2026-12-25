// 代码截图转录：fig_ch11_x10（R 代码：带罚项的局部 GLM 网络，28 行）
// 原图 1456×960，顶部横线 (1, 72, 1454)，底部横线 (957, 72, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 960, 72,
  (1, 72, 1454), (957, 72, 1453),
  (
    "Design  = layer_input(shape = c(38), dtype = 'float32')",
    "LogVol  = layer_input(shape = c(1),  dtype = 'float32')",
    "Bias1   = layer_input(shape = c(1),  dtype = 'float32')",
    "#",
    "Attention = Design %>%",
    "     layer_dense(units=15, activation='tanh') %>%",
    "     layer_dense(units=10, activation='tanh') %>%",
    "     layer_dense(units=38, activation='linear', name='Attention')",
    "#",
    "Penalty = Attention %>%",
    "     layer_lambda(function(x) k_square(x)) %>%",
    "     layer_dense(units=9, activation='linear',",
    "             weights=list(ww), use_bias=FALSE, trainable=FALSE) %>%",
    "     layer_lambda(function(x) k_sqrt(x+epsilon)) %>%",
    "     layer_dense(units=1, activation='linear',",
    "     weights=list(array(etaK, dim=c(9,1))), use_bias=FALSE, trainable=FALSE)",
    "#",
    "LocalGLM = list(Design, Attention) %>% layer_dot(axes=1)",
    "#",
    "Bias = Bias1 %>%",
    "        layer_dense(units=1, activation='linear', use_bias=FALSE)",
    "#",
    "Response = list(LocalGLM, Bias, LogVol) %>% layer_add() %>%",
    "          layer_lambda(function(x) k_exp(x))",
    "#",
    "Output = list(Response, Penalty) %>% layer_concatenate()",
    "#",
    "keras_model(inputs = c(Design, LogVol, Bias1), outputs = c(Output))",
  ),
)
