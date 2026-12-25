// 图 2.73 —— 人科物种树与三棵局部基因树（H-C 70%，H-G 15%，C-G 15%）
// 原图 1561×3909，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1561
#let H = 3909
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#2020c8")
  let w = 7pt
  // 顶部：物种树
  txt(430, 300, "大型猿类", size: 9.1pt, anchor: "west")
  txt(430, 380, "祖先", size: 9.1pt, anchor: "west")
  curve(((330, 720), (470, 900), (650, 1120), (900, 1400), (1340, 1700)), stroke: st(o, w))
  ln((470, 900), (350, 1170), stroke: st(o, w))
  ln((650, 1120), (700, 1460), stroke: st(o, w))
  ln((900, 1400), (1040, 1730), stroke: st(o, w))
  ln((330, 720), (330, 660), stroke: st(o, w))
  for (x, lab) in ((260, "HUMAN"), (560, "CHIMP"), (880, "GORILLA"), (1260, "ORANGUTAN")) {
    txt(x, 1800, lab, size: 8pt)
  }
  // 分化度
  ln((150, 1960), (480, 1960), stroke: st(blue, 5pt))
  txt(380, 2050, "1.37%", size: 9.1pt, fill: blue)
  ln((150, 2190), (730, 2190), stroke: st(blue, 5pt))
  txt(500, 2290, "1.75%", size: 9.1pt, fill: blue)
  ln((150, 2500), (1110, 2500), stroke: st(blue, 5pt))
  txt(680, 2600, "3.40%", size: 9.1pt, fill: blue)
  txt(860, 2140, "基因组", size: 9.1pt, fill: blue)
  txt(840, 2220, "分歧度", size: 9.1pt, fill: blue)
  // 三棵局部基因树：每棵都是三叶树，仅叶序不同
  let gentree(cx, title, order) = {
    txt(cx, 3000, title, size: 7.5pt)
    let y0 = 3260
    ln((cx - 70, y0 + 60), (cx - 70, y0), stroke: st(o, w))
    ln((cx - 70, y0), (cx - 190, y0 + 330), stroke: st(o, w))
    ln((cx - 70, y0), (cx + 30, y0 + 360), stroke: st(o, w))
    ln((cx + 30, y0 + 360), (cx + 170, y0 + 360), stroke: st(o, w))
    ln((cx + 30, y0 + 360), (cx + 100, y0 + 440), stroke: st(o, w))
    ln((cx + 170, y0 + 360), (cx + 250, y0 + 440), stroke: st(o, w))
    for (i, lab) in order.enumerate() {
      let dx = (-190, 20, 250).at(i)
      txt(cx + dx, 3700, lab, size: 9.1pt, fill: rgb("#e03a2a"))
    }
  }
  gentree(350, "70%\n人–黑猩猩", ("H", "C", "G"))
  gentree(820, "15%\n人–大猩猩", ("H", "G", "C"))
  gentree(1280, "15%\n黑猩猩–大猩猩", ("C", "G", "H"))
})
