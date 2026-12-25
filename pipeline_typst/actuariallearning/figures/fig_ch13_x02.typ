// 控制台输出转录：fig_ch13_x02（R 的 str() 数据框结构输出，18 行）
// 原图 1456×632，顶部横线 (1, 72, 1454)，底部横线 (625, 73, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 632, 72,
  (1, 72, 1454), (625, 73, 1453),
  (
    "'data.frame':   678007 obs. of  13 variables:",
    " $ IDpol     : num  1 3 5 10 11 13 15 17 18 21 ...",
    " $ Exposure  : num  0.1 0.77 0.75 0.09 0.84 0.52 0.45 0.27 0.71 0.15 ...",
    " $ Area      : Factor w/ 6 levels \"A\",\"B\",\"C\",\"D\",..: 4 4 2 2 2 5 5 3 3 2 ...",
    " $ VehPower  : int  5 5 6 7 7 6 6 7 7 7 ...",
    " $ VehAge    : int  0 0 2 0 0 2 2 0 0 0 ...",
    " $ DrivAge   : int  55 55 52 46 46 38 38 33 33 41 ...",
    " $ BonusMalus: int  50 50 50 50 50 50 50 50 68 68 50 ...",
    " $ VehBrand  : Factor w/ 11 levels \"B1\",\"B2\",\"B3\",..: 9 9 9 9 9 9 9 9 9 9 ...",
    " $ VehGas    : Factor w/ 2 levels \"Diesel\",\"Regular\": 2 2 1 1 1 2 2 1 1 1 ...",
    " $ Density   : int  1217 1217 54 76 76 3003 3003 137 137 60 ...",
    " $ Region    : Factor w/ 22 levels \"R11\",\"R21\",\"R22\",..: 18 18 3 15 15 8 8 ...",
    " $ ClaimTotal: num  0 0 0 0 0 0 0 0 0 0 ...",
    " $ ClaimNb   : num  0 0 0 0 0 0 0 0 0 0 ...",
    "####",
    "'data.frame':   26383 obs. of  2 variables:",
    " $ IDpol      : int  1552 1010996 4024277 4007252 4046424 4073956 4012173 ...",
    " $ ClaimAmount: num  995 1128 1851 1204 1204 ...",
  ),
)
