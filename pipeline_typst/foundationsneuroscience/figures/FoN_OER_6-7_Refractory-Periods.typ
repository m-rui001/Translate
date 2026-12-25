// ============================================================
//  图：不应期（FoN_OER_6-7_Refractory-Periods，1281x~520）
//  A：绝对不应期——动作电位上升与下降相，钠通道失活、钾通道开放，
//  任何刺激都不能再产生动作电位；
//  B：相对不应期——后超极化阶段，较强刺激可诱发动作电位。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 520 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 膜片小图：x,y 中心；state "rest"/"inactive"
#let patch(cx, cy, state) = {
  // 脂双层
  for i in range(6) {
    let x = cx - 55 + i * 18
    draw.circle(P(x, cy - 4), radius: 0.03, fill: rgb("#8a9ae0"), stroke: 0.5pt + black)
    draw.circle(P(x, cy + 14), radius: 0.03, fill: rgb("#8a9ae0"), stroke: 0.5pt + black)
  }
  // 蓝通道
  draw.rect(P(cx - 30, cy - 16), P(cx - 10, cy + 26), radius: 0.05, fill: rgb("#3a5ab8"), stroke: 1.4pt + black)
  draw.rect(P(cx - 25, cy - 8), P(cx - 15, cy + 18), radius: 0.03, fill: white, stroke: 1pt + black)
  if state == "inactive" {
    draw.circle(P(cx - 20, cy + 14), radius: 0.04, fill: rgb("#c060a0"), stroke: 1pt + black)
  }
  // 绿通道
  draw.rect(P(cx + 8, cy - 16), P(cx + 28, cy + 26), radius: 0.05, fill: rgb("#3a9a5a"), stroke: 1.4pt + black)
  draw.rect(P(cx + 13, cy - 8), P(cx + 23, cy + 18), radius: 0.03, fill: white, stroke: 1pt + black)
}
// 动作电位曲线：x0 起点，bump 高度
#let spike-curve(xs, y_rest, y_thr, top) = {
  let oc = 2.2pt + black
  // 阈下小波
  draw.bezier(P(xs, y_rest), P(xs + 50, y_rest - 30), P(xs + 20, y_rest - 15), P(xs + 35, y_rest - 22), stroke: oc)
  draw.bezier(P(xs + 50, y_rest - 30), P(xs + 90, y_thr), P(xs + 65, y_rest - 35), P(xs + 80, y_rest - 42), stroke: oc)
  // 尖峰
  draw.bezier(P(xs + 90, y_thr), P(xs + 125, top), P(xs + 98, y_thr - 60), P(xs + 115, top + 40), stroke: oc)
  draw.bezier(P(xs + 125, top), P(xs + 150, y_rest + 30), P(xs + 135, top + 80), P(xs + 145, y_rest), stroke: oc)
  draw.bezier(P(xs + 150, y_rest + 30), P(xs + 175, y_rest - 10), P(xs + 158, y_rest + 40), P(xs + 170, y_rest + 5), stroke: oc)
  draw.line(P(xs + 175, y_rest - 10), P(xs + 220, y_rest - 10), stroke: oc)
  // 虚线：阈电位、静息
  for i in range(14) {
    draw.line(P(xs - 20 + i * 16, y_thr), P(xs - 12 + i * 16, y_thr), stroke: 1.4pt + rgb("#666666"))
    draw.line(P(xs - 20 + i * 16, y_rest), P(xs - 12 + i * 16, y_rest), stroke: 1.4pt + rgb("#666666"))
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 520), fill: white, stroke: none)

  // ---------- A：绝对不应期 ----------
  T(P(220, 50), [A], size: 18pt, anchor: "start")
  T(P(420, 50), [绝对不应期], size: 16pt)
  // 左右膜片
  patch(280, 110, "rest")
  patch(680, 110, "inactive")
  // 箭头互指
  draw.line(P(360, 110), P(430, 110), stroke: 2pt + black)
  draw.line(P(430, 110), P(415, 100), stroke: 2pt + black)
  draw.line(P(430, 110), P(415, 120), stroke: 2pt + black)
  draw.line(P(620, 110), P(520, 110), stroke: 2pt + black)
  draw.line(P(520, 110), P(535, 100), stroke: 2pt + black)
  draw.line(P(520, 110), P(535, 120), stroke: 2pt + black)
  // 动作电位与青色高亮带
  draw.rect(P(445, 60), P(490, 250), fill: rgb("#c0e8f0"), stroke: 2pt + rgb("#2a8ad0"))
  spike-curve(370, 220, 180, 70)
  T(P(540, 180), [阈值], size: 14pt, anchor: "start")
  T(P(540, 220), [静息膜], size: 14pt, anchor: "start")
  T(P(540, 248), [电位], size: 14pt, anchor: "start")

  // 分隔线
  draw.line(P(180, 290), P(1150, 290), stroke: 1.6pt + black)

  // ---------- B：相对不应期 ----------
  T(P(220, 330), [B], size: 18pt, anchor: "start")
  T(P(420, 330), [相对不应期], size: 16pt)
  patch(280, 420, "rest")
  patch(680, 420, "rest")
  // 绿色高亮带（后超极化）
  draw.rect(P(530, 380), P(580, 540), fill: rgb("#c8f0d0"), stroke: 2pt + rgb("#2a8a4a"))
  spike-curve(370, 500, 460, 350)
  // 小箭头从膜片指向绿色带
  draw.line(P(350, 450), P(420, 480), stroke: 2pt + black)
  draw.line(P(420, 480), P(405, 470), stroke: 2pt + black)
  draw.line(P(420, 480), P(405, 490), stroke: 2pt + black)
  draw.line(P(620, 450), P(560, 480), stroke: 2pt + black)
  draw.line(P(560, 480), P(575, 470), stroke: 2pt + black)
  draw.line(P(560, 480), P(575, 490), stroke: 2pt + black)
  T(P(560, 460), [阈值], size: 14pt, anchor: "start")
  T(P(560, 500), [静息膜], size: 14pt, anchor: "start")
  T(P(560, 528), [电位], size: 14pt, anchor: "start")
})
