// ============================================================
//  图：灯光面板实验（FoN_OER_35-4_Light-Panel-Experiment，1281x~450）
//  A：灯光与按钮面板说明；B：三种条件下前运动区神经元的放电
//  与猴子行为（不动的基线、仅亮灯、亮灯并需按按钮）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 4 格面板（x,y 左上；lit 亮起的格序号；btn 按下按钮颜色：0 灰, 1 橙, 2 蓝）
#let panel(x, y, lit: -1, btn: 0) = {
  draw.rect(P(x, y), P(x + 260, y + 110), fill: white, stroke: 2pt + black)
  for i in range(4) {
    let bx = x + 25 + i * 58
    let fillc = if i == lit { rgb("#e86a2a") } else { white }
    draw.rect(P(bx, y + 15), P(bx + 38, y + 55), fill: fillc, stroke: 1.8pt + black)
    let bfill = if i == lit and btn != 0 { rgb("#2a5ad0") } else { white }
    draw.rect(P(bx + 10, y + 75), P(bx + 28, y + 92), fill: bfill, stroke: 1.6pt + black)
  }
}
// 放电轨迹（x,y 为基线起点，n 个尖峰，频率由 gap 控制）
#let spike-train(x, y, n, gap: 14, start: 0) = {
  draw.line(P(x, y), P(x + 260, y), stroke: 1.6pt + black)
  for i in range(n) {
    let sx = x + start + i * gap
    draw.line(P(sx, y - 26), P(sx, y + 10), stroke: 2pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  // ---------- A ----------
  T(P(60, 50), [A], size: 16pt)
  panel(150, 30)
  // 箭头与说明
  draw.line(P(300, 45), P(360, 40), stroke: 1.8pt + black)
  T(P(380, 40), [仅灯： 亮时指示猴], size: 13pt, anchor: "start")
  T(P(380, 68), [下方按钮将亮起], size: 13pt, anchor: "start")
  draw.line(P(290, 115), P(340, 135), stroke: 1.8pt + black)
  T(P(350, 130), [带灯按钮： 亮时指示], size: 13pt, anchor: "start")
  T(P(350, 158), [猴按压按钮], size: 13pt, anchor: "start")

  // 分隔线
  draw.line(P(50, 190), P(700, 190), stroke: 1.8pt + black)

  // ---------- B ----------
  T(P(60, 215), [B], size: 16pt)
  T(P(200, 215), [灯与按钮], size: 13pt)
  T(P(200, 243), [面板], size: 13pt)
  T(P(500, 215), [放电率：], size: 13pt)
  T(P(500, 243), [前运动神经元], size: 13pt)
  T(P(680, 215), [猴的行为], size: 13pt)

  // 行 1：基线
  panel(150, 270)
  spike-train(420, 330, 5, gap: 38)
  T(P(420, 360), [基线 - 无刺激], size: 12pt)
  T(P(680, 330), [无运动], size: 13pt)
  // 行 2：仅亮灯
  panel(150, 380, lit: 2)
  spike-train(420, 440, 12, gap: 13)
  T(P(420, 480), [上方灯亮], size: 12pt)
  draw.line(P(460, 455), P(460, 475), stroke: 1.6pt + black)
  draw.line(P(454, 470), P(460, 478), stroke: 1.6pt + black)
  draw.line(P(466, 470), P(460, 478), stroke: 1.6pt + black)
  T(P(680, 440), [无运动], size: 13pt)
  // 行 3：亮灯 + 按按钮
  panel(150, 490, lit: 2, btn: 2)
  spike-train(420, 550, 6, gap: 12)
  T(P(460, 585), [下方灯亮], size: 12pt)
  draw.line(P(460, 565), P(460, 580), stroke: 1.6pt + black)
  draw.line(P(454, 575), P(460, 583), stroke: 1.6pt + black)
  draw.line(P(466, 575), P(460, 583), stroke: 1.6pt + black)
  T(P(680, 550), [移动手去], size: 13pt, anchor: "start")
  T(P(680, 578), [按亮起的按钮], size: 13pt, anchor: "start")
})
