// =====================================================================
// 图 36.15 —— 家庭终端能源价格及税负构成（欧元/吨油当量或美分/kWh）
// 原图：fig_36_36_15.png（878×320 px）
// 纵向堆叠柱：Excluding taxes and levies（蓝）+ Taxes and levies（红）；
// 左起按总价降序排列（EU 为特殊浅色整柱）；国名在下方竖排。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 878
#let H0 = 360
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")

#let txt(x, y, s, size: 7.5pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-excl = rgb("#2E75B6")
#let c-tax = rgb("#C00000")

// 数据：国家、蓝（不含税）、红（税费）；按总价降序
#let data = (
  ("丹麦", 11.0, 20.0), ("德国", 13.8, 15.7), ("比利时", 20.1, 8.9),
  ("爱尔兰", 19.6, 5.4), ("西班牙", 17.9, 6.8), ("葡萄牙", 10.4, 12.6),
  ("塞浦路斯", 14.6, 7.7), ("意大利", 14.8, 7.2), ("英国", 14.0, 6.5),
  ("奥地利", 12.7, 7.3), ("瑞典", 12.7, 7.2), ("法国", 12.1, 6.4),
  ("荷兰", 11.0, 6.5), ("芬兰", 11.6, 5.6), ("卢森堡", 13.0, 3.8),
  ("希腊", 11.3, 5.2), ("斯洛文尼亚", 12.7, 3.5), ("捷克", 10.6, 5.2),
  ("拉脱维亚", 8.6, 6.8), ("斯洛伐克", 10.5, 4.3), ("爱沙尼亚", 11.3, 3.2),
  ("波兰", 9.3, 4.7), ("克罗地亚", 10.3, 3.5), ("罗马尼亚", 9.6, 3.6),
  ("马耳他", 11.0, 1.5), ("匈牙利", 8.7, 2.5), ("立陶宛", 8.0, 3.0),
  ("保加利亚", 8.1, 1.9),
)

// 绘图区：x=62..800 对应 0..30；y=42（30）..210（0）
#let xl = 62
#let xr = 800
#let ytop = 42
#let ybot = 210
#let yy(v) = ybot - v * (ybot - ytop) / 30
#let xx(v) = xl + v * (xr - xl) / 30
#let n = data.len() + 1
#let slot = (xr - xl) / n
#let bw = 14

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 水平网格与 y 轴刻度（0–30，步长 5）
  for k in range(7) {
    let v = k * 5
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#E0E0E0"), thickness: 0.5pt))
    txt(xl - 8, yy(v), str(v), size: 7.8pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: luma(80), thickness: 0.7pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(80), thickness: 0.7pt))

  // EU：半透明浅色整柱（总价 21.1，其中不含税 12.2）
  let ecx = xl + 0.5 * slot
  draw.rect(P(ecx - bw / 2, yy(12.2)), P(ecx + bw / 2, ybot), fill: rgb("#B4C6E7"), stroke: none)
  draw.rect(P(ecx - bw / 2, yy(21.1)), P(ecx + bw / 2, yy(12.2)), fill: rgb("#F2B8B5"), stroke: none)
  draw.content(P(ecx + 4, 214), rotate(-90deg, reflow: true, text(size: 6.6pt)[欧盟]), anchor: "north-east")

  // 各国柱（按原图降序，自左向右）
  for (i, (name, excl, tax)) in data.enumerate() {
    let cx = xl + (i + 1.5) * slot
    draw.rect(P(cx - bw / 2, yy(excl)), P(cx + bw / 2, ybot), fill: c-excl, stroke: none)
    draw.rect(P(cx - bw / 2, yy(excl + tax)), P(cx + bw / 2, yy(excl)), fill: c-tax, stroke: none)
    draw.content(P(cx + 4, 214), rotate(-90deg, reflow: true, text(size: 6.4pt)[#name]), anchor: "north-east")
  }

  // 顶部图例
  draw.rect(P(430, 8), P(441, 17), fill: c-excl, stroke: none)
  txt(446, 12, "不含税费", size: 7.5pt, anchor: "west")
  draw.rect(P(560, 8), P(571, 17), fill: c-tax, stroke: none)
  txt(576, 12, "税费与附加", size: 7.5pt, anchor: "west")
})
