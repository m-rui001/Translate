// 代码截图转录：fig_ch10_x06（R 代码：skip-gram 神经网络，12 行）
// 原图 1496×431，顶部横线 (1, 72, 1454)，底部横线 (425, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1496, 431, 72,
  (1, 72, 1454), (425, 72, 1454),
  (
    "center  = layer_input(shape = c(1), dtype = 'int32')",
    "context = layer_input(shape = c(1), dtype = 'int32')",
    "#",
    "centerEmb = center %>%",
    "    layer_embedding(input_dim=142,output_dim=2,input_length=1) %>% layer_flatten()",
    "contextEmb = context %>%",
    "    layer_embedding(input_dim=142,output_dim=2,input_length=1) %>% layer_flatten()",
    "#",
    "response = list(centerEmb, contextEmb) %>% layer_dot(axes = 1) %>%",
    "           layer_dense(units=1, activation='sigmoid', name='response')",
    "#",
    "model = keras_model(inputs = c(center, context), outputs = c(response))",
  ),
)
