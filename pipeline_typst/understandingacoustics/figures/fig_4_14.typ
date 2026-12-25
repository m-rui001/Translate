// =====================================================================
// 图 4.14 —— 专利附图：换能器阵列与探头剖面（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_14.png（1120×381 px）
//
// 左：带 16 根径向杆的圆环阵列（编号 60、62、64、65、66、68、b、f）；
// 中：扇形阵列（5 根辐射杆）与底部柔性带（编号 62、64、65、66、67）；
// 右：探头剖面（编号 7、10~40、60~62 等）。专利线图，均按原图编号与位置重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1120
#let H = 381
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.2pt)
#let thin = stroke(paint: ink, thickness: 0.8pt)

// 数字标注（小号）
#let lbl(x, y, s, sz) = {
  draw.content(P(x, y), text(s, size: sz, fill: ink, font: ("Arial",), style: "italic"), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：圆环阵列 =================
  let cx = 170
  let cy = 162
  draw.circle(P(cx, cy), radius: 30 * u, stroke: st, fill: white)
  draw.circle(P(cx, cy), radius: 42 * u, stroke: st, fill: white)
  // 16 根径向杆（长短交替、末端带小矩形）
  for i in range(0, 16) {
    let a = (i * 22.5 + 6) * 1deg
    let len = if i == 1 or i == 5 or i == 9 or i == 13 { 235 } else if i == 3 or i == 11 { 120 } else { 175 }
    let x0 = cx + 30 * calc.cos(a)
    let y0 = cy + 30 * calc.sin(a)
    let x1 = cx + len * calc.cos(a)
    let y1 = cy + len * calc.sin(a)
    // 细长锥形杆（两条略张开的线）
    let px = -calc.sin(a) * 4
    let py = calc.cos(a) * 4
    draw.line(P(x0 + px, y0 + py), P(x1 + px * 0.5, y1 + py * 0.5), stroke: thin)
    draw.line(P(x0 - px, y0 - py), P(x1 - px * 0.5, y1 - py * 0.5), stroke: thin)
    // 末端小块
    draw.circle(P(x1, y1), radius: 6 * u, stroke: thin, fill: white)
    draw.line(P(x1 - px * 0.7, y1 - py * 0.7), P(x1 - px * 0.7, y1 - py * 0.7), stroke: thin)
  }
  // 标注
  lbl(cx, cy, "62", 7.5pt)
  lbl(280, 175, "64", 8pt)
  draw.line(P(255, 165), P(205, 160), stroke: thin)
  lbl(300, 12, "60", 8pt)
  draw.line(P(288, 20), P(240, 48), stroke: thin)
  lbl(378, 104, "68", 8pt)
  draw.line(P(365, 100), P(330, 112), stroke: thin)
  lbl(283, 118, "65", 8pt)
  draw.line(P(270, 118), P(248, 122), stroke: thin)
  lbl(338, 132, "66", 8pt)
  draw.line(P(322, 132), P(300, 130), stroke: thin)
  lbl(352, 213, "b", 8pt)
  lbl(322, 196, "f", 8pt)
  draw.line(P(320, 190), P(300, 198), stroke: thin)

  // ================= 中：扇形阵列 =================
  let fx = 505
  let fy = 172
  // 左侧圆盘（大圆部分被遮挡）
  draw.circle(P(fx, fy), radius: 42 * u, stroke: st, fill: white)
  draw.circle(P(fx, fy), radius: 30 * u, stroke: st, fill: white)
  // 5 根辐射杆
  let blades = ((-56, 250), (-34, 330), (-16, 380), (0, 350), (8, 220))
  for (deg, len) in blades {
    let a = deg * 1deg
    let x0 = fx + 32 * calc.cos(a)
    let y0 = fy + 32 * calc.sin(a)
    let x1 = fx + len * calc.cos(a)
    let y1 = fy + len * calc.sin(a)
    let px = -calc.sin(a) * 5
    let py = calc.cos(a) * 5
    draw.line(P(x0 + px, y0 + py), P(x1 + px * 0.4, y1 + py * 0.4), stroke: st)
    draw.line(P(x0 - px, y0 - py), P(x1 - px * 0.4, y1 - py * 0.4), stroke: st)
    draw.circle(P(x1, y1), radius: 5 * u, stroke: st, fill: white)
  }
  lbl(548, 162, "62", 7.5pt)
  lbl(550, 92, "64", 8pt)
  lbl(590, 22, "60", 8pt)
  lbl(595, 76, "65", 8pt)
  lbl(724, 172, "65", 8pt)
  lbl(890, 190, "66", 8pt)

  // 底部柔性带（波浪条）
  let band = ()
  let ctrl = ((432, 306), (520, 292), (586, 266), (670, 282), (752, 300), (840, 278), (920, 268), (1010, 288))
  for i in range(0, ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    for k in range(0, 8) {
      let t = k / 8
      band.push(P(x0 + (x1 - x0) * t, y0 + (y1 - y0) * t))
    }
  }
  band.push(P(ctrl.last().at(0), ctrl.last().at(1)))
  // 画成双线带（厚度约 7 px）
  draw.line(..band.map(p => (p.at(0), p.at(1) - 7 * u)), stroke: st)
  draw.line(..band.map(p => (p.at(0), p.at(1) + 7 * u)), stroke: st)
  lbl(520, 250, "67", 8pt)
  lbl(760, 252, "67", 8pt)

  // ================= 右：探头剖面 =================
  // 上部小方块 22 / 7
  draw.rect(P(975, 12), P(1030, 78), stroke: st, fill: white)
  lbl(1002, 50, "22", 8pt)
  lbl(1038, 10, "7", 8pt)
  draw.line(P(905, 50), P(975, 72), stroke: thin)
  lbl(892, 42, "21", 8pt)
  lbl(1052, 76, "14", 8pt)
  // 外壳（钟形）
  let shell = ((905, 82), (1000, 82), (1040, 100), (1045, 300), (1030, 312), (1030, 356), (972, 356), (972, 312), (930, 300), (882, 262), (862, 205), (870, 140), (888, 100))
  draw.line(..shell.map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  // 内部块
  draw.rect(P(920, 118), P(1008, 280), stroke: st, fill: white)
  draw.rect(P(945, 145), P(988, 262), stroke: st, fill: white)
  draw.line(P(920, 220), P(945, 220), stroke: thin)
  // 底部法兰
  draw.rect(P(972, 312), P(1030, 356), stroke: st, fill: white)
  // 右侧接线端子（小凸台）
  draw.rect(P(1035, 152), P(1062, 212), stroke: st, fill: white)
  for i in range(0, 4) {
    draw.line(P(1038, 162 + i * 13), P(1058, 162 + i * 13), stroke: thin)
  }
  // 编号标注
  lbl(986, 98, "12", 8pt)
  lbl(1062, 122, "15", 8pt)
  lbl(1062, 155, "40", 8pt)
  lbl(1088, 168, "61", 8pt)
  lbl(1088, 188, "62", 8pt)
  lbl(1088, 206, "60", 8pt)
  lbl(1076, 225, "32", 8pt)
  lbl(1088, 246, "30", 8pt)
  lbl(1088, 270, "61", 8pt)
  lbl(1088, 292, "60", 8pt)
  lbl(1074, 318, "18", 8pt)
  lbl(950, 372, "24", 8pt)
  lbl(800, 338, "20", 8pt)
  draw.line(P(838, 332), P(920, 300), stroke: thin)
  lbl(838, 176, "36", 8pt)
  lbl(838, 204, "38", 8pt)
  lbl(986, 172, "10", 8pt)
  lbl(988, 208, "34", 8pt)
  lbl(1022, 188, "11", 8pt)
  lbl(1010, 258, "16", 8pt)
  lbl(958, 292, "13", 8pt)
})
