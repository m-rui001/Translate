// =====================================================================
// 图 17.1 —— 各国青年 NEET 率（2019，四组人群）（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_17_1.png（1500×836 px）
//
// 34 个纵列（33 个国家/地区 + OECD 平均），每列以竖线连接四组人群的
// 标记：实心圆（15–19 岁男性）、空心菱形（15–19 岁女性）、
// 叉号（20–24 岁男性）、空心方块（20–24 岁女性）。
// 数值按原图像素位置换算为百分比（y=717 对应 0%，14.71 px/%）。
// OECD 平均为黑色实心方块/菱形。部分国家某系列缺失（原图无标记）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 836
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 配色
#let c-bg = rgb("#DCE5EC")
#let c-grid = rgb("#F4F9FC")
#let c-navy = rgb("#27456F")
#let c-line = rgb("#9FB3C1")
#let c-ink = rgb("#222222")
#let c-title = rgb("#1F6FAD")

// 坐标换算：百分比 → 原图像素 y（0% = 717 px，14.71 px/%）
#let Y(v) = 717 - v * 14.71

// 数据：按国家/地区顺序列出 (名称, 圆, 菱形, 叉, 方块)；none 表示原图缺失
#let data = (
  ("捷克共和国", 4.7, 2.3, 5.2, 13.1),
  ("波兰", 3.3, 3.0, 11.5, 16.7),
  ("挪威", 3.3, 3.9, 9.7, 7.9),
  ("葡萄牙", 3.7, 4.3, 13.8, 17.0),
  ("立陶宛", 3.7, 2.3, 14.8, 14.3),
  ("爱沙尼亚", 3.7, 3.1, 9.5, 12.2),
  ("拉脱维亚", 3.8, 4.0, 18.6, 9.0),
  ("丹麦", 4.1, 4.8, 12.9, 12.6),
  ("荷兰", 4.2, 3.2, 8.1, 7.4),
  ("斯洛文尼亚", 5.0, 2.7, 6.2, 11.6),
  ("芬兰", 5.0, 4.4, 13.5, 12.5),
  ("匈牙利", 5.2, 6.9, 12.0, 19.2),
  ("冰岛", 5.3, 2.9, 7.7, 4.7),
  ("俄罗斯", 5.5, 4.4, 12.9, 18.4),
  ("瑞士", 5.6, 2.9, 11.8, 4.5),
  ("比利时", 5.6, 4.0, 17.3, 13.7),
  ("斯洛伐克共和国", 6.3, 4.9, 10.4, 13.4),
  ("经合组织 - 平均", none, 6.3, none, 16.7),
  ("加拿大", 6.8, 4.9, 13.6, 11.6),
  ("法国", 7.0, 6.2, 20.6, 18.6),
  ("澳大利亚", 7.1, 4.7, 13.5, 11.3),
  ("爱尔兰", 7.1, 5.6, 13.4, 12.6),
  ("奥地利", 7.3, 6.0, 11.8, 10.2),
  ("希腊", 7.3, 6.3, 16.5, 22.2),
  ("新西兰", 7.4, 6.7, 12.5, 15.6),
  ("墨西哥", 8.5, 9.1, 8.9, 36.0),
  ("西班牙", 8.8, 6.9, 19.8, 22.2),
  ("以色列", 9.4, 7.2, 16.2, 20.2),
  ("瑞典", 7.1, 6.0, 9.9, 8.0),
  ("英国", 10.3, 6.9, 12.5, 15.0),
  ("意大利", 11.5, 10.5, 20.9, 28.4),
  ("土耳其", 13.4, 19.8, 21.5, 44.4),
  ("哥伦比亚", 15.7, 25.5, none, 38.4),
  ("哥斯达黎加", none, 18.0, 17.3, 29.7),
)

