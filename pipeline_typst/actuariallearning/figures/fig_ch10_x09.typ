// 代码截图转录：fig_ch10_x09（R 代码：注意力机制网络结构，21 行）
// 原图 1456×727，顶部横线 (1, 72, 1454)，底部横线 (724, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 727, 72,
  (1, 72, 1454), (724, 72, 1454),
  (
    "input = layer_input(shape = list(T), name = \"input\")",
    "#",
    "word2vec = input %>%",
    "   layer_embedding(input_dim = W+1, output_dim = b, input_length = T,",
    "             weights=list(wordEmb), trainable=FALSE) %>%",
    "   layer_flatten()",
    "#",
    "attention = word2vec %>%",
    " time_distributed(layer_dense(units=b, activation='tanh')) %>%",
    " time_distributed(layer_dense(units=1, activation='linear',",
    "                            use_bias=FALSE)) %>%",
    " layer_flatten() %>%",
    " layer_dense(unit=T, activation='softmax', weights=list(diag(T)),",
    "                              use_bias=FALSE, trainable=FALSE)",
    "#",
    "response = list(attention, word2vec) %>% layer_dot(axes=1) %>%",
    "       layer_dense(units=20, activation='tanh') %>%",
    "       layer_dense(units=15, activation='tanh') %>%",
    "       layer_dense(units=9, activation='softmax')",
    "#",
    "model = keras_model(inputs = c(input), outputs = c(response))",
  ),
)
