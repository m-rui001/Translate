// =====================================================================
// 图 3.22 —— 染色体碎裂（Chromothripsis）示意与免疫荧光显微图
// 原图：pipeline_typst/radiobiology/figures/fig_3.22.png（1249×1079 px）
// 左侧为英文图注；上部一条染色体被粉碎成片段后随机重接，
// 下部三个黑色面板显示 53BP1 / γH2AX 焦点（标尺 5 μm）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1249
#set page(width: W * 1cm, height: 1079 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 染色体片段颜色
#let seg-col = (
  a: rgb(212, 195, 230),
  b: rgb(150, 210, 235),
  c: rgb(235, 120, 140),
  d: rgb(245, 230, 160),
  e: rgb(175, 220, 170),
  f: rgb(120, 180, 230),
  g: rgb(190, 175, 215),
)
// 画一段带有字母标签的染色体片段（屏幕坐标，可旋转）
#let frag(cx, cy, w, h, key, ang: 0deg, txt: none) = {
  let col = seg-col.at(key)
  draw.circle(P(cx, cy), radius: (w / 2 * u, h / 2 * u), fill: col, stroke: none, angle: ang)
  draw.content(P(cx, cy), rotate(-ang, reflow: true, text(size: 9pt, fill: rgb(60, 40, 90))[#txt]), anchor: "center")
}
// 白底紫框标签
#let box(x0, y0, x1, y1, txt, size: 10pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1pt + rgb(110, 70, 150), radius: 4pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: rgb(110, 70, 150))[#txt], anchor: "center")
}
// 竖直箭头
#let varrow(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 2pt + rgb(120, 120, 120))
  draw.line(P(x, y1), P(x - 8, y1 - 16), stroke: 2pt + rgb(120, 120, 120))
  draw.line(P(x, y1), P(x + 8, y1 - 16), stroke: 2pt + rgb(120, 120, 120))
}

