// 代码截图转录：fig_ch07_x10（R 代码：用 keras 计算输入梯度，14 行）
// 原图 1456×496，顶部横线 (1, 72, 1454)，底部横线 (492, 72, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 496, 72,
  (1, 72, 1454), (492, 72, 1453),
  (
    "Input  = layer_input(shape = c(11), dtype = 'float32', name = 'Design')",
    "#",
    "Output = Input %>%",
    "       layer_dense(units=20, activation='tanh', name='FNLayer1') %>%",
    "       layer_dense(units=15, activation='tanh', name='FNLayer2') %>%",
    "       layer_dense(units=10, activation='tanh', name='FNLayer3') %>%",
    "       layer_dense(units=1, activation='linear', name='Network')",
    "#",
    "model = keras_model(inputs = c(Input), outputs = c(Output))",
    "#",
    "grad = Output %>%",
    "      layer_lambda(function(x) k_gradients(model$outputs, model$inputs))",
    "model.grad = keras_model(inputs = c(Input), outputs = c(grad))",
    "theta.grad <- data.frame(model.grad %>% predict(XX))",
  ),
)
