// =====================================================================
// 图 6.65 —— 泥砖墙内成排嵌入的"面包形砖/土坯"（A、B、C）
// 原图：figures/fig_6.65.jpg（707×766）
// 说明：三幅现场照片的灰阶矢量示意：
//       A 上部：发掘坑中纵横泥砖墙，沿一道斜墙斜列一排椭圆面包形土坯，
//         坑底另有一排；B 左下：平坦居住面上，前缘排列一排椭圆土坯；
//       C 右下：墙基下一排面包形土坯，前有黑白分段比例尺与圆形标牌 9。
//       以灰阶块面 + 阴影线表现土墙、坑底与土坯的立体感。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 707
#let H = 766
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let dark = rgb("#3a3a3a")
#let mid = rgb("#6a6a6a")
#let light = rgb("#a8a8a8")
#let pale = rgb("#d0d0d0")
#let ln = (paint: rgb("#2a2a2a"), thickness: 0.5pt)

// 土坯（椭圆面包形）：左上高光、右下阴影
#let loaf(cx, cy, rx, ry, rot: 0deg) = {
  draw.line(P(cx - rx, cy), P(cx - rx * 0.5, cy - ry), P(cx + rx * 0.4, cy - ry * 0.9),
    P(cx + rx, cy - ry * 0.1), P(cx + rx * 0.6, cy + ry), P(cx - rx * 0.5, cy + ry * 0.8), close: true,
    fill: rgb("#a0a0a0"), stroke: ln)
  draw.line(P(cx - rx * 0.7, cy - ry * 0.2), P(cx - rx * 0.2, cy - ry * 0.75), P(cx + rx * 0.3, cy - ry * 0.6),
    P(cx - rx * 0.1, cy - ry * 0.1), close: true, fill: rgb("#c8c8c8"), stroke: none)
  draw.line(P(cx - rx * 0.4, cy + ry * 0.5), P(cx + rx * 0.5, cy + ry * 0.4), P(cx + rx * 0.7, cy + ry * 0.8),
    P(cx - rx * 0.3, cy + ry * 0.8), close: true, fill: rgb("#5a5a5a"), stroke: none)
}

