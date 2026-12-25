// =====================================================================
// 图 11.75 —— 波斯波利斯（Persepolis）王座大厅浮雕：仪仗队列与国王
// 原图：figures/fig_11.75.jpg（1041×645）
// 说明：左侧为四层仪仗队列（I–IV）的剪影摹本，人物编号 18–81（灰底
//   色带标注）；右侧为国王（编号 1）立于台座、手执长杖，台前跪拜
//   侍从 2–5、立姿侍从 6–9、孩童 10/11/14、执镜者 12/13、
//   上层人物 15/16 与单独立像 17。
// 人物均以简化剪影 + 衣褶线示意，保留全部编号与分组。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 645
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#141414")
#let grey = rgb("#cfcfcf")

// 仪仗卫兵剪影：头 + 长袍 + 持矛/弓手臂 + 双足
#let guard(cx, sy, h, facing: 1, arm: "弓") = {
  // sy 为脚底 y，h 为身高
  let hd = h * 0.085
  // 袍身（上窄下宽的梯形）
  let top = sy - h * 0.84
  let bot = sy - h * 0.10
  draw.line(
    P(cx - h * 0.085, top), P(cx + h * 0.075, top),
    P(cx + h * 0.115, bot), P(cx - h * 0.135, bot), close: true,
    fill: ink, stroke: none,
  )
  // 头（圆）
  draw.circle(P(cx + facing * h * 0.01, top - hd * 1.05), radius: hd * 0.95 * u, fill: ink, stroke: none)
  // 头巾/帽（小矩形）
  draw.rect(P(cx - hd * 0.9, top - hd * 2.1), P(cx + hd * 0.9, top - hd * 1.3), fill: ink, stroke: none)
  // 肩与手臂（前伸）
  draw.line(P(cx + facing * h * 0.06, top + h * 0.05), P(cx + facing * h * 0.22, top + h * 0.14), stroke: (paint: ink, thickness: h * 0.045 * u))
  if arm == "弓" {
    // 弓（弧形）与箭（短线）
    draw.line(P(cx + facing * h * 0.24, top), P(cx + facing * h * 0.28, top + h * 0.12), P(cx + facing * h * 0.24, top + h * 0.24), stroke: (paint: ink, thickness: 0.9pt))
    draw.line(P(cx + facing * h * 0.20, top + h * 0.10), P(cx + facing * h * 0.32, top + h * 0.12), stroke: (paint: ink, thickness: 0.9pt))
  } else {
    // 矛（竖线）
    draw.line(P(cx + facing * h * 0.24, top - h * 0.08), P(cx + facing * h * 0.24, bot + h * 0.02), stroke: (paint: ink, thickness: 0.9pt))
  }
  // 双脚
  draw.line(P(cx - h * 0.06, bot), P(cx - h * 0.08, sy), stroke: (paint: ink, thickness: h * 0.055 * u))
  draw.line(P(cx + h * 0.05, bot), P(cx + h * 0.07, sy), stroke: (paint: ink, thickness: h * 0.055 * u))
  // 长袍下摆流苏（白色细线）
  draw.line(P(cx - h * 0.12, bot - h * 0.02), P(cx + h * 0.10, bot - h * 0.02), stroke: (paint: white, thickness: 0.5pt))
  // 衣褶（两条白色短线）
  draw.line(P(cx - h * 0.01, top + h * 0.22), P(cx - h * 0.02, bot - h * 0.05), stroke: (paint: white, thickness: 0.5pt))
}

