// =====================================================================
// 图 7.46 —— 拉伸试验结果（HIP a 920°C，T4/T5/T6 三组试样）
// 原图：figures/fig7.46.jpg（677×473）
// 结构：应力–应变曲线（纵轴 Tensión MPa 0–1200，横轴 Deformación mm/mm
//       0–0.3）；T4 黄、T5 蓝、T6 灰；右上角图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 473
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let x0 = 78
#let x1 = 610
#let y0 = 448
#let y1 = 44
#let fx(v) = x0 + v / 0.3 * (x1 - x0)
#let fy(v) = y0 - v / 1200 * (y0 - y1)
#let c_xy(pts) = pts.map(p => (fx(p.at(0)), fy(p.at(1))))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(338, 18, [HIP a 920°C], size: 12pt, fill: black, weight: "bold")

  // 网格
  for k in range(0, 7) {
    let v = k * 200
    ln((x0, fy(v)), (x1, fy(v)), stroke: st(rgb("#cfcfcf"), 0.7pt))
    txt(x0 - 8, fy(v), str(v), size: 8.5pt, anchor: "east")
  }
  for (k, t) in ((0, 0), (1, 0.05), (2, 0.1), (3, 0.15), (4, 0.2), (5, 0.25), (6, 0.3)) {
    ln((fx(t), y1), (fx(t), y0), stroke: st(rgb("#cfcfcf"), 0.7pt))
    txt(fx(t), y0 + 16, [#t], size: 8.5pt)
  }
  ln((x0, y1), (x0, y0), stroke: st(rgb("#333333"), 1pt))
  ln((x0, y0), (x1, y0), stroke: st(rgb("#333333"), 1pt))
  draw.content(P(22, 245), anchor: "center", rotate(-90deg, reflow: true, text(size: 10.5pt, fill: black, weight: "bold")[应力（MPa）]))
  txt(340, 500, [应变（mm/mm）], size: 10.5pt, fill: black, weight: "bold")

  // T4 黄色：弹性至 760 → 屈服 ~930 → 平台 970 → 断裂于 0.235
  let t4 = ((0, 0), (0.012, 760), (0.022, 930), (0.05, 970), (0.12, 955), (0.18, 900), (0.22, 800), (0.238, 740), (0.236, 640), (0.238, 520), (0.242, 440))
  pl(c_xy(t4), stroke: st(rgb("#e8b400"), 1.5pt))
  // T5 蓝色：较早断裂于 0.036
  let t5 = ((0, 0), (0.01, 700), (0.018, 920), (0.025, 960), (0.03, 900), (0.034, 800), (0.038, 720), (0.040, 560))
  pl(c_xy(t5), stroke: st(rgb("#2a5fbe"), 1.5pt))
  // T6 灰色
  let t6 = ((0, 0), (0.012, 780), (0.024, 940), (0.05, 975), (0.12, 960), (0.20, 900), (0.25, 770), (0.262, 700), (0.268, 520), (0.272, 430))
  pl(c_xy(t6), stroke: st(rgb("#8a8a8a"), 1.6pt))

  // 图例
  let lx = 530
  for (i, (nm, col)) in (("T4", rgb("#e8b400")), ("T5", rgb("#2a5fbe")), ("T6", rgb("#8a8a8a"))).enumerate() {
    let ly = 62 + i * 20
    ln((lx, ly), (lx + 18, ly), stroke: st(col, 1.6pt))
    txt(lx + 24, ly, nm, size: 9pt, anchor: "west")
    circle(lx + 9, ly, 2, fill: col, stroke: none)
  }
})
