// ============================================================
// 图 11.3 甜薯表型采集 App 截图（网格选择界面）
// 原图：figures/fig11-3.png（695×1352 px）
// 手机外框 + 橙色标题栏 + A–H × 1–8 细胞网格 + 底部输入框/导航栏。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": ink

#let PW = 695
#let PH = 1352
#let W = 10.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let R(x0, y0, x1, y1, fill: none, stroke: none, r: 0) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: r * u)
#let T(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular") = draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body))
#let S(col, t) = (paint: col, thickness: t)

#let orange = rgb("#e8522d")
#let cellc = rgb("#b9cbdc")
#let cellgray = rgb("#bebebe")
#let strokec = rgb("#8a8a8a")

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 手机外框 ----
  R(10, 10, 682, 1340, fill: rgb("#2a2a2a"), stroke: S(rgb("#666666"), 1.4pt), r: 56)
  R(26, 30, 666, 1318, fill: rgb("#0e0e0e"), r: 44)
  // 顶部听筒/摄像头（黑色区域内的细节）
  draw.circle(P(145, 60), radius: 10 * u, fill: rgb("#2c2c2c"), stroke: S(rgb("#444444"), 0.8pt))
  draw.circle(P(218, 60), radius: 9 * u, fill: rgb("#3a3a3a"))
  R(265, 52, 420, 66, fill: rgb("#3b3b3b"), r: 7)
  // 屏幕白底
  R(38, 104, 656, 1172, fill: rgb("#fafafa"), r: 22)

  // ---- 状态栏与橙色标题栏 ----
  draw.rect(P(38, 104), P(656, 222), fill: orange, stroke: none)
  T(55, 122, [12:38], size: 7pt, fill: white, anchor: "west")
  draw.circle(P(95, 121), radius: 5.5 * u, stroke: S(white, 1.0pt))
  draw.line(P(95, 116), P(95, 126), stroke: S(white, 0.9pt))
  // 右侧状态图标：Wi-Fi、飞行、电池
  draw.arc(P(505, 126), start: 45deg, stop: 135deg, radius: 9 * u, stroke: S(white, 1.1pt))
  draw.circle(P(505, 124), radius: 2 * u, fill: white)
  // 飞行模式图标（小飞机）
  draw.line(P(530, 122), P(550, 122), stroke: S(white, 1.3pt))
  draw.line(P(538, 115), P(542, 130), stroke: S(white, 1.3pt))
  draw.line(P(534, 130), P(546, 115), stroke: S(white, 1.3pt))
  R(568, 115, 592, 128, fill: white, stroke: none, r: 2)
  R(586, 118, 592, 125, fill: white, stroke: none, r: 1)
  // 工具栏：返回箭头 + 编辑/列表图标
  draw.line(P(90, 184), P(72, 196), P(90, 208), stroke: S(white, 2pt))
  draw.line(P(72, 196), P(96, 196), stroke: S(white, 2pt))
  // 编辑图标（方框 + 笔）
  draw.line(P(496, 176), P(514, 176), P(514, 194), stroke: S(white, 1.4pt))
  draw.line(P(506, 196), P(522, 180), stroke: S(white, 1.6pt))
  // 列表图标
  for yy in (178, 188, 198) {
    draw.circle(P(566, yy), radius: 1.8 * u, fill: white)
    draw.line(P(573, yy), P(590, yy), stroke: S(white, 1.5pt))
  }

  // ---- 网格列号 1–7 ----
  for c in range(7) {
    let cx = 145.5 + c * 68.5
    T(cx, 250, [#(c + 1)], size: 7.5pt, fill: rgb("#333333"), weight: "bold")
  }
  // ---- 网格行号 A–H ----
  let rowlabels = ("A", "B", "C", "D", "E", "F", "G", "H")
  for r in range(8) {
    let cy = 302 + r * 73.5
    T(66, cy, rowlabels.at(r), size: 8pt, fill: rgb("#333333"), weight: "bold")
  }
  // ---- 网格单元 8 列（第 8 列被屏幕右缘裁切）----
  for r in range(8) {
    for c in range(8) {
      let x0 = 123 + c * 68.5
      let y0 = 277 + r * 73.5
      let fill = if r == 0 and c == 0 { orange } else if r == 1 and c == 6 { cellgray } else { cellc }
      R(x0, y0, x0 + 46, y0 + 50, fill: fill, stroke: S(strokec, 1.1pt), r: 2)
    }
  }
  // 屏幕右缘覆盖被裁切的第 8 列
  R(656, 240, 662, 900, fill: rgb("#fafafa"), stroke: none)

  // ---- 底部输入区 ----
  R(55, 995, 500, 1085, fill: white, stroke: S(rgb("#777777"), 1.2pt), r: 6)
  T(70, 1042, [单元格 ID], size: 10pt, fill: rgb("#777777"), anchor: "west")
  // 橙色扫码按钮
  R(515, 995, 605, 1085, fill: orange, stroke: none, r: 5)
  draw.line(P(538, 1022), P(580, 1022), stroke: S(white, 2pt))
  draw.line(P(538, 1040), P(580, 1040), stroke: S(white, 2pt))
  draw.line(P(538, 1058), P(580, 1058), stroke: S(white, 2pt))
  for x in (541, 551, 561, 571, 581) {
    draw.line(P(x, 1014), P(x, 1028), stroke: S(white, 1.2pt))
    draw.line(P(x, 1034), P(x, 1048), stroke: S(white, 1.2pt))
    draw.line(P(x, 1054), P(x, 1066), stroke: S(white, 1.2pt))
  }
  // 扫描框四角
  draw.line(P(530, 1010), P(546, 1010), stroke: S(white, 1.4pt))
  draw.line(P(592, 1072), P(576, 1072), stroke: S(white, 1.4pt))

  // ---- 底部应用导航栏（5 个图标）----
  draw.line(P(38, 1092), P(656, 1092), stroke: S(rgb("#dddddd"), 0.9pt))
  // 1) 网格（当前选中橙色）
  for i in range(3) {
    for j in range(3) { R(100 + i * 10, 1100 + j * 10, 107 + i * 10, 1107 + j * 10, fill: orange, stroke: none, r: 1) }
  }
  T(116, 1148, [网格], size: 6pt, fill: orange)
  // 2) 三角+圆
  draw.line(P(232, 1100), P(247, 1124), P(217, 1124), fill: orange, stroke: none, close: true)
  draw.circle(P(252, 1119), radius: 6 * u, fill: orange)
  // 3) 剪贴板
  R(345, 1100, 369, 1128, fill: orange, stroke: none, r: 3)
  R(350, 1104, 364, 1112, fill: white, stroke: none, r: 1)
  for yy in (1114, 1120, 1125) { draw.line(P(351, yy), P(363, yy), stroke: S(white, 0.9pt)) }
  // 4) 齿轮
  draw.circle(P(458, 1114), radius: 11 * u, stroke: S(orange, 3pt))
  draw.circle(P(458, 1114), radius: 4 * u, fill: orange)
  // 5) 信息
  draw.circle(P(570, 1114), radius: 12 * u, stroke: S(orange, 1.5pt))
  draw.line(P(570, 1110), P(570, 1122), stroke: S(orange, 2pt))
  draw.circle(P(570, 1105), radius: 1.8 * u, fill: orange)

  // ---- 黑色系统导航栏 ----
  draw.rect(P(38, 1172), P(656, 1265), fill: rgb("#111111"), stroke: none)
  // 返回三角、主页圆、最近任务方
  draw.line(P(172, 1236), P(190, 1220), P(190, 1252), fill: rgb("#9a9a9a"), stroke: none, close: true)
  draw.circle(P(332, 1236), radius: 11 * u, fill: rgb("#9a9a9a"))
  draw.circle(P(332, 1236), radius: 8 * u, fill: rgb("#111111"))
  R(490, 1222, 516, 1248, fill: rgb("#9a9a9a"), stroke: none, r: 2)

  // ---- 底部手势条 ----
  R(255, 1300, 440, 1314, fill: rgb("#3a3a3a"), r: 7)
})
