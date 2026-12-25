// 控制台输出转录：fig_ch13_x04（R 的 str() 数据框结构输出，10 行）
// 原图 1456×367，顶部横线 (1, 72, 1454)，底部横线 (359, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 367, 72,
  (1, 72, 1454), (359, 72, 1454),
  (
    "'data.frame':   62036 obs. of  9 variables:",
    " $ OwnerAge   : num  18 18 18 18 18 18 18 18 18 18 ...",
    " $ Gender     : Factor w/ 2 levels \"Female\",\"Male\": 1 1 1 1 1 1 1 1 1 1 ...",
    " $ Area       : Factor w/ 7 levels \"Zone 1\",\"Zone 2\",..: 1 1 1 1 2 2 2 3 ...",
    " $ RiskClass  : int  1 2 3 3 1 1 3 1 1 1 ...",
    " $ VehAge     : num  8 11 9 9 11 12 24 4 6 6 ...",
    " $ BonusClass : int  2 2 3 4 1 1 2 1 1 2 ...",
    " $ Exposure   : num  1 0.778 0.499 0.501 0.929 ...",
    " $ ClaimNb    : int  0 0 0 0 0 0 0 0 0 0 ...",
    " $ ClaimAmount: int  0 0 0 0 0 0 0 0 0 0 ...",
  ),
)
