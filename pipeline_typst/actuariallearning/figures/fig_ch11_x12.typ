// 代码截图转录：fig_ch11_x12（R 代码：分布回归网络（均值/尾部/形状），29 行）
// 原图 1456×992，顶部横线 (1, 72, 1454)，底部横线 (990, 72, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 992, 72,
  (1, 72, 1454), (990, 72, 1453),
  (
    "Design   = layer_input(shape = c(4), dtype = 'float32')",
    "VehBrand = layer_input(shape = c(1), dtype = 'int32')",
    "Region   = layer_input(shape = c(1), dtype = 'int32')",
    "Bias     = layer_input(shape = c(1), dtype = 'float32')",
    "#",
    "BrandEmb  = VehBrand %>%",
    "    layer_embedding(input_dim = 11, output_dim = 2, input_length = 1) %>%",
    "    layer_flatten()",
    "RegionEmb = Region %>%",
    "    layer_embedding(input_dim = 22, output_dim = 2, input_length = 1) %>%",
    "    layer_flatten()",
    "#",
    "pp = list(Design, BrandEmb, RegionEmb) %>% layer_concatenate() %>%",
    "       layer_dense(units=20, activation='tanh') %>%",
    "       layer_dense(units=10, activation='tanh') %>%",
    "       layer_dense(units=5, activation='softmax')",
    "#",
    "mu    = Bias %>% layer_dense(units=4, activation='exponential',",
    "                           use_bias=FALSE)",
    "#",
    "tail  = Bias %>% layer_dense(units=1, activation='sigmoid',",
    "                           use_bias=FALSE)",
    "#",
    "shape = Bias %>% layer_dense(units=4, activation='exponential',",
    "                           use_bias=FALSE)",
    "#",
    "Response = list(pp, mu, tail, shape) %>% layer_concatenate()",
    "#",
    "keras_model(inputs = c(Design, VehBrand, Region, Bias), outputs = c(Response))",
  ),
)
