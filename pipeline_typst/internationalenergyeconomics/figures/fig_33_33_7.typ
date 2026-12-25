// =====================================================================
// 图 33.7 —— 阿拉伯国家电力可及率：2010 与 2017 对比（%）
// 原图：fig_33_33_7.png（878×461 px）
// 19 国按 Maghreb / Mashreq / GCC / Arab LDCs 分组；
// 每组两根柱：2010（深蓝）、2017（浅蓝）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
#let H0 = 528
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-2010 = rgb("#2E5A9A")
#let c-2017 = rgb("#8FAADC")

// 绘图区：x=35..865，y=8（100）..300（0）
#let xl = 35
#let xr = 865
#let ytop = 14
#let ybot = 300
#let yy(v) = ybot - v * (ybot - ytop) / 100

#let data = (
  (0, "阿尔及利亚", 99, 99.6), (0, "利比亚", 82, 69), (0, "摩洛哥", 99, 99.6), (0, "突尼斯", 99.6, 99.6),
  (1, "埃及", 99, 99.5), (1, "伊拉克", 95, 99), (1, "约旦", 99, 99.5), (1, "黎巴嫩", 99.5, 99.5),
  (1, "巴勒斯坦", 99, 99.5), (1, "阿拉伯叙利亚共和国", 94, 88),
  (2, "巴林", 99, 99.5), (2, "科威特", 99, 99.6), (2, "阿曼", 99, 99.6), (2, "卡塔尔", 99, 99.6),
  (2, "沙特阿拉伯", 99, 99.6), (2, "阿拉伯联合酋长国", 99, 99.6),
  (3, "毛里塔尼亚", 34, 43), (3, "苏丹", 36, 56), (3, "也门", 65, 79),
)
#let groups = (
  ("马格里布", 0, 3), ("马什雷克", 4, 9), ("海合会", 10, 15), ("阿拉伯最不发达国家", 16, 18),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度 0..100
  for k in range(11) {
    let v = k * 10
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(xl - 8, yy(v), str(v), size: 9pt, anchor: "east")
  }
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(70), thickness: 0.7pt))

  // 柱与竖排国名：字号压到 6.3pt，使最长的 “United Arab Emirates” 也能完整落在轴下
  let n = data.len()
  let slot = (xr - xl) / n
  let bw = 16
  for (i, (grp, name, v10, v17)) in data.enumerate() {
    let cx = xl + (i + 0.5) * slot
    draw.rect(P(cx - bw - 1, yy(v10)), P(cx - 1, ybot), fill: c-2010, stroke: none)
    draw.rect(P(cx + 1, yy(v17)), P(cx + bw + 1, ybot), fill: c-2017, stroke: none)
    draw.content(P(cx + 4, 310), rotate(-90deg, reflow: true, text(size: 6.3pt)[#name]), anchor: "north-east")
  }

  // 区域分组线、组名（整体下移到国名下方）
  for (gname, i0, i1) in groups {
    let xa = xl + i0 * slot
    let xb = xl + (i1 + 1) * slot
    if i0 > 0 {
      draw.line(P(xa, 460), P(xa, 496), stroke: (paint: rgb("#D9D9D9"), thickness: 0.8pt))
    }
    txt((xa + xb) / 2, 478, gname, size: 8pt)
  }

  // 图例（放在分组线下方，避免压到分区竖线）
  draw.rect(P(384, 506), P(396, 516), fill: c-2010, stroke: none)
  txt(400, 511, "2010", size: 8.5pt, anchor: "west")
  draw.rect(P(456, 506), P(468, 516), fill: c-2017, stroke: none)
  txt(472, 511, "2017", size: 8.5pt, anchor: "west")
})
