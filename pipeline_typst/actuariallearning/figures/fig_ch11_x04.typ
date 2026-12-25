// 代码截图转录：fig_ch11_x04（R 代码：生存网络乘积结构，13 行）
// 原图 1456×464，顶部横线 (1, 72, 1454)，底部横线 (458, 73, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 464, 72,
  (1, 72, 1454), (458, 73, 1453),
  (
    "q5  = Network %>% layer_dense(units=1, activation='exponential')",
    "#",
    "q40 = Network %>% layer_dense(units=1, activation='sigmoid')",
    "q4  = list(q5,q40) %>% layer_multiply()",
    "#",
    "q30 = Network %>% layer_dense(units=1, activation='sigmoid')",
    "q3  = list(q4,q30) %>% layer_multiply()",
    "#",
    "q20 = Network %>% layer_dense(units=1, activation='sigmoid')",
    "q2  = list(q3,q20) %>% layer_multiply()",
    "#",
    "q10 = Network %>% layer_dense(units=1, activation='sigmoid')",
    "q1  = list(q2,q10) %>% layer_multiply()",
  ),
)
