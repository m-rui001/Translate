// 图 1.11 —— 概率模型、参数、观测数据与概率计算的图式关系（原图 946×848，透明底）
// 红色 F_θ（分布）经棕色弯箭头指向绿色 χ（数据）；绿色 χ 经青色弯箭头指向黑色 P(x|θ)。
#import "/figures/_vec_common.typ": *
#let W = 946
#let H = 848
#let u = 9.5 / W

// 实心弯箭头：沿贝塞尔曲线采样并在末端加三角箭头
#let curved-arrow(P, p0, p1, p2, p3, c, sw: 8pt, hs: 34, wid: 0.5) = {
  let pts = bezpts(p0, p1, p2, p3, n: 30)
  ln(P, pts, paint: c, sw: sw)
  let b = pts.at(pts.len() - 1)
  let a = pts.at(pts.len() - 4)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  head(P, b.at(0) + ux * 6, b.at(1) + uy * 6, ux, uy, size: hs, paint: c)
}

#fig(W, H, u, P => {
  let red = rgb("#E8231F")
  let green = rgb("#17A34A")
  let brown = rgb("#A97B47")
  let cyan = rgb("#00A6E0")
  let ink = rgb("#111111")
  // 红色 F
  draw.content(P(585, 165), anchor: "center", text(size: 66pt, fill: red, style: "italic", weight: "bold", font: ("Times New Roman", "Noto Serif SC"), "F"))
  // 黑色下标 θ
  draw.content(P(625, 240), anchor: "center", text(size: 34pt, fill: ink, font: ("Times New Roman", "Noto Serif SC"), "θ"))
  // 绿色 χ
  draw.content(P(150, 350), anchor: "center", text(size: 54pt, fill: green, style: "italic", weight: "bold", font: ("Times New Roman", "Noto Serif SC"), "χ"))
  // 黑色 P(x|θ)
  draw.content(P(560, 666), anchor: "center", text(size: 52pt, fill: ink, style: "italic", weight: "bold", font: ("Times New Roman", "Noto Serif SC"), "P(x|θ)"))
  // 棕色弯箭头：F_θ → χ
  curved-arrow(P, (440, 160), (330, 160), (235, 185), (196, 272), brown, sw: 7pt, hs: 36)
  // 青色弯箭头：χ → P(x|θ)（开口大箭头，用粗弧 + 两翼）
  let arc = bezpts((32, 300), (0, 420), (40, 540), (160, 590), n: 30)
  ln(P, arc, paint: cyan, sw: 10pt)
  // 箭头翼（原图为粗手绘箭头）
  ln(P, ((118, 616), (172, 592), (152, 528)), paint: cyan, sw: 7pt)
}, size: 9pt)
