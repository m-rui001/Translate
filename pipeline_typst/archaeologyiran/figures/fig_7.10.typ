// =====================================================================
// 图 7.10 —— M136 印纹陶/印章符号的类型与变体（梯形框 + 内部徽记）
// 原图：figures/fig_7.10.jpg（389×382）
// 说明：每个符号由顶部带短梳齿的倒梯形框与内部徽记组成；左侧为基本型
//       （M136 及变体 a–n），右侧为复合型（M136+M71 等）与不确定型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 389
#let H = 382
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.7pt)
#let med = (paint: ink, thickness: 1.4pt)
#let thin = (paint: ink, thickness: 0.45pt)

// 倒梯形符号框：cx 中心，yt 顶边，wb 顶半宽，wt 底半宽，h 高
#let frame(cx, yt, wb: 14, wt: 5, h: 20) = {
  let yb = yt + h
  draw.line(P(cx - wb, yt), P(cx + wb, yt), stroke: med)
  draw.line(P(cx - wb, yt), P(cx - wt, yb), P(cx + wt, yb), P(cx + wb, yt), stroke: med)
  // 顶部梳齿（5 根短竖线）
  for k in range(-2, 3) {
    let x = cx + k * 5.5
    draw.line(P(x, yt), P(x, yt - 7), stroke: ln)
  }
  // 底角撇线
  draw.line(P(cx - wt, yb), P(cx - wt - 2, yb + 4), stroke: thin)
  draw.line(P(cx + wt, yb), P(cx + wt + 2, yb + 4), stroke: thin)
}