// 灰阶土墙纹理（粗颗粒点阵）
#let grain(x0, y0, x1, y1, n: 60, col: rgb("#8a8a8a")) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.23)
    let fy = calc.fract(i * 0.7548776 + 0.47)
    draw.circle(P(x0 + (x1 - x0) * fx, y0 + (y1 - y0) * fy), radius: (0.8 + 0.6 * calc.fract(i * 0.37)) * u,
      fill: col, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= A：发掘坑全景 =================
  // 照片范围（浅灰天空/背景）
  draw.rect(P(40, 18), P(668, 396), fill: rgb("#bcbcbc"), stroke: none)
  draw.rect(P(40, 18), P(668, 58), fill: rgb("#e0e0e0"), stroke: none)
  // 远处土台/墙顶（水平层）
  draw.line(P(52, 58), P(180, 52), P(360, 60), P(520, 54), P(664, 60), P(664, 100), P(50, 104), close: true,
    fill: rgb("#9a9a9a"), stroke: none)
  // 水平向土墙（中景）
  draw.line(P(48, 96), P(190, 92), P(360, 100), P(520, 94), P(666, 100), P(666, 128), P(50, 130), close: true,
    fill: rgb("#7e7e7e"), stroke: none)
  draw.line(P(50, 126), P(360, 132), P(666, 126), stroke: (paint: rgb("#4a4a4a"), thickness: 4pt))
  // 右后方高台
  draw.line(P(430, 96), P(540, 88), P(664, 96), P(664, 128), P(430, 126), close: true,
    fill: rgb("#8a8a8a"), stroke: none)
  // 左中景块（墙/土）
  draw.line(P(50, 150), P(150, 146), P(300, 152), P(300, 190), P(160, 196), P(50, 188), close: true,
    fill: rgb("#6a6a6a"), stroke: none)
  // 中央大土墙（前景，携斜列土坯）
  draw.line(P(160, 168), P(300, 162), P(380, 230), P(470, 260), P(530, 300), P(530, 390),
    P(410, 390), P(310, 330), P(230, 300), P(190, 260), P(150, 210), close: true,
    fill: rgb("#565656"), stroke: none)
  grain(160, 170, 520, 388, n: 90, col: rgb("#3a3a3a"))
  // 左侧坑底（较亮）
  draw.line(P(52, 220), P(150, 210), P(230, 300), P(310, 330), P(410, 390), P(52, 390), close: true,
    fill: rgb("#8e8e8e"), stroke: none)
  grain(56, 230, 400, 386, n: 60, col: rgb("#767676"))
  // 前景深处暗影（左侧山洞状）
  draw.line(P(52, 280), P(120, 270), P(200, 310), P(280, 360), P(360, 390), P(52, 390), close: true,
    fill: rgb("#3e3e3e"), stroke: none)
  // 斜列的面包形土坯（沿斜墙自上而下）
  for k in range(9) {
    let t = k / 8
    let x = 294 + t * 190
    let y = 196 + t * 100
    loaf(x, y, 17, 12)
  }
  // 右侧平台边上的土坯列（远景小）
  for k in range(5) { loaf(430 + k * 24, 118, 13, 8) }
  // 坑底一排土坯（左侧暗处）
  for k in range(3) { loaf(226 + k * 22, 250, 12, 8) }
  // 右下角单块土坯
  loaf(480, 344, 18, 13)
  // 左上坑壁/墙顶（较亮块）
  draw.line(P(50, 128), P(150, 122), P(210, 130), P(204, 160), P(140, 168), P(50, 160), close: true,
    fill: rgb("#9a9a9a"), stroke: none)
  grain(54, 130, 206, 164, n: 20, col: rgb("#7a7a7a"))
  // 黑色标注 A
  draw.content(P(86, 408), text(size: 9.5pt)[A], anchor: "west")

  // ================= B：居住面与一排土坯 =================
  draw.rect(P(8, 424), P(330, 742), fill: rgb("#8a8a8a"), stroke: none)
  // 上部土墙/探方壁
  draw.line(P(8, 424), P(330, 424), P(330, 500), P(250, 512), P(160, 520), P(8, 506), close: true,
    fill: rgb("#5e5e5e"), stroke: none)
  grain(12, 426, 326, 510, n: 30, col: rgb("#444444"))
  // 台面（较亮平地面）
  draw.line(P(40, 512), P(160, 504), P(260, 494), P(326, 500), P(326, 600), P(230, 622),
    P(130, 632), P(40, 616), close: true, fill: rgb("#b4b4b4"), stroke: none)
  grain(46, 516, 320, 612, n: 50, col: rgb("#9a9a9a"))
  // 台面左右土壁边
  draw.line(P(40, 512), P(28, 560), P(36, 616), stroke: (paint: rgb("#3e3e3e"), thickness: 5pt))
  // 前缘一列土坯（弧形排列）
  for k in range(9) {
    let t = k / 8
    let x = 42 + t * 196
    let y = 618 + 28 * calc.sin(t * 3.14) - 8
    loaf(x, y, 14, 10)
  }
  // 下方暗土
  draw.line(P(8, 642), P(120, 628), P(240, 640), P(330, 656), P(330, 742), P(8, 742), close: true,
    fill: rgb("#3e3e3e"), stroke: none)
  grain(12, 646, 326, 738, n: 40, col: rgb("#2a2a2a"))
  draw.content(P(12, 752), text(size: 9.5pt)[B], anchor: "west")

  // ================= C：墙基下一排土坯 + 比例尺 =================
  draw.rect(P(352, 418), P(700, 738), fill: rgb("#7a7a7a"), stroke: none)
  // 上部粗糙土块（墙）
  draw.line(P(352, 418), P(700, 418), P(700, 500), P(620, 508), P(520, 500), P(420, 512), P(352, 502),
    close: true, fill: rgb("#5a5a5a"), stroke: none)
  grain(356, 420, 696, 506, n: 60, col: rgb("#444444"))
  // 中景一排土坯（沿墙基水平排列）
  for k in range(10) {
    loaf(392 + k * 30, 536 + 4 * calc.sin(k * 1.1), 16, 11)
  }
  // 下方土胚与散石
  draw.line(P(352, 570), P(480, 566), P(620, 580), P(700, 566), P(700, 738), P(352, 738), close: true,
    fill: rgb("#4a4a4a"), stroke: none)
  grain(356, 572, 696, 734, n: 70, col: rgb("#363636"))
  // 散落卵石
  for (cx, cy, r) in ((420, 680, 14), (470, 660, 12), (520, 700, 16), (600, 690, 12), (650, 670, 10)) {
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#3a3a3a"), stroke: rgb("#222222"))
  }
  // 黑白分段比例尺（右下倾斜）
  let x0 = 424
  let y0 = 588
  let x1 = 656
  let y1 = 606
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: rgb("#111111"), thickness: 6pt))
  for k in range(10) {
    let t0 = k / 10
    let t1 = (k + 0.5) / 10
    draw.line(P(x0 + (x1 - x0) * t0, y0 + (y1 - y0) * t0), P(x0 + (x1 - x0) * t1, y0 + (y1 - y0) * t1),
      stroke: (paint: rgb("#f0f0f0"), thickness: 4pt))
  }
  // 圆形标牌（右上）
  draw.circle(P(676, 574), radius: 14 * u, fill: rgb("#e8e8e8"), stroke: rgb("#222222"))
  draw.content(P(676, 574), text(size: 9pt)[9], anchor: "center")
  draw.content(P(356, 752), text(size: 9.5pt)[C], anchor: "west")
})
