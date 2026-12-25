// 代码截图转录：fig_ch08_x02（R 代码：含 LSTM 与嵌入层的 keras 网络，23 行）
// 原图 1456×799，顶部横线 (1, 72, 1454)，底部横线 (791, 73, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 799, 72,
  (1, 72, 1454), (791, 73, 1453),
  (
    "TS      = layer_input(shape=c(lookback,1), dtype='float32', name='TS')",
    "Country = layer_input(shape=c(1), dtype='int32',    name='Country')",
    "Gender  = layer_input(shape=c(1), dtype='int32',    name='Gender')",
    "Time    = layer_input(shape=c(1), dtype='float32',  name='Time')",
    "#",
    "CountryEmb = Country %>%",
    " layer_embedding(input_dim=8,output_dim=2,input_length=1,name='CountryEmb') %>%",
    " layer_flatten(name='Country_flat')",
    "#",
    "GenderEmb = Gender %>%",
    " layer_embedding(input_dim=2,output_dim=2,input_length=1,name='GenderEmb') %>%",
    " layer_flatten(name='Gender_flat')",
    "#",
    "LSTM = TS %>%",
    " layer_lstm(units=15,activation='tanh',recurrent_activation='sigmoid',",
    "           name='LSTM')",
    "#",
    "Output = list(LSTM,CountryEmb,GenderEmb,Time) %>% layer_concatenate() %>%",
    " layer_dense(units=10, activation='tanh',   name='FNLayer') %>%",
    " layer_dense(units=1, activation='linear', name='Network')",
    "#",
    "model = keras_model(inputs = list(TS, Country, Gender, Time),",
    "              outputs = c(Output))",
  ),
)
