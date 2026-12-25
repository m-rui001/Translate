// 控制台输出转录：fig_ch13_x05（R 的 str() 数据框结构输出，11 行）
// 原图 1456×396，顶部横线 (1, 72, 1454)，底部横线 (392, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 396, 72,
  (1, 72, 1454), (392, 72, 1454),
  (
    "'data.frame':   5424 obs. of  10 variables:",
    " $ PolicyNum   : int 120002 120003 120003 120003 120003 120003 120003 ...",
    " $ Year        : int 2010 2007 2008 2007 2009 2010 2007 2007 2009 2007 ...",
    " $ Claim       : num 6839 2085 8775 600 34610 ...",
    " $ Deduct      : int 1000 5000 5000 5000 5000 5000 5000 5000 5000 5000 ...",
    " $ EntityType  : Factor w/ 6 levels \"City\",\"County\",..: 2 2 2 2 2 2 2 2 2 2 ...",
    " $ CoverageCode: Factor w/ 13 levels \"CE\",\"CF\",\"CS\",..: 12 12 11 11 11 12 ...",
    " $ Fire5       : int 4 0 0 0 0 0 0 0 0 0 ...",
    " $ CountyCode  : Factor w/ 72 levels \"ADA\",\"ASH\",\"BAR\",..: 2 3 3 3 3 3 3 3 3...",
    " $ Hazard      : Factor w/ 9 levels \"Fire\",\"Hail\",..: 3 3 5 5 9 6 3 3 3 3 ...",
    " $ Description : chr  \"lightning damage\" \"lightning damage at Comm. Center\" ...",
  ),
)
