// =====================================================================
// 图 5.45 —— (左) HCTR → CSTR 连续切换过程；(右) 间歇反应器轨迹/控制对比
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_45.png（1048×307 px）
//
// 两幅双子图，均为双纵轴：左纵轴 Molar Fraction / mol/mol（0–1），
// 右纵轴（红色）Temperature / K（365–390）。
//   * 左图：横轴 Reaction Time / min（0–200）。灰色阴影区为 HCTR（0–78 min），
//     右侧白色区为 CSTR；蓝色 X_CO 由 0.53 阶跃降至 0.24，黄色 X_H2 由 0.45
//     阶跃升至 0.75（均在 78 min 处），红色温度在 60 min 由 369 K 阶跃升至 388 K。
//   * 右图：横轴 Batch-Reaction Time / min（0–40）。红线为温度：实线 Trajectory、
//     虚线 Control（阶梯式升温至约 388 K）；蓝线为 X_CO、黄线为 X_H2，
//     实线（Trajectory）与虚线（Control）各一条，按原图逐点描绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1048×307，宽 18 cm，保持原图宽高比
#let W = 18
#let u = W / 1048
#set page(width: W * 1cm, height: 307 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 颜色
#let c-ink = rgb("#221F20")
#let c-red = rgb("#ED1C24")
#let c-blue = rgb("#1CA9E0")
#let c-yellow = rgb("#FDBD29")
#let c-gray = rgb("#BBBDC0")

// 双纵轴绘图区坐标映射（y 轴两图相同：1.0 在 22，0.0 在 246；温度 390 K 在 22，365 K 在 246）
#let yfrac(v) = 246 - 224 * v
#let ytemp(tk) = 246 - 224 * (tk - 365) / 25

