// =====================================================================
// 图 3.7 —— 能源系统链（船体→涡轮机→发电机→海水淡化→电解→压缩→储罐→销售）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-07.png（997×397 px）
// 画面：8 个环节依次串接，A1…A7 为各环节变换，A8 用虚框表示储罐/销售；
// 底部给出输入 P0=P_avail、m_H2O、C0=λC I0、E_C0=λE E0，
// 中间能量/资金 E1、I1、E0+I0、E17、I7，输出 m_H2、G、E_G；
// 公式 λC=CRF+λ、λE=ERF+λ、θ0=(Π A_k)θ8。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm + 0.50 * 1cm, height: 397 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 箭头线
#let arr(x0, y0, x1, y1) = {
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
  draw.rect(P(0, 0), P(997, 397), fill: white, stroke: none)

  // 顶部 8 个环节方框
  let names = ("船体", "涡轮机", "发电机", "海水淡化装置", "电解槽", "压缩机", "储罐", "销售")
  for (i, nm) in names.enumerate() {
    let x = 35 + i * 118
    draw.rect(P(x, 70), P(x + 92, 125), stroke: 1.1pt + ink)
    draw.content(P(x + 46, 98), text(size: 8pt)[#nm], anchor: "center")
    draw.content(P(x + 46, 148), text(size: 9pt, style: "italic")[$A_#(i + 1)$], anchor: "center")
    if i < 7 {
      arr(x + 92, 98, x + 118, 98)
    }
  }
  // 储罐与销售间的虚线框
  draw.rect(P(760, 60), P(950, 135), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.content(P(840, 148), text(size: 8.5pt, style: "italic")[$A_8$], anchor: "center")

  // 顶部输入（能量/海水）
  draw.content(P(40, 35), text(size: 8.5pt)[$P_0 = P_("avail")$], anchor: "center")
  arr(70, 45, 70, 70)
  draw.content(P(300, 30), text(size: 8.5pt)[$m_("H2O")$], anchor: "center")
  arr(330, 42, 330, 70)

  // 环节间能量/资金标注
  draw.content(P(200, 185), text(size: 8.5pt)[$E_1$], anchor: "center")
  draw.content(P(390, 185), text(size: 8.5pt)[$I_1$], anchor: "center")
  draw.content(P(550, 185), text(size: 8.5pt)[$E_0 + I_0$], anchor: "center")
  draw.content(P(680, 185), text(size: 8.5pt)[$E_17$], anchor: "center")
  draw.content(P(790, 185), text(size: 8.5pt)[$I_7$], anchor: "center")

  // 底部输入成本项
  draw.content(P(190, 285), text(size: 8.5pt)[$C_0 = lambda_C I_0$], anchor: "center")
  draw.content(P(330, 285), text(size: 8.5pt)[$E_("C0") = lambda_E E_0$], anchor: "center")
  // 公式
  draw.content(P(560, 300), text(size: 9pt)[$lambda_C = op("CRF") + lambda$], anchor: "center")
  draw.content(P(560, 335), text(size: 9pt)[$lambda_E = op("ERF") + lambda$], anchor: "center")

  // 输出
  draw.content(P(500, 365), text(size: 8.5pt)[$m_("H2")$], anchor: "center")
  draw.content(P(640, 365), text(size: 8.5pt)[$G$], anchor: "center")
  draw.content(P(780, 365), text(size: 8.5pt)[$E_G$], anchor: "center")
  arr(520, 260, 520, 345)
  arr(660, 260, 660, 345)
  arr(800, 260, 800, 345)

  // 底部总公式
  draw.content(P(500, 380), text(size: 8.5pt)[$theta_0 = (product_(k=1)^8 A_k) theta_8$], anchor: "center")
})
