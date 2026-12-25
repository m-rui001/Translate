// =====================================================================
// 图 2.30 —— 离散弦的节点力平衡（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_30.png（1120×313 px）
//
// 左：两端固定的弦被离散为 9 个质量节点（编号 1~9），各节点沿弦呈拱形；
// 右：取第 i 个节点，标出相邻节点竖向位移 y_{i-1}、y_i、y_{i+1}，
//     两侧张力 T 及与水平虚线的夹角 θ_i、φ_i。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1120
#let H = 313
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.3pt)

// 斜线阴影矩形
#let hatch(x0, y0, x1, y1, step: 11) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)
  let hh = y1 - y0
  let c = x0 - hh
  while c < x1 {
    let xa = calc.max(x0, c)
    let xb = calc.min(x1, c + hh)
    if xb > xa + 0.1 {
      draw.line(P(xa, y1 - (xa - c)), P(xb, y1 - (xb - c)), stroke: stroke(paint: ink, thickness: 0.85pt))
    }
    c += step
  }
}

// 角度圆弧（y 向上坐标系里的角度，度）
#let arc-up(cx, cy, r, a0, a1) = {
  let pts = ()
  for i in range(0, 17) {
    let a = (a0 + (a1 - a0) * i / 16) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, stroke: stroke(paint: ink, thickness: 1pt), mark: (end: "stealth", scale: 0.5))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：弦的离散节点 =================
  // 两端墙
  hatch(0, 200, 22, 310, step: 12)
  hatch(510, 190, 534, 310, step: 12)
  // 节点像素坐标（9 个节点）
  let nodes = ((65, 186), (115, 128), (165, 88), (215, 60), (265, 45), (315, 48), (365, 72), (415, 128), (465, 186))
  // 连续弦线（端点从墙面引出）
  let pts = ((22, 250),) + nodes + ((515, 208),)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
  // 节点圆点与下方编号
  for (i, p) in nodes.enumerate() {
    draw.circle(P(p.at(0), p.at(1)), radius: 5.5 * u, fill: ink, stroke: none)
  }
  // 水平基线（位移参考轴）与刻度
  draw.line(P(20, 265), P(520, 265), stroke: st)
  let xs = (65, 115, 165, 215, 265, 315, 365, 415, 465)
  for (i, x) in xs.enumerate() {
    draw.line(P(x, 265), P(x, 275), stroke: st)
    draw.content(P(x, 292), text(size: 8.5pt, fill: ink, $#(i + 1)$), anchor: "center")
  }

  // ================= 右：节点受力图 =================
  // 坐标轴
  draw.line(P(608, 305), P(608, 18), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.line(P(608, 298), P(1100, 298), stroke: st, mark: (end: "stealth", scale: 0.8))

  // 三个相邻节点 P1(y_{i-1}), P2(y_i), P3(y_{i+1})
  let p1 = (695, 42)
  let p2 = (850, 100)
  let p3 = (1015, 160)
  // 竖向位移双箭头（节点到横轴）
  draw.line(P(p1.at(0), p1.at(1) + 14), P(p1.at(0), 292), stroke: st, mark: (start: "stealth", end: "stealth", scale: 0.6))
  draw.line(P(p2.at(0), p2.at(1) + 14), P(p2.at(0), 292), stroke: st, mark: (start: "stealth", end: "stealth", scale: 0.6))
  draw.line(P(p3.at(0), p3.at(1) + 14), P(p3.at(0), 292), stroke: st, mark: (start: "stealth", end: "stealth", scale: 0.6))
  // 节点圆点
  draw.circle(P(p1.at(0), p1.at(1)), radius: 7 * u, fill: ink, stroke: none)
  draw.circle(P(p2.at(0), p2.at(1)), radius: 7 * u, fill: ink, stroke: none)
  draw.circle(P(p3.at(0), p3.at(1)), radius: 7 * u, fill: ink, stroke: none)
  // 张力线段（带箭头）
  draw.line(P(p2.at(0), p2.at(1)), P(p1.at(0), p1.at(1)), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.line(P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)), stroke: st, mark: (end: "stealth", scale: 0.8))
  // 过 P2 的水平虚线
  draw.line(P(795, 100), P(940, 100), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))
  // 角度标记
  arc-up(850, 100, 48, 180, 159.5)
  arc-up(850, 100, 48, 20, 0)
  // 文字
  draw.content(P(808, 62), text(size: 9.5pt, fill: ink, $T$), anchor: "center")
  draw.content(P(915, 132), text(size: 9.5pt, fill: ink, $T$), anchor: "center")
  draw.content(P(752, 82), text(size: 9.5pt, fill: ink, $theta_i$), anchor: "center")
  draw.content(P(912, 132), text(size: 9.5pt, fill: ink, $phi_i$), anchor: "center")
  draw.content(P(668, 165), text(size: 9.5pt, fill: ink, $y_(i-1)$), anchor: "center")
  draw.content(P(818, 208), text(size: 9.5pt, fill: ink, $y_i$), anchor: "center")
  draw.content(P(982, 248), text(size: 9.5pt, fill: ink, $y_(i+1)$), anchor: "center")
})
