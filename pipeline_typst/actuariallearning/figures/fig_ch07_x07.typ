// 代码截图转录：fig_ch07_x07（R 代码：将 GLM 系数植入网络权重，21 行）
// 原图 1456×727，顶部横线 (1, 72, 1454)，底部横线 (724, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 727, 72,
  (1, 72, 1454), (724, 72, 1454),
  (
    "glm.formula <- function(nn){",
    "  string <- \"yy ~ X1\"",
    "  if (nn>1){for (ll in 2:nn){ string <- paste(string, \"+X\",ll, sep=\"\")}}",
    "  string",
    "  }",
    "#",
    "zz <- keras_model(inputs=model$input,",
    "             outputs=get_layer(model, 'FNLayer3')$output)",
    "xx.learn <- data.frame(zz %>% predict(list(Xlearn, Vlearn)))",
    "q3 <- ncol(xx.learn)",
    "xx.learn$yy <- Ylearn",
    "xx.learn$Exposure <- learn$Exposure",
    "#",
    "glm1 <- glm(as.formula(glm.formula(q3)),",
    "                data=xx.learn, offset=log(Exposure), family=poisson())",
    "",
    "#",
    "w1 <- get_weights(model)",
    "w1[[7]]  <- array(glm1$coefficients[2:(q3+1)], dim=c(q3,1))",
    "w1[[8]]  <- array(glm1$coefficients[1], dim=c(1))",
    "set_weights(model, w1)",
  ),
)
