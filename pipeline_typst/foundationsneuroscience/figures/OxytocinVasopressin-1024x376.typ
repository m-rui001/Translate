// ============================================================
// 图：催产素与血管升压素的氨基酸序列（OxytocinVasopressin-1024x376）
// 左：催产素（Oxytocin）；右：血管升压素（Vasopressin）。
// 每个圆圈为一个氨基酸残基，线段表示肽键连接；两种神经肽之间
// 不同的氨基酸以粗体（粗圆圈 + 粗体文字）标出：Ile/Phe、Leu/Arg。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 16cm, height: 16 * 376 / 1024 * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#let u = 16 / 1024
#let P(x, y) = (x * u, -y * u)

// 残基圆圈半径（像素）
#let R = 23.5

// 画一个氨基酸残基节点：bold = true 表示粗体（差异残基）
#let res(cx, cy, body, bold: false) = {
  draw.circle(P(cx, cy), radius: R * u, fill: white,
    stroke: (paint: rgb("#1a1a1a"), thickness: if bold { 3.2pt } else { 1.6pt }))
  draw.content(P(cx, cy), text(size: 7.5pt, fill: rgb("#1a1a1a"), weight: if bold { "bold" } else { "regular" }, body), anchor: "center")
}

// 两残基之间的肽键连线（沿圆心连线，两端各留出半径）
#let link(a, b) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = dx / len * R
  let ny = dy / len * R
  draw.line(P(x0 + nx, y0 + ny), P(x1 - nx, y1 - ny), stroke: (paint: rgb("#1a1a1a"), thickness: 1.6pt))
}

#context canvas({
  import draw: *

  // 白底
  rect(P(0, 0), P(1024, 376), fill: white, stroke: none)

  // ================= 左侧：催产素（Oxytocin）=================
  // 环部残基：Ile–Tyr–Cys–Asn–Glu 与下方 Cys 构成六肽环
  let o_ile = (405, 30)
  let o_tyr = (345, 63)
  let o_glu = (456, 88)
  let o_cys1 = (332, 126)
  let o_asn = (432, 153)
  let o_cys2 = (368, 184)
  // 尾部残基：Pro–Leu–Gly
  let o_pro = (324, 245)
  let o_leu = (375, 298)
  let o_gly = (438, 316)

  // 肽键连线
  link(o_ile, o_tyr)
  link(o_ile, o_glu)
  link(o_tyr, o_cys1)
  link(o_asn, o_glu)
  link(o_asn, o_cys2)
  link(o_cys1, o_cys2)
  link(o_cys2, o_pro)
  link(o_pro, o_leu)
  link(o_leu, o_gly)

  // 残基节点（Ile、Leu 为与血管升压素不同的粗体残基）
  res(o_ile.at(0), o_ile.at(1), [Ile], bold: true)
  res(o_tyr.at(0), o_tyr.at(1), [Tyr])
  res(o_glu.at(0), o_glu.at(1), [Glu])
  res(o_cys1.at(0), o_cys1.at(1), [Cys])
  res(o_asn.at(0), o_asn.at(1), [Asn])
  res(o_cys2.at(0), o_cys2.at(1), [Cys])
  res(o_pro.at(0), o_pro.at(1), [Pro])
  res(o_leu.at(0), o_leu.at(1), [Leu], bold: true)
  res(o_gly.at(0), o_gly.at(1), [Gly])

  // ================= 右侧：血管升压素（Vasopressin）=================
  let v_phe = (625, 29)
  let v_tyr = (575, 63)
  let v_glu = (686, 89)
  let v_cys1 = (563, 127)
  let v_asn = (661, 153)
  let v_cys2 = (598, 184)
  let v_pro = (554, 245)
  let v_arg = (604, 299)
  let v_gly = (669, 316)

  link(v_phe, v_tyr)
  link(v_phe, v_glu)
  link(v_tyr, v_cys1)
  link(v_asn, v_glu)
  link(v_asn, v_cys2)
  link(v_cys1, v_cys2)
  link(v_cys2, v_pro)
  link(v_pro, v_arg)
  link(v_arg, v_gly)

  res(v_phe.at(0), v_phe.at(1), [Phe], bold: true)
  res(v_tyr.at(0), v_tyr.at(1), [Tyr])
  res(v_glu.at(0), v_glu.at(1), [Glu])
  res(v_cys1.at(0), v_cys1.at(1), [Cys])
  res(v_asn.at(0), v_asn.at(1), [Asn])
  res(v_cys2.at(0), v_cys2.at(1), [Cys])
  res(v_pro.at(0), v_pro.at(1), [Pro])
  res(v_arg.at(0), v_arg.at(1), [Arg], bold: true)
  res(v_gly.at(0), v_gly.at(1), [Gly])

  // ================= 底部名称 =================
  T(P(405, 360), [催产素], size: 10.5pt)
  T(P(653, 360), [血管加压素], size: 10.5pt)
})
