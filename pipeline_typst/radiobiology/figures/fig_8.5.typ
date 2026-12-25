// =====================================================================
// 图 8.5 —— 国际核与放射事件分级表（INES）七级金字塔与偏离/事件/事故分类
// 原图：fig_8.5.png（1247×481 px）
// 纯 CeTZ 手绘：蓝边金字塔（Level 1–7，由蓝至紫渐变）、左侧小事件
// 横条（Anomaly/Incident/Serious Incident）、右侧事故横条、大括号与
// "INCIDENT"/"ACCIDENT"/"DEVIATION" 说明框、底部 Level 0。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 481
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 梯形（金字塔某层）
#let trap(xa1, xa2, xb1, xb2, y1, y2, fill) = {
  draw.line(P(xa1, y1), P(xa2, y1), P(xb2, y2), P(xb1, y2), close: true, fill: fill, stroke: none)
}

// 横条 + 文字
#let bar(x1, y1, x2, y2, fill, label, tfill: black, size: 10pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: none)
  T((x1 + x2) / 2, (y1 + y2) / 2, label, size: size, fill: tfill)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 金字塔 =================
  let apex_x = 620
  let top_y = 12
  let bot_y = 362
  let bot_l = 438
  let bot_r = 830
  // 外轮廓
  draw.line(P(apex_x, top_y), P(bot_l, bot_y), P(bot_r, bot_y), close: true, fill: rgb("#eef2fa"), stroke: (paint: rgb("#2a3a8a"), thickness: 2pt))

  // 层级边界（y 与两侧 x）
  let ys = (12, 58, 108, 155, 205, 254, 304, 362)
  let frac(y) = (y - top_y) / (bot_y - top_y)
  let xl(y) = apex_x - frac(y) * (apex_x - bot_l)
  let xr(y) = apex_x + frac(y) * (bot_r - apex_x)
  let fills = (
    rgb("#6a4a9a"),  // Level 7
    rgb("#8a4a9a"),  // Level 6
    rgb("#9a5aa8"),  // Level 5
    rgb("#8a7ab8"),  // Level 4
    rgb("#6a9ad0"),  // Level 3
    rgb("#7aa8d8"),  // Level 2
    rgb("#9ac0e2"),  // Level 1
  )
  for i in range(7) {
    let y1 = ys.at(i)
    let y2 = ys.at(i + 1)
    // 层内色带（略内缩）
    let inset = 14 * frac((y1 + y2) / 2)
    trap(xl(y1) + 4 + inset, xr(y1) - 4 - inset, xl(y2) - 8 + inset, xr(y2) + 8 - inset, y1 + 2, y2 - 2, fills.at(i))
  }
  // 层级标签（白色）
  for i in range(7) {
    let y1 = ys.at(i)
    let y2 = ys.at(i + 1)
    let ymid = (y1 + y2) / 2
    T(apex_x, ymid, "级别 " + str(7 - i), size: 11pt, fill: white)
  }
  // 层间细分隔线（深蓝）
  for i in range(1, 7) {
    let y = ys.at(i)
    draw.line(P(xl(y) + 4, y), P(xr(y) - 4, y), stroke: (paint: rgb("#2a3a8a"), thickness: 2pt))
  }
  // 金字塔中线（Level 边界）
  draw.line(P(apex_x, ys.at(3)), P(apex_x, bot_y), stroke: (paint: rgb("#2a3a8a"), thickness: 2pt))

  // ================= 右侧事故条 =================
  // Level 7
  bar(688, 42, 892, 70, rgb("#5a2a7a"), "重大事故", tfill: white)
  // Level 6
  bar(710, 88, 920, 116, rgb("#8a3a8a"), "严重事故", tfill: white)
  // Level 5
  bar(740, 130, 950, 158, rgb("#a85aa8"), "具有广泛后果", tfill: black)
  T(845, 168, [的事故], size: 10pt)
  // Level 4
  bar(768, 182, 978, 210, rgb("#7a6ab0"), "具有局部后果", tfill: black)
  T(873, 220, [的事故], size: 10pt)

  // ================= 左侧事件条 =================
  bar(312, 228, 505, 252, rgb("#8ab0d8"), "严重事件")
  bar(282, 276, 475, 300, rgb("#9ab8d8"), "事件")
  bar(252, 322, 462, 346, rgb("#a8c0d8"), "异常")

  // ================= 大括号 =================
  // ACCIDENT 大括号
  draw.line(P(1000, 24), P(1000, 214), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(1000, 24), P(988, 24), stroke: 1pt)
  draw.line(P(1000, 214), P(988, 214), stroke: 1pt)
  draw.rect(P(1002, 86), P(1236, 128), fill: white, stroke: (paint: rgb("#3a2a6a"), thickness: 1.6pt))
  T(1119, 102, [*“事故”*], size: 11pt)
  T(1119, 118, [安全意义较大事件], size: 9pt)
  // INCIDENT 大括号
  draw.line(P(244, 206), P(244, 366), stroke: 1pt)
  draw.line(P(244, 206), P(254, 206), stroke: 1pt)
  draw.line(P(244, 366), P(254, 366), stroke: 1pt)
  draw.rect(P(12, 266), P(244, 308), fill: white, stroke: (paint: rgb("#1f4a9a"), thickness: 1.6pt))
  T(128, 282, [*“事件”*], size: 11pt, fill: rgb("#1f4a9a"))
  T(128, 298, [安全意义较小事件], size: 9pt, fill: rgb("#1f4a9a"))

  // ================= 底部 Level 0 / DEVIATION =================
  draw.rect(P(506, 374), P(804, 402), fill: rgb("#d8d8e8"), stroke: (paint: rgb("#8a8a9a"), thickness: 1.6pt), radius: 8pt)
  T(578, 388, [级别 0], size: 11pt)
  draw.line(P(620, 374), P(620, 402), stroke: (paint: rgb("#333333"), thickness: 1.6pt))
  bar(628, 382, 790, 398, rgb("#8a8a8a"), "表外", tfill: white)
  draw.rect(P(524, 422), P(784, 474), fill: white, stroke: (paint: rgb("#333333"), thickness: 1.6pt))
  T(654, 438, [*“偏离”*], size: 11pt)
  T(654, 460, [无安全意义的事件], size: 9pt)
})
