// =====================================================================
// 图 ch13_fig03 —— 2020-06-11 与 2021-06-18 青岛近海漂浮藻类覆盖范围
// 原图 924×638：a/b 两幅地图，灰=陆地，白=海水，绿点=藻类；
// 面积标注 375.21 km² / 1441.96 km²，各含指北针与比例尺
// 注：海岸线为简化多边形近似，藻类斑块按原图分布以确定性散点近似
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 638
#let wcm = 13.5
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)
#let green = rgb("#2a9a2a")
#let landc = rgb("#c8c8c8")

// 单幅地图面板
#let map-panel(x0, y0, pw, ph, date, area, density, seed) = {
  // 陆地（左上）+ 海洋（右下）
  rect(x0, y0, x0 + pw, y0 + ph, fill: white, stroke: 0.8pt)
  // 陆地块：左上大块（含胶州湾凹入）
  poly((
    (x0, y0), (x0 + pw, y0), (x0 + pw, y0 + ph * 0.10),
    (x0 + pw * 0.86, y0 + ph * 0.14), (x0 + pw * 0.72, y0 + ph * 0.22),
    (x0 + pw * 0.62, y0 + ph * 0.30), (x0 + pw * 0.56, y0 + ph * 0.36),
    (x0 + pw * 0.42, y0 + ph * 0.30), (x0 + pw * 0.30, y0 + ph * 0.36),
    (x0 + pw * 0.22, y0 + ph * 0.46), (x0 + pw * 0.26, y0 + ph * 0.52),
    (x0 + pw * 0.20, y0 + ph * 0.66), (x0 + pw * 0.24, y0 + ph * 0.80),
    (x0 + pw * 0.20, y0 + ph * 0.92), (x0 + pw * 0.26, y0 + ph),
    (x0, y0 + ph),
  ), fill: landc, stroke: rgb("#999999"), close: true)
  // 胶州湾内小岛/半岛细节（白湾 + 灰岸）
  ell(x0 + pw * 0.30, y0 + ph * 0.33, pw * 0.07, ph * 0.045, fill: white, stroke: rgb("#999999"))

  // 藻类绿斑：带状分布（2020 集中在 36°N 附近，2021 覆盖更广）
  for i in range(density) {
    let r1 = rnd(i * 7 + seed)
    let r2 = rnd(r1 + 13)
    // 沿东北-西南方向条带
    let uu = calc.rem(r1, 1000) / 1000
    let vv = calc.rem(r2, 1000) / 1000
    let cx = x0 + pw * (0.26 + 0.58 * uu)
    let cy = y0 + ph * (0.18 + 0.30 * uu + 0.30 * vv * (if density > 1500 { 1 } else { 0.5 }))
    // 2021 年向南延伸到 34°N 附近
    if density > 1500 {
      let r3 = rnd(r2 + 5)
      if calc.rem(r3, 100) < 55 {
        cy = y0 + ph * (0.42 + 0.42 * vv)
        cx = x0 + pw * (0.40 + 0.36 * calc.rem(r1, 1000) / 1000)
      }
    }
    let s = 1.6 + calc.rem(r2, 4) * 0.9
    ell(cx, cy, s * 1.8, s, fill: green, stroke: none)
  }
  // 日期盒
  rect(x0 + 10, y0 + 10, x0 + 148, y0 + 42, fill: white, stroke: 0.7pt)
  txt(x0 + 79, y0 + 26, date, size: 10.5pt)
  // 指北针
  let nx = x0 + pw - 42; let ny = y0 + 22
  poly(((nx, ny - 18), (nx - 8, ny + 8), (nx, ny + 2), (nx + 8, ny + 8)), fill: rgb("#555555"), stroke: none)
  txt(nx, ny - 26, [N], size: 8pt, weight: "bold")
  // 面积文字
  txt(x0 + pw * 0.64, y0 + ph - 66, area, size: 14pt)
  // 比例尺 0 15 30 60 90 120 Km
  let sbx = x0 + pw - 190; let sby = y0 + ph - 20
  for i in range(4) {
    rect(sbx + i * 36, sby, sbx + (i + 1) * 36, sby + 6, fill: if calc.rem(i, 2) == 0 { black } else { white }, stroke: 0.5pt)
  }
  let ticks = ("0", "15", "30", "60", "90", "120")
  let tx = (0, 0.125, 0.25, 0.5, 0.75, 1)
  for i in range(6) {
    txt(sbx + tx.at(i) * 144, sby - 8, ticks.at(i), size: 6pt)
  }
  txt(sbx + 156, sby + 2, [Km], size: 6pt)
  // 经纬度刻度
  let lons = ("120°0'E", "121°0'E", "122°0'E")
  for i in range(3) {
    let x = x0 + 12 + i * (pw - 24) / 2
    txt(x, y0 + ph + 14, lons.at(i), size: 7.5pt)
  }
  let lats = ("37°0'N", "36°0'N", "35°0'N", "34°0'N", "33°0'N")
  for i in range(5) {
    let y = y0 + 20 + i * (ph - 40) / 4
    draw.content(P(x0 - 10, y), anchor: "center", text(size: 7.5pt, rotate(90deg, reflow: true)[lats.at(i)]))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  map-panel(40, 14, 392, 560, "11/06/2020", "375.21 km$^2$", 900, 3)
  txt(66, 590, [a], size: 11pt, weight: "bold")
  map-panel(478, 14, 392, 560, "18/06/2021", "1441.96 km$^2$", 2600, 9)
  txt(504, 590, [b], size: 11pt, weight: "bold")
})
