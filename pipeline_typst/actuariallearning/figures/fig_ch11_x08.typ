// 代码截图转录：fig_ch11_x08（R 代码：提取注意力层输出并缩放权重，5 行）
// 原图 1440×198，顶部横线 (1, 56, 1438)，底部横线 (193, 56, 1437)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 198, 56,
  (1, 56, 1438), (193, 56, 1437),
  (
    "zz     <- keras_model(inputs=model$input,",
    "           outputs=get_layer(model, 'Attention')$output)",
    "beta   <- data.frame(zz %>% predict(list(Xlearn, Vlearn)))",
    "alpha1 <- as.numeric(get_weights(model)[[9]])",
    "beta   <- beta * alpha1",
  ),
)
