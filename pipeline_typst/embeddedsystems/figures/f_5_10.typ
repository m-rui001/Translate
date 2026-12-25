// 图 5.10 并集 + 最小年龄的抽象合并
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 158 / 665, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(665, 158, wcm: 14)
  bg()
  let top = ("{c}", "{e}", "{a}", "{d}")
  for i in range(4) {
    rect(10 + i * 60, 14, 60 + i * 60, 52, fill: white, stroke: ink, lw: 0.8)
    txt(35 + i * 60, 33, top.at(i), px: 18)
  }
  let bot = ("{a}", "{}", "{c,f}", "{d}")
  for i in range(4) {
    rect(10 + i * 60, 62, 60 + i * 60, 100, fill: white, stroke: ink, lw: 0.8)
    txt(35 + i * 60, 81, bot.at(i), px: 18)
  }
  arr(270, 56, 320, 56, lw: 0.9, scale: 0.35)
  txt(400, 26, [Union+minimum age], px: 19)
  let res = ("{a,c}", "{e}", "{f}", "{d}")
  for i in range(4) {
    rect(340 + i * 68, 52, 398 + i * 68, 90, fill: white, stroke: ink, lw: 0.8)
    txt(369 + i * 68, 71, res.at(i), px: 18)
  }
})
