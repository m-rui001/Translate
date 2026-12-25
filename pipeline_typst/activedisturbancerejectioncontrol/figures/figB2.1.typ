// =====================================================================
// 图 B2.1 —— ADRC controller 模块符号与参数对话框（Parameters /
// Saturation 两个标签页）。
// 原图：figures/figB2.1.png（1413×571 px）
// 说明：软件界面截图以矢量矩形、输入框、复选框、单选钮与文字重绘，
// 界面文字逐项还原。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1413
#let H = 571
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let INK = rgb("#1c1c1c")
#let BODY = rgb("#f4f4f4")
#let EDGE = rgb("#9a9a9a")
#let TITLE = rgb("#3d7ea6")
#let FIELD = rgb("#ffffff")
#let BLUE = rgb("#2a6fb0")

#let tx(x, y, body, size: 7pt, fill: INK, anchor: "west", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(size: size * 0.6, fill: fill, weight: weight, body))
}
#let field(x0, y0, x1, y1, value, size: 7pt, fill: FIELD) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 0.5pt + rgb("#8a8a8a"), radius: 1pt)
  if value != "" { tx(x0 + 4, (y0 + y1) / 2, value, size: size) }
}
#let check(x, y, on: false) = {
  draw.rect(P(x - 5, y - 5), P(x + 5, y + 5), fill: white, stroke: 0.7pt + rgb("#555555"))
  if on { draw.line(P(x - 3, y), P(x - 0.5, y + 3), P(x + 4, y - 3), stroke: 1pt + INK) }
}
#let button(x0, y0, x1, y1, label, fill: rgb("#e8e8e8"), outline: false, enabled: true) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (if outline { 1.2pt } else { 0.6pt }) + (if outline { BLUE } else { rgb("#8a8a8a") }), radius: 1.5pt)
  tx((x0 + x1) / 2, (y0 + y1) / 2, label, size: 7pt, fill: if enabled { INK } else { rgb("#a0a0a0") }, anchor: "center")
}
#let dialog(x0, y0, x1, y1, title) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: BODY, stroke: 0.9pt + rgb("#7a7a7a"))
  draw.rect(P(x0, y0), P(x1, y0 + 26), fill: TITLE, stroke: none)
  draw.rect(P(x0 + 6, y0 + 6), P(x0 + 20, y0 + 20), fill: rgb("#f2f2f2"), stroke: 0.5pt + rgb("#4a6a80"))
  tx(x0 + 26, y0 + 14, title, size: 6.8pt, fill: white)
  draw.line(P(x1 - 16, y0 + 8), P(x1 - 6, y0 + 18), stroke: 0.8pt + white)
  draw.line(P(x1 - 6, y0 + 8), P(x1 - 16, y0 + 18), stroke: 0.8pt + white)
}
#let tabs(x0, y0, labels, active) = {
  let ww = 86
  for (i, l) in labels.enumerate() {
    let xx = x0 + i * ww
    draw.rect(P(xx, y0 - 22), P(xx + ww, y0), fill: if i == active { white } else { rgb("#e4e4e4") }, stroke: 0.5pt + EDGE)
    tx(xx + ww / 2, y0 - 11, l, size: 6.0pt, anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：ADRC 模块符号 =================
  // 输入/输出端口（黑色折角箭头）
  draw.line(P(52, 354), P(84, 336), P(84, 372), close: true, fill: INK, stroke: none)
  draw.line(P(304, 354), P(336, 336), P(336, 372), close: true, fill: INK, stroke: none)
  draw.rect(P(84, 290), P(304, 482), fill: white, stroke: 1.1pt + INK)
  draw.content(P(194, 386), anchor: "center", text(size: 15pt)[ADRC])
  draw.content(P(20, 530), anchor: "west", text(size: 12pt)[ADRC 控制器])

  // ================= 中间对话框：Parameters 页 =================
  dialog(414, 22, 876, 550, "Block Parameters: ADRC controller")
  tx(424, 60, [自抗扰控制器（ADRC）], size: 7pt)
  tx(424, 80, [该模块实现线性连续时间基于误差的自抗扰], size: 6.8pt)
  tx(424, 92, [自抗扰控制器（ADRC）。其默认形式为], size: 6.8pt)
  tx(424, 104, [控制器根据以下内容计算控制信号（模块输出）：], size: 6.8pt)
  tx(424, 116, [控制反馈误差（模块输入）。], size: 6.8pt)
  tx(424, 142, [控制系统参数与功能], size: 6.9pt)
  tabs(426, 180, ("Parameters", "Saturation", "Anti-peaking", "Observer output"), 0)
  // 面板内容
  tx(440, 208, [动态阶数（n）：], size: 6.8pt)
  field(566, 196, 856, 220, "2")
  draw.rect(P(850, 196), P(860, 220), fill: rgb("#e4e4e4"), stroke: 0.5pt + EDGE)
  for i in range(0, 3) { draw.circle(P(855, 203 + i * 5), radius: 0.9 * u, fill: INK, stroke: none) }
  tx(440, 242, [输入增益（hat_b）：], size: 6.8pt)
  tx(450, 272, [值：], size: 6.8pt)
  field(536, 260, 706, 284, "1")
  tx(720, 272, [来源：], size: 6.8pt)
  draw.rect(P(780, 260), P(856, 284), fill: rgb("#e8e8e8"), stroke: 0.5pt + EDGE)
  tx(818, 272, [内部], size: 6.8pt, anchor: "center")
  draw.line(P(846, 268), P(850, 276), P(854, 268), stroke: 0.7pt + INK)
  tx(440, 312, [观测器带宽（omega_o）：], size: 6.8pt)
  tx(450, 342, [Value [rad/s]:], size: 6.8pt)
  field(566, 330, 706, 354, "25")
  tx(720, 342, [来源：], size: 6.8pt)
  draw.rect(P(780, 330), P(856, 354), fill: rgb("#e8e8e8"), stroke: 0.5pt + EDGE)
  tx(818, 342, [内部], size: 6.8pt, anchor: "center")
  draw.line(P(846, 338), P(850, 346), P(854, 338), stroke: 0.7pt + INK)
  tx(440, 382, [控制器带宽（omega_c）：], size: 6.8pt)
  tx(450, 412, [Value [rad/s]:], size: 6.8pt)
  field(566, 400, 706, 424, "5")
  tx(720, 412, [来源：], size: 6.8pt)
  draw.rect(P(780, 400), P(856, 424), fill: rgb("#e8e8e8"), stroke: 0.5pt + EDGE)
  tx(818, 412, [内部], size: 6.8pt, anchor: "center")
  draw.line(P(846, 408), P(850, 416), P(854, 408), stroke: 0.7pt + INK)
  // 按钮栏
  button(538, 490, 598, 518, [OK], outline: true)
  button(616, 490, 676, 518, [取消])
  button(694, 490, 754, 518, [帮助])
  button(772, 490, 832, 518, [应用], fill: rgb("#d8d8d8"), enabled: false)

  // ================= 右侧对话框：Saturation 页 =================
  dialog(925, 22, 1387, 550, "Block Parameters: ADRC controller")
  tx(935, 60, [自抗扰控制器（ADRC）], size: 7pt)
  tx(935, 80, [该模块实现线性连续时间基于误差的自抗扰], size: 6.8pt)
  tx(935, 92, [自抗扰控制器（ADRC）。其默认形式为], size: 6.8pt)
  tx(935, 104, [控制器根据以下内容计算控制信号（模块输出）：], size: 6.8pt)
  tx(935, 116, [控制反馈误差（模块输入）。], size: 6.8pt)
  tx(935, 142, [控制系统参数与功能], size: 6.9pt)
  tabs(937, 180, ("Parameters", "Saturation", "Anti-peaking", "Observer output"), 1)
  tx(948, 208, [饱和功能限制控制的边界值], size: 6.8pt)
  tx(948, 220, [信号，从而调节 ADRC 控制器模块的输出], size: 6.8pt)
  tx(948, 232, [受控系统的物理限制。], size: 6.8pt)
  check(946, 256, on: false)
  tx(962, 256, [饱和], size: 6.8pt)
  tx(948, 292, [上限（u_max）：], size: 6.8pt, fill: rgb("#7a7a7a"))
  field(1082, 280, 1354, 304, "10", fill: rgb("#eeeeee"))
  tx(948, 334, [下限（u_min）：], size: 6.8pt, fill: rgb("#7a7a7a"))
  field(1082, 322, 1354, 346, "-10", fill: rgb("#eeeeee"))
  // 装有滚动按钮的窄框
  draw.rect(P(1348, 280), P(1360, 304), fill: rgb("#e4e4e4"), stroke: 0.5pt + EDGE)
  draw.rect(P(1348, 322), P(1360, 346), fill: rgb("#e4e4e4"), stroke: 0.5pt + EDGE)
  // 按钮栏
  button(1048, 490, 1108, 518, [OK], outline: true)
  button(1126, 490, 1186, 518, [取消])
  button(1204, 490, 1264, 518, [帮助])
  button(1282, 490, 1342, 518, [应用], fill: rgb("#d8d8d8"), enabled: false)
})
