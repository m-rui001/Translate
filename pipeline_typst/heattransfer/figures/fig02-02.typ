// =====================================================================
// 图 2.2 —— 常见金属热导率随温度的变化（-200～1000°C）
// 原图：figures/fig02-02.png（1655×2181 px）
// 坐标与标签位置按原图实测重绘（原图顶部在 k≈448 处裁切）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 2181
#let u = W / 1655
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 坐标换算（按原图刻度实测）：
// T = -200..1000 → x = 230..1574；k = 0..450 → y = 1994..14
#let xT(T) = 230 + (T + 200) / 1200 * 1344
#let yk(k) = 1994 - k / 450 * 1980

#let curve(pts, w: 2.6pt) = {
  let pp = ()
  for p in pts {
    pp.push(P(xT(p.at(0)), yk(p.at(1))))
  }
  draw.line(..pp, curve: "catmull-rom", stroke: w)
}

#context canvas({
  draw.rect(P(0, 0), P(1655, 2181), fill: white, stroke: none)

  // 边框与坐标轴
  draw.line(P(230, 1994), P(230, 14), stroke: 2.2pt)
  draw.line(P(230, 1994), P(1574, 1994), stroke: 2.2pt)
  draw.line(P(230, 14), P(1574, 14), stroke: 1.2pt)
  draw.line(P(1574, 14), P(1574, 1994), stroke: 2.0pt)

  // 纵轴刻度（两侧）与数字
  for k in (0, 100, 200, 300, 400) {
    draw.line(P(215, yk(k)), P(245, yk(k)), stroke: 1.4pt)
    draw.line(P(1574, yk(k)), P(1544, yk(k)), stroke: 1.4pt)
    draw.content(P(210, yk(k)), text(size: fs(27))[#k], anchor: "east")
  }
  // 横轴主/次刻度与数字
  for T in (-200, 0, 200, 400, 600, 800, 1000) {
    draw.line(P(xT(T), 1994), P(xT(T), 1962), stroke: 1.5pt)
    draw.line(P(xT(T), 14), P(xT(T), 46), stroke: 1.2pt)
    draw.content(P(xT(T), 2062), text(size: fs(27))[#T], anchor: "center")
  }
  for T in (-100, 100, 300, 500, 700, 900) {
    draw.line(P(xT(T), 1994), P(xT(T), 1974), stroke: 1.1pt)
    draw.line(P(xT(T), 14), P(xT(T), 34), stroke: 1.0pt)
  }
  // 轴标题
  draw.content(P(72, 1004), rotate(-90deg, reflow: true, text(size: fs(29))[Thermal conductivity, k(W/m·°C)]), anchor: "center")
  draw.content(P(902, 2132), text(size: fs(28))[Temperature T(°C)], anchor: "center")

  // ---------- 各材料曲线 ----------
  // 纯银 Pure silver
  curve(((-200, 448), (-100, 438), (0, 430), (200, 410), (400, 395), (600, 382), (800, 372)))
  // 铜 Copper
  curve(((-200, 432), (-100, 405), (0, 395), (200, 383), (400, 375), (600, 368), (800, 360)))
  // 金 Gold
  curve(((-100, 322), (100, 307), (300, 300)))
  // 铝 Aluminum
  curve(((-200, 300), (-150, 250), (-50, 235), (100, 238), (300, 235), (500, 225), (700, 212)))
  // 99% 纯铝
  curve(((-50, 212), (0, 210), (100, 215), (300, 232), (500, 228), (700, 215)))
  // 黄铜 Brass
  curve(((-200, 152), (-100, 110), (0, 118), (100, 138), (200, 148), (400, 148), (600, 140)))
  // 铂 Platinum
  curve(((-100, 68), (0, 72), (200, 73), (400, 75), (600, 78), (800, 82), (1000, 76)))
  // 铀 Uranium
  curve(((-180, 26), (0, 28), (200, 30), (400, 32), (600, 35), (720, 37)))
  // 铁 Iron
  curve(((-200, 95), (-100, 88), (0, 80), (200, 68), (400, 58), (600, 50), (800, 42), (1000, 35)))
  // 304 不锈钢
  curve(((-50, 14), (200, 16), (400, 18), (600, 20), (800, 22), (1000, 25)))

  // ---------- 曲线标注（位置对应原图） ----------
  draw.content(P(xT(555), yk(410)), text(size: fs(27))[纯], anchor: "center")
  draw.content(P(xT(572), yk(398)), text(size: fs(27))[银], anchor: "center")
  draw.content(P(xT(112), yk(402)), text(size: fs(27))[铜], anchor: "center")
  draw.content(P(xT(290), yk(316)), text(size: fs(27))[金], anchor: "center")
  draw.content(P(xT(700), yk(224)), text(size: fs(27))[铝], anchor: "center")
  draw.content(P(xT(185), yk(209)), text(size: fs(27))[99% 纯铝], anchor: "center")
  draw.content(P(xT(460), yk(158)), text(size: fs(27))[黄铜], anchor: "center")
  draw.content(P(xT(700), yk(98)), text(size: fs(27))[铂], anchor: "center")
  draw.content(P(xT(-80), yk(52)), text(size: fs(27))[铀], anchor: "center")
  draw.content(P(xT(900), yk(50)), text(size: fs(27))[铁], anchor: "center")
  draw.content(P(xT(620), yk(36)), text(size: fs(25))[304 型], anchor: "start")
  draw.content(P(xT(620), yk(25)), text(size: fs(25))[不锈钢], anchor: "start")
})
