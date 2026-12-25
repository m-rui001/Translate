// ============================================================
// 图 2.x RStudio 两窗格：Files 面板的 More 菜单 + Environment 面板
// 原图：ch02_ch02-0071_0_wd_col_sep.png（2484×902 px）
// 左侧 Files 面包屑与上下文菜单（Set As Working Directory 高亮），
// 右侧 Environment 列出数据框 SuicidePrevention。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 2484
#let H = 902
#let k = kit(W, H, wcm: 16.0)
#let rect = k.rect
#let txt = k.txt
#let ln = k.ln
#let pl = k.pl
#let P = k.P

#let t(x, y, body, size: 4pt, fill: rgb("#222222"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)
#let hl = rgb("#cfe4f7")
#let edge = rgb("#c4c4c4")

#set page(width: 16.0cm, height: 16.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4pt, lang: "en")
#set smartquote(enabled: false)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧 Files 窗格 =================
  rect(113, 73, 1112, 756, fill: white, stroke: st(edge, 1.2pt))
  // 标签栏
  rect(114, 74, 1111, 102, fill: rgb("#e9e9e9"), stroke: st(edge, 0.8pt))
  rect(120, 78, 174, 101, fill: white, stroke: st(edge, 0.8pt))
  t(128, 90, [Files], size: 4.2pt, weight: "bold")
  t(184, 90, [Plots], size: 4.1pt)
  t(242, 90, [Packages], size: 4.1pt)
  t(318, 90, [Help], size: 4.1pt)
  t(362, 90, [Viewer], size: 4.1pt)
  // 窗口控制按钮
  rect(1058, 86, 1074, 98, fill: rgb("#dddddd"), stroke: st(rgb("#999999"), 0.8pt))
  rect(1082, 86, 1100, 98, fill: rgb("#dddddd"), stroke: st(rgb("#999999"), 0.8pt))
  // 工具栏
  rect(114, 102, 1111, 128, fill: rgb("#f4f4f4"), stroke: st(rgb("#e0e0e0"), 0.8pt))
  // New Folder（黄绿图标 + 文字）
  rect(126, 108, 142, 122, fill: rgb("#e8c840"), stroke: st(rgb("#a89020"), 0.8pt))
  t(148, 115, [New Folder], size: 4pt)
  // Delete（红色圆叉）
  draw.circle(P(230, 115), radius: 7 * k.u, fill: rgb("#c94040"), stroke: none)
  ln((227, 112), (233, 118), stroke: st(white, 1.0pt))
  ln((233, 112), (227, 118), stroke: st(white, 1.0pt))
  t(242, 115, [Delete], size: 4pt)
  // Rename（蓝色箭头）
  rect(320, 109, 336, 121, fill: rgb("#3a7ab5"), stroke: none)
  t(344, 115, [Rename], size: 4pt)
  // More（蓝色齿轮 + 文字 + 下拉三角）
  draw.circle(P(432, 115), radius: 8 * k.u, fill: rgb("#2f6fb5"), stroke: none)
  draw.circle(P(432, 115), radius: 3 * k.u, fill: rgb("#f4f4f4"), stroke: none)
  t(446, 115, [More], size: 4pt)
  pl(((486, 113), (492, 119), (498, 113)), stroke: st(rgb("#444444"), 1.0pt))
  // 刷新图标
  draw.arc(P(1080, 115), start: 40deg, stop: 320deg, radius: 8 * k.u, stroke: st(rgb("#666666"), 1.2pt))

  // 面包屑栏
  rect(114, 128, 1111, 152, fill: rgb("#fbfbfb"), stroke: st(rgb("#e4e4e4"), 0.8pt))
  // 后退/前进/刷新小箭头
  pl(((150, 138), (132, 140), (150, 144)), stroke: st(rgb("#666666"), 1.2pt))
  pl(((172, 140), (178, 140), (174, 138)), stroke: st(rgb("#bbbbbb"), 1.0pt))
  // 小房子图标
  pl(((192, 146), (192, 138), (202, 138), (202, 146)), stroke: st(rgb("#444444"), 1pt))
  pl(((190, 139), (197, 134), (204, 139)), stroke: st(rgb("#444444"), 1pt))
  t(212, 140, [Home], size: 4pt, fill: rgb("#2f6fb5"))
  t(232, 140, [>], size: 4pt, fill: rgb("#999999"))
  t(246, 140, [Documents], size: 4pt, fill: rgb("#2f6fb5"))
  t(318, 140, [>], size: 4pt, fill: rgb("#999999"))
  t(332, 140, [My_Meta_Ana...], size: 4pt, fill: rgb("#2f6fb5"))
  t(1060, 140, [...], size: 4pt, fill: rgb("#666666"))

  // 列表表头
  rect(114, 152, 1111, 174, fill: rgb("#f4f4f4"), stroke: st(rgb("#e0e0e0"), 0.8pt))
  t(134, 163, [☐], size: 4pt, fill: rgb("#777777"))
  t(160, 163, [▲], size: 3.6pt, fill: rgb("#444444"))
  t(178, 163, [Name], size: 4pt)
  rect(850, 152, 852, 756, fill: rgb("#e0e0e0"), stroke: none)
  t(858, 163, [Modified], size: 4pt)

  // 返回上级行
  pl(((160, 196), (172, 184), (184, 196)), stroke: st(rgb("#3a9a4a"), 1.6pt))
  pl(((160, 206), (172, 194), (184, 206)), stroke: st(rgb("#3a9a4a"), 1.6pt))
  t(196, 195, [..], size: 4pt, fill: rgb("#333333"))

  // 文件行
  rect(126, 213, 140, 227, fill: white, stroke: st(rgb("#999999"), 0.9pt))
  rect(153, 212, 170, 230, fill: rgb("#3a8a4a"), stroke: st(rgb("#2a6a34"), 0.8pt))
  t(195, 221, [SuicidePrevention.xlsx], size: 4.1pt, fill: rgb("#2f6fb5"))
  t(850, 221, [KB], size: 4pt, fill: rgb("#555555"))
  t(858, 221, [Aug 19, 2020, 9:21 PM], size: 4pt)

  // ---- More 下拉菜单 ----
  rect(478, 128, 810, 412, fill: rgb("#f6f6f6"), stroke: st(rgb("#a8a8a8"), 1.2pt))
  // 高亮项
  rect(482, 238, 806, 264, fill: hl, stroke: none)
  let menu = (
    (162, [Copy...], false), (190, [Copy To...], false), (218, [Move...], false),
    (248, [Set As Working Directory], true), (276, [Go To Working Directory], false),
    (304, [Open New Terminal Here], false), (356, [Show Folder in New Window], false),
    (384, [Show Hidden Files], false),
  )
  for (yy, label, active) in menu {
    t(512, yy, label, size: 4.2pt, fill: rgb("#222222"))
  }
  // 菜单图标（高亮项的蓝色齿轮）
  draw.circle(P(500, 250), radius: 6 * k.u, fill: rgb("#2f6fb5"), stroke: none)
  // 分隔线
  ln((486, 230), (802, 230), stroke: st(rgb("#d6d6d6"), 0.8pt))
  ln((486, 322), (802, 322), stroke: st(rgb("#d6d6d6"), 0.8pt))

  // ================= 右侧 Environment 窗格 =================
  rect(1180, 130, 2408, 668, fill: white, stroke: st(edge, 1.2pt))
  // 标签栏
  rect(1181, 131, 2407, 162, fill: rgb("#e9e9e9"), stroke: st(edge, 0.8pt))
  rect(1188, 136, 1298, 161, fill: white, stroke: st(edge, 0.8pt))
  t(1196, 148, [Environment], size: 4.3pt, weight: "bold")
  t(1320, 148, [History], size: 4.2pt)
  t(1420, 148, [Connections], size: 4.2pt)
  t(1548, 148, [Tutorial], size: 4.2pt)
  // 窗口控制
  rect(2325, 140, 2345, 154, fill: rgb("#dddddd"), stroke: st(rgb("#999999"), 0.8pt))
  rect(2355, 140, 2376, 154, fill: rgb("#dddddd"), stroke: st(rgb("#999999"), 0.8pt))
  // 工具栏
  rect(1181, 162, 2407, 205, fill: rgb("#f4f4f4"), stroke: st(rgb("#e0e0e0"), 0.8pt))
  // 左侧小图标：打开/保存/导入
  rect(1194, 174, 1212, 192, fill: rgb("#e8c840"), stroke: st(rgb("#a89020"), 0.8pt))
  rect(1222, 174, 1238, 192, fill: rgb("#8ab4d8"), stroke: st(rgb("#5a8ab0"), 0.8pt))
  rect(1254, 174, 1270, 192, fill: rgb("#8ac87a"), stroke: st(rgb("#5a9a4a"), 0.8pt))
  // Import Dataset 下拉
  t(1290, 183, [Import Dataset], size: 4.2pt)
  pl(((1402, 181), (1408, 187), (1414, 181)), stroke: st(rgb("#444444"), 1.0pt))
  // 扫帚图标
  ln((1518, 180), (1548, 196), stroke: st(rgb("#b08030"), 2pt))
  ln((1538, 176), (1560, 186), stroke: st(rgb("#e0a040"), 2.4pt))
  // 右侧 List 下拉
  t(2244, 183, [List], size: 4.2pt)
  pl(((2290, 181), (2296, 187), (2302, 181)), stroke: st(rgb("#444444"), 1.0pt))
  // 刷新圆箭头
  draw.arc(P(2340, 183), start: 40deg, stop: 320deg, radius: 9 * k.u, stroke: st(rgb("#666666"), 1.2pt))
  pl(((2336, 176), (2344, 178), (2340, 186)), stroke: st(rgb("#666666"), 1.0pt))

  // Global Environment 行
  rect(1194, 218, 1214, 238, fill: rgb("#e8c840"), stroke: st(rgb("#a89020"), 0.8pt))
  t(1228, 228, [Global Environment], size: 4.4pt)
  pl(((1388, 226), (1394, 232), (1400, 226)), stroke: st(rgb("#444444"), 1.0pt))
  // 搜索框
  rect(2148, 214, 2388, 244, fill: white, stroke: st(rgb("#c8c8c8"), 0.9pt))
  draw.circle(P(2172, 228), radius: 7 * k.u, stroke: st(rgb("#777777"), 1.1pt))
  ln((2177, 233), (2184, 240), stroke: st(rgb("#777777"), 1.2pt))

  // Data 分组与行
  t(1192, 286, [Data], size: 4.6pt)
  rect(1181, 300, 2407, 320, fill: rgb("#f8f8f8"), stroke: none)
  // 蓝色展开圆箭头
  draw.circle(P(1208, 315), radius: 8 * k.u, fill: rgb("#3a7ab5"), stroke: none)
  ln((1203, 315), (1213, 315), stroke: st(white, 1.1pt))
  pl(((1209, 311), (1213, 315), (1209, 319)), stroke: st(white, 1.1pt))
  t(1226, 315, [SuicidePrevention], size: 4.4pt)
  t(1526, 315, [9 obs. of 10 variables], size: 4.4pt)
  // 表格图标
  rect(2362, 306, 2382, 322, fill: none, stroke: st(rgb("#2f6fb5"), 1.0pt))
  ln((2362, 312), (2382, 312), stroke: st(rgb("#2f6fb5"), 0.8pt))
  ln((2372, 306), (2372, 322), stroke: st(rgb("#2f6fb5"), 0.8pt))
  // 行分隔线
  ln((1181, 300), (2407, 300), stroke: st(rgb("#dcdcdc"), 0.8pt))
  ln((1181, 330), (2407, 330), stroke: st(rgb("#dcdcdc"), 0.8pt))
  ln((1181, 362), (2407, 362), stroke: st(rgb("#e4e4e4"), 0.8pt))
})
