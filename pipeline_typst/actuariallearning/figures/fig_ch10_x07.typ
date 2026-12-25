// 代码截图转录：fig_ch10_x07（R 代码：word2vec 嵌入网络，12 行）
// 原图 1456×431，顶部横线 (1, 72, 1454)，底部横线 (425, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 431, 72,
  (1, 72, 1454), (425, 72, 1454),
  (
    "input = layer_input(shape = list(T), name = \"input\")",
    "#",
    "word2vec = input %>%",
    "   layer_embedding(input_dim = W+1, output_dim = b, input_length = T,",
    "             weights=list(wordEmb), trainable=FALSE) %>%",
    "   layer_flatten()",
    "# response = word2vec %>%",
    "   layer_dense(units=20, activation='tanh', name='FNLayer1') %>%",
    "   layer_dense(units=15, activation='tanh', name='FNLayer2') %>%",
    "   layer_dense(units=9, activation='softmax', name='output')",
    "#",
    "model = keras_model(inputs = c(input), outputs = c(response))",
  ),
)
