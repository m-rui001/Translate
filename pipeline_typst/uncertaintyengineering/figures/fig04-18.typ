// =====================================================================
// 图 4.18 —— 由传感器信号经模型 m 到软测量 Q_j 的建模示意
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-18.png（865×555 px）
// (a) 桁架结构中：上桁架应变片 ε^U_15、模型 m 与支承点力传感器 F_P1
//     分别通过各自的“软测量”环节（哑铃形包络）输出 Q_j；
// (b) 模型 m 的物理关系 F = E A ε，考虑 ε(t)、δε(t)、E、δE、A、δA 的不确定性，
//     信号经 A（截面/材料）与 E（弹性模量）两个环节由 ε 变为 F。
// 左侧桁架照片以灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 865
#set page(width: 14cm, height: 555 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-node = rgb("#c9c9c9")
#let c-model = rgb("#858585")
#let c-photo = rgb("#cccccc")
#let c-photo2 = rgb("#e0e0e0")

// 平滑闭合曲线（Catmull–Rom）
#let smooth-closed(pts, n: 8) = {
  let res = ()
  let m = pts.len()
  for i in range(m) {
    let p0 = pts.at(calc.rem(i - 1 + m, m))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = pts.at(calc.rem(i + 2, m))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      res.push((x, y))
    }
  }
  res
}

// 向下箭头
#let down-arrow(x, y0, y1, lw: 1.1pt, head: 9) = {
  draw.line(P(x, y0), P(x, y1 - head * 0.7), stroke: lw + c-ink)
  draw.line(P(x, y1), P(x - 4, y1 - head), P(x + 4, y1 - head), close: true, fill: c-ink, stroke: none)
}

// 向右箭头
#let right-arrow(x0, x1, y, lw: 1.1pt, head: 9) = {
  draw.line(P(x0, y), P(x1 - head * 0.7, y), stroke: lw + c-ink)
  draw.line(P(x1, y), P(x1 - head, y - 4), P(x1 - head, y + 4), close: true, fill: c-ink, stroke: none)
}

