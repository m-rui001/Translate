// 代码截图转录：fig_ch09_x03（R 代码：一维卷积神经网络序贯模型，13 行）
// 原图 1456×469，顶部横线 (8, 72, 1454)，底部横线 (466, 73, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 469, 72,
  (8, 72, 1454), (466, 73, 1453),
  (
    "shape <- c(180,3)",
    "#",
    "model = keras_model_sequential()",
    "model %>%",
    "layer_conv_1d(filters = 12, kernel_size = 5, activation='tanh',",
    "                                     input_shape = shape) %>%",
    "layer_max_pooling_1d(pool_size = 3) %>%",
    "layer_conv_1d(filters = 10, kernel_size = 5, activation='tanh') %>%",
    "layer_max_pooling_1d(pool_size = 3) %>%",
    "layer_conv_1d(filters = 8, kernel_size = 5, activation='tanh') %>%",
    "layer_global_max_pooling_1d() %>%",
    "layer_dropout(rate = .3) %>%",
    "layer_dense(units = 3, activation = 'softmax')",
  ),
)