// 符号下方的名称（带下标字母）
#let cap(cx, y, base, sb: none) = {
  let t = if sb == none { text(size: 6.2pt)[#base] } else { text(size: 6.2pt)[#base#sub(sb)] }
  draw.content(P(cx, y), t, anchor: "center")
}

// 内部徽记绘制：type 按原图符号近似
#let glyph(cx, yt, type) = {
  let cy = yt + 12
  if type == "line" {
    draw.line(P(cx, yt + 5), P(cx, yt + 13), stroke: med)
  } else if type == "箭" {
    draw.line(P(cx, yt + 3), P(cx, yt + 15), stroke: (paint: ink, thickness: 1.8pt))
    draw.line(P(cx, yt + 3), P(cx - 3, yt + 9), stroke: med)
    draw.line(P(cx, yt + 3), P(cx + 3, yt + 9), stroke: med)
  } else if type == "十字" {
    draw.line(P(cx - 4, cy), P(cx + 4, cy), stroke: (paint: ink, thickness: 1.6pt))
    draw.line(P(cx, cy - 6), P(cx, cy + 4), stroke: (paint: ink, thickness: 1.6pt))
  } else if type == "锯齿" {
    draw.line(P(cx, yt + 2), P(cx - 3, yt + 6), P(cx + 3, yt + 9), P(cx - 3, yt + 12),
      P(cx + 2, yt + 16), stroke: (paint: ink, thickness: 1.5pt))
  } else if type == "锯齿2" {
    draw.line(P(cx, yt + 2), P(cx - 4, yt + 6), P(cx + 4, yt + 9), P(cx - 4, yt + 12),
      P(cx + 4, yt + 15), P(cx, yt + 18), stroke: (paint: ink, thickness: 1.8pt))
    draw.line(P(cx + 1, yt + 2), P(cx + 5, yt + 6), stroke: thin)
  } else if type == "锯齿3" {
    draw.line(P(cx, yt + 2), P(cx - 4, yt + 5), P(cx + 4, yt + 8), P(cx - 4, yt + 11),
      P(cx + 4, yt + 14), P(cx - 3, yt + 17), P(cx + 2, yt + 19), stroke: (paint: ink, thickness: 1.8pt))
  } else if type == "叶" {
    draw.line(P(cx, yt + 4), P(cx, yt + 16), stroke: (paint: ink, thickness: 1.4pt))
    draw.line(P(cx, yt + 7), P(cx - 4, yt + 10), P(cx, yt + 12), stroke: med)
    draw.line(P(cx, yt + 9), P(cx + 3, yt + 12), stroke: med)
  } else if type == "锯齿4" {
    draw.line(P(cx, yt + 2), P(cx - 3, yt + 5), P(cx + 3, yt + 8), P(cx - 3, yt + 11),
      P(cx + 3, yt + 14), P(cx - 2, yt + 17), stroke: (paint: ink, thickness: 1.6pt))
  } else if type == "锯齿5" {
    draw.line(P(cx, yt + 3), P(cx - 4, yt + 7), P(cx + 4, yt + 10), P(cx - 4, yt + 14),
      P(cx + 3, yt + 17), stroke: (paint: ink, thickness: 2.2pt))
  } else if type == "eight" {
    draw.rect(P(cx - 3, yt + 5), P(cx + 3, yt + 10), stroke: (paint: ink, thickness: 1.6pt))
    draw.rect(P(cx - 3, yt + 11), P(cx + 3, yt + 16), stroke: (paint: ink, thickness: 1.6pt))
  } else if type == "eightdot" {
    draw.rect(P(cx - 3, yt + 5), P(cx + 3, yt + 10), stroke: (paint: ink, thickness: 1.5pt))
    draw.rect(P(cx - 3, yt + 11), P(cx + 3, yt + 16), stroke: (paint: ink, thickness: 1.5pt))
    draw.circle(P(cx, yt + 13.5), radius: 0.9 * u, fill: ink, stroke: none)
  } else if type == "eightcirc" {
    draw.rect(P(cx - 3, yt + 4), P(cx + 3, yt + 9), stroke: (paint: ink, thickness: 1.5pt))
    draw.rect(P(cx - 3, yt + 10), P(cx + 3, yt + 15), stroke: (paint: ink, thickness: 1.5pt))
    draw.circle(P(cx, yt + 12.5), radius: 2.4 * u, stroke: thin)
  } else if type == "m71" {
    // 两手/双箭头向中间下方汇聚
    draw.line(P(cx - 11, yt + 1), P(cx - 4, yt + 10), P(cx, yt + 16), stroke: med)
    draw.line(P(cx + 11, yt + 1), P(cx + 4, yt + 10), P(cx, yt + 16), stroke: med)
    draw.line(P(cx - 11, yt + 1), P(cx - 7, yt + 2), stroke: thin)
    draw.line(P(cx + 11, yt + 1), P(cx + 7, yt + 2), stroke: thin)
    draw.line(P(cx - 5, yt + 6), P(cx - 2, yt + 12), stroke: thin)
    draw.line(P(cx + 5, yt + 6), P(cx + 2, yt + 12), stroke: thin)
  } else if type == "点" {
    for (dx, dy) in ((-5, 0), (-2, -3), (1, -1), (4, 1), (-3, 3), (0, 4), (4, 5), (7, 2)) {
      draw.circle(P(cx + dx, yt + 8 + dy), radius: 1.2 * u, fill: ink, stroke: none)
    }
  } else if type == "星形" {
    for k in range(0, 8) {
      let a = k * calc.pi / 4
      draw.line(P(cx, yt + 10), P(cx + 5 * calc.cos(a), yt + 10 + 5 * calc.sin(a)), stroke: (paint: ink, thickness: 1.2pt))
    }
    draw.circle(P(cx, yt + 10), radius: 1.4 * u, fill: ink, stroke: none)
  } else if type == "tri" {
    draw.line(P(cx - 5, yt + 8), P(cx + 5, yt + 8), P(cx, yt + 16), close: true, fill: ink, stroke: none)
  } else if type == "chevron" {
    draw.line(P(cx - 7, yt + 4), P(cx + 3, yt + 14), P(cx + 7, yt + 8), stroke: (paint: ink, thickness: 2pt))
    draw.line(P(cx - 4, yt + 12), P(cx + 2, yt + 19), stroke: (paint: ink, thickness: 1.6pt))
  } else if type == "twodots" {
    draw.circle(P(cx, yt + 7), radius: 1.2 * u, fill: ink, stroke: none)
    draw.circle(P(cx, yt + 14), radius: 1.2 * u, fill: ink, stroke: none)
  } else if type == "flag" {
    draw.line(P(cx, yt + 4), P(cx, yt + 13), stroke: med)
    draw.line(P(cx, yt + 4), P(cx + 5, yt + 6), P(cx, yt + 8), stroke: med)
    draw.line(P(cx - 3, yt + 14), P(cx + 3, yt + 14), stroke: ln)
  } else if type == "椭圆形" {
    draw.circle(P(cx, yt + 11), radius: 4.2 * u, stroke: (paint: ink, thickness: 1.2pt))
    draw.circle(P(cx - 1, yt + 7), radius: 1 * u, fill: ink, stroke: none)
    draw.line(P(cx - 2, yt + 14), P(cx + 2, yt + 14), stroke: ln)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  draw.content(P(10, 6), text(size: 7pt)[主要类型], anchor: "west")
  draw.content(P(46, 6), text(size: 7pt)[变体], anchor: "west")
  draw.content(P(278, 6), text(size: 7pt)[复合形式], anchor: "west")
  draw.content(P(334, 6), text(size: 7pt)[变体], anchor: "west")

  // ---------------- 基本型（左列） ----------------
  let row1 = 12
  frame(25, row1)
  cap(25, row1 + 27, "M136")

  let row2 = 40
  frame(25, row2)
  glyph(25, row2, "line")
  cap(25, row2 + 27, "M136", sb: "b")

  let row3 = 76
  frame(25, row3)
  glyph(25, row3, "箭")
  cap(25, row3 + 27, "M136", sb: "c")
  frame(65, row3)
  glyph(65, row3, "十字")
  cap(65, row3 + 27, "M136", sb: "d")

  let row4 = 108
  frame(25, row4)
  glyph(25, row4, "锯齿")
  cap(25, row4 + 27, "M136", sb: "e")
  frame(65, row4)
  glyph(65, row4, "锯齿2")
  cap(65, row4 + 27, "M136", sb: "f")

  let row5 = 140
  for (i, ty) in ("锯齿3", "锯齿4", "叶", "锯齿5", "锯齿3", "锯齿4").enumerate() {
    let x = 25 + i * 34
    frame(x, row5)
    glyph(x, row5, ty)
    cap(x, row5 + 27, "M136" , sb: ("g", "h", "i", "j", "k", "l").at(i))
  }

  let row6 = 178
  for (i, ty) in ("eight", "eightdot", "eightcirc").enumerate() {
    let x = 25 + i * 34
    frame(x, row6)
    glyph(x, row6, ty)
    cap(x, row6 + 27, "M136" , sb: ("m", "n", "o").at(i))
  }

  // ---------------- 复合型（右列） ----------------
  let cx1 = 300
  let cx2 = 334
  let cx3 = 366
  // 复合 1
  frame(cx1, 12)
  glyph(cx1, 12, "m71")
  cap(cx1, 39, "M136+M71", sb: "a")
  // 复合 2
  frame(cx1, 44)
  glyph(cx1, 44, "点")
  cap(cx1, 71, "M136+M353")
  // 复合 3 与两个变体
  frame(cx1, 84)
  glyph(cx1, 84, "星形")
  cap(cx1, 111, "M136+M365")
  frame(cx2, 84)
  glyph(cx2, 84, "tri")
  cap(cx2, 111, "M136", sb: "b")
  frame(cx3, 84)
  glyph(cx3, 84, "chevron")
  cap(cx3, 111, "M136", sb: "c")
  // 复合 4
  frame(cx1, 124)
  glyph(cx1, 124, "twodots")
  cap(cx1, 151, "M136+M387")

  // ---------------- 不确定型 ----------------
  draw.content(P(216, 190), text(size: 7pt)[不确定类型], anchor: "center")
  frame(300, 200)
  glyph(300, 200, "flag")
  cap(300, 227, "M136l")
  frame(334, 200)
  glyph(334, 200, "椭圆形")
  cap(334, 227, "M136w")
})