// 信号示意脉冲波形
#let pulse(x, y, s: 1.0, flip: false) = {
  let pts = if flip {
    ((x - 14 * s, y), (x - 5 * s, y), (x - 1 * s, y + 12 * s), (x + 4 * s, y - 12 * s), (x + 9 * s, y), (x + 14 * s, y))
  } else {
    ((x - 14 * s, y), (x - 5 * s, y), (x - 1 * s, y - 12 * s), (x + 4 * s, y + 12 * s), (x + 9 * s, y), (x + 14 * s, y))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(865, 555), fill: white, stroke: none)

  // ===================== (a) 左侧桁架结构（照片示意） =====================
  // 主杆（浅灰粗杆）
  draw.line(P(22, 78), P(305, 48), stroke: 8pt + c-photo)
  draw.line(P(22, 78), P(200, 290), stroke: 8pt + c-photo)
  draw.line(P(305, 48), P(200, 290), stroke: 8pt + c-photo)
  // 内部细杆
  draw.line(P(22, 78), P(115, 155), stroke: 3.0pt + c-photo2)
  draw.line(P(115, 155), P(200, 290), stroke: 3.0pt + c-photo2)
  draw.line(P(305, 48), P(265, 150), stroke: 3.0pt + c-photo2)
  draw.line(P(265, 150), P(200, 290), stroke: 3.0pt + c-photo2)
  draw.line(P(115, 155), P(265, 150), stroke: 2.5pt + c-photo2)
  draw.line(P(200, 290), P(195, 140), stroke: 2.5pt + c-photo2)
  draw.line(P(195, 140), P(115, 155), stroke: 2.5pt + c-photo2)
  draw.line(P(195, 140), P(265, 150), stroke: 2.5pt + c-photo2)
  // 关节枢纽
  let hub(x, y, r: 21) = {
    draw.circle(P(x, y), radius: r * u, fill: c-photo, stroke: 1.6pt + rgb("#b0b0b0"))
    draw.circle(P(x, y), radius: (r * 0.45) * u, fill: c-photo2, stroke: 1.0pt + c-photo)
  }
  hub(22, 78, r: 23)
  hub(305, 48, r: 21)
  hub(200, 290, r: 22)
  draw.circle(P(115, 155), radius: 9 * u, fill: c-photo, stroke: 0.8pt + c-photo)
  draw.circle(P(265, 150), radius: 9 * u, fill: c-photo, stroke: 0.8pt + c-photo)
  draw.circle(P(195, 140), radius: 8 * u, fill: c-photo, stroke: 0.8pt + c-photo)

  // 顶部三个圆圈：ε^U_15、m、F_P1
  draw.circle(P(190, 55), radius: 30 * u, fill: c-node, stroke: none)
  draw.content(P(190, 55), text(size: 10pt)[$epsilon^U_15$], anchor: "center")
  draw.circle(P(252, 38), radius: 20 * u, fill: c-model, stroke: none)
  draw.content(P(252, 38), text(size: 10.5pt)[$m$], anchor: "center")
  // 模型 m 与力传感器 F_P1 的黑色连接线
  draw.line(P(252, 38), P(364, 38), stroke: 1.8pt + c-ink)
  draw.circle(P(392, 38), radius: 28 * u, fill: c-node, stroke: none)
  draw.content(P(392, 38), text(size: 10.5pt)[$F_("P1")$], anchor: "center")

  // 左侧软测量哑铃包络（ε^U_15 → m → Q_j）
  let blob-left = (
    (60, 150), (96, 160), (110, 190), (108, 225), (94, 255), (84, 275),
    (84, 288), (94, 302), (108, 330), (110, 368), (96, 400), (72, 425),
    (60, 430), (48, 425), (24, 400), (10, 368), (12, 330), (26, 302),
    (36, 288), (36, 275), (26, 255), (12, 225), (10, 190), (24, 160),
  )
  draw.line(..smooth-closed(blob-left).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.1pt + c-ink)
  // 包络内：上 ε^U_15、下 m
  draw.circle(P(60, 230), radius: 38 * u, fill: c-node, stroke: none)
  draw.content(P(60, 230), text(size: 10pt)[$epsilon^U_15$], anchor: "center")
  draw.circle(P(60, 376), radius: 38 * u, fill: c-model, stroke: none)
  draw.content(P(60, 376), text(size: 11pt, fill: white)[$m$], anchor: "center")
  down-arrow(60, 270, 336)
  // 从上方 ε^U_15 引到软测量包络的细线
  draw.line(P(174, 82), P(106, 165), stroke: 0.9pt + c-ink)
  // 软测量标注与引线
  draw.line(P(110, 350), P(192, 380), stroke: 0.8pt + c-ink)
  draw.content(P(198, 390), text(size: 11pt)[软测量], anchor: "west")
  // 输出 Q_j
  down-arrow(60, 430, 512)
  draw.content(P(60, 533), text(size: 11pt)[$Q_j$], anchor: "center")

  // 右侧软测量哑铃包络（F_P1 → Q_j）
  let blob-right = (
    (410, 100), (448, 112), (464, 145), (462, 180), (448, 210), (432, 235),
    (428, 255), (432, 272), (448, 298), (462, 330), (462, 366), (448, 398),
    (410, 425), (372, 398), (358, 366), (358, 330), (372, 298), (386, 272),
    (386, 255), (382, 235), (366, 210), (356, 180), (356, 145), (372, 112),
  )
  draw.line(..smooth-closed(blob-right).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.1pt + c-ink)
  draw.circle(P(410, 180), radius: 38 * u, fill: c-node, stroke: none)
  draw.content(P(410, 180), text(size: 11pt)[$F_("P1")$], anchor: "center")
  // F_P1 → 包络的细线
  draw.line(P(400, 66), P(418, 104), stroke: 0.9pt + c-ink)
  // 包络内向下箭头与输出
  down-arrow(410, 218, 395)
  down-arrow(410, 425, 466)
  draw.content(P(410, 488), text(size: 11pt)[$Q_j$], anchor: "center")

  draw.content(P(230, 528), text(size: 11pt)[(a)], anchor: "center")

  // ===================== (b) 模型 m 的物理关系 =====================
  draw.content(P(598, 58), text(size: 11pt)[模型：], anchor: "west")
  draw.content(P(688, 55), text(size: 11pt)[$F = E A epsilon$], anchor: "west")
  draw.content(P(688, 88), text(size: 11pt)[$epsilon(t), delta epsilon(t)$], anchor: "west")
  draw.content(P(688, 120), text(size: 11pt)[$E, delta E$], anchor: "west")
  draw.content(P(688, 152), text(size: 11pt)[$A, delta A$], anchor: "west")
  // 模型公式 → 模型节点 m 的引线
  draw.line(P(652, 100), P(640, 180), stroke: 0.9pt + c-ink)
  // 模型节点
  draw.circle(P(656, 212), radius: 38 * u, fill: c-model, stroke: none)
  draw.content(P(656, 212), text(size: 12pt, fill: white)[$m$], anchor: "center")
  // 模型节点 → 模型框的引线
  draw.line(P(674, 246), P(698, 320), stroke: 0.9pt + c-ink)

  // 模型框（圆角矩形）
  draw.rect(P(618, 320), P(770, 385), radius: 8 * u, fill: white, stroke: 1.1pt + c-ink)
  // 输入 ε 线与脉冲
  right-arrow(540, 618, 352)
  draw.content(P(548, 336), text(size: 11pt)[$epsilon$], anchor: "center")
  pulse(578, 326, s: 0.9)
  // A 环节
  draw.line(..((628, 326), (628, 378), (668, 352)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(646, 352), text(size: 11pt)[$A$], anchor: "center")
  // A 与 E 之间的脉冲
  pulse(681, 352, s: 0.7)
  // E 环节
  draw.line(..((694, 326), (694, 378), (734, 352)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(711, 352), text(size: 11pt)[$E$], anchor: "center")
  // 输出 F 线与脉冲
  right-arrow(770, 842, 352)
  draw.content(P(850, 336), text(size: 11pt)[$F$], anchor: "center")
  pulse(800, 330, s: 0.9, flip: true)

  draw.content(P(690, 528), text(size: 11pt)[(b)], anchor: "center")
})
