// =====================================================================
// 图 10.10 —— 深空初级粒子（GCR/SEP）经大气与月壤/风化层模型输运，
// 得到表面粒子谱并用观测（地面中子监测、火星 MSL-RAD）验证的流程图。
// 原图：fig_10.10.png（933×843 px）
// 纯 CeTZ：紫/深紫矩形框、浅蓝箭头、大括号、加号与验证框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 843
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#7a3d8c")
#let dkpurple = rgb("#4a1a6a")
#let blue = rgb("#2b4f9c")
#let lblue = rgb("#8ecae6")

// 圆角矩形标签（多行自动居中）
#let rbox(x0, y0, x1, y1, fillcolor, ..lines) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fillcolor, stroke: none, radius: 0.10)
  let ts = lines.pos()
  let n = ts.len()
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  for i in range(n) {
    T(cx, cy + (i - (n - 1) / 2) * 26, ts.at(i), size: 15pt, fill: white)
  }
}
// 粗箭头
#let arrow(x1, y1, x2, y2, color: lblue, th: 8pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 22 - uy * 14, y2 - uy * 22 + ux * 14), stroke: (paint: color, thickness: th))
  draw.line(P(x2, y2), P(x2 - ux * 22 + uy * 14, y2 - uy * 22 - ux * 14), stroke: (paint: color, thickness: th))
}
// 大括号（向下）
#let braceDown(x0, x1, y, depth: 28, color: lblue) = {
  let mid = (x0 + x1) / 2
  draw.line(P(x0, y), P(x0 + 8, y + 6), P(x0 + 8, y + depth / 2), P(mid - 8, y + depth / 2), stroke: (paint: color, thickness: 2pt))
  draw.line(P(mid - 8, y + depth / 2), P(mid, y + depth), stroke: (paint: color, thickness: 2pt))
  draw.line(P(mid, y + depth), P(mid + 8, y + depth / 2), stroke: (paint: color, thickness: 2pt))
  draw.line(P(mid + 8, y + depth / 2), P(x1 - 8, y + depth / 2), P(x1, y), stroke: (paint: color, thickness: 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部 =================
  rbox(340, 10, 605, 80, purple, [深空中的], [初级粒子])
  arrow(300, 95, 230, 135)
  arrow(635, 95, 700, 135)
  // 左框
  rbox(5, 135, 375, 220, purple, [初级 GCR], [（主要是 p⁺、He²⁺], [及重离子）])
  // 右框
  rbox(570, 135, 925, 220, dkpurple, [初级 SEP], [（主要是 p⁺）])
  // 加号
  T(465, 195, [+], size: 54pt, fill: lblue, weight: "bold")
  // 大气与月壤框
  rbox(340, 250, 590, 330, blue, [大气与], [风化层模型])
  // 两条分支箭头
  arrow(455, 340, 440, 380, th: 6pt)
  // 大括号
  braceDown(185, 745, 370, depth: 32)

  // 左右输运框
  rbox(5, 415, 385, 490, purple, [GCR 粒子输运], [（蒙特卡罗或确定性）])
  rbox(555, 415, 925, 490, dkpurple, [SEP 粒子输运], [（蒙特卡罗或确定性）])
  // 箭头向下
  arrow(185, 495, 265, 565)
  arrow(740, 495, 665, 565)
  // 左右表面谱框
  rbox(115, 565, 430, 640, purple, [GCR 诱导的], [表面粒子能谱])
  rbox(525, 565, 840, 640, dkpurple, [SEP 诱导的], [表面粒子能谱])
  // 大括号
  braceDown(185, 760, 650, depth: 32)
  // 底部验证框
  draw.rect(P(230, 690), P(710, 825), fill: lblue, stroke: none, radius: 0.08)
  T(470, 715, [观测验证，例如：], size: 15pt)
  T(470, 745, [－ 地面中子监测站], size: 15pt)
  T(470, 775, [－ 火星 MSL-RAD 测量], size: 15pt)
})
