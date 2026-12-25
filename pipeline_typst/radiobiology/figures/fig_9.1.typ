// =====================================================================
// 图 9.1 —— 三个天然放射性衰变链：铀系、锕系、钍系
// 原图：fig_9.1.png（1242×677 px）
// 纯 CeTZ 手绘：圆形核素节点（质量数+元素+半衰期）、α/β 衰变箭头与标签、
// 三条链的分支与颜色编码（紫/蓝紫/青/洋红/钴蓝）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1242
#let H = 677
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色编码
#let cU = rgb("#4e2a5e")      // 铀/钍/镭等紫
#let cRn = rgb("#6fc4e0")     // 氡（青蓝）
#let cPo = rgb("#8e3a7a")     // 钋（洋红紫）
#let cPb = rgb("#1f4f8f")     // 铅/铋/铊（钴蓝）
#let navy = rgb("#26356e")
#let grayline = rgb("#c8c8c8")

// 核素圆节点：质量数上标 + 元素符号 + 半衰期（分行绘制，避免溢出圆外）
#let node(x, y, mass, elem, half, col, r: 21) = {
  draw.circle(P(x, y), radius: (r + 3.5) * u, fill: rgb("#e9e9f0"), stroke: (paint: rgb("#bcbcc8"), thickness: 1pt))
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: (paint: rgb("#f4f4fa"), thickness: 1.6pt))
  let ms = if r < 20 { 5.8pt } else { 6.2pt }
  let hs = if r < 20 { 4pt } else { 4.2pt }
  draw.content(P(x, y - 5.5), text(size: ms, fill: white, weight: "bold")[#super[#mass]#elem], anchor: "center")
  draw.content(P(x, y + 8), text(size: hs, fill: white, weight: "bold")[#half], anchor: "center")
}

// 衰变箭头：从 a 圆边指向 b 圆边，附 α/β 标签
#let decay(a, b, r1: 21, r2: 21, lab: "a", ldx: 0, ldy: 0) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let sx = a.at(0) + ux * (r1 + 2)
  let sy = a.at(1) + uy * (r1 + 2)
  let ex = b.at(0) - ux * (r2 + 2)
  let ey = b.at(1) - uy * (r2 + 2)
  draw.line(P(sx, sy), P(ex, ey), stroke: (paint: rgb("#5a5a5a"), thickness: 1.4pt))
  // 箭头头部
  draw.line(P(ex, ey), P(ex - ux * 7 - uy * 3.5, ey - uy * 7 + ux * 3.5), stroke: (paint: rgb("#5a5a5a"), thickness: 1.4pt))
  draw.line(P(ex, ey), P(ex - ux * 7 + uy * 3.5, ey - uy * 7 - ux * 3.5), stroke: (paint: rgb("#5a5a5a"), thickness: 1.4pt))
  // 衰变类型标注
  draw.content(P((sx + ex) / 2 + ldx, (sy + ey) / 2 + ldy), text(size: 9pt, fill: black)[#lab], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============================ 标题区 ============================
  // 铀系
  draw.circle(P(72, 88), radius: 33 * u, fill: rgb("#e9e9f0"), stroke: (paint: rgb("#bcbcc8"), thickness: 1.2pt))
  draw.circle(P(72, 88), radius: 28 * u, fill: cU, stroke: (paint: rgb("#f4f4fa"), thickness: 2pt))
  draw.content(P(72, 88), text(size: 10pt, fill: white)[#super[238]#text(weight: "bold")[U]], anchor: "center")
  draw.line(P(112, 88), P(152, 88), stroke: (paint: grayline, thickness: 2pt))
  draw.content(P(164, 88), text(size: 18pt, fill: navy, weight: "bold")[铀衰变链], anchor: "west")

  // 锕系
  draw.circle(P(500, 258), radius: 36 * u, fill: rgb("#e9e9f0"), stroke: (paint: rgb("#bcbcc8"), thickness: 1.2pt))
  draw.circle(P(500, 258), radius: 31 * u, fill: cU, stroke: (paint: rgb("#f4f4fa"), thickness: 2pt))
  draw.content(P(500, 258), text(size: 10pt, fill: white)[#super[235]#text(weight: "bold")[U]], anchor: "center")
  draw.line(P(540, 258), P(580, 258), stroke: (paint: grayline, thickness: 2pt))
  draw.content(P(593, 258), text(size: 18pt, fill: navy, weight: "bold")[锕衰变链], anchor: "west")

  // 钍系
  draw.circle(P(912, 88), radius: 33 * u, fill: rgb("#e9e9f0"), stroke: (paint: rgb("#bcbcc8"), thickness: 1.2pt))
  draw.circle(P(912, 88), radius: 28 * u, fill: cU, stroke: (paint: rgb("#f4f4fa"), thickness: 2pt))
  draw.content(P(912, 88), text(size: 10pt, fill: white)[#super[232]#text(weight: "bold")[Th]], anchor: "center")
  draw.line(P(952, 88), P(992, 88), stroke: (paint: grayline, thickness: 2pt))
  draw.content(P(1004, 88), text(size: 18pt, fill: navy, weight: "bold")[钍衰变链], anchor: "west")

  // ============================ 铀系（左） ============================
  let U = (
    (238, "U", "45 亿年", 72, 215, cU),
    (234, "Th", "24.1 天", 68, 270, cU),
    (234, "Pa", "1.2 分钟", 121, 245, cU),
    (234, "U", "25 万年", 169, 216, cU),
    (230, "Th", "7.5 万年", 170, 269, cU),
    (226, "Ra", "1602 年", 169, 323, cU),
    (222, "Rn", "3.8 天", 168, 375, cRn),
    (218, "Po", "3.1 分钟", 168, 429, cPo),
    (214, "Pb", "27 分钟", 168, 483, cPb),
    (214, "Bi", "20 分钟", 223, 460, cPb),
    (214, "Po", "1.6 微秒", 274, 434, cPo),
    (210, "Pb", "22.3 年", 277, 486, cPb),
    (210, "Bi", "5.0 天", 323, 460, cPb),
    (210, "Po", "138 天", 368, 433, cPo),
    (206, "Pb", "稳定", 365, 485, cPb),
  )
  for (m, e, h, x, y, c) in U { node(x, y, m, e, h, c) }
  decay((72, 215), (68, 270), lab: "α", ldx: 14, ldy: 0)
  decay((68, 270), (121, 245), lab: "β", ldx: 2, ldy: -16)
  decay((121, 245), (169, 216), lab: "β", ldx: -4, ldy: 18)
  decay((169, 216), (170, 269), lab: "α", ldx: 14, ldy: 0)
  decay((170, 269), (169, 323), lab: "α", ldx: 14, ldy: 0)
  decay((169, 323), (168, 375), lab: "α", ldx: 14, ldy: 0)
  decay((168, 375), (168, 429), lab: "α", ldx: 14, ldy: 0)
  decay((168, 429), (168, 483), lab: "α", ldx: 14, ldy: 0)
  decay((168, 483), (223, 460), lab: "β", ldx: 0, ldy: 18)
  decay((223, 460), (274, 434), lab: "β", ldx: 0, ldy: 18)
  decay((274, 434), (277, 486), lab: "α", ldx: 14, ldy: 0)
  decay((277, 486), (323, 460), lab: "β", ldx: 0, ldy: 18)
  decay((323, 460), (368, 433), lab: "β", ldx: 0, ldy: 18)
  decay((368, 433), (365, 485), lab: "α", ldx: 14, ldy: 0)

  // ============================ 锕系（中下） ============================
  let A = (
    (235, "U", "7.1亿年", 547, 365, cU),
    (231, "Th", "25.5 h", 544, 413, cU),
    (231, "Pa", "3.3 万年", 598, 393, cU),
    (227, "Ac", "21.8 年", 642, 364, cU),
    (227, "Th", "18.7 天", 643, 414, cU),
    (223, "Ra", "11.4 天", 643, 466, cU),
    (223, "Rn", "4.0 秒", 643, 520, cRn),
    (215, "Po", "1.8 毫秒", 644, 572, cPo),
    (211, "Pb", "36 分钟", 644, 625, cPb),
    (211, "Bi", "2.1 分钟", 691, 599, cPb),
    (207, "Tl", "4.8 分钟", 691, 652, cPb),
    (207, "Pb", "稳定", 742, 627, cPb),
  )
  for (m, e, h, x, y, c) in A { node(x, y, m, e, h, c, r: 19) }
  decay((547, 365), (544, 413), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((544, 413), (598, 393), r1: 19, r2: 19, lab: "β", ldx: 0, ldy: -14)
  decay((598, 393), (642, 364), r1: 19, r2: 19, lab: "α", ldx: 0, ldy: -14)
  decay((642, 364), (643, 414), r1: 19, r2: 19, lab: "β", ldx: 14, ldy: 0)
  decay((643, 414), (643, 466), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((643, 466), (643, 520), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((643, 520), (644, 572), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((644, 572), (644, 625), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((644, 625), (691, 599), r1: 19, r2: 19, lab: "β", ldx: 0, ldy: 14)
  decay((691, 599), (691, 652), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((691, 652), (742, 627), r1: 19, r2: 19, lab: "β", ldx: 0, ldy: 14)

  // ============================ 钍系（右） ============================
  let Th = (
    (232, "Th", "143亿年", 947, 192, cU),
    (228, "Ra", "5.7 年", 946, 248, cU),
    (228, "Ac", "6.1 分钟", 997, 220, cU),
    (228, "Th", "1.9 年", 1042, 195, cU),
    (224, "Ra", "3.6 天", 1042, 248, cU),
    (220, "Rn", "45 秒", 1042, 300, cRn),
    (216, "Po", "0.14 秒", 1042, 352, cPo),
    (212, "Pb", "11 分钟", 1043, 404, cPb),
    (212, "Bi", "61 分钟", 1089, 384, cPb),
    (208, "Tl", "3.1 分钟", 1089, 438, cPb),
    (212, "Po", "0.3 微秒", 1146, 351, cPo),
    (208, "Pb", "稳定", 1146, 406, cPb),
  )
  for (m, e, h, x, y, c) in Th { node(x, y, m, e, h, c, r: 19) }
  decay((947, 192), (946, 248), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((946, 248), (997, 220), r1: 19, r2: 19, lab: "β", ldx: 0, ldy: -14)
  decay((997, 220), (1042, 195), r1: 19, r2: 19, lab: "β", ldx: 0, ldy: -14)
  decay((1042, 195), (1042, 248), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((1042, 248), (1042, 300), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((1042, 300), (1042, 352), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((1042, 352), (1043, 404), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((1043, 404), (1089, 384), r1: 19, r2: 19, lab: "β", ldx: 0, ldy: 14)
  decay((1089, 384), (1089, 438), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
  decay((1089, 384), (1146, 351), r1: 19, r2: 19, lab: "β", ldx: 0, ldy: -14)
  decay((1089, 438), (1146, 406), r1: 19, r2: 19, lab: "β", ldx: 0, ldy: 14)
  decay((1146, 351), (1146, 406), r1: 19, r2: 19, lab: "α", ldx: 14, ldy: 0)
})
