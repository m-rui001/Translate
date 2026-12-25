// 代码截图转录：fig_ch10_x08（R 代码：LSTM 网络结构，15 行）
// 原图 1456×527，顶部横线 (1, 72, 1454)，底部横线 (525, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 527, 72,
  (1, 72, 1454), (525, 72, 1454),
  (
    "input = layer_input(shape = list(T), name = \"input\")",
    "#",
    "word2vec = input %>%",
    "   layer_embedding(input_dim = W+1, output_dim = b, input_length = T,",
    "             weights=list(wordEmb), trainable=FALSE) %>%",
    "   layer_flatten()",
    "#",
    "response = word2vec %>%",
    " layer_lstm(units=10, activation='tanh', return_sequences=TRUE,",
    "            name='LSTM') %>%",
    " time_distributed(layer_dense(units=10, activation='tanh', name='FNLayer')) %>%",
    " layer_flatten() %>%",
    " layer_dense(units=9, activation='softmax', name='output')",
    "#",
    "model = keras_model(inputs = c(input), outputs = c(response))",
  ),
)
