// =====================================================================
// 图 11.4 —— 二元混合体系 A、B 的质量分数 m_A、m_B 随速度 v 的分布
// 原图：figures/fig11-04.png（1095×550）
// 说明：A 向左扩散（v_B − V），B 向右扩散（v_A + V），整体有主流速度 V。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1095
#let H = 550
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#let purple = rgb("#5a2d82")
#let green = rgb("#4e7a2e")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 紫色渐变背景（左深右浅） =================
  let bands = ("#c9a6e0", "#cfaee4", "#d6b6e8", "#dcc0eb", "#e2c8ee", "#e8d0f1",
    "#edd8f3", "#f1def5", "#f4e4f7", "#f6e9f8", "#f8edf9", "#faf1fb")
  for (i, c) in bands.enumerate() {
    let x0 = 22 + i * (1045 / 12)
    rect(x0, 15, x0 + 1045 / 12 + 2, 500, fill: rgb(c), stroke: none)
  }

  // 外框
  rect(22, 15, 1068, 500, stroke: st(ink, 2.0pt))
  // 右侧流出箭头 V
  arr((960, 340), (1088, 340), t: 3.0pt, scale: 0.9)
  txt(1035, 362, [$V$], size: 11pt)

  // ================= 分曲线 =================
  // m_A（紫，下降 S 形）
  let ma = ()
  for i in range(0, 42) {
    let x = 22 + i * 25
    let f = 1 - 1 / (1 + calc.exp(-(x - 480) / 120))
    ma.push((x, 85 + 375 * (1 - f) + 0 * f))
  }
  curve(ma, stroke: st(purple, 2.2pt))
  // m_B（绿，上升 S 形）
  let mb = ()
  for i in range(0, 42) {
    let x = 22 + i * 25
    let f = 1 / (1 + calc.exp(-(x - 480) / 120))
    mb.push((x, 465 - 355 * f))
  }
  curve(mb, stroke: st(green, 2.2pt))

  // 标注
  txt(110, 55, [$m_A$], size: 11pt)
  txt(900, 55, [$m_B$], size: 11pt)
  txt(120, 260, [组分 A], size: 11pt)
  txt(820, 265, [组分 B], size: 11pt)

  // 扩散速度箭头
  arr((375, 355), (250, 355), t: 1.8pt, scale: 0.7)
  txt(300, 325, [$v_B - V$], size: 10pt)
  arr((490, 385), (790, 385), t: 1.8pt, scale: 0.7)
  txt(640, 410, [$v_A + V$], size: 10pt)
})
