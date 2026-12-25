// 图 5.9 交集 + 最大年龄的抽象合并
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 158 / 689, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(689, 158, wcm: 14)
  bg()
  let top = ("{c}", "{e}", "{a}", "{d}")
  for i in range(4) {
    rect(10 + i * 62, 14, 62 + i * 62, 52, fill: white, stroke: ink, lw: 0.8)
    txt(36 + i * 62, 33, top.at(i), px: 18)
  }
  let bot = ("{a}", "{}", "{c,f}", "{d}")
  for i in range(4) {
    rect(10 + i * 62, 62, 62 + i * 62, 100, fill: white, stroke: ink, lw: 0.8)
    txt(36 + i * 62, 81, bot.at(i), px: 18)
  }
  arr(280, 56, 330, 56, lw: 0.9, scale: 0.35)
  txt(405, 26, [Intersection+maximum age], px: 19)
  let res = ("{}", "{}", "{a,c}", "{d}")
  for i in range(4) {
    rect(350 + i * 68, 52, 408 + i * 68, 90, fill: white, stroke: ink, lw: 0.8)
    txt(379 + i * 68, 71, res.at(i), px: 18)
  }
})