#context canvas({
  draw.rect(P(0, 0), P(1249, 1079), fill: white, stroke: none)

  // ---------- 左侧图注 ----------
  draw.content(P(10, 18), text(size: 9pt, weight: "bold")[图 3.22 染色体碎裂示意], anchor: "mid-west")
  for (i, l) in (
    [这是一种现象：一次灾难性], [事件导致一条或少数几条], [染色体发生大规模、局灶性],
    [的粉碎。粉碎的染色体片段], [未能正确重新连接，从而], [形成新的基因组构型，并],
    [产生大量复杂的染色体畸变。],
  ).enumerate() {
    draw.content(P(10, 42 + i * 24), text(size: 8pt)[#l], anchor: "mid-west")
  }

  // ---------- 顶部：完整染色体 ----------
  // 片段：a a b b c c d [着丝粒] d e e f f g g
  frag(364, 48, 56, 26, "a", txt: "a")
  frag(420, 48, 56, 26, "a", txt: "a")
  frag(476, 48, 56, 26, "b", txt: "b")
  frag(532, 48, 56, 26, "b", txt: "b")
  frag(588, 48, 56, 26, "c", txt: "c")
  frag(644, 48, 56, 26, "c", txt: "c")
  frag(700, 48, 56, 26, "d", txt: "d")
  draw.circle(P(742, 48), radius: (22 * u, 32 * u), fill: rgb(90, 45, 120), stroke: none)
  frag(786, 48, 56, 26, "d", txt: "d")
  frag(842, 48, 56, 26, "e", txt: "e")
  frag(898, 48, 56, 26, "e", txt: "e")
  frag(954, 48, 56, 26, "f", txt: "f")
  frag(1010, 48, 56, 26, "f", txt: "f")
  frag(1066, 48, 56, 26, "g", txt: "g")
  frag(1122, 48, 56, 26, "g", txt: "g")
  draw.content(P(350, 92), text(size: 10pt, fill: rgb(110, 70, 150))[端粒], anchor: "center")
  draw.content(P(1125, 92), text(size: 10pt, fill: rgb(110, 70, 150))[端粒], anchor: "center")
  draw.content(P(742, 92), text(size: 10pt, fill: rgb(110, 70, 150))[着丝粒], anchor: "center")

  // ---------- Chromosomal Shattering 框 ----------
  box(372, 134, 725, 173, [染色体粉碎], size: 10pt)
  varrow(765, 80, 160)

  // ---------- 中部：散落的染色体片段 ----------
  frag(520, 272, 96, 26, "a", ang: 24deg, txt: "a")
  frag(662, 282, 100, 26, "b", ang: -72deg, txt: "a")
  frag(790, 220, 90, 26, "c", ang: -28deg, txt: "b")
  // c + 着丝粒 + d 片段
  frag(748, 270, 52, 26, "c", ang: -8deg, txt: "c")
  draw.circle(P(790, 268), radius: (18 * u, 26 * u), fill: rgb(90, 45, 120), stroke: none)
  frag(832, 266, 56, 26, "d", ang: -8deg, txt: "d")
  frag(600, 318, 90, 26, "e", ang: -18deg, txt: "d")
  frag(935, 290, 96, 26, "f", ang: -14deg, txt: "g")
  frag(705, 362, 90, 26, "g", ang: 10deg, txt: "g")
  frag(820, 352, 96, 26, "f", ang: -18deg, txt: "e")

  // ---------- Abnormal re-ligation 框与箭头 ----------
  varrow(765, 330, 478)
  box(700, 372, 1150, 435, [异常重接事件/], size: 10pt)
  draw.content(P(925, 420), text(size: 10pt, fill: rgb(110, 70, 150))[随机基因组重排], anchor: "center")

  // ---------- 底部：重排后的染色体 ----------
  frag(366, 520, 52, 26, "a", txt: "a")
  frag(418, 520, 52, 26, "a", txt: "a")
  frag(470, 520, 52, 26, "b", txt: "b")
  frag(522, 520, 52, 26, "d", txt: "d")
  draw.circle(P(560, 520), radius: (22 * u, 32 * u), fill: rgb(90, 45, 120), stroke: none)
  frag(600, 520, 52, 26, "b", txt: "c")
  frag(652, 520, 52, 26, "c", txt: "b")
  frag(704, 520, 52, 26, "d", txt: "c")
  frag(756, 520, 52, 26, "e", txt: "d")
  frag(808, 520, 52, 26, "e", txt: "e")
  frag(860, 520, 52, 26, "f", txt: "e")
  frag(912, 520, 52, 26, "f", txt: "f")
  frag(964, 520, 52, 26, "g", txt: "f")
  frag(1016, 520, 52, 26, "g", txt: "g")
  frag(1068, 520, 52, 26, "g", txt: "g")

  // ---------- 底部三幅免疫荧光图（黑色面板） ----------
  let panel(x0, x1, label1, col1, label2, col2) = {
    draw.rect(P(x0, 590), P(x1, 1070), fill: rgb(8, 8, 10), stroke: white + 1pt)
    // 黄色虚线勾勒的细胞核轮廓（不规则椭圆）
    let pts = ()
    for i in range(41) {
      let a = i * 9deg
      let r = 1 + 0.06 * calc.sin(3 * a) + 0.04 * calc.cos(5 * a)
      let cx = (x0 + x1) / 2 + 130 * r * calc.cos(a)
      let cy = 850 + 190 * r * calc.sin(a)
      pts.push(P(cx, cy))
    }
    draw.line(..pts, stroke: (paint: rgb(220, 220, 90), thickness: 1pt, dash: "dashed"))
    // 荧光焦点
    let spots = ((0, -30, 30), (-70, 10, 22), (40, 60, 26), (-20, 110, 20), (60, 130, 18), (-75, -90, 14))
    for (dx, dy, rr) in spots {
      let cx = (x0 + x1) / 2 + dx
      let cy = 850 + dy
      draw.circle(P(cx, cy), radius: rr * u, fill: col1.transparentize(40%), stroke: none)
      draw.circle(P(cx + 6, cy + 4), radius: rr * 0.6 * u, fill: col1, stroke: none)
    }
    if label2 != none {
      for (dx, dy, rr) in ((0, 30, 22), (-55, -50, 16), (50, 20, 18), (-10, -110, 14)) {
        let cx = (x0 + x1) / 2 + dx
        let cy = 850 + dy
        draw.circle(P(cx, cy), radius: rr * 0.7 * u, fill: col2.transparentize(30%), stroke: none)
      }
    }
    draw.content(P(x0 + 14, 608), text(size: 14pt, fill: col1)[#label1], anchor: "mid-west")
    if label2 != none {
      draw.content(P(x0 + 14, 642), text(size: 14pt, fill: col2)[#label2], anchor: "mid-west")
    }
    // 标尺 5μm
    draw.line(P(x1 - 95, 1035), P(x1 - 15, 1035), stroke: 2pt + white)
    draw.content(P(x1 - 55, 1018), text(size: 12pt, fill: white)[5μm], anchor: "center")
  }
  panel(10, 405, "53BP1", rgb(60, 190, 200), none, none)
  panel(432, 822, "γH2AX", rgb(215, 90, 190), none, none)
  panel(848, 1238, "53BP1", rgb(60, 190, 200), "γH2AX", rgb(215, 90, 190))
})
