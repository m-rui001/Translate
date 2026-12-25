// =====================================================================
// 图 ch15_fig01 —— 四种船舶 SAR 切片、最小外接矩形（MBR）与真实尺寸对比
// 原图 924×723：4 行（货船/油轮/Tug/渔船）× 3 列（SAR 图 / 标注最小外接矩形 /
// 地面尺寸），各格标 a~l
// 注：SAR 芯片以暗底亮斑示意近似
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 723
#let wcm = 13.5
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let dark = rgb("#141414")
#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)

// 船舶 SAR 芯片：size s，角度 ang（度），双亮斑
#let ship-chip(x0, y0, s, ang, seed) = {
  rect(x0, y0, x0 + s, y0 + s, fill: dark, stroke: 0.6pt)
  // 灰度噪声
  for i in range(18) {
    for j in range(18) {
      let r = rnd((i * 37 + j * 91 + seed * 13) * 7)
      let g = 0.06 + calc.rem(r, 100) / 100 * 0.10
      rect(x0 + i * s / 18, y0 + j * s / 18, x0 + (i + 1) * s / 18 + 0.5, y0 + (j + 1) * s / 18 + 0.5, fill: rgb(g * 100%, g * 100%, g * 100%), stroke: none)
    }
  }
  // 亮斑（沿船轴角度）
  let cx = x0 + s / 2; let cy = y0 + s / 2
  let dx = calc.cos(ang) * s * 0.16
  let dy = calc.sin(ang) * s * 0.16
  ell(cx - dx, cy - dy, s * 0.085, s * 0.06, fill: rgb("#f0f0f0"), stroke: none)
  ell(cx + dx, cy + dy, s * 0.085, s * 0.06, fill: rgb("#f0f0f0"), stroke: none)
  ell(cx, cy, s * 0.06, s * 0.05, fill: rgb("#d0d0d0"), stroke: none)
}

// 标签框：左半 MBR 示意（红框），右半文字
#let 标签-box(x0, y0, s, ang, length, width, 角度-txt, lw, lh, seed) = {
  let bw = s + 4
  rect(x0, y0, x0 + 2 * bw + 78, y0 + s, fill: white, stroke: 0.8pt)
  // 左半：暗底 + 红框 MBR
  rect(x0, y0, x0 + bw, y0 + s, fill: dark, stroke: 0.5pt)
  let cx = x0 + bw / 2; let cy = y0 + s / 2
  // 旋转红框（用旋转向量近似画平行四边形）
  let halfL = bw * 0.26 / 1
  let halfW = bw * 0.12
  let ux = (calc.cos(ang), calc.sin(ang))
  let uy = (-calc.sin(ang), calc.cos(ang))
  let p1 = (cx - ux.at(0) * halfL - uy.at(0) * halfW, cy - ux.at(1) * halfL - uy.at(1) * halfW)
  let p2 = (cx + ux.at(0) * halfL - uy.at(0) * halfW, cy + ux.at(1) * halfL - uy.at(1) * halfW)
  let p3 = (cx + ux.at(0) * halfL + uy.at(0) * halfW, cy + ux.at(1) * halfL + uy.at(1) * halfW)
  let p4 = (cx - ux.at(0) * halfL + uy.at(0) * halfW, cy - ux.at(1) * halfL + uy.at(1) * halfW)
  poly((p1, p2, p3, p4), fill: none, stroke: (paint: rgb("#d02020"), thickness: 1.6pt))
  // 右半文字：长度/宽度/Angle
  let tx = x0 + bw + 8
  txt(tx, y0 + s * 0.26, [长度: #length], size: 8pt, anchor: "west")
  txt(tx, y0 + s * 0.52, [宽度: #width], size: 8pt, anchor: "west")
  txt(tx, y0 + s * 0.78, [Angle: #角度-txt], size: 8pt, anchor: "west")
}

// 真实尺寸框
#let ground-box(x0, y0, s, length, width) = {
  rect(x0, y0, x0 + s + 78, y0 + s, fill: white, stroke: 0.8pt)
  txt(x0 + (s + 78) / 2, y0 + s * 0.36, [长度: #length], size: 8pt)
  txt(x0 + (s + 78) / 2, y0 + s * 0.66, [宽度: #width], size: 8pt)
}

// 灰色粗箭头
#let garr(a, b) = {
  arr(a, b, stroke: 5pt, fill: rgb("#909090"), scale: 0.9)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列标题
  txt(84, 18, [SAR], size: 11pt, weight: "bold")
  txt(296, 18, [标注最小外接矩形], size: 11pt, weight: "bold")
  txt(300, 36, [最小外接矩形], size: 9pt, weight: "bold")
  txt(786, 18, [地面尺寸], size: 11pt, weight: "bold")

  let s = 88
  let rows = (
    ("货船", 0deg, "240 m", "110 m", "0 °", "190 m", "32 m", "a", "b", "c", 1),
    ("油轮", 154deg, "160 m", "70 m", "154 °", "114 m", "17 m", "d", "e", "f", 2),
    ("拖船", 15deg, "100 m", "60 m", "15 °", "69 m", "14 m", "g", "h", "i", 3),
    ("渔船", 3deg, "180 m", "70 m", "3 °", "147 m", "21 m", "j", "k", "l", 4),
  )
  let y0 = 60
  let dy = 164
  for i in range(4) {
    let r = rows.at(i)
    let y = y0 + i * dy
    txt(28, y + s / 2, r.at(0), size: 11pt, weight: "bold")
    // 列1：SAR 芯片
    ship-chip(40, y, s, r.at(1), r.at(10))
    txt(84, y + s + 14, r.at(7), size: 11pt)
    // 箭头 1
    garr((156, y + s / 2), (208, y + s / 2))
    // 列2：标注最小外接矩形
    标签-box(214, y, s, r.at(1), r.at(2), r.at(3), r.at(4), r.at(2), r.at(3), r.at(10))
    txt(300, y + s + 14, r.at(8), size: 11pt)
    // 箭头 2
    garr((520, y + s / 2), (574, y + s / 2))
    // 列3：地面尺寸
    ground-box(580, y, s, r.at(5), r.at(6))
    txt(700, y + s + 14, r.at(9), size: 11pt)
  }
  // MBR 黄色指示箭头（指向第一行标签框）
  arr((298, 28), (274, 76), stroke: 2pt, fill: rgb("#f0c000"), scale: 0.7)
})
