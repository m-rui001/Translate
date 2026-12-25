// 代码截图转录：fig_ch11_x09（R 代码：分组 LASSO 分组映射函数，12 行）
// 原图 1456×431，顶部横线 (1, 72, 1454)，底部横线 (425, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 431, 72,
  (1, 72, 1454), (425, 72, 1454),
  (
    "group.lasso.grouping <- function(xx){",
    "  pp <- array(0, dim=c(length(xx),sum(xx)))",
    "  for (k in 1:length(xx)){",
    "     if (k==1){pp[k,1:xx[k]] <- 1",
    "         }else{",
    "          pp[k,(sum(xx[1:(k-1)])+1):sum(xx[1:k])] <-  1",
    "          }}",
    "  t(pp)",
    "  }",
    "#",
    "ww <- group.lasso.grouping(c(rep(1,7),10,21))  12 etaK <- eta",
    "etaK <- eta * sqrt(c(rep(1,7),10,21))",
  ),
)