// 较大人物剪影（国王/侍从），h 身高，长袍/姿态简化
#let figure(cx, sy, h, facing: 1, kind: "王") = {
  let hd = h * 0.075
  let top = sy - h * 0.86
  let bot = sy - h * 0.07
  if kind == "王" {
    // 宽大长袍（上窄下宽）
    draw.line(
      P(cx - h * 0.075, top), P(cx + h * 0.06, top),
      P(cx + h * 0.115, bot), P(cx - h * 0.14, bot), close: true,
      fill: ink, stroke: none,
    )
    // 方形王冠（高冠）
    draw.rect(P(cx - hd * 1.5, top - hd * 3.4), P(cx + hd * 1.4, top - hd * 0.3), fill: ink, stroke: none)
    // 头
    draw.circle(P(cx, top - hd * 1.0), radius: hd * 1.0 * u, fill: ink, stroke: none)
    // 前伸的手臂 + 短杖
    draw.line(P(cx + h * 0.05, top + h * 0.08), P(cx + h * 0.22, top + h * 0.10), stroke: (paint: ink, thickness: h * 0.04 * u))
    draw.line(P(cx + h * 0.24, top + h * 0.04), P(cx + h * 0.31, top + h * 0.05), stroke: (paint: ink, thickness: 1.0pt))
    // 下摆流苏带
    for k in range(18) {
      let xx = cx - h * 0.135 + k * h * 0.0135
      draw.line(P(xx, bot - h * 0.075), P(xx + 1, bot - h * 0.02), stroke: (paint: white, thickness: 0.7pt))
    }
    // 腰带与臂章线
    draw.line(P(cx - h * 0.10, top + h * 0.30), P(cx + h * 0.09, top + h * 0.29), stroke: (paint: white, thickness: 0.8pt))
    draw.line(P(cx - h * 0.06, top + h * 0.10), P(cx - h * 0.10, top + h * 0.26), stroke: (paint: white, thickness: 0.6pt))
  } else if kind == "kneel" {
    // 跪姿侍从（面向右）：头 + 跪坐身 + 交叠双臂
    draw.circle(P(cx + h * 0.02, sy - h * 0.78), radius: h * 0.075 * u, fill: none, stroke: (paint: ink, thickness: 0.8pt))
    // 发髻/帽
    draw.line(P(cx - h * 0.02, sy - h * 0.86), P(cx + h * 0.08, sy - h * 0.88), stroke: (paint: ink, thickness: 1.6pt))
    // 跪坐身体（半圆轮廓）
    draw.line(P(cx - h * 0.14, sy - h * 0.02), P(cx - h * 0.16, sy - h * 0.28), P(cx - h * 0.06, sy - h * 0.56), P(cx + h * 0.06, sy - h * 0.60), P(cx + h * 0.12, sy - h * 0.40), P(cx + h * 0.10, sy - h * 0.26), P(cx + h * 0.24, sy - h * 0.08), P(cx + h * 0.30, sy - h * 0.02), P(cx - h * 0.08, sy - h * 0.02), close: true, fill: none, stroke: (paint: ink, thickness: 0.8pt))
    // 交叠双臂（交叉线）
    draw.line(P(cx - h * 0.10, sy - h * 0.42), P(cx + h * 0.22, sy - h * 0.52), stroke: (paint: ink, thickness: 0.9pt))
    draw.line(P(cx + h * 0.14, sy - h * 0.40), P(cx - h * 0.04, sy - h * 0.54), stroke: (paint: ink, thickness: 0.9pt))
    // 衣纹（点线）
    draw.line(P(cx - h * 0.04, sy - h * 0.34), P(cx + h * 0.14, sy - h * 0.30), stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(cx + h * 0.16, sy - h * 0.20), P(cx + h * 0.26, sy - h * 0.10), stroke: (paint: ink, thickness: 0.5pt))
  } else {
    // 立姿侍从（较小）
    draw.line(
      P(cx - h * 0.08, top), P(cx + h * 0.07, top),
      P(cx + h * 0.10, bot), P(cx - h * 0.11, bot), close: true,
      fill: ink, stroke: none,
    )
    draw.circle(P(cx + h * 0.01, top - hd * 0.95), radius: hd * 0.95 * u, fill: ink, stroke: none)
    draw.rect(P(cx - hd * 0.8, top - hd * 2.0), P(cx + hd * 0.9, top - hd * 1.2), fill: ink, stroke: none)
    // 前伸手臂
    if facing > 0 {
      draw.line(P(cx + h * 0.05, top + h * 0.08), P(cx + h * 0.20, top + h * 0.16), stroke: (paint: ink, thickness: h * 0.04 * u))
    } else {
      draw.line(P(cx - h * 0.05, top + h * 0.08), P(cx - h * 0.20, top + h * 0.14), stroke: (paint: ink, thickness: h * 0.04 * u))
    }
    draw.line(P(cx - h * 0.05, bot), P(cx - h * 0.06, sy), stroke: (paint: ink, thickness: h * 0.05 * u))
    draw.line(P(cx + h * 0.04, bot), P(cx + h * 0.05, sy), stroke: (paint: ink, thickness: h * 0.05 * u))
  }
}

