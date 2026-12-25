// 代码截图转录：fig_ch09_x05（R 代码：含 CNN 与嵌入层的 keras 网络，24 行）
// 原图 1456×832，顶部横线 (1, 72, 1454)，底部横线 (824, 72, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 832, 72,
  (1, 72, 1454), (824, 72, 1453),
  (
    "Tensor  = layer_input(shape=c(lookback,100,1), dtype='float32', name='Tensor')",
    "Country = layer_input(shape=c(1), dtype='int32',    name='Country')",
    "Gender  = layer_input(shape=c(1), dtype='int32',    name='Gender')",
    "Time    = layer_input(shape=c(1), dtype='float32', name='Time')",
    "#",
    "CountryEmb = Country %>%",
    " layer_embedding(input_dim=8,output_dim=1,input_length=1,name='CountryEmb') %>%",
    " layer_flatten(name='Country_flat')",
    "#",
    "GenderEmb = Gender %>%",
    " layer_embedding(input_dim=2,output_dim=1,input_length=1,name='GenderEmb') %>%",
    " layer_flatten(name='Gender_flat')",
    "#",
    "CN = Tensor %>%",
    " layer_conv_2d(filter = 10, kernel_size = c(5,5), activation = 'linear') %>%",
    "             layer_max_pooling_2d(pool_size = c(1,8)) %>%",
    "             layer_flatten()",
    "#",
    "Output = list(CN,CountryEmb,GenderEmb) %>% layer_concatenate() %>%",
    " layer_dense(units=100, activation='linear',  name='scalarproduct') %>%",
    " layer_reshape(c(1,100), name = 'Output')",
    "#",
    "model = keras_model(inputs = list(Tensor, Country, Gender),",
    "              outputs = c(Output))",
  ),
)