// 曲线绘制工具
#let poly(pts, col, w, dash) = {
  draw.line(
    ..pts.map(p => P(p.at(0), p.at(1))),
    stroke: if dash == none { stroke(paint: col, thickness: w) } else { stroke(paint: col, thickness: w, dash: dash) },
  )
}

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(1048, 307), fill: white, stroke: none)

  // ===================================================================
  // 一、左图：HCTR → CSTR
  // ===================================================================
  // 左图绘图区：x 70–479，y 22–246
  // 灰色 HCTR 阴影（时间 0–77.5 min，对应 x 72–220）
  draw.rect(P(72, 22), P(220, 246), fill: c-gray, stroke: none)
  // 边框
  let fr = stroke(paint: c-ink, thickness: 0.9pt)
  draw.line(P(70, 22), P(479, 22), stroke: fr)
  draw.line(P(70, 246), P(479, 246), stroke: fr)
  draw.line(P(70, 22), P(70, 246), stroke: fr)
  draw.line(P(479, 22), P(479, 246), stroke: fr)

  // 横轴刻度（每 20 min，向内）与标签
  for k in range(0, 11) {
    let x = 74 + 1.88 * (k * 20)
    draw.line(P(x, 246), P(x, 240), stroke: fr)
    draw.content(P(x, 264), anchor: "center", text(size: 8.5pt, fill: c-ink, str(k * 20)))
  }
  // 左纵轴刻度（0.0–1.0，步长 0.2）与标签
  for k in range(0, 6) {
    let y = yfrac(k / 5)
    draw.line(P(70, y), P(76, y), stroke: fr)
    draw.content(P(64, y), anchor: "east", text(size: 8.5pt, fill: c-ink, ("0", "0.2", "0.4", "0.6", "0.8", "1.0").at(k)))
  }
  // 右纵轴温度刻度（365–390，步长 5 K，红色）
  for k in range(0, 6) {
    let y = ytemp(365 + k * 5)
    draw.line(P(479, y), P(473, y), stroke: stroke(paint: c-red, thickness: 0.9pt))
    draw.content(P(486, y), anchor: "west", text(size: 8.5pt, fill: c-red, str(365 + k * 5)))
  }
  // 轴标题
  draw.content(P(24, 134), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 9.5pt, weight: "bold", fill: c-ink)[Molar Fraction / mol/mol])))
  draw.content(P(532, 134), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 9pt, weight: "bold", fill: c-red)[Temperature / K])))
  draw.content(P(274.5, 285), anchor: "center", text(size: 9.5pt, weight: "bold", fill: c-ink)[Reaction Time / min])
  // 区域文字
  draw.content(P(118, 117), anchor: "center", text(size: 10pt, fill: c-ink)[HCTR])
  draw.content(P(342, 121), anchor: "center", text(size: 10pt, fill: c-ink)[CSTR])

  // 曲线：X_CO（蓝）、X_H2（黄）、温度（红）
  let xb = 220.0 // HCTR→CSTR 分界
  draw.line(P(74, yfrac(0.53)), P(xb, yfrac(0.53)), P(xb, yfrac(0.24)), P(475, yfrac(0.24)), stroke: stroke(paint: c-blue, thickness: 1.8pt))
  draw.line(P(74, yfrac(0.45)), P(xb, yfrac(0.45)), P(xb, yfrac(0.75)), P(475, yfrac(0.75)), stroke: stroke(paint: c-yellow, thickness: 1.8pt))
  draw.line(P(74, ytemp(368.7)), P(186.5, ytemp(368.7)), P(186.5, ytemp(388.2)), P(475, ytemp(388.2)), stroke: stroke(paint: c-red, thickness: 1.8pt))

  // 左图图例
  draw.line(P(95, 156), P(118, 156), stroke: stroke(paint: c-blue, thickness: 1.8pt))
  draw.content(P(124, 156), anchor: "west", text(size: 9.5pt, fill: c-ink)[X#sub[CO]])
  draw.line(P(95, 176), P(118, 176), stroke: stroke(paint: c-yellow, thickness: 1.8pt))
  draw.content(P(124, 176), anchor: "west", text(size: 9.5pt, fill: c-ink)[X#sub[H2]])

  // ===================================================================
  // 二、右图：间歇反应器轨迹（实线）与控制（虚线）
  // ===================================================================
  // 绘图区：x 610–977，y 22–246；时间 0–40 min 映射 x(t) = 611 + 9.03 t
  let X(t) = 611 + 9.03 * t
  draw.line(P(610, 22), P(977, 22), stroke: fr)
  draw.line(P(610, 246), P(977, 246), stroke: fr)
  draw.line(P(610, 22), P(610, 246), stroke: fr)
  draw.line(P(977, 22), P(977, 246), stroke: fr)
  for k in range(0, 9) {
    let x = X(k * 5)
    draw.line(P(x, 246), P(x, 240), stroke: fr)
    draw.content(P(x, 264), anchor: "center", text(size: 8.5pt, fill: c-ink, str(k * 5)))
  }
  for k in range(0, 6) {
    let y = yfrac(k / 5)
    draw.line(P(610, y), P(616, y), stroke: fr)
    draw.content(P(604, y), anchor: "east", text(size: 8.5pt, fill: c-ink, ("0", "0.2", "0.4", "0.6", "0.8", "1.0").at(k)))
    let yt = ytemp(365 + k * 5)
    draw.line(P(977, yt), P(971, yt), stroke: stroke(paint: c-red, thickness: 0.9pt))
    draw.content(P(984, yt), anchor: "west", text(size: 8.5pt, fill: c-red, str(365 + k * 5)))
  }
  draw.content(P(568, 134), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 9.5pt, weight: "bold", fill: c-ink)[Molar Fraction / mol/mol])))
  draw.content(P(1037, 134), anchor: "center", box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 9pt, weight: "bold", fill: c-red)[Temperature / K])))
  draw.content(P(793.5, 285), anchor: "center", text(size: 9.5pt, weight: "bold", fill: c-ink)[Batch-Reaction Time / min])

  // 转换曲线：以 (时间 min, 摩尔分数) 给出锚点，转为像素坐标
  let fx(pts) = pts.map(p => (X(p.at(0)), yfrac(p.at(1))))
  // 蓝色实线 X_CO,Trajectory
  poly(fx(((0, 0.50), (0.8, 0.62), (1.5, 0.705), (2.1, 0.715), (2.6, 0.66), (3.2, 0.62), (4.5, 0.615), (5.5, 0.628), (6.5, 0.625), (8, 0.622), (10, 0.625), (12, 0.62), (14.5, 0.615), (16, 0.60), (17.5, 0.57), (19, 0.535), (21, 0.51), (24, 0.485), (28, 0.465), (33, 0.45), (40, 0.437))), c-blue, 1.8pt, none)
  // 蓝色虚线 X_CO,Control
  poly(fx(((0.5, 0.52), (2.5, 0.585), (4, 0.605), (6, 0.61), (10, 0.612), (13, 0.605), (15, 0.60), (16.5, 0.575), (18.5, 0.52), (20.5, 0.475), (22.5, 0.45), (25, 0.435), (30, 0.425), (36, 0.42), (40, 0.42))), c-blue, 1.8pt, (4pt, 2.2pt))
  // 黄色实线 X_H2,Trajectory
  poly(fx(((0, 0.50), (0.7, 0.40), (1.4, 0.34), (2.0, 0.285), (2.3, 0.26), (2.8, 0.28), (3.4, 0.34), (3.9, 0.385), (5, 0.39), (8, 0.385), (11, 0.385), (14, 0.385), (15, 0.39), (16, 0.41), (17, 0.43), (18, 0.455), (19, 0.48), (20, 0.50), (22, 0.525), (24, 0.54), (27, 0.553), (30, 0.56), (35, 0.564), (40, 0.565))), c-yellow, 1.8pt, none)
  // 黄色虚线 X_H2,Control
  poly(fx(((0, 0.52), (0.6, 0.43), (1.2, 0.37), (1.8, 0.33), (2.2, 0.36), (2.3, 0.455), (3.5, 0.46), (5, 0.45), (7, 0.44), (8.5, 0.41), (9.5, 0.38), (10.5, 0.365), (12, 0.36), (13.5, 0.37), (15, 0.39), (16, 0.42), (17, 0.46), (18, 0.49), (19, 0.52), (20, 0.54), (22, 0.56), (24, 0.57), (27, 0.575), (32, 0.578), (40, 0.575))), c-yellow, 1.8pt, (4pt, 2.2pt))

  // 温度：实线 Trajectory（阶梯上升）与虚线 Control（阶梯上升）
  let T(t, tk) = (X(t), ytemp(tk))
  let tr-solid = ((0, 369.5), (1.3, 369.5), (1.3, 370.3), (2.1, 370.3), (2.1, 373.2), (2.4, 373.2), (2.4, 371.2), (4.6, 371.2), (4.6, 373.6), (6.4, 373.6), (6.4, 374.8), (7.4, 374.8), (7.4, 376.2), (8.6, 376.2), (8.6, 376.8), (9.6, 376.8), (9.6, 378.4), (10.6, 378.4), (10.6, 379.3), (11.5, 379.3), (11.5, 381.0), (12.8, 381.0), (12.8, 380.6), (13.8, 380.6), (13.8, 382.6), (14.8, 382.6), (14.8, 383.4), (16.2, 383.4), (16.2, 385.6), (17.2, 385.6), (17.2, 387.9), (18.6, 387.9), (18.6, 388.2), (40, 388.2))
  let tr-dash = ((0, 370.8), (0.8, 370.8), (0.8, 379.9), (2.2, 379.9), (2.2, 372.0), (4.6, 372.0), (4.6, 373.2), (6.0, 373.2), (6.0, 374.4), (7.6, 374.4), (7.6, 375.0), (8.8, 375.0), (8.8, 376.2), (9.8, 376.2), (9.8, 377.0), (10.8, 377.0), (10.8, 378.0), (11.8, 378.0), (11.8, 380.5), (12.8, 380.5), (12.8, 380.9), (14.0, 380.9), (14.0, 382.6), (15.0, 382.6), (15.0, 383.6), (16.0, 383.6), (16.0, 385.2), (17.0, 385.2), (17.0, 386.5), (18.0, 386.5), (18.0, 388.2), (19.3, 388.2), (19.3, 388.8), (40, 388.8))
  poly(tr-solid.map(p => T(p.at(0), p.at(1))), c-red, 1.8pt, none)
  poly(tr-dash.map(p => T(p.at(0), p.at(1))), c-red, 1.8pt, (4pt, 2.2pt))

  // 右图图例（右上：Trajectory / Control；左下：四条 X 曲线）
  draw.line(P(862, 52), P(890, 52), stroke: stroke(paint: c-red, thickness: 1.8pt))
  draw.content(P(897, 52), anchor: "west", text(size: 10.5pt, fill: c-ink)[Trajectory])
  draw.line(P(862, 72), P(890, 72), stroke: stroke(paint: c-red, thickness: 1.8pt, dash: (4pt, 2.2pt)))
  draw.content(P(897, 72), anchor: "west", text(size: 10.5pt, fill: c-ink)[Control])

  let leg = (
    (186, c-blue, none, [X#sub[CO,Trajectory]]),
    (201, c-yellow, none, [X#sub[H2,Trajectory]]),
    (218, c-blue, (4pt, 2.2pt), [X#sub[CO,Control]]),
    (234, c-yellow, (4pt, 2.2pt), [X#sub[H2,Control]]),
  )
  for (yy, col, dash, lab) in leg {
    draw.line(P(676, yy), P(710, yy), stroke: if dash == none { stroke(paint: col, thickness: 1.8pt) } else { stroke(paint: col, thickness: 1.8pt, dash: dash) })
    draw.content(P(717, yy), anchor: "west", text(size: 7pt, fill: c-ink, lab))
  }
})
