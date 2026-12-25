// 图 2.76 不同设计语言流向硬件/目标代码的流程
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 385 / 799, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(799, 385, wcm: 14)
  bg()
  let yel = rgb("#fdf3c8")
  let boxc(x0, y0, x1, y1, lab) = {
    rect(x0, y0, x1, y1, fill: yel, stroke: ink, lw: 0.8)
    txt((x0 + x1) / 2, (y0 + y1) / 2, lab, px: 20)
  }
  // 左列：UML -> SDL -> C -> Assembly -> Object code
  boxc(14, 14, 232, 48, [(RT-) UML or equivalent])
  boxc(14, 78, 160, 112, [SDL])
  boxc(14, 130, 176, 164, [C-programs])
  boxc(14, 184, 176, 218, [Assembly programs])
  boxc(14, 238, 176, 272, [Object code])
  // 右列：UML -> Java -> VHDL -> Net list -> Hardware
  boxc(310, 14, 528, 48, [(RT-) UML or equivalent])
  boxc(310, 70, 464, 104, [(RT-) Java])
  boxc(430, 130, 540, 164, [VHDL])
  boxc(440, 184, 560, 218, [Net list])
  boxc(430, 238, 540, 272, [Hardware])
  // 右下 Object code
  boxc(310, 298, 470, 332, [Object code])
  // 箭头
  arr(120, 48, 100, 76, lw: 0.8, scale: 0.3)
  arr(86, 112, 86, 128, lw: 0.8, scale: 0.3)
  arr(86, 164, 86, 182, lw: 0.8, scale: 0.3)
  arr(86, 218, 86, 236, lw: 0.8, scale: 0.3)
  arr(380, 48, 380, 68, lw: 0.8, scale: 0.3)
  arr(395, 104, 470, 128, lw: 0.8, scale: 0.3)
  arr(486, 164, 490, 182, lw: 0.8, scale: 0.3)
  arr(490, 218, 490, 236, lw: 0.8, scale: 0.3)
  // C-programs -> VHDL
  pl(((176, 148), (428, 148)), lw: 0.8)
  arr(426, 148, 430, 148, lw: 0.8, scale: 0.3)
  // Java/VHDL -> Object code
  arr(360, 104, 360, 296, lw: 0.8, scale: 0.3, dash: (4pt, 2pt))
  arr(440, 272, 410, 296, lw: 0.8, scale: 0.3)
})
