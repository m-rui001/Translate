// 图 3.19 Thumb 指令格式与字段划分
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 346 / 800, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(800, 346, wcm: 14)
  bg()
  // 顶部示例指令
  box(170, 12, 520, 52, ["001"  "10" Rd  constant], px: 21)
  txt(560, 24, [16-bit Thumb instruction], px: 20, anchor: "west")
  txt(560, 52, "ADD Rd, #constant", px: 20, anchor: "west")
  // 中间字段标注（斜线引向底部二进制）
  txt(160, 92, [always], px: 19, anchor: "west")
  txt(310, 92, [opcode], px: 19, anchor: "west")
  txt(386, 92, [minor opcode], px: 19, anchor: "west")
  txt(472, 92, [source/destination], px: 19, anchor: "west")
  txt(600, 92, [zero extension], px: 19, anchor: "west")
  pl(((360, 60), (360, 180)), stroke: gray, lw: 0.7)
  pl(((430, 60), (430, 180)), stroke: gray, lw: 0.7)
  pl(((520, 60), (520, 180)), stroke: gray, lw: 0.7)
  pl(((640, 60), (640, 180)), stroke: gray, lw: 0.7)
  // 底部二进制字段
  rect(24, 196, 770, 246, fill: white, stroke: ink, lw: 0.9)
  txt(400, 221, ["1110"  "001"  "01001"  '0' &Rd  '0' &Rd  "0000" &constant], px: 22)
  txt(780, 250, [ARM-instruction], px: 19, anchor: "west")
})
