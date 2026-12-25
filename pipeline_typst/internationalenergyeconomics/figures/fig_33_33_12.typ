// =====================================================================
// 图 33.12 —— 阿拉伯国家可再生能源构成：区域饼图 + 分国别柱状图
// 原图：fig_33_33_12.png（881×706 px）
// 右上：2018 年可再生能源结构饼图（Solid biofuels 81%、Hydro 13%、
//       Solar 3%、Municipal Waste 1% 等）；左上角为数据来源说明；
// 下部：分国别可再生能源占比（%，0–6%），按 The Maghreb / The Mashreq /
//       The GCC / Arab LDCs 四组排列，堆叠 Hydro / Wind / Solar / Municipal Waste。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 881
#let H0 = 820
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-hydro = rgb("#4472C4")
#let c-wind = rgb("#70AD47")
#let c-solar = rgb("#FFC000")
#let c-waste = rgb("#ED7D31")
#let c-bio = rgb("#4472C4")

// ============ 饼图 ============
#let pcx = 700
#let pcy = 168
#let pr = 165
#let pie = (
  ("固体生物燃料", 81, c-bio),
  ("水电", 13, c-waste),
  ("太阳能", 3, c-solar),
  ("风电", 2, c-wind),
  ("城市废弃物", 1, rgb("#A5A5A5")),
)

#let wedge(cx, cy, r, a0, a1, fill) = {
  let n = calc.max(2, calc.ceil((a1 - a0) / 2))
  let pts = ((cx, cy),)
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: white, thickness: 1.4pt))
}

// ============ 下部堆叠柱 ============
// 国家顺序与数据：[名称, 组别, Hydro, Wind, Solar, Waste]
#let countries = (
  ("阿尔及利亚", 0, 0.02, 0.0, 0.0, 0.0),
  ("利比亚", 0, 0.0, 0.0, 0.0, 0.0),
  ("摩洛哥", 0, 0.55, 0.15, 1.85, 0.0),
  ("突尼斯", 0, 0.15, 0.10, 0.80, 0.0),
  ("埃及", 1, 0.0, 1.65, 0.35, 0.0),
  ("伊拉克", 1, 0.65, 0.0, 0.0, 0.0),
  ("约旦", 1, 0.0, 0.30, 3.55, 0.0),
  ("黎巴嫩", 1, 0.30, 0.0, 0.75, 0.0),
  ("巴勒斯坦", 1, 0.05, 0.0, 3.70, 0.0),
  ("阿拉伯叙利亚共和国", 1, 0.75, 0.0, 0.0, 0.0),
  ("巴林", 2, 0.0, 0.0, 0.0, 0.0),
  ("科威特", 2, 0.0, 0.0, 0.0, 0.0),
  ("阿曼", 2, 0.0, 0.0, 0.0, 0.0),
  ("卡塔尔", 2, 0.0, 0.0, 0.0, 0.0),
  ("沙特阿拉伯", 2, 0.0, 0.0, 0.0, 0.0),
  ("阿拉伯联合酋长国", 2, 0.0, 0.0, 0.0, 0.0),
  ("毛里塔尼亚", 3, 0.05, 0.75, 0.10, 0.0),
  ("苏丹", 3, 3.95, 0.25, 0.0, 0.0),
  ("也门", 3, 0.05, 0.0, 2.00, 0.0),
)
#let groups = (
  ("马格里布", 0, 3),
  ("马什雷克", 4, 9),
  ("海湾合作委员会国家", 10, 15),
  ("阿拉伯最不发达国家", 16, 18),
)

