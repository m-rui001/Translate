// 图 2.73 delta 周期流程与 SR 触发器的反馈电路
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 558 / 690, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(690, 558, wcm: 14)
  bg()
  txt(20, 34, [Start of simulation], px: 21, anchor: "west")
  arr(92, 50, 92, 94, lw: 0.9, scale: 0.35)
  ell(190, 110, 138, 22, fill: white, lw: 0.9)
  txt(190, 110, [Assign new values to signals], px: 20)
  ell(500, 110, 138, 22, fill: white, lw: 0.9)
  txt(500, 110, [Evaluate processes], px: 20)
  curve(((310, 78), (372, 40), (490, 40), (580, 78)), lw: 0.9)
  arr(577, 76, 582, 80, lw: 0.9, scale: 0.3)
  txt(445, 20, [Future values for signal drivers], px: 21)
  curve(((590, 140), (520, 190), (350, 190), (250, 146)), lw: 0.9)
  arr(253, 148, 248, 144, lw: 0.9, scale: 0.3)
  txt(420, 210, [Activate all processes sensitive to signal changes], px: 21)

  // 下方电路：两个 >=1 门交叉反馈
  rect(180, 300, 310, 370, fill: white, stroke: ink, lw: 0.9)
  txt(245, 335, [≥1], px: 28)
  rect(180, 420, 310, 490, fill: white, stroke: ink, lw: 0.9)
  txt(245, 455, [≥1], px: 28)
  // 输入与输出
  txt(80, 370, [S], px: 21)
  arr(100, 378, 178, 378, lw: 0.8, scale: 0.3)
  txt(80, 498, [R], px: 21)
  arr(100, 506, 178, 506, lw: 0.8, scale: 0.3)
  arr(310, 378, 390, 378, lw: 0.8, scale: 0.3)
  txt(400, 378, [nQ], px: 21)
  arr(310, 506, 390, 506, lw: 0.8, scale: 0.3)
  txt(400, 506, [Q], px: 21)
  // 交叉反馈
  pl(((360, 378), (360, 430), (330, 438), (310, 445)), lw: 0.8)
  arr(312, 444, 308, 446, lw: 0.8, scale: 0.3)
  pl(((360, 506), (360, 390), (330, 350), (310, 340)), lw: 0.8)
  arr(312, 341, 308, 339, lw: 0.8, scale: 0.3)
  pl(((242, 370), (242, 420)), lw: 0.8)
  pl(((250, 420), (250, 370)), lw: 0.8)
})