// 灰底编号带：上方一排数字与下方一排数字
#let numband(x0, y0, x1, y1, top: (), bottom: ()) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: grey, stroke: none)
  let n = top.len()
  for i in range(n) {
    let xx = x0 + (i + 0.5) * (x1 - x0) / n
    draw.content(P(xx, y0 + (y1 - y0) * 0.30), text(size: 6.4pt)[#top.at(i)], anchor: "center")
    if i < bottom.len() {
      draw.content(P(xx, y0 + (y1 - y0) * 0.72), text(size: 6.4pt)[#bottom.at(i)], anchor: "center")
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(6, 6), P(W - 6, H - 6), fill: none, stroke: (paint: ink, thickness: 1.4pt))

  // ================= 左侧：四层仪仗队列 =================
  // 层 I（y 20–130）：17 名卫兵，x 48–608
  draw.line(P(18, 18), P(620, 18), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(18, 18), P(18, 130), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(18, 130), P(612, 130), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(17) {
    guard(48 + i * 35, 128, 100, facing: 1, arm: if calc.rem(i, 4) == 0 { "矛" } else { "弓" })
  }
  draw.content(P(10, 60), text(size: 8.4pt)[I], anchor: "center")
  // 层 I 右端：两名大立像 15、16
  figure(636, 170, 140, facing: 1, kind: "座")
  figure(666, 170, 140, facing: 1, kind: "座")
  draw.content(P(636, 186), text(size: 7.6pt)[15], anchor: "center")
  draw.content(P(668, 186), text(size: 7.6pt)[16], anchor: "center")

  // 灰底编号带 18–34 / 35–50
  numband(28, 134, 620, 168, top: range(18, 35), bottom: range(35, 51))

  // 层 II（y 170–252）：11 人，x 72–600
  draw.line(P(38, 170), P(38, 252), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(38, 170), P(632, 170), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(38, 252), P(632, 252), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(11) {
    guard(72 + i * 40, 250, 82, facing: 1, arm: "弓")
  }
  draw.content(P(20, 210), text(size: 8.4pt)[II], anchor: "center")

  // 层 III（y 258–352）：11 人，x 74–602
  draw.line(P(40, 258), P(40, 352), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(40, 258), P(634, 258), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(40, 352), P(634, 352), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(11) {
    guard(74 + i * 40, 350, 84, facing: 1, arm: "弓")
  }
  draw.content(P(20, 306), text(size: 8.4pt)[III], anchor: "center")
  draw.content(P(636, 362), text(size: 7.6pt)[66], anchor: "center")

  // 灰底编号带 51–65 / 67–81
  numband(50, 356, 622, 392, top: range(51, 66), bottom: range(67, 82))

  // 单独立像 17
  figure(614, 462, 84, facing: 1, kind: "座")
  draw.content(P(634, 478), text(size: 7.6pt)[17], anchor: "center")

  // 层 IV（y 426–524）：14 人，x 82–628
  draw.line(P(60, 426), P(60, 524), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(60, 426), P(634, 426), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(60, 524), P(634, 524), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(14) {
    guard(84 + i * 40, 522, 86, facing: 1, arm: "弓")
  }
  draw.content(P(20, 476), text(size: 8.4pt)[IV], anchor: "center")

  // ================= 右侧：国王、台座与侍从 =================
  // 国王（编号 1），立于台座之上；冠顶 y≈75、足 y≈465
  figure(732, 465, 350, facing: 1, kind: "王")
  draw.content(P(744, 66), text(size: 8.4pt)[1], anchor: "center")
  // 手中散出的香枝/光点
  for k in range(6) {
    draw.line(P(790 + k * 3, 195 - k * 2), P(798 + k * 4, 189 - k * 3), stroke: (paint: rgb("#9a9a9a"), thickness: 0.7pt))
  }
  // 台座（两层台阶 + 深色台面）
  draw.rect(P(592, 465), P(802, 480), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.rect(P(588, 480), P(850, 496), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.rect(P(588, 496), P(850, 526), fill: ink, stroke: none)
  draw.line(P(598, 526), P(850, 526), stroke: (paint: ink, thickness: 1.2pt))

  // 侍从 2–5：台前跪姿（面向右）
  for (i, cxx) in ((0, 636), (1, 702), (2, 778), (3, 848)) {
    figure(cxx, 634, 150, facing: 1, kind: "kneel")
  }
  draw.content(P(596, 636), text(size: 7.6pt)[2], anchor: "center")
  draw.content(P(676, 636), text(size: 7.6pt)[3], anchor: "center")
  draw.content(P(776, 636), text(size: 7.6pt)[4], anchor: "center")
  draw.content(P(878, 636), text(size: 7.6pt)[5], anchor: "center")
  // 侍从 6：立姿（面向左）于最右
  figure(952, 634, 112, facing: -1, kind: "座")
  draw.content(P(938, 636), text(size: 7.6pt)[6], anchor: "center")

  // 立姿侍从 7、8、9（面向左）
  for (i, cxx) in ((0, 862), (1, 896), (2, 930)) {
    figure(cxx, 492, 94, facing: -1, kind: "座")
    draw.content(P(cxx + 14, 500), text(size: 7.6pt)[#(i + 7)], anchor: "center")
  }

  // 孩童/小侍从 10、11（并立于 12 左侧）
  figure(792, 392, 105, facing: 1, kind: "座")
  figure(820, 392, 105, facing: 1, kind: "座")
  draw.content(P(790, 280), text(size: 7.6pt)[10], anchor: "center")
  draw.content(P(818, 280), text(size: 7.6pt)[11], anchor: "center")

  // 执物者 12、13
  figure(852, 392, 152, facing: -1, kind: "座")
  draw.content(P(844, 398), text(size: 7.6pt)[12], anchor: "center")
  figure(900, 392, 168, facing: -1, kind: "座")
  draw.content(P(908, 398), text(size: 7.6pt)[13], anchor: "center")
  // 13 手中举起的小镜/小瓶
  draw.line(P(920, 250), P(928, 240), P(936, 250), stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(928, 234), radius: 3.4 * u, fill: none, stroke: (paint: ink, thickness: 0.8pt))

  // 14：上方孩童立像（站在 12 肩上，面向左）
  figure(838, 268, 150, facing: -1, kind: "座")
  draw.content(P(838, 118), text(size: 7.6pt)[14], anchor: "center")
  // 手中举枝（细线）
  draw.line(P(822, 210), P(810, 190), stroke: (paint: ink, thickness: 0.8pt))
})