#let plot-x0 = 32
#let plot-x1 = 770
#let plot-y0 = 575   // 0%
#let plot-y1 = 378   // 6%
#let yy(v) = plot-y0 - v * (plot-y0 - plot-y1) / 6

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ---------- 左上角来源说明 ----------
  txt(10, 22, "IEA（2018），《世界", size: 8.6pt, anchor: "west")
  txt(10, 40, "能源平衡》；《能源", size: 8.6pt, anchor: "west")
  txt(10, 58, "平衡》，联合国统计", size: 8.6pt, anchor: "west")
  txt(10, 76, "司（2018））", size: 8.6pt, anchor: "west")

  // ---------- 饼图 ----------
  let start = 90.0
  for (name, pct, col) in pie {
    let span = 360 * pct / 100
    wedge(pcx, pcy, pr, start - span, start, col)
    start -= span
  }
  txt(pcx - 80, 40, "水电", size: 10pt)
  txt(pcx - 80, 58, "13%", size: 10pt)
  txt(pcx + 25, 222, "固体", size: 10pt)
  txt(pcx + 25, 240, "生物燃料", size: 10pt)
  txt(pcx + 25, 258, "81%", size: 10pt)

  // ---------- 柱状图坐标系 ----------
  for k in range(7) {
    let v = k
    draw.line(P(plot-x0, yy(v)), P(plot-x1, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(plot-x0 - 12, yy(v), str(v) + "%", size: 9pt, anchor: "east")
  }
  draw.line(P(plot-x0, plot-y0), P(plot-x1, plot-y0), stroke: (paint: luma(70), thickness: 0.7pt))

  // 柱
  let n = countries.len()
  let slot = (plot-x1 - plot-x0) / n
  let bw = 15
  for (i, (name, grp, hyd, wind, sol, waste)) in countries.enumerate() {
    let cx = plot-x0 + (i + 0.5) * slot
    let acc = 0
    // Hydro
    if hyd > 0 {
      draw.rect(P(cx - bw / 2, yy(acc + hyd)), P(cx + bw / 2, yy(acc)), fill: c-hydro, stroke: none)
      acc += hyd
    }
    // Wind
    if wind > 0 {
      draw.rect(P(cx - bw / 2, yy(acc + wind)), P(cx + bw / 2, yy(acc)), fill: c-wind, stroke: none)
      acc += wind
    }
    // Solar
    if sol > 0 {
      draw.rect(P(cx - bw / 2, yy(acc + sol)), P(cx + bw / 2, yy(acc)), fill: c-solar, stroke: none)
      acc += sol
    }
    // Municipal waste
    if waste > 0 {
      draw.rect(P(cx - bw / 2, yy(acc + waste)), P(cx + bw / 2, yy(acc)), fill: c-waste, stroke: none)
    }
    // 竖排国名（自下而上）
    draw.content(P(cx + 3, 588), rotate(-90deg, reflow: true, text(size: 7.4pt)[#name]), anchor: "north-east")
  }

  // 区域分组线与组名
  for (gname, i0, i1) in groups {
    let xa = plot-x0 + i0 * slot
    let xb = plot-x0 + (i1 + 1) * slot
    let xc = (xa + xb) / 2
    draw.line(P(xa, 752), P(xb, 752), stroke: (paint: rgb("#D9D9D9"), thickness: 0.8pt))
    txt(xc, 778, gname, size: 8pt)
    if i0 > 0 {
      draw.line(P(xa, 735), P(xa, 792), stroke: (paint: rgb("#D9D9D9"), thickness: 0.8pt))
    }
  }

  // 右侧图例
  let leg = (
    ("城市废弃物", c-waste), ("太阳能", c-solar), ("风电", c-wind), ("水电", c-hydro),
  )
  for (i, (name, col)) in leg.enumerate() {
    let ly = 392 + i * 54
    if name == "城市废弃物" {
      txt(808, ly - 8, "城市", size: 8.5pt, anchor: "west")
      txt(808, ly + 8, "废弃物", size: 8.5pt, anchor: "west")
    } else {
      txt(808, ly, name, size: 8.5pt, anchor: "west")
    }
    draw.rect(P(792, ly - 6), P(804, ly + 6), fill: col, stroke: none)
  }
})
