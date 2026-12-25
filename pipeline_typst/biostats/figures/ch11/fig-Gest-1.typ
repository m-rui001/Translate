#import "../_vec_common.typ": *
// G 函数估计对比：Gkm、Gbord、Ghan 与泊松理论曲线 Gpois
#fig(680, 680, 10 / 680, P => {
  draw.rect(P(0, 0), P(680, 680), fill: white, stroke: none)
  draw.rect(P(110, 130), P(510, 560), fill: white, stroke: (paint: black, thickness: 1.2pt))
  // 坐标轴刻度
  for (x, s) in ((130, [0]), (200, [2]), (270, [4]), (340, [6]), (410, [8]), (480, [10])) {
    draw.line(P(x, 560), P(x, 570), stroke: (paint: black, thickness: 1pt))
    t(P, x, 590, s, size: 10pt, anchor: "center")
  }
  for (y, s) in ((555, [0.0]), (430, [0.1]), (305, [0.2]), (180, [0.3])) {
    draw.line(P(100, y), P(110, y), stroke: (paint: black, thickness: 1pt))
    t(P, 92, y, s, size: 9pt, anchor: "end", rot: -90deg)
  }
  t(P, 310, 655, [r], size: 12pt, anchor: "center", style: "italic")
  t(P, 30, 345, [G(r)], size: 12pt, anchor: "center", rot: -90deg)
  t(P, 300, 45, [gln], size: 15pt, anchor: "center")
  // 理论曲线 Gpois（紫色光滑）
  let pois = ()
  for k in range(41) {
    let q = k / 40
    let x = 135 + 345 * q
    let y = 555 - 345 * q * q * 0.86
    pois.push(P(x, y))
  }
  draw.line(..pois, stroke: (paint: rgb("#9a6ab5"), thickness: 1.3pt))
  // Gkm（红色阶梯，几乎与理论重合）
  let km = ()
  for k in range(40) {
    let q = k / 39
    let x = 135 + 345 * q
    let y = 555 - 345 * q * q * 0.86 - 3
    km.push(P(x, y))
  }
  draw.line(..km, stroke: (paint: rgb("#d95f5f"), thickness: 1.6pt))
  // Gbord（蓝色）
  let bord = ()
  for k in range(30) {
    let q = k / 29
    let x = 135 + 345 * q
    let y = 555 - 330 * q * q * 0.86 - 8 * calc.sin(q * 9)
    bord.push(P(x, y))
  }
  draw.line(..bord, stroke: (paint: rgb("#5a8fd0"), thickness: 1.3pt))
  // Ghan（绿色阶梯）
  let han = ()
  for k in range(30) {
    let q = k / 29
    let x = 135 + 345 * q
    let y = 555 - 330 * q * q * 0.92 - 6
    han.push((x, y))
  }
  let stair = ()
  for (i, (x, y)) in han.enumerate() {
    stair.push(P(x, y))
    if i < han.len() - 1 { stair.push(P(han.at(i + 1).at(0), y)) }
  }
  draw.line(..stair, stroke: (paint: rgb("#3aa05a"), thickness: 1.3pt))
  // 图例
  draw.rect(P(140, 165), P(330, 320), fill: white, stroke: (paint: black, thickness: 1pt))
  draw.line(P(155, 190), P(195, 190), stroke: (paint: rgb("#d95f5f"), thickness: 1.6pt))
  t(P, 205, 196, text(size: 11pt, $hat(G)_("km")(r)$))
  draw.line(P(155, 225), P(195, 225), stroke: (paint: rgb("#5a8fd0"), thickness: 1.3pt))
  t(P, 205, 231, text(size: 11pt, $hat(G)_("bord")(r)$))
  draw.line(P(155, 260), P(195, 260), stroke: (paint: rgb("#3aa05a"), thickness: 1.3pt))
  t(P, 205, 266, text(size: 11pt, $hat(G)_("han")(r)$))
  draw.line(P(155, 295), P(195, 295), stroke: (paint: rgb("#9a6ab5"), thickness: 1.3pt))
  t(P, 205, 301, text(size: 11pt, $hat(G)_("pois")(r)$))
})
