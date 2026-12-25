// =====================================================================
// 图 7.41 —— 力学性能的重复性（三个成形周期的屈服/抗拉强度）
// 原图：figures/fig7.41.jpg（778×503）
// 结构：柱状图 + 线性趋势线 + 误差棒 + 底部数值表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 503
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#3e6ea5")
#let red = rgb("#b34036")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(389, 18, [力学性能—重复性趋势], size: 15pt, fill: black, weight: "bold")

  // 绘图区：x 112..704，y 62..410（0 → 410，1200 → 62）
  let x0 = 112
  let x1 = 704
  let y0 = 410
  let yv(v) = y0 - v / 1200 * (y0 - 62)
  // 网格与 y 刻度
  for k in range(0, 7) {
    let v = k * 200
    let y = yv(v)
    ln((x0, y), (x1, y), stroke: st(rgb("#c8c8c8"), 0.8pt))
    txt(x0 - 8, y, str(v), size: 9pt, anchor: "east")
  }
  ln((x0, 62), (x0, y0), stroke: st(rgb("#333333"), 1.0pt))
  ln((x0, y0), (x1, y0), stroke: st(rgb("#333333"), 1.0pt))
  draw.content(P(24, 236), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt, fill: black, weight: "bold")[MPa]))

  let groups = (
    (label: [成形周期 1], y: 844, t: 951, ye: 14, te: 13),
    (label: [成形周期 2], y: 860, t: 963, ye: 12, te: 10),
    (label: [成形周期 3], y: 870, t: 974, ye: 14, te: 10),
  )
  let bw = 66
  for (i, g) in groups.enumerate() {
    let gx = 212 + i * 199
    // 屈服柱
    rect(gx - bw, yv(g.y), gx, y0, fill: blue, stroke: none)
    // 抗拉柱
    rect(gx, yv(g.t), gx + bw, y0, fill: red, stroke: none)
    // 误差棒
    ln((gx - bw / 2, yv(g.y) - g.ye), (gx - bw / 2, yv(g.y) + g.ye), stroke: st(black, 1.0pt))
    ln((gx - bw / 2 - 9, yv(g.y) - g.ye), (gx - bw / 2 + 9, yv(g.y) - g.ye), stroke: st(black, 1.0pt))
    ln((gx - bw / 2 - 9, yv(g.y) + g.ye), (gx - bw / 2 + 9, yv(g.y) + g.ye), stroke: st(black, 1.0pt))
    ln((gx + bw / 2, yv(g.t) - g.te), (gx + bw / 2, yv(g.t) + g.te), stroke: st(black, 1.0pt))
    ln((gx + bw / 2 - 9, yv(g.t) - g.te), (gx + bw / 2 + 9, yv(g.t) - g.te), stroke: st(black, 1.0pt))
    ln((gx + bw / 2 - 9, yv(g.t) + g.te), (gx + bw / 2 + 9, yv(g.t) + g.te), stroke: st(black, 1.0pt))
    txt(gx, y0 + 20, g.label, size: 10pt)
  }
  // 趋势线
  ln((174, yv(844)), (640, yv(870)), stroke: st(rgb("#3e6ea5"), 1.4pt))
  ln((174, yv(951)), (640, yv(974)), stroke: st(rgb("#b34036"), 1.4pt))
  txt(625, yv(850) - 14, [y = 13.238x + 831.3], size: 11pt, anchor: "east")
  txt(655, yv(980) - 14, [y = 11.483x + 939.62], size: 11pt, anchor: "east")

  // 底部表格
  let ty = 440
  draw.rect(P(14, ty), P(760, 490), fill: white, stroke: 0.9pt + rgb("#888888"))
  ln((14, ty + 22), (760, ty + 22), stroke: st(rgb("#888888"), 0.7pt))
  ln((112, ty), (112, 490), stroke: st(rgb("#888888"), 0.7pt))
  // 表头
  txt(70, ty + 11, [图例], size: 8pt)
  txt(228, ty + 11, [成形周期 1], size: 8pt)
  txt(428, ty + 11, [成形周期 2], size: 8pt)
  txt(628, ty + 11, [成形周期 3], size: 8pt)
  // 两行图例与数值
  draw.rect(P(18, ty + 26), P(34, ty + 34), fill: blue, stroke: none)
  txt(40, ty + 30, [屈服强度（MPa）], size: 8pt, anchor: "west")
  txt(228, ty + 42, [844], size: 8pt)
  txt(428, ty + 42, [860], size: 8pt)
  txt(628, ty + 42, [870], size: 8pt)
  draw.rect(P(18, ty + 46), P(34, ty + 54), fill: red, stroke: none)
  txt(40, ty + 50, [抗拉强度（MPa）], size: 8pt, anchor: "west")
  txt(228, ty + 61, [951], size: 8pt)
  txt(428, ty + 61, [963], size: 8pt)
  txt(628, ty + 61, [974], size: 8pt)
  // 列分隔线
  for x in (112, 330, 530) {
    ln((x, ty + 22), (x, 490), stroke: st(rgb("#888888"), 0.6pt))
  }
})
