// =====================================================================
// 图 3.17 —— 液压蓄能器—液压缸系统及其集中质量模型与参数表
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-17.png（997×586 px）
// 画面：(a) 液压缸（缸、油液）经管路接液压蓄能器（气体 γ）；
// 受力 F=F0+F̃(t)、位移 z=l+z̃(t)；公式 k=γ F0²/(p0 V0)、ω²=k/m0；
// (b) 集中质量模型 m0、z2=z1+z̃、z1、g0；右侧参数表：
// 部件/系统 列，行含功能参数、输入/输出数据、运行参数 p0±δp、
// 设计参数 V0±δV、模型参数 γ|γ,m0、设计变量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm, height: 586 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#let arrow(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 10 * ux + 4.5 * uy, y1 - 10 * uy - 4.5 * ux),
            P(x1 - 10 * ux - 4.5 * uy, y1 - 10 * uy + 4.5 * ux),
            close: true, fill: ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(997, 586), fill: white, stroke: none)

  // ============ (a) 液压缸—蓄能器系统 ============
  // 液压缸（竖直）
  draw.rect(P(110, 120), P(200, 300), stroke: 1.2pt + ink)
  draw.line(P(110, 170), P(200, 170), stroke: 1.0pt + ink)
  draw.rect(P(140, 100), P(170, 300), stroke: 1.0pt + ink, fill: white)
  draw.line(P(155, 100), P(155, 55), stroke: 1.2pt + ink)
  // 活塞杆顶部受力
  arrow(155, 45, 155, 10)
  draw.content(P(255, 30), text(size: 9pt)[$F = F_0 + tilde(F)(t)$], anchor: "center")
  arrow(210, 52, 160, 52)
  draw.content(P(60, 165), text(size: 9pt)[缸], anchor: "center")
  draw.content(P(60, 215), text(size: 9pt)[油液], anchor: "center")
  // 蓄能器
  draw.rect(P(330, 110), P(420, 260), stroke: 1.2pt + ink)
  draw.line(P(330, 185), P(420, 185), stroke: 1.0pt + ink)
  draw.content(P(375, 145), text(size: 9pt)[气体 $gamma$], anchor: "center")
  draw.content(P(375, 230), text(size: 9pt)[油液], anchor: "center")
  draw.content(P(465, 170), text(size: 9pt)[液压], anchor: "center")
  draw.content(P(465, 198), text(size: 9pt)[蓄能器], anchor: "center")
  // 管路连接
  draw.line(P(200, 280), P(295, 280), P(295, 230), P(330, 230), stroke: 1.1pt + ink)
  // 位移
  arrow(85, 260, 85, 180)
  draw.content(P(55, 310), text(size: 9pt)[$z = l + tilde(z)(t)$], anchor: "center")
  // 公式
  draw.content(P(260, 360), text(size: 10pt)[$k = gamma F_0^2 \/ (p_0 V_0)$], anchor: "center")
  draw.content(P(260, 400), text(size: 10pt)[$omega^2 = k \/ m_0$], anchor: "center")
  draw.content(P(230, 470), text(size: 10.5pt)[(a)], anchor: "center")

  // ============ (b) 集中质量模型 ============
  // 固定端
  draw.line(P(540, 80), P(640, 80), stroke: 1.2pt + ink)
  for i in range(6) {
    draw.line(P(545 + i * 18, 80), P(535 + i * 18, 62), stroke: 0.8pt + ink)
  }
  // 弹簧（锯齿）
  let sp = ()
  let n = 9
  for i in range(0, n * 2 + 1) {
    let yy = 95 + i * 14
    let xx = if i == 0 or i == n * 2 { 590 } else if calc.rem(i, 2) == 1 { 572 } else { 608 }
    sp.push(P(xx, yy))
  }
  draw.line(..sp, stroke: 1.0pt + ink)
  // 质量块
  draw.rect(P(555, 250), P(625, 310), fill: rgb("#cccccc"), stroke: 1.2pt + ink)
  draw.content(P(590, 280), text(size: 9pt)[$m_0$], anchor: "center")
  draw.line(P(590, 95), P(590, 250), stroke: 1.0pt + ink)
  // 坐标标注
  arrow(640, 110, 640, 250)
  draw.content(P(625, 385), text(size: 8pt)[$z_2 = z_1 + tilde(z)$], anchor: "center")
  arrow(500, 310, 500, 240)
  draw.content(P(470, 280), text(size: 8.5pt)[$z_1$], anchor: "center")
  draw.content(P(590, 350), text(size: 9pt)[$g_0$], anchor: "center")
  arrow(590, 320, 590, 350)
  draw.content(P(590, 420), text(size: 10.5pt)[(b)], anchor: "center")

  // ============ 右侧参数表 ============
  let t0 = 670
  let t1 = 760
  let t2 = 875
  let t3 = 985
  draw.line(P(t0, 70), P(t3, 70), stroke: 1.1pt + ink)
  draw.line(P(t0, 110), P(t3, 110), stroke: 1.1pt + ink)
  draw.line(P(t1, 70), P(t1, 400), stroke: 1.1pt + ink)
  draw.line(P(t2, 70), P(t2, 400), stroke: 1.1pt + ink)
  draw.line(P(t0, 400), P(t3, 400), stroke: 1.1pt + ink)
  draw.content(P((t0 + t1) / 2, 90), text(size: 7.5pt)[部件], anchor: "center")
  draw.content(P((t1 + t2) / 2, 90), text(size: 7.5pt)[系统], anchor: "center")
  draw.content(P((t2 + t3) / 2, 90), text(size: 7.5pt)[系统], anchor: "center")

  let rows = (
    ([功能参数], [$k = gamma F_0^2 \/ (p_0 V_0)$], [$omega^2 = k \/ m_0$]),
    ([输入/输出], [$F(t)$, $z(t)$], [$z_1(t)$, $z_2(t)$]),
    ([运行参数], [$p_0 plus.minus delta p$], []),
    ([设计参数], [$V_0 plus.minus delta V$], []),
    ([模型参数], [$gamma$], [$gamma$, $m_0$]),
  )
  for (i, (a, b, c)) in rows.enumerate() {
    let y = 110 + (i + 1) * 50
    draw.line(P(t0, y), P(t3, y), stroke: 0.8pt + ink)
    draw.content(P((t0 + t1) / 2, y - 25), text(size: 7pt)[#a], anchor: "center")
    draw.content(P((t1 + t2) / 2, y - 25), text(size: 6pt)[#b], anchor: "center")
    if c != [] {
      draw.content(P((t2 + t3) / 2, y - 25), text(size: 6pt)[#c], anchor: "center")
    }
  }
  draw.content(P(660, 440), text(size: 8pt, rotate(-90deg, reflow: true)[设计变量]), anchor: "center")
})
