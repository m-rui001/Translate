// ============================================================
//  图：皮质核束（FoN_OER_38-6_Corticobulbar-Tract，1281x~480）
//  运动皮层 → 内囊 → 脑桥/延髓的运动核 → 支配面、舌、咽等
//  头部肌肉的运动神经元。左示人体切面位置（B、A）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 480 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 480), fill: white, stroke: none)

  let oc = 2.2pt + black
  let pur = rgb("#7a3a9a")
  // ---------- 左：人体轮廓 ----------
  draw.circle(P(180, 60), radius: (24 * u, 28 * u), fill: white, stroke: oc)
  draw.bezier(P(180, 88), P(165, 140), P(173, 108), P(168, 128), stroke: oc)
  draw.bezier(P(165, 140), P(195, 140), P(175, 145), P(188, 143), stroke: oc)
  draw.bezier(P(195, 140), P(180, 88), P(193, 118), P(187, 102), stroke: oc)
  // 双臂
  draw.bezier(P(170, 105), P(125, 170), P(155, 130), P(135, 155), stroke: oc)
  draw.bezier(P(190, 105), P(235, 170), P(205, 130), P(225, 155), stroke: oc)
  // 躯干与腿
  draw.bezier(P(170, 140), P(150, 230), P(160, 185), P(153, 213), stroke: oc)
  draw.bezier(P(190, 140), P(210, 230), P(200, 185), P(207, 213), stroke: oc)
  draw.bezier(P(150, 230), P(140, 330), P(146, 280), P(142, 315), stroke: oc)
  draw.bezier(P(210, 230), P(220, 330), P(214, 280), P(218, 315), stroke: oc)
  draw.circle(P(132, 345), radius: (18 * u, 7 * u), fill: rgb("#888888"), stroke: oc)
  draw.circle(P(228, 345), radius: (18 * u, 7 * u), fill: rgb("#888888"), stroke: oc)
  // 切面标记 B/A
  T(P(210, 35), [B], size: 15pt)
  draw.line(P(185, 55), P(205, 50), stroke: pur)
  T(P(240, 95), [A], size: 15pt)
  draw.line(P(195, 95), P(235, 100), stroke: pur)
  T(P(230, 100), [运动], size: 13pt, anchor: "start")
  T(P(230, 128), [神经元], size: 13pt, anchor: "start")
  draw.line(P(228, 105), P(200, 100), stroke: 1.8pt + black)

  // ---------- 右上：B 运动皮层（冠状） ----------
  T(P(660, 50), [B], size: 18pt, fill: pur)
  draw.circle(P(820, 110), radius: (150 * u, 100 * u), fill: rgb("#e8dcc0"), stroke: oc)
  for i in range(7) {
    let a = (200 + i * 24) * 1deg
    draw.bezier(P(820 + calc.cos(a) * 130, 110 + calc.sin(a) * 80), P(820 + calc.cos(a + 0.15rad) * 60, 110 + calc.sin(a + 0.15rad) * 35), P(820 + calc.cos(a) * 95, 110 + calc.sin(a) * 58), P(820 + calc.cos(a + 0.1rad) * 75, 110 + calc.sin(a + 0.1rad) * 42), stroke: 1.6pt + rgb("#8a6a3a"))
  }
  draw.line(P(820, 15), P(820, 60), stroke: 2pt + black)
  draw.bezier(P(750, 55), P(790, 40), P(765, 42), P(780, 42), stroke: 6pt + pur)
  // 内囊（斜紫带）
  draw.line(P(820, 120), P(900, 180), stroke: 6pt + rgb("#d0c0e0"))
  draw.line(P(820, 120), P(900, 180), stroke: 1.8pt + pur)
  T(P(600, 150), [内囊], size: 13pt, anchor: "end")
  draw.line(P(605, 160), P(830, 150), stroke: 1.8pt + black)
  T(P(1000, 60), [运动皮层], size: 14pt, fill: pur, anchor: "start")
  draw.line(P(995, 70), P(800, 45), stroke: pur)

  // ---------- 中：A 脑桥 ----------
  T(P(660, 220), [A], size: 18pt, fill: pur)
  draw.circle(P(860, 240), radius: (110 * u, 70 * u), fill: rgb("#c8c8c8"), stroke: oc)
  for i in range(5) {
    draw.bezier(P(770, 220 + i * 12), P(950, 215 + i * 12), P(860, 225 + i * 12), P(910, 220 + i * 12), stroke: 1.4pt + rgb("#666666"))
  }
  // 运动核（红点）
  draw.circle(P(800, 230), radius: 0.06, fill: rgb("#c0302a"), stroke: 1.4pt + black)
  draw.circle(P(910, 250), radius: 0.06, fill: rgb("#c0302a"), stroke: 1.4pt + black)
  T(P(1000, 240), [脑桥], size: 14pt, fill: pur, anchor: "start")
  // 通路（黑线从皮层到脑桥）
  draw.bezier(P(830, 130), P(820, 200), P(825, 160), P(820, 185), stroke: 2.2pt + black)
  ARR(P(820, 200), P(855, 235), stroke: 2.2pt + black, scale: 0.45)
  draw.bezier(P(860, 270), P(900, 240), P(880, 255), P(895, 245), stroke: 2.2pt + black)

  // ---------- 下：延髓吻侧 ----------
  draw.circle(P(820, 400), radius: (95 * u, 65 * u), fill: rgb("#c8c8c8"), stroke: oc)
  draw.bezier(P(760, 400), P(800, 360), P(775, 375), P(790, 365), stroke: 1.8pt + black)
  draw.bezier(P(800, 360), P(860, 360), P(825, 355), P(845, 358), stroke: 1.8pt + black)
  draw.bezier(P(860, 360), P(890, 410), P(880, 375), P(888, 395), stroke: 1.8pt + black)
  draw.bezier(P(890, 410), P(860, 445), P(885, 430), P(872, 445), stroke: 1.8pt + black)
  draw.bezier(P(860, 445), P(770, 445), P(820, 450), P(790, 448), stroke: 1.8pt + black)
  draw.bezier(P(770, 445), P(750, 415), P(760, 435), P(753, 425), stroke: 1.8pt + black)
  draw.bezier(P(750, 415), P(760, 400), P(745, 405), P(752, 400), stroke: 1.8pt + black)
  // 锥体（紫红）
  draw.circle(P(780, 440), radius: (16 * u, 10 * u), fill: rgb("#d0a0c0"), stroke: 1.6pt + pur)
  draw.circle(P(820, 430), radius: 0.06, fill: rgb("#c0302a"), stroke: 1.4pt + black)
  draw.circle(P(870, 390), radius: 0.06, fill: rgb("#c0302a"), stroke: 1.4pt + black)
  T(P(1000, 360), [吻侧延髓], size: 14pt, fill: pur, anchor: "start")
  T(P(1000, 440), [延髓锥体], size: 13pt, anchor: "start")
  draw.line(P(995, 445), P(795, 440), stroke: 1.8pt + black)
  // 通路从脑桥到延髓
  draw.bezier(P(830, 300), P(800, 360), P(815, 330), P(803, 350), stroke: 2.2pt + black)
})
