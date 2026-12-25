// =====================================================================
// 图 17.2 —— 肺容积与肺牵张感受器放电（CeTZ 手绘矢量重绘）
// 原图：figures/fig17.2.png（1500×398 px）
// 上方曲线：肺容积（三次充气；前两次为潮气呼吸，第三次为持续吸气并维持高容积）。
// 下方竖线：迷走神经肺牵张感受器的动作电位放电。
// 肺牵张感受器在吸气末（高肺容积）放电增强；持续吸气时放电更密集（Hering–Breuer 反射）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 398
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 上方：肺容积波形（粗黑线）----------
  // 采用三次充气的示意图：潮气量两次（平台回到基线），第三次持续吸气至平台
  let vol = (
    (6, 178), (30, 158), (60, 122), (95, 78), (130, 42), (170, 24), (205, 30),
    (240, 62), (268, 108), (285, 150), (300, 170), (340, 173), (385, 172), (402, 160),
    (430, 122), (465, 74), (500, 40), (540, 24), (575, 32), (610, 65), (640, 110),
    (658, 150), (672, 170), (710, 172), (750, 172), (766, 160), (795, 115),
    (825, 72), (855, 40), (880, 18), (915, 14), (1000, 13), (1200, 12), (1490, 11),
  )
  draw.line(..vol.map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 5.2pt, cap: "round", join: "round"))

  // ---------- 下方：肺牵张感受器放电（竖线脉冲序列）----------
  // 用确定性伪随机函数生成脉冲位置（不同吸气时相放电密度不同）
  let h(a) = calc.fract(calc.sin(a * 12.9898) * 43758.5453)
  let spikes = ()
  // 第一组：第 1 次吸气（0–320 px），越近吸气末越密
  for i in range(70) {
    let r = h(i + 1.0)
    let x = 18 + 300 * r
    spikes.push((x, 4 + 5 * h(i + 11.0)))
  }
  // 第二组：第 2 次吸气（400–680 px）
  for i in range(62) {
    let r = h(i + 101.0)
    let x = 400 + 285 * r
    spikes.push((x, 4 + 5 * h(i + 211.0)))
  }
  // 第三组：持续吸气（765–1490 px），密度逐步增高
  for i in range(150) {
    let r = h(i + 301.0)
    let x = 765 + 720 * (0.15 + 0.85 * r)
    spikes.push((x, 3.5 + 4.5 * h(i + 411.0)))
  }
  // 两条单独的脉冲（原图间隙中的孤立放电）
  spikes.push((305, 4.5))
  spikes.push((370, 4.5))
  spikes.push((712, 4.5))
  for (x, th) in spikes {
    draw.line(P(x, 236), P(x, 386), stroke: (paint: INK, thickness: th * 0.28pt))
  }
  // 底部基线
  draw.line(P(5, 388), P(1495, 388), stroke: (paint: INK, thickness: 5.2pt, cap: "round"))
})
