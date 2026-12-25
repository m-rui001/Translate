// ============================================================
//  图：疼痛闸门控制学说（FoN_OER_27-9_Gate-Theory-of-Pain，1281x~650）
//  脊髓背角切面：Aα/Aβ 机械感受器与 C 纤维伤害性感受器进入背角，
//  抑制性中间神经元调控投射神经元；分支上行至背柱与脊髓丘脑束。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let star-cell(cx, cy, col, r: 24, dark: false) = {
  let pts = ()
  for i in range(12) {
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.5 }
    let a = i * 30deg - 90deg
    pts.push(P(cx + calc.cos(a) * rr, cy + calc.sin(a) * rr))
  }
  draw.line(..pts, close: true, fill: col, stroke: 1.4pt + black)
  draw.circle(P(cx, cy), radius: 0.05, fill: if dark { white } else { black }, stroke: none)
}
#let NOC = rgb("#e05a2a")
#let MECH = rgb("#f2c040")
#let INH = rgb("#3a3a3a")
#let PROJ = rgb("#4a8a5a")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // ---------- 背角切面 ----------
  draw.bezier(P(330, 480), P(380, 250), P(340, 380), P(355, 300), stroke: 2pt + black)
  draw.bezier(P(380, 250), P(640, 140), P(490, 180), P(570, 150), stroke: 2pt + black)
  draw.bezier(P(640, 140), P(900, 260), P(780, 170), P(860, 220), stroke: 2pt + black)
  draw.bezier(P(900, 260), P(920, 500), P(920, 360), P(924, 440), stroke: 2pt + black)
  draw.line(P(920, 500), P(330, 620), stroke: 2pt + black)
  draw.bezier(P(330, 620), P(290, 540), P(305, 590), P(295, 565), stroke: 2pt + black)
  draw.bezier(P(290, 540), P(330, 480), P(305, 515), P(315, 495), stroke: 2pt + black)
  // 内部灰质线
  draw.bezier(P(520, 480), P(600, 280), P(540, 400), P(575, 330), stroke: 1.4pt + DGRAY)
  draw.bezier(P(600, 280), P(760, 260), P(670, 260), P(720, 255), stroke: 1.4pt + DGRAY)
  draw.bezier(P(760, 260), P(820, 400), P(790, 320), P(815, 370), stroke: 1.4pt + DGRAY)
  draw.bezier(P(820, 400), P(720, 500), P(780, 460), P(750, 490), stroke: 1.4pt + DGRAY)
  draw.bezier(P(720, 500), P(580, 490), P(650, 500), P(610, 495), stroke: 1.4pt + DGRAY)

  // ---------- 传入纤维 ----------
  // Aα/Aβ 机械感受器（黄色星形）自左上方进入
  star-cell(520, 210, MECH, r: 22)
  draw.bezier(P(420, 170), P(500, 205), P(455, 185), P(485, 200), stroke: 2.2pt + MECH)
  ARR(P(380, 165), P(415, 172), stroke: 1.4pt + black, scale: 0.4)
  T(P(280, 120), [Aα 或 Aβ 纤维], size: 11pt)
  T(P(280, 150), [机械感受器], size: 11pt)
  // 分支到背柱（向右上）
  draw.bezier(P(520, 195), P(640, 130), P(570, 160), P(610, 140), stroke: 2pt + MECH)
  ARR(P(640, 130), P(700, 90), stroke: 2pt + MECH, scale: 0.45)
  T(P(680, 50), [至背侧], size: 11pt)
  T(P(680, 80), [索], size: 11pt)
  // C 纤维伤害性感受器（橙色星形）自左侧进入
  star-cell(480, 360, NOC, r: 22)
  draw.bezier(P(380, 330), P(460, 355), P(420, 340), P(445, 350), stroke: 2.2pt + NOC)
  ARR(P(340, 325), P(375, 332), stroke: 1.4pt + black, scale: 0.4)
  T(P(270, 290), [C 纤维], size: 11pt)
  T(P(270, 320), [伤害感受器], size: 11pt)
  // 抑制性中间神经元（黑色）
  star-cell(590, 330, INH, r: 22, dark: true)
  // 投射神经元（绿色）
  star-cell(660, 460, PROJ, r: 26)
  // 连接与抑制符号
  ARR(P(520, 220), P(600, 300), stroke: 1.4pt + black, scale: 0.35)
  ARR(P(480, 375), P(560, 345), stroke: 1.4pt + black, scale: 0.35)
  ARR(P(590, 350), P(645, 430), stroke: 1.4pt + black, scale: 0.35)
  T(P(540, 400), [-], size: 10pt)
  T(P(660, 400), [+], size: 10pt)
  // 投射神经元轴突向下
  draw.line(P(660, 486), P(660, 540), stroke: 2.4pt + PROJ)
  ARR(P(660, 540), P(660, 575), stroke: 2.4pt + PROJ, scale: 0.45)
  T(P(640, 600), [至脊髓丘脑], size: 11pt)
  T(P(640, 630), [束], size: 11pt)

  // ---------- 图例 ----------
  star-cell(980, 140, NOC, r: 20)
  T(P(1020, 140), [伤害感受器（痛觉）], size: 11pt, anchor: "start")
  star-cell(980, 215, MECH, r: 20)
  T(P(1020, 215), [机械感受器（触觉）], size: 11pt, anchor: "start")
  star-cell(980, 290, INH, r: 20, dark: true)
  T(P(1020, 290), [抑制性中间神经元], size: 11pt, anchor: "start")
  star-cell(980, 365, PROJ, r: 20)
  T(P(1020, 365), [投射神经元], size: 11pt, anchor: "start")
})
