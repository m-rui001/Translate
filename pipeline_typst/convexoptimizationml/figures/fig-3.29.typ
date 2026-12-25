// 图 3.29 Richard Feynman 在黑板上留下名言的照片（Caltech Archives）。
// 左侧为黑板：手写粉笔字「What I cannot create, / I do not understand.」被黄圈圈出，
// 其余为「Know how to solve every problem that has been solved」及右侧笔记与公式；
// 右侧为 Feynman 的灰阶肖像（示意近似），下方为姓名年份标注。
#set page(width: 15cm, height: 6.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1070
#let Hpx = 437
#let u = 15cm / Wpx

// 粉笔与黑板主色
#let c-chalk = rgb("#e3e4da")
#let c-board = rgb("#333a36")
#let c-board-lt = rgb("#3d4641")
#let c-yellow = rgb("#f0d13c")
#let sfont-chalk = ("Segoe Print", "Comic Sans MS", "Times New Roman")

// 粉笔字标签（屏幕坐标）
#let chalk(x, y, body, size: 8.5pt, fill: c-chalk, anchor: "west") = {
  draw.content(P(x, y), text(font: sfont-chalk, size: size, fill: fill, body), anchor: anchor)
}

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // ---------- 左侧黑板 ----------
  box-rect(46, 32, 576, 376, fill: c-board, stroke-color: rgb("#222825"), thick: 0.6pt)
  // 黑板擦痕与受光不均的浅色块
  poly(((60, 40), (360, 36), (330, 90), (70, 110)), fill: c-board-lt, stroke-color: none)
  poly(((90, 150), (430, 140), (460, 200), (110, 210)), fill: rgb("#373f3a"), stroke-color: none)
  poly(((300, 250), (600, 230), (612, 390), (320, 400)), fill: c-board-lt, stroke-color: none)
  // 黑板四周边框
  box-rect(46, 32, 576, 376, fill: none, stroke-color: rgb("#1f2421"), thick: 1.0pt)

  // 中心黄圈：圈出前两行名言
  draw.circle(P(215, 70), radius: (196, 65), fill: none,
    stroke: (paint: c-yellow, thickness: 1.9pt))

  // 名言四行（左侧）
  chalk(64, 53, [我不能创造的，], size: 8.8pt)
  chalk(64, 92, [我就尚未理解。], size: 8.8pt)
  chalk(62, 131, [知道如何求解每个], size: 8.5pt)
  chalk(60, 170, [已经解决的问题], size: 8.5pt)

  // 右侧笔记
  chalk(444, 53, [为什么是常数 × 平方根？], size: 6.6pt)
  chalk(450, 88, [学习：], size: 6.6pt)
  seg(449, 97, 500, 96, color: c-chalk, thick: 0.7pt)
  chalk(446, 108, [Bethe Ansatz 问题], size: 6.4pt)
  chalk(444, 128, [Kondo →], size: 6.6pt)
  seg(444, 136, 492, 135, color: c-chalk, thick: 0.6pt)
  chalk(448, 150, [二维霍尔，], size: 6.5pt)
  chalk(448, 170, [加速温度], size: 6.5pt)
  chalk(446, 192, [非线性经典流体力学], size: 5.0pt)
  seg(444, 203, 520, 202, color: c-chalk, thick: 0.6pt)

  // 下方公式 (A)：圈 A + f = u(r,a) + g = (r·z) u(r·z)
  circ(72, 250, 10, fill: none, stroke-color: c-chalk, thick: 0.9pt)
  draw.content(P(72, 250), text(font: sfont-chalk, size: 7.5pt, fill: c-chalk)[A], anchor: "center")
  chalk(90, 250, [f = u(r,a)], size: 8.4pt)
  chalk(78, 276, [g = (r·z) u(r·z)], size: 8.4pt)
  // 分隔横线
  seg(250, 293, 430, 292, color: c-chalk, thick: 0.7pt)

  // 下方公式 (B)：圈 B + f = 2|r·a| u(r·a)
  circ(72, 316, 10, fill: none, stroke-color: c-chalk, thick: 0.9pt)
  draw.content(P(72, 316), text(font: sfont-chalk, size: 7.5pt, fill: c-chalk)[B], anchor: "center")
  chalk(90, 316, [f = 2|r·a| u(r·a)], size: 8.4pt)

  // 黑板底部的 Caltech Archives 水印条、印章与向上箭头
  box-rect(395, 393, 245, 32, fill: rgb("#c9cbca"), stroke-color: none)
  arr(410, 390, 410, 366, color: rgb("#a9ada6"), thick: 0.9pt, scale: 0.3)
  circ(432, 408, 12.5, fill: none, stroke-color: rgb("#6e716d"), thick: 0.8pt)
  circ(432, 408, 8, fill: none, stroke-color: rgb("#6e716d"), thick: 0.6pt)
  draw.content(P(452, 409), text(font: ("Times New Roman",), size: 9.5pt, style: "italic",
    fill: rgb("#555955"))[加州理工学院档案馆], anchor: "west")

  // ---------- 右侧 Feynman 肖像（灰阶示意近似） ----------
  box-rect(729, 31, 251, 344, fill: rgb("#d6d8d6"), stroke-color: none)
  // 背景：左侧暗柱与右侧浅墙
  poly(((729, 31), (770, 31), (752, 375), (729, 375)), fill: rgb("#77797a"), stroke-color: none)
  poly(((900, 31), (980, 31), (980, 375), (930, 375)), fill: rgb("#c2c5c4"), stroke-color: none)
  // 深色外套与肩部
  poly(((735, 375), (740, 310), (760, 275), (795, 255), (900, 250), (948, 268),
        (972, 300), (980, 340), (980, 375)), fill: rgb("#282828"), stroke-color: none)
  // 白色衬衫领口
  poly(((838, 252), (872, 262), (900, 258), (922, 248), (912, 320), (880, 375),
        (852, 375), (826, 315)), fill: rgb("#e4e4de"), stroke-color: none)
  // 外套翻领
  poly(((795, 255), (838, 252), (826, 315), (852, 375), (800, 375), (778, 310)),
       fill: rgb("#1f1f1f"), stroke-color: none)
  poly(((900, 258), (948, 268), (972, 300), (980, 375), (906, 375), (912, 320)),
       fill: rgb("#222222"), stroke-color: none)
  // 颈部
  poly(((850, 225), (850, 262), (876, 272), (900, 258), (906, 228), (880, 248)),
       fill: rgb("#a9a39a"), stroke-color: none)
  // 脸部轮廓（略微侧向左）
  poly(((808, 132), (802, 170), (810, 205), (828, 232), (852, 248), (878, 246),
        (900, 226), (914, 198), (918, 160), (910, 126), (858, 112)), fill: rgb("#c2b9ad"), stroke-color: none)
  // 脸部左侧阴影与下颌
  poly(((808, 140), (802, 170), (810, 205), (828, 232), (848, 244), (830, 208),
        (822, 172), (822, 142)), fill: rgb("#a89f93"), stroke-color: none)
  // 灰白头发
  poly(((800, 150), (796, 108), (812, 74), (846, 56), (884, 54), (914, 72),
        (930, 106), (932, 150), (922, 168), (918, 140), (900, 148), (878, 136),
        (852, 146), (830, 140), (814, 156)), fill: rgb("#9d9b96"), stroke-color: none)
  poly(((826, 76), (856, 64), (892, 66), (916, 86), (888, 80), (856, 78), (836, 90)),
       fill: rgb("#b8b6b0"), stroke-color: none)
  // 耳朵
  oval(922, 184, 9, 17, fill: rgb("#b4aa9e"), stroke-color: none)
  // 眉眼（低头向左看）
  seg(826, 166, 850, 168, color: rgb("#5d564f"), thick: 1.1pt)
  seg(874, 166, 896, 162, color: rgb("#5d564f"), thick: 1.1pt)
  oval(838, 178, 7, 3.2, fill: rgb("#3c3835"), stroke-color: none)
  oval(884, 175, 7, 3.2, fill: rgb("#3c3835"), stroke-color: none)
  // 鼻子
  poly(((861, 174), (857, 202), (862, 212), (875, 208), (870, 200), (868, 176)),
       fill: rgb("#a39a8e"), stroke-color: none)
  // 嘴
  poly(((840, 222), (856, 218), (874, 219), (886, 222), (872, 227), (854, 228)),
       fill: rgb("#8c7f74"), stroke-color: none)
  // 笑纹与耳侧阴影
  seg(900, 188, 906, 214, color: rgb("#a89f93"), thick: 0.8pt)

  // ---------- 照片下方标注 ----------
  draw.content(P(875, 412), text(font: ("Times New Roman",), size: 14pt, fill: rgb("#111111"))[
    Richard Feynman '88
  ], anchor: "center")
})