// 各标记绘制（以像素坐标半径控制大小）
#let m-circle(x, y, col: c-navy) = draw.circle(P(x, y), radius: 6.5 * u, fill: col, stroke: none)
#let m-diamond(x, y, col: c-navy, filled: false) = {
  let r = 10
  let pts = ((x, y - r), (x + r, y), (x, y + r), (x - r, y))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: if filled { col } else { white }, stroke: stroke(paint: col, thickness: 1.6pt))
}
#let m-square(x, y, col: c-navy, filled: false) = draw.rect(
  P(x - 6.5, y - 6.5), P(x + 6.5, y + 6.5),
  fill: if filled { col } else { white }, stroke: stroke(paint: col, thickness: 1.6pt),
)
#let m-cross(x, y, col: c-navy) = {
  let r = 6.5
  draw.line(P(x - r, y - r), P(x + r, y + r), stroke: stroke(paint: col, thickness: 1.5pt))
  draw.line(P(x - r, y + r), P(x + r, y - r), stroke: stroke(paint: col, thickness: 1.5pt))
}

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: c-bg, stroke: none)

  // ---- 网格线（0%..45%，每 5% 一条）----
  for i in range(10) {
    let v = i * 5
    let y = Y(v)
    draw.line(P(42, y), P(1482, y), stroke: stroke(paint: c-grid, thickness: 1.0pt))
    draw.content(P(34, y), text(size: 8pt, fill: c-ink, str(v)), anchor: "east")
  }

  // ---- 标题与副标题 ----
  draw.content(
    P(2, 14),
    text(font: ("Calibri", "Arial"), size: 9pt, weight: "bold", fill: c-title)[
      Youth not in employment, education or training (NNET)
    ],
    anchor: "west",
  )
  draw.content(
    P(392, 14),
    text(font: ("Calibri", "Arial"), size: 8.5pt, fill: c-ink)[
      15-19 year-old men / 15-19 year-old women / 20-24 year-old women, % in same age group, 2019
    ],
    anchor: "west",
  )

  // ---- 数据列 ----
  let x0 = 56.0
  let step = (1472 - 56) / 33
  for (i, row) in data.enumerate() {
    let (name, a, b, c, d) = row
    let x = x0 + i * step
    let vals = (a, b, c, d).filter(v => v != none)
    // 竖线连接该列最小值到最大值
    let ymin = calc.max(..vals.map(v => Y(v)))
    let ymax = calc.min(..vals.map(v => Y(v)))
    draw.line(P(x, ymax), P(x, ymin), stroke: stroke(paint: c-line, thickness: 0.7pt))

    // 四组标记
    if a != none { m-circle(x, Y(a)) }
    if b != none {
      if name == "经合组织 - 平均" { m-diamond(x, Y(b), col: black, filled: true) } else { m-diamond(x, Y(b)) }
    }
    if c != none { m-cross(x, Y(c)) }
    if d != none {
      if name == "经合组织 - 平均" { m-square(x, Y(d), col: black, filled: true) } else { m-square(x, Y(d)) }
    }

    // 国家标签（约 -45° 倾斜）
    draw.content(
      P(x + 14, 736),
      text(font: ("Calibri", "Arial"), size: 6.3pt, fill: c-ink, rotate(-45deg, reflow: true)[#name]),
      anchor: "north-east",
    )
  }

  // ---- 底部图例 ----
  let ly = 822
  // 圆
  m-circle(14, ly)
  draw.content(P(26, ly), text(size: 8pt, fill: c-ink)[15-19岁男性], anchor: "west")
  // 菱形
  m-diamond(190, ly)
  draw.content(P(204, ly), text(size: 8pt, fill: c-ink)[15-19岁女性], anchor: "west")
  // 叉
  m-cross(372, ly)
  draw.content(P(384, ly), text(size: 8pt, fill: c-ink)[20-24岁男性], anchor: "west")
  // 方块
  m-square(542, ly)
  draw.content(P(556, ly), text(size: 8pt, fill: c-ink)[20-24岁女性], anchor: "west")
})
