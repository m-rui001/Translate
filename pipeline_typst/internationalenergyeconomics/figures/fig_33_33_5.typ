// =====================================================================
// 图 33.5 —— 阿拉伯国家不同月用电量档位的居民电价（美分/kWh）
// 原图：fig_33_33_5.png（879×584 px）
// 19 国按四组（North Africa / Mashreq / GCC / Arab LDCs）排列；
// 每国 5 根柱：250 / 500 / 1,000 / 2,000 / 3,000 kWh per month；
// 三条虚线为美国平均电价：residential / commercial / industrial。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 879
#let H0 = 463
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let cols = (
  rgb("#2E5A9A"), rgb("#ED7D31"), rgb("#A6A6A6"), rgb("#FFC000"), rgb("#5B9BD5"),
)
#let leg-labels = ("月用电量250千瓦时", "月用电量500千瓦时", "月用电量1000千瓦时", "月用电量2000千瓦时", "月用电量3000千瓦时")

// 各国数据（5 档电价，美分/kWh）
#let data = (
  (0, "阿尔及利亚", (4.0, 4.6, 5.5, 5.0, 5.0)),
  (0, "利比亚", (1.5, 1.9, 2.5, 2.0, 2.0)),
  (0, "摩洛哥", (10.1, 11.4, 14.5, 12.9, 13.0)),
  (0, "突尼斯", (8.5, 10.5, 12.5, 14.5, 17.5)),
  (1, "埃及", (2.6, 3.5, 5.0, 8.6, 9.5)),
  (1, "伊拉克", (0.9, 1.2, 1.4, 1.0, 1.3)),
  (1, "约旦", (6.5, 9.0, 16.0, 26.5, 30.0)),
  (1, "黎巴嫩", (4.0, 4.8, 12.5, 4.5, 4.5)),
  (1, "叙利亚", (0.9, 1.2, 1.5, 1.2, 1.8)),
  (1, "巴勒斯坦", (8.0, 11.5, 12.8, 14.5, 15.5)),
  (2, "巴林", (1.8, 2.0, 1.5, 1.5, 1.5)),
  (2, "科威特", (0.8, 1.0, 0.8, 0.7, 0.7)),
  (2, "阿曼", (2.6, 2.8, 3.0, 2.8, 2.8)),
  (2, "卡塔尔", (2.4, 2.6, 2.5, 2.3, 2.3)),
  (2, "沙特阿拉伯", (0.8, 1.0, 0.8, 1.0, 1.0)),
  (2, "阿联酋", (7.0, 7.2, 7.0, 6.9, 6.9)),
  (3, "毛里塔尼亚", (2.5, 3.0, 3.5, 3.2, 3.0)),
  (3, "苏丹", (3.1, 3.8, 4.5, 4.2, 4.2)),
  (3, "也门", (9.0, 9.0, 9.0, 4.0, 4.0)),
)
#let bands = (
  ("北非", 0, 3, 160),
  ("马什雷克", 4, 9, 345),
  ("海合会", 10, 15, 585),
  ("阿拉伯最不发达国家", 16, 18, 790),
)

// 绘图区：x=62..868，y=18（35）..455（0）
#let xl = 62
#let xr = 868
#let ytop = 12
#let ybot = 282
#let yy(v) = ybot - v * (ybot - ytop) / 35

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度 0..35
  for k in range(8) {
    let v = k * 5
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(xl - 6, yy(v), str(v), size: 8.5pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))

  // 纵轴标题
  draw.content(P(20, 170), rotate(-90deg, reflow: true, text(size: 9pt)[美分/千瓦时]), anchor: "center")

  // 美国平均电价虚线
  let refs = (
    (13.1, "美国居民平均电价"),
    (10.8, "美国商业平均电价"),
    (7.3, "美国工业平均电价"),
  )
  for (v, lab) in refs {
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#A6A6A6"), thickness: 0.9pt, dash: "dashed"))
    txt(xr - 2, yy(v) - 12, lab, size: 6.6pt, anchor: "east")
  }

  // 19 国 × 5 档柱
  let n = data.len()
  let slot = (xr - xl) / n
  let bw = 9
  for (i, (grp, name, vals)) in data.enumerate() {
    let gx = xl + (i + 0.5) * slot
    for (j, v) in vals.enumerate() {
      let cx = gx + (j - 2) * (bw + 1.2)
      draw.rect(P(cx - bw / 2, yy(v)), P(cx + bw / 2, ybot), fill: cols.at(j), stroke: none)
    }
    // 竖排国名
    draw.content(P(gx + 4, 286), rotate(-90deg, reflow: true, text(size: 6.0pt)[#name]), anchor: "north-east")
    // 组别竖直细线边界
  }

  // 组名与边界线
  for (gname, i0, i1, gx) in bands {
    let xa = xl + i0 * slot
    let xb = xl + (i1 + 1) * slot
    if i0 > 0 {
      draw.line(P(xa, 400), P(xa, 422), stroke: (paint: rgb("#E0E0E0"), thickness: 0.8pt))
    }
    txt(gx, 418, gname, size: 8pt)
  }

  // 底部图例（两行）
  let leg = (
    ("月用电量250千瓦时", 0, 80, 441),
    ("月用电量1000千瓦时", 2, 330, 441),
    ("月用电量3000千瓦时", 4, 590, 441),
    ("月用电量500千瓦时", 1, 80, 455),
    ("月用电量2000千瓦时", 3, 330, 455),
  )
  for (name, j, lx, ly) in leg {
    draw.rect(P(lx, ly - 3.5), P(lx + 8, ly + 3.5), fill: cols.at(j), stroke: none)
    txt(lx + 11, ly, name, size: 6.8pt, anchor: "west")
  }
})
