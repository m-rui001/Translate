// 代码截图转录：fig_ch07_x04（R 代码：含嵌入层的 keras 网络，23 行）
// 原图 1520×799，顶部横线 (1, 72, 1454)，底部横线 (791, 73, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1520, 799, 72,
  (1, 72, 1454), (791, 73, 1453),
  (
    "Design  = layer_input(shape = c(7), dtype = 'float32', name = 'Design')",
    "VehBrand = layer_input(shape = c(1), dtype = 'int32', name = 'VehBrand')",
    "Region   = layer_input(shape = c(1), dtype = 'int32', name = 'Region')",
    "Vol      = layer_input(shape = c(1), dtype = 'float32', name = 'Vol')",
    "#",
    "BrandEmb = VehBrand %>%",
    " layer_embedding(input_dim=11,output_dim=2,input_length=1,name='BrandEmb') %>%",
    " layer_flatten(name='Brand_flat')",
    "RegionEmb = Region %>%",
    " layer_embedding(input_dim=22,output_dim=2,input_length=1,name='RegionEmb') %>%",
    " layer_flatten(name='Region_flat')",
    "#",
    "Network = list(Design,BrandEmb,RegionEmb) %>% layer_concatenate(name='concate') %>%",
    " layer_dense(units=20, activation='tanh', name='FNLayer1') %>%",
    " layer_dense(units=15, activation='tanh', name='FNLayer2') %>%",
    " layer_dense(units=10, activation='tanh', name='FNLayer3') %>%",
    " layer_dense(units=1, activation='exponential', name='Network',",
    "        weights=list(array(0, dim=c(10,1)), array(log(lambda0), dim=c(1))))",
    "#",
    "Response = list(Network, Vol) %>% layer_multiply(name='Multiply')",
    "#",
    "model = keras_model(inputs = c(Design, VehBrand, Region, Vol),",
    "              outputs = c(Response))",
  ),
)
