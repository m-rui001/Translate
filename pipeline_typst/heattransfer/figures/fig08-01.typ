// 图 8.1 自然对流与膜状凝结的对流边界层（y 坐标被拉伸示意）
// 原图：figures/fig08-01.png（1670×1081 px），标签保持原图英文。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.19cm, height: 9.73cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")
#let pw = 1670
#let ph = 1081
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.4pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: "stealth", scale: 0.5, fill: black))
// 竖直壁面与左侧剖面线
#let hatchwall(x, y0, y1) = {
  for k in range(0, 54) {
    let y = y0 + (y1 - y0) * k / 53.0
    draw.line(P(x, y), P(x - 16, y - 12), stroke: 0.9pt)
  }
  draw.line(P(x, y0), P(x, y1), stroke: 1.8pt)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ========================= 左图：自然对流 =========================
  let wx = 182.0
  hatchwall(wx, 65, 800)
  arrow((wx, 800), (wx, 878), stroke: 1.6pt)
  L(186, 905, [x], size: 10.5pt)
  L(70, 68, [x = 0], size: 10pt, anchor: "start")
  draw.line(P(138, 68), P(wx - 8, 68), stroke: 1.1pt)

  // u=0 水平 y 轴
  arrow((wx, 250), (450, 250), stroke: 1.4pt)
  L(475, 250, [y], size: 10.5pt)
  L(118, 250, [u = 0], size: 10.5pt, anchor: "east")
  // 向下的 u 轴
  arrow((128, 292), (128, 398), stroke: 1.4pt)
  L(110, 345, [u], size: 10.5pt, anchor: "east")

  // Tw、T∞ 水平 y 轴
  arrow((wx, 505), (450, 505), stroke: 1.4pt)
  L(475, 505, [y], size: 10.5pt)
  L(112, 505, [$T_w$], size: 10.5pt, anchor: "east")
  arrow((wx, 652), (450, 652), stroke: 1.4pt)
  L(475, 652, [y], size: 10.5pt)
  L(152, 652, [$T_infinity$], size: 10.5pt, anchor: "east")
  // 向下的 T 轴
  arrow((132, 538), (132, 665), stroke: 1.4pt)
  L(132, 693, [T], size: 10.5pt)

  // 边界层外缘 δ(x) 与近壁回流速度剖面（u=0 线下的 U 形小环）
  let edge = ((wx, 65), (250, 78), (300, 100), (323, 145), (327, 200), (325, 250), (330, 330), (339, 430), (347, 530), (355, 630), (361, 720), (364, 785))
  let pp-edge = edge.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp-edge, curve: "catmull-rom", stroke: 1.8pt)
  let lobe = ((wx, 250), (200, 275), (222, 312), (238, 330), (262, 318), (296, 280), (325, 250))
  let pp-lobe = lobe.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp-lobe, curve: "catmull-rom", stroke: 1.6pt)

  // 温度剖面（Tw 到 T∞，止于边界层外缘）
  let tedge = ((wx, 505), (225, 546), (275, 595), (320, 634), (352, 652))
  let pp-tedge = tedge.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp-tedge, curve: "catmull-rom", stroke: 1.7pt)
  L(495, 670, [$(T_infinity)$], size: 10.5pt)

  // g 箭头与文字
  arrow((520, 175), (520, 498), stroke: 1.5pt)
  L(542, 245, [g（或], size: 10pt, anchor: "start")
  L(542, 290, [分量], size: 10pt, anchor: "start")
  L(542, 335, [g 在], size: 10pt, anchor: "start")
  L(542, 380, [x 方向的分量）], size: 10pt, anchor: "start")

  // δ ≈ δt 的引线与说明
  arrow((442, 735), (360, 735), stroke: 1.2pt)
  L(455, 712, [$delta approx delta_t$，适用于], size: 10pt, anchor: "start")
  L(455, 760, [$"Pr" <= "the order of unity"$], size: 10pt, anchor: "start")
  L(70, 955, [a) 自然对流], size: 10.5pt, anchor: "start")

  // ========================= 右图：膜状凝结 =========================
  let wx2 = 1110.0
  hatchwall(wx2, 65, 800)
  arrow((wx2, 800), (wx2, 878), stroke: 1.6pt)
  L(1092, 912, [x], size: 10.5pt)
  L(990, 68, [x = 0], size: 10pt, anchor: "start")
  draw.line(P(1058, 68), P(wx2 - 8, 68), stroke: 1.1pt)

  // 液膜外缘（从 x=0 起沿壁面向下逐渐增厚）
  let film = ((wx2, 65), (1148, 84), (1172, 118), (1182, 170), (1185, 262), (1187, 360), (1189, 460), (1191, 560), (1195, 650), (1200, 740), (1203, 800))
  let pp-film = film.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp-film, curve: "catmull-rom", stroke: 1.9pt)
  // 膜内靠近壁面的薄层曲线
  let inner = ((wx2, 65), (1127, 92), (1133, 136), (1130, 180), (1122, 215))
  let pp-inner = inner.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp-inner, curve: "catmull-rom", stroke: 0.9pt)

  // Tw 水平 y 轴
  arrow((wx2, 355), (1352, 355), stroke: 1.4pt)
  L(1378, 355, [y], size: 10.5pt)
  L(1062, 355, [$T_w$], size: 10.5pt, anchor: "east")
  // 向下的 T 轴
  arrow((1074, 388), (1074, 498), stroke: 1.4pt)
  L(1074, 527, [T], size: 10.5pt)
  // Tsat 水平线
  arrow((wx2, 437), (1218, 437), stroke: 1.2pt)
  L(1052, 437, [$T_"sat"$], size: 10.5pt, anchor: "east")
  // 膜内温度剖面（Tw → Tsat，线性）
  draw.line(P(wx2, 355), P(1212, 437), stroke: 1.5pt)
  draw.line(P(1212, 355), P(1212, 455), stroke: 1.0pt)

  // u=0 水平 y 轴
  arrow((wx2, 575), (1382, 575), stroke: 1.4pt)
  L(1408, 575, [y], size: 10.5pt)
  L(1072, 575, [u = 0], size: 10.5pt, anchor: "east")
  // 向下的 u 轴
  arrow((1055, 610), (1055, 775), stroke: 1.4pt)
  L(1037, 800, [u], size: 10.5pt, anchor: "east")
  // u_max 水平线
  arrow((1078, 690), (1226, 690), stroke: 1.0pt)
  L(1042, 690, [$u_"max"$], size: 10.5pt, anchor: "east")
  // 速度剖面（壁面 u=0，到液膜外缘最大/界面处）
  let uprof = ((wx2, 575), (1142, 600), (1166, 636), (1186, 668), (1200, 690))
  let pp-uprof = uprof.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp-uprof, curve: "catmull-rom", stroke: 1.7pt)

  // 界面波动小箭头（液膜外缘中部）
  let wig = ((1200, 478), (1214, 486), (1200, 494), (1214, 502), (1200, 510))
  let pp-wig = wig.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp-wig, stroke: 1.2pt)
  arrow((1262, 494), (1218, 494), stroke: 1.2pt)

  // 密度标注
  L(1300, 205, [$(rho_g)$], size: 10.5pt)
  L(1147, 290, [$(rho_f)$], size: 9.5pt)
  // 饱和蒸汽标注
  L(1260, 92, "(sat'd. vapor", size: 10pt, anchor: "start")
  L(1260, 140, [$T = T_"sat" ")"$], size: 10pt, anchor: "start")

  // 右侧 g 箭头与文字
  arrow((1400, 205), (1400, 512), stroke: 1.5pt)
  L(1424, 300, [g（或], size: 10pt, anchor: "start")
  L(1424, 345, [分量], size: 10pt, anchor: "start")
  L(1424, 390, [g 在], size: 10pt, anchor: "start")
  L(1424, 435, [x 方向的分量）], size: 10pt, anchor: "start")

  // 底部标注
  L(1245, 905, [$y = delta = delta_t$], size: 10.5pt)
  L(1040, 1008, [b) 膜状凝结], size: 10.5pt, anchor: "start")
})
