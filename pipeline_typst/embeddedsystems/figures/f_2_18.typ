// 图 2.18 定时器状态（定时 20 ms，超时转移）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 142 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 142, wcm: 14)
  bg()
  // 左侧输入箭头（label a）
  arr(20, 65, 128, 65, lw: 0.8, scale: 0.4)
  txt(70, 50, [a], px: 18, style: "italic")
  // 定时器状态框
  rect(132, 22, 258, 108, fill: white, stroke: ink, lw: 0.9, radius: 0.15cm)
  txt(195, 56, [20 ms], px: 18)
  // 框上方表示超时的短弧/波浪线
  pl(((170, 22), (182, 10), (195, 18), (208, 10), (220, 22)), lw: 0.8)
  // 超时转移箭头 -> 空状态
  arr(262, 65, 398, 65, lw: 0.8, scale: 0.4)
  txt(330, 50, [timeout], px: 17)
  rect(402, 22, 530, 108, fill: white, stroke: ink, lw: 0.9, radius: 0.15cm)
})
