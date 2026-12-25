// 控制台输出转录：fig_ch13_x06（R 的 str() 数据框结构输出，4 行）
// 原图 1440×164，顶部横线 (1, 56, 1438)，底部横线 (160, 57, 1437)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 164, 56,
  (1, 56, 1438), (160, 57, 1437),
  (
    "'data.frame':   6031 obs. of  2 variables:",
    " Hazard     : Factor w/ 9 levels \"Fire\",\"Hail\",..:1 3 3 5 5 9 3 6 ...",
    " Description: chr \"fire damage at Town Hall\"",
    "             \"lightning damage at water tower\" ...",
  ),
)
