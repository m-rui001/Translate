// =====================================================================
// p102_0 —— 选择开始后成年羊产毛量（kg）的遗传进展预测
// 原图：p102_0.jpg（979×637）
// 内容：横轴 Years after selection starts 0–30，纵轴 Fleece weight of adult sheep (kg) 4.0–7.0；
//       四条曲线：Ram source（蓝）、Without ewe selection（绿）、
//       Genetic change from ewe selection (wethers)（红）、
//       Genetic change plus current generation gains (ewes)（紫）。
//       另有两处注释 "Objective measurement and selection / Starts / Stops" 及引线。
// 说明：坐标按原图像素量取（x 轴 0 在 x=105，每 5 年 135.5px；
//       y 轴 4.0 在 y=544，每 0.5kg 为 87px），曲线数值由像素追踪得到。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 979
#let H = 637
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3c78c8")
#let c-green = rgb("#7ac043")
#let c-red = rgb("#d00000")
#let c-purple = rgb("#5a44de")
#let axis-col = rgb("#555555")

// 像素换算：year 0 → 105，每 1 年 27.1px；weight 4.0 → 544，每 1kg 为 174px
#let X(yr) = 105 + yr * 27.1
#let Y(w) = 544 - (w - 4.0) * 174

// 逐年数值（第 0–25 年）
#let blue = (5.20, 5.25, 5.30, 5.35, 5.40, 5.46, 5.51, 5.56, 5.62, 5.68, 5.74, 5.79, 5.85, 5.91, 5.97, 6.02, 6.09, 6.15, 6.21, 6.28, 6.33, 6.40, 6.47, 6.53, 6.59, 6.66)
#let purple = (4.77, 4.84, 4.93, 5.01, 5.10, 5.15, 5.21, 5.27, 5.33, 5.39, 5.44, 5.50, 5.56, 5.61, 5.67, 5.73, 5.76, 5.78, 5.80, 5.82, 5.87, 5.92, 5.98, 6.03, 6.08, 6.14)
#let green = (4.77, 4.82, 4.88, 4.93, 4.98, 5.02, 5.05, 5.10, 5.16, 5.20, 5.26, 5.31, 5.37, 5.41, 5.47, 5.52, 5.58, 5.64, 5.69, 5.75, 5.80, 5.86, 5.93, 5.98, 6.04, 6.10)
#let red = (4.77, 4.81, 4.86, 4.91, 4.95, 5.01, 5.07, 5.13, 5.19, 5.25, 5.30, 5.36, 5.42, 5.48, 5.53, 5.59, 5.65, 5.71, 5.76, 5.82, 5.87, 5.93, 5.99, 6.05, 6.11, 6.16)

#let to-pts(vals) = range(0, vals.len()).map(i => (X(i), Y(vals.at(i))))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(105, 544), P(920, 544), stroke: st(axis-col, 0.8pt))
  draw.line(P(105, 544), P(105, 22), stroke: st(axis-col, 0.8pt))
  // x 刻度：0,5,…30
  for i in range(0, 7) {
    let x = X(i * 5)
    draw.line(P(x, 544), P(x, 552), stroke: st(axis-col, 0.8pt))
    txt(x, 572, str(i * 5), size: 6.6pt)
  }
  // y 刻度：4.0–7.0 每 0.5
  for i in range(0, 7) {
    let w = 4.0 + i * 0.5
    let y = Y(w)
    draw.line(P(97, y), P(105, y), stroke: st(axis-col, 0.8pt))
    txt(90, y, str(w), size: 6.6pt, anchor: "east")
  }
  // 轴标题
  txt(505, 606, [选择开始后的年数], size: 7.4pt)
  txt(35, 283, [成年羊产毛量（kg）], size: 7.4pt, angle: -90deg)

  // ---------------- 四条曲线（底层次序：绿、红、紫、蓝） ----------------
  pl(to-pts(green), stroke: st(c-green, 2pt))
  pl(to-pts(red), stroke: st(c-red, 2pt))
  pl(to-pts(purple), stroke: st(c-purple, 2pt))
  pl(to-pts(blue), stroke: st(c-blue, 2pt))

  // ---------------- 注释与引线 ----------------
  txt(290, 398, [客观测定与选择], size: 6.2pt)
  txt(228, 416, [开始], size: 6.2pt)
  txt(403, 414, [停止], size: 6.2pt)
  draw.line(P(218, 425), P(118, 490), stroke: st(rgb("#9ab4cc"), 0.7pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#9ab4cc")))
  draw.line(P(400, 423), P(497, 482), stroke: st(rgb("#9ab4cc"), 0.7pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#9ab4cc")))
  draw.circle(P(117, 490), radius: 1.8 * u, fill: rgb("#7aa8cc"), stroke: none)
  draw.circle(P(497, 482), radius: 1.8 * u, fill: rgb("#7aa8cc"), stroke: none)

  // ---------------- 图例（右侧） ----------------
  let ly = 220
  // Ram source
  draw.line(P(668, ly), P(702, ly), stroke: st(c-blue, 2.2pt))
  txt(710, ly, [公羊来源], size: 7.2pt, anchor: "west")
  // Without ewe selection
  ly = 278
  draw.line(P(668, ly), P(702, ly), stroke: st(c-green, 2.2pt))
  txt(710, ly, [无母羊选择], size: 7.2pt, anchor: "west")
  // Genetic change from ewe selection (wethers)
  ly = 335
  draw.line(P(668, ly), P(702, ly), stroke: st(c-red, 2.4pt))
  txt(710, ly, [母羊选择带来的], size: 7.2pt, anchor: "west")
  txt(710, ly + 20, [遗传进展（阉羊）], size: 7.2pt, anchor: "west")
  // Genetic change plus current generation gains (ewes)
  ly = 396
  draw.line(P(668, ly), P(702, ly), stroke: st(c-purple, 2.4pt))
  txt(710, ly, [遗传进展加当代], size: 7.2pt, anchor: "west")
  txt(710, ly + 20, [增益（母羊）], size: 7.2pt, anchor: "west")
})
