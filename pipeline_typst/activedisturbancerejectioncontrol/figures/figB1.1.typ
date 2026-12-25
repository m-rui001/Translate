// =====================================================================
// 图 B1.1 —— Simulink Control Design 中 Active 扰动 Rejection
// Control (ADRC) 模块的符号与参数对话框（Parameters 页 / Block 页）。
// 原图：figures/figB1.1.png（1326×584 px）
// 说明：软件界面截图以矢量矩形、输入框、复选框、单选钮与文字重绘，
// 界面文字逐项还原，窗口外观为简洁示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1326
#let H = 584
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

// 普通文字
#let tx(x, y, body, size: 7pt, fill: INK, anchor: "west", weight: "regular", style: "normal") = {
  draw.content(P(x, y), anchor: anchor, text(size: size * 0.6, fill: fill, weight: weight, style: style, body))
}
// 文本输入框
#let field(x0, y0, x1, y1, value, size: 7pt, fill: FIELD) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 0.5pt + rgb("#8a8a8a"), radius: 1pt)
  if value != "" { tx(x0 + 4, (y0 + y1) / 2, value, size: size) }
}
// 单选钮
#let radio(x, y, on: false) = {
  draw.circle(P(x, y), radius: 5 * u, fill: white, stroke: 0.7pt + rgb("#555555"))
  if on { draw.circle(P(x, y), radius: 2.4 * u, fill: INK, stroke: none) }
}
// 复选框
#let check(x, y, on: false) = {
  draw.rect(P(x - 5, y - 5), P(x + 5, y + 5), fill: white, stroke: 0.7pt + rgb("#555555"))
  if on { draw.line(P(x - 3, y), P(x - 0.5, y + 3), P(x + 4, y - 3), stroke: 1pt + INK) }
}
// 按钮
#let button(x0, y0, x1, y1, label, fill: rgb("#e8e8e8"), outline: false, enabled: true) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (if outline { 1.2pt } else { 0.6pt }) + (if outline { BLUE } else { rgb("#8a8a8a") }), radius: 1.5pt)
  tx((x0 + x1) / 2, (y0 + y1) / 2, label, size: 7pt, fill: if enabled { INK } else { rgb("#a0a0a0") }, anchor: "center")
}
// 对话框外框与标题栏
#let dialog(x0, y0, x1, y1, title) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: BODY, stroke: 0.9pt + rgb("#7a7a7a"))
  draw.rect(P(x0, y0), P(x1, y0 + 26), fill: TITLE, stroke: none)
  draw.rect(P(x0 + 6, y0 + 6), P(x0 + 20, y0 + 20), fill: rgb("#f2f2f2"), stroke: 0.5pt + rgb("#4a6a80"))
  tx(x0 + 26, y0 + 14, title, size: 6.8pt, fill: white)
  // 关闭叉
  draw.line(P(x1 - 16, y0 + 8), P(x1 - 6, y0 + 18), stroke: 0.8pt + white)
  draw.line(P(x1 - 6, y0 + 8), P(x1 - 16, y0 + 18), stroke: 0.8pt + white)
}
// 标签页
#let tabs(x0, y0, labels, active) = {
  let ww = 62
  for (i, l) in labels.enumerate() {
    let xx = x0 + i * ww
    draw.rect(P(xx, y0 - 20), P(xx + ww, y0), fill: if i == active { white } else { rgb("#e4e4e4") }, stroke: 0.5pt + EDGE)
    tx(xx + ww / 2, y0 - 10, l, size: 6.6pt, anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：Simulink 模块符号 =================
  // 端口输入箭头（r、y）与输出（u）
  draw.line(P(32, 396), P(48, 386), P(48, 406), close: true, fill: INK, stroke: none)
  draw.line(P(32, 478), P(48, 468), P(48, 488), close: true, fill: INK, stroke: none)
  draw.line(P(176, 438), P(192, 428), P(192, 448), close: true, fill: INK, stroke: none)
  draw.rect(P(44, 362), P(180, 520), fill: white, stroke: 1.1pt + INK)
  tx(60, 396, [r], size: 8pt)
  tx(60, 478, [y], size: 8pt)
  tx(166, 438, [u], size: 8pt, anchor: "east")
  draw.content(P(0, 550), anchor: "west", text(size: 9pt)[自抗扰控制])

  // ================= 中间对话框：Parameters 页 =================
  dialog(330, 22, 792, 566, "Block Parameters: Active 扰动 Rejection Control")
  tx(338, 60, [自抗扰控制（ADRC）（掩膜）（链接）], size: 7pt)
  tx(338, 78, [为具有未知动态、内部], size: 6.8pt)
  tx(338, 90, [及外部扰动。], size: 6.8pt)
  // 折叠节点 Block diagram
  draw.line(P(341, 103), P(348, 108), P(341, 113), close: true, fill: INK, stroke: none)
  tx(354, 108, [框图], size: 6.8pt)
  tabs(338, 130, ("Parameters", "Block"), 0)
  // Time domain 分组
  draw.rect(P(338, 152), P(782, 244), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(344, 139), P(420, 155), fill: BODY, stroke: none)
  tx(346, 141, [时域], size: 6.8pt)
  draw.rect(P(342, 158), P(562, 238), fill: none, stroke: 0.4pt + rgb("#c0c0c0"))
  radio(358, 174, on: true)
  tx(370, 174, [离散时间], size: 6.8pt)
  radio(358, 202, on: false)
  tx(370, 202, [连续时间], size: 6.8pt)
  tx(574, 190, [采样时间（sec）], size: 6.8pt)
  field(688, 178, 764, 200, "0.01")
  // 右侧小按钮
  draw.rect(P(768, 178), P(780, 200), fill: rgb("#e4e4e4"), stroke: 0.5pt + EDGE)
  for i in range(0, 3) { draw.circle(P(774, 184 + i * 5), radius: 0.9 * u, fill: INK, stroke: none) }
  // Model type 分组
  draw.rect(P(338, 258), P(782, 376), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(344, 245), P(420, 261), fill: BODY, stroke: none)
  tx(346, 247, [模型类型], size: 6.8pt)
  draw.rect(P(342, 264), P(562, 370), fill: none, stroke: 0.4pt + rgb("#c0c0c0"))
  radio(358, 282, on: true)
  tx(370, 282, [一阶], size: 6.8pt)
  radio(358, 312, on: false)
  tx(370, 312, [二阶], size: 6.8pt)
  tx(590, 290, [公式], size: 7pt)
  tx(642, 290, [ẏ = b0 u + f(t)], size: 8pt, style: "italic")
  tx(590, 330, [临界增益 b0], size: 6.8pt)
  field(688, 322, 764, 344, "1")
  draw.rect(P(768, 322), P(780, 344), fill: rgb("#e4e4e4"), stroke: 0.5pt + EDGE)
  for i in range(0, 3) { draw.circle(P(774, 328 + i * 5), radius: 0.9 * u, fill: INK, stroke: none) }
  // Tuning goals 分组
  draw.rect(P(338, 392), P(782, 490), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(344, 379), P(420, 395), fill: BODY, stroke: none)
  tx(346, 381, [整定目标], size: 6.8pt)
  tx(346, 410, [控制器带宽（rad/sec）], size: 6.8pt)
  field(536, 400, 764, 422, "1")
  draw.rect(P(768, 400), P(780, 422), fill: rgb("#e4e4e4"), stroke: 0.5pt + EDGE)
  for i in range(0, 3) { draw.circle(P(774, 406 + i * 5), radius: 0.9 * u, fill: INK, stroke: none) }
  tx(346, 452, [观测器带宽（rad/sec）], size: 6.8pt)
  field(536, 442, 764, 464, "10")
  draw.rect(P(768, 442), P(780, 464), fill: rgb("#e4e4e4"), stroke: 0.5pt + EDGE)
  for i in range(0, 3) { draw.circle(P(774, 448 + i * 5), radius: 0.9 * u, fill: INK, stroke: none) }
  // 按钮栏
  button(478, 526, 538, 554, [OK], outline: true)
  button(556, 526, 616, 554, [取消])
  button(634, 526, 694, 554, [帮助])
  button(712, 526, 772, 554, [应用], fill: rgb("#d8d8d8"), enabled: false)

  // ================= 右侧对话框：Block 页 =================
  dialog(834, 22, 1296, 566, "Block Parameters: Active 扰动 Rejection Control")
  tx(842, 60, [自抗扰控制（ADRC）（掩膜）（链接）], size: 7pt)
  tx(842, 78, [为具有未知动态、内部], size: 6.8pt)
  tx(842, 90, [及外部扰动。], size: 6.8pt)
  draw.line(P(844, 104), P(849, 109), P(854, 104), stroke: 0.8pt + INK)
  tx(860, 109, [框图], size: 6.8pt)
  tabs(842, 130, ("Parameters", "Block"), 1)
  // Initial conditions 分组
  draw.rect(P(842, 152), P(1288, 244), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(848, 139), P(940, 155), fill: BODY, stroke: none)
  tx(850, 141, [初始条件], size: 6.8pt)
  tx(850, 178, [扩张状态观测器], size: 6.8pt)
  field(970, 166, 1268, 188, "0")
  // Controller saturation 分组
  draw.rect(P(842, 258), P(1288, 398), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(848, 245), P(960, 261), fill: BODY, stroke: none)
  tx(850, 247, [控制器饱和], size: 6.8pt)
  check(852, 280, on: false)
  tx(868, 280, [限制输出（u）], size: 6.8pt)
  tx(850, 314, [上限], size: 6.8pt, fill: rgb("#8a8a8a"))
  field(926, 304, 1268, 326, "inf", fill: rgb("#eeeeee"))
  tx(850, 352, [下限], size: 6.8pt, fill: rgb("#8a8a8a"))
  field(926, 342, 1268, 364, "-inf", fill: rgb("#eeeeee"))
  tx(1258, 352, [−∞], size: 6.8pt, fill: rgb("#8a8a8a"), anchor: "east")
  // Optional outputs 分组
  draw.rect(P(842, 412), P(1288, 500), fill: none, stroke: 0.5pt + EDGE)
  draw.rect(P(848, 399), P(940, 415), fill: BODY, stroke: none)
  tx(850, 401, [可选输出], size: 6.8pt)
  check(852, 434, on: false)
  tx(868, 434, [估计扩张状态（xhat）], size: 6.8pt)
  // 按钮栏
  button(982, 526, 1042, 554, [OK], outline: true)
  button(1060, 526, 1120, 554, [取消])
  button(1138, 526, 1198, 554, [帮助])
  button(1216, 526, 1276, 554, [应用], fill: rgb("#d8d8d8"), enabled: false)
})
