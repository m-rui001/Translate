// =====================================================================
// 图 11-4 —— 蓝碳：红树林/海草床沉积物中的碳封存三条途径
// 原图：figures/ch11_fig4.png（709×367）
// 1：植物光合作用固定大气 CO₂；2：有机碳埋藏进入沉积物；
// 3：沉积物碳的再释放/输出。红树林与海草为矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 709
#let H = 367
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, ln, txt, pl, ellipse, circle, arr, dot) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.circle, kit.arr, kit.dot)
#let u = kit.u

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-water = rgb("#a8d4e8")
#let c-water2 = rgb("#5f9fc0")
#let c-sed = rgb("#9a8a6a")
#let c-sed2 = rgb("#7a6a4a")
#let c-green = rgb("#4a9a3a")
#let c-green2 = rgb("#2f7a2a")
#let c-red = rgb("#c0392b")

#let num(x, y, n) = {
  circle(x, y, 13, fill: white, stroke: st(ink, 1.2pt))
  txt(x, y, str(n), size: 9pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水体（上方蓝色剖面）
  rect(0, 150, 709, 270, fill: c-water, stroke: none)
  // 水面线
  ln((0, 150), (709, 150), stroke: st(c-water2, 1.6pt))
  // 沉积物（下方棕色）
  rect(0, 270, 709, 340, fill: c-sed, stroke: none)
  rect(0, 340, 709, 367, fill: c-sed2, stroke: none)
  ln((0, 270), (709, 270), stroke: st(rgb("#5a4a2a"), 1.5pt))

  // 红树林（左）
  let trunk = rgb("#6a4a2a")
  // 支柱根
  for i in range(5) {
    ln((95 + i * 18, 285), (115 + i * 10, 215), stroke: st(trunk, 3.0pt))
    ln((95 + i * 18, 285), (80 + i * 10, 235), stroke: st(trunk, 2.4pt))
  }
  // 树干
  ln((140, 270), (140, 190), stroke: st(trunk, 4.0pt))
  // 树冠
  for i in range(9) {
    let a = i * 2 * calc.pi / 9
    ellipse(140 + 38 * calc.cos(a), 165 + 26 * calc.sin(a), 30, 22, fill: c-green, stroke: none)
  }
  ellipse(140, 160, 44, 30, fill: c-green2, stroke: none)

  // 海草（右，水下）
  for i in range(7) {
    let x = 520 + i * 20
    ln((x, 272), (x - 12, 205 + calc.rem(i, 3) * 10), stroke: st(c-green, 4.0pt))
    ln((x, 272), (x + 10, 220 + calc.rem(i, 2) * 12), stroke: st(c-green2, 3.2pt))
  }

  // CO₂ 标注与三条途径
  txt(160, 30, [CO₂], size: 16pt, weight: "bold")
  // 1 光合作用（绿色向下进入树冠）
  arr((160, 42), (160, 130), col: c-green, t: 3.6pt, scale: 0.7)
  num(120, 95, 1)
  // 2 有机碳埋藏（红色向下进入沉积物）
  arr((360, 170), (360, 300), col: c-red, t: 3.6pt, scale: 0.7)
  num(332, 235, 2)
  txt(380, 210, [有机], size: 8.4pt, anchor: "west")
  txt(380, 230, [碳], size: 8.4pt, anchor: "west")
  // 沉积物碳
  txt(360, 312, [沉积碳], size: 8.6pt, fill: white)
  // 3 再释放/输出（红色向上）
  arr((470, 300), (470, 200), col: c-red, t: 3.4pt, scale: 0.7)
  num(498, 250, 3)
  txt(492, 195, [CO₂], size: 12pt, weight: "bold", anchor: "west")
})
