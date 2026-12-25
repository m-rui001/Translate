// 代码截图转录：fig_ch09_x01（R 代码：卷积神经网络序贯模型，10 行）
// 原图 1455×368，顶部横线 (8, 71, 1453)，底部横线 (366, 71, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1455, 368, 72,
  (8, 71, 1453), (366, 71, 1453),
  (
    "shape <- c(180,50,3)",
    "#",
    "model = keras_model_sequential()",
    "model %>%",
    " layer_conv_2d(filters = 10, kernel_size = c(11,6), activation='tanh',",
    "                                      input_shape = shape) %>%",
    " layer_max_pooling_2d(pool_size = c(10,5)) %>%",
    " layer_conv_2d(filters = 5, kernel_size = c(6,4), activation='tanh') %>%",
    " layer_max_pooling_2d(pool_size = c(3,2)) %>%",
    " layer_flatten()",
  ),
)
