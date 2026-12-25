// 代码截图转录：fig_ch11_x15（R 代码：完整数据混合对数似然损失函数，12 行）
// 原图 1456×431，顶部横线 (1, 72, 1454)，底部横线 (425, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 431, 72,
  (1, 72, 1454), (425, 72, 1454),
  (
    "mixture_LogLikeli_Complete <- function(true, pred){ - k_mean(",
    "    true[,2]*(k_log(pred[,1])-k_log(2*pi*true[,1]^2/pred[,11])/2 -",
    "           pred[,11]*(true[,1]/pred[,6]-1+k_log(pred[,6]/true[,1]))) +",
    "    true[,3]*(k_log(pred[,2])-k_log(2*pi*true[,1]^2/pred[,12])/2 -",
    "           pred[,12]*(true[,1]/pred[,7]-1+k_log(pred[,7]/true[,1]))) +",
    "    true[,4]*(k_log(pred[,3])-k_log(2*pi*true[,1]^2/pred[,13])/2 -",
    "           pred[,13]*(true[,1]/pred[,8]-1+k_log(pred[,8]/true[,1]))) +",
    "    true[,5]*(k_log(pred[,4])-k_log(2*pi*true[,1]^2/pred[,14])/2 -",
    "           pred[,14]*(true[,1]/pred[,9]-1+k_log(pred[,9]/true[,1]))) +",
    "    true[,6]*(k_log(pred[,5])+k_log(1/(pred[,10]*M))-",
    "                (1/pred[,10]+1)*k_log(true[,1]/M+1)))",
    "   }",
  ),
)
