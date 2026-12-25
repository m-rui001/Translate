// =====================================================================
//  图 ch09_fig01 —— 悬臂梁集成忆阻器件测量示意：Si3N4 基体上的 Ag 层/忆阻层，
//  下方 Gold 与 ITO 接触电极；外接 1 GΩ 电阻、GND 与 V 端
//  原图：figures/ch09_fig01.png（685×484），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 484, wcm: 13.5)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 13.5cm, height: 484 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wc = rgb("#222222")
#let gold = rgb("#e0a020")
#let gold-d = rgb("#b88010")
#let itoc = rgb("#3f9a5a")
#let ito-d = rgb("#2f7a45")
#let silic = rgb("#a6a6a6")
#let silver = rgb("#d02020")
#let bluec = rgb("#9ec9e8")

#context canvas({
  draw.rect(P(0, 0), P(W, 484), fill: white, stroke: none)

  // ================= 悬臂梁（V 形截面） =================
  // 蓝色 Si3N4 V 形外轮廓
  pl(((54, 58), (66, 58), (110, 192), (130, 192), (190, 92), (252, 92), (252, 80), (184, 80), (124, 182), (116, 182), (54, 58)),
    close: true, fill: white, stroke: st(bluec, 8pt))
  // 红色 Ag 层（内侧薄层）
  pl(((62, 64), (118, 187), (188, 84), (250, 84)), stroke: st(silver, 5pt))
  // 上部灰色 Si3N4 基体
  draw.rect(P(64, 62), P(430, 84), fill: silic, stroke: none)
  txt(248, 20, [Si₃N₄ 基质], size: 16pt)
  ln((312, 28), (310, 60), stroke: st(wc, 1.4pt))
  // Ag 层标注
  txt(38, 18, [Ag 层], size: 15pt)
  ln((66, 26), (70, 72), stroke: st(wc, 1.4pt))

  // ================= 虚线圈与说明 =================
  draw.circle(P(118, 160), radius: 50 * u, stroke: st(wc, 2.4pt, dash: "dashed"))
  arr((168, 150), (206, 148), col: wc, t: 1.4pt, scale: 0.35)
  txt(214, 136, [忆阻器件], size: 16pt, anchor: "west")
  txt(226, 166, [集成于], size: 16pt, anchor: "west")
  txt(274, 202, [悬臂], size: 16pt, anchor: "west")

  // 指向两个电极的箭头
  arr((114, 214), (126, 300), col: wc, t: 2.4pt, scale: 0.5)
  arr((138, 218), (224, 314), col: wc, t: 2.4pt, scale: 0.5)

  // ================= Gold 接触电极 =================
  // 顶面
  pl(((12, 290), (40, 290), (132, 312), (100, 312)), fill: gold, stroke: st(gold-d, 1.2pt), close: true)
  // 前面
  pl(((0, 344), (100, 344), (100, 434), (0, 434)), fill: gold, stroke: st(gold-d, 1.2pt), close: true)
  // 右侧面
  pl(((100, 344), (132, 312), (132, 400), (100, 434)), fill: gold-d, stroke: st(gold-d, 1.2pt), close: true)
  // 连接前顶面
  pl(((0, 344), (12, 290), (40, 290), (100, 344)), fill: gold, stroke: st(gold-d, 1.2pt), close: true)
  txt(40, 406, [金], size: 18pt)

  // ================= ITO 接触电极 =================
  // 顶面
  pl(((252, 332), (352, 332), (320, 390), (220, 390)), fill: itoc, stroke: st(ito-d, 1.2pt), close: true)
  // 前面
  pl(((220, 390), (320, 390), (320, 452), (220, 452)), fill: itoc, stroke: st(ito-d, 1.2pt), close: true)
  // 右侧面
  pl(((320, 390), (352, 332), (352, 394), (320, 452)), fill: ito-d, stroke: st(ito-d, 1.2pt), close: true)
  txt(270, 418, [ITO], size: 18pt)

  // 底部文字
  txt(128, 456, [建立接触], size: 16pt)
  txt(104, 478, [兴趣], size: 16pt)

  // ================= 外电路 =================
  // 悬臂梁右端 → 接地
  ln((430, 72), (650, 72), stroke: st(wc, 2.0pt))
  // 接地符号（右端）
  ln((654, 58), (654, 86), stroke: st(wc, 2.0pt))
  ln((661, 63), (661, 81), stroke: st(wc, 2.0pt))
  ln((668, 68), (668, 76), stroke: st(wc, 2.0pt))
  // 节点与 1 GΩ 电阻
  circle(602, 72, 5, fill: wc, stroke: none)
  ln((602, 72), (602, 100), stroke: st(wc, 2.0pt))
  rect(590, 100, 628, 210, fill: white, stroke: st(wc, 2.0pt))
  txt(608, 155, [1 GΩ], size: 16pt, angle: 90deg)
  ln((602, 210), (602, 246), stroke: st(wc, 2.0pt))
  circle(602, 262, 9, fill: white, stroke: st(wc, 2.0pt))
  txt(618, 258, [GND], size: 16pt, anchor: "west")
  // V 端与 ITO 连线
  circle(602, 332, 9, fill: white, stroke: st(wc, 2.0pt))
  txt(620, 320, [V], size: 16pt, anchor: "west")
  ln((602, 342), (602, 392), stroke: st(wc, 2.0pt))
  ln((352, 392), (602, 392), stroke: st(wc, 2.0pt))
})
