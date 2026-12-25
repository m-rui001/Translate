// =====================================================================
//  图 ch16_fig05 —— 主–从（Master/Slave）系统的时空混沌与同步
//  (a) Master system：时空湍流状波纹（t 0–5000，z 0–2.5）；
//  (b) Slave system：与主系统趋于一致，但在局部有缺陷/扰动
//  色标 b 从 0（深蓝）到 1（黄）；原图：figures/ch16_fig05.png（685×291）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 291, wcm: 14.0)
#let (P, rect, txt, u) = (kit.P, kit.rect, kit.txt, kit.u)
#set page(width: 14.0cm, height: 291 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647

#let colmap(v) = {
  let vv = calc.min(1, calc.max(0, v))
  let r = calc.round(28 + 227 * vv * vv)
  let g = calc.round(45 + 200 * vv * vv)
  let b = calc.round(130 - 90 * vv)
  rgb(int(r), int(g), int(b))
}

#let heatmap(x0, y0, w, h, nx, ny, f) = {
  for i in range(nx) {
    for j in range(ny) {
      let t = (i + 0.5) / nx
      let z = (j + 0.5) / ny
      let c = colmap(f(t, z))
      let xa = x0 + i * w / nx
      let ya = y0 + (ny - 1 - j) * h / ny
      draw.rect(P(xa, ya), P(xa + w / nx + 0.4, ya + h / ny + 0.4), fill: c, stroke: none)
    }
  }
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: none, stroke: st(rgb("#333333"), 0.7pt))
}

#let colorbar(x, y, h, lab) = {
  for i in range(30) {
    draw.rect(P(x, y + h - (i + 1) * h / 30), P(x + 10, y + h - i * h / 30), fill: colmap(i / 29), stroke: none)
  }
  draw.rect(P(x, y), P(x + 10, y + h), fill: none, stroke: st(ink, 0.6pt))
  txt(x - 3, y, [1], size: 6pt, anchor: "east")
  txt(x - 3, y + h / 2, [0.5], size: 6pt, anchor: "east")
  txt(x - 3, y + h, [0], size: 6pt, anchor: "east")
  txt(x + 14, y + h / 2, lab, size: 7pt, anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(685, 291), fill: white, stroke: none)

  // ================= (a) Master =================
  let ax0 = 46
  let ay0 = 26
  let aw = 210
  let ah = 150
  heatmap(ax0, ay0, aw, ah, 84, 44, (t, z) => {
    // 混沌波纹：多频正弦叠加，呈条纹状细节
    let p = calc.sin(z * 6.283 * 5 + 2.2 * calc.sin(t * 12 + z * 8)) + 0.6 * calc.sin(z * 6.283 * 9 + t * 28)
    0.42 + 0.26 * p + 0.10 * (rf(int(t * 1000 + z * 3000)) - 0.5)
  })
  for (t, lab) in ((0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2]), (2.5, [2.5])) {
    let x = ax0 + t / 2.5 * aw
    txt(x, ay0 + ah + 10, lab, size: 6pt)
  }
  for (t, lab) in ((0, [0]), (1000, [1000]), (2000, [2000]), (3000, [3000]), (4000, [4000]), (5000, [5000])) {
    let y = ay0 + ah - t / 5000 * ah
    txt(ax0 - 4, y, lab, size: 6pt, anchor: "east")
  }
  txt(ax0 + aw / 2, ay0 - 10, [z], size: 7pt)
  txt(ax0 - 26, ay0 + ah / 2, [t], size: 7pt, angle: 90deg)
  colorbar(ax0 + aw + 14, ay0 + 16, ah - 32, [b])
  txt(ax0 + aw / 2, 214, [主系统。], size: 8pt)

  // ================= (b) Slave =================
  let bx0 = 390
  let by0 = 26
  let bw = 210
  let bh = 150
  heatmap(bx0, by0, bw, bh, 84, 44, (t, z) => {
    // 大部分同步，局部出现亮点（缺陷）
    let base = 0.42 + 0.24 * (calc.sin(z * 6.283 * 5 + 2.2 * calc.sin(t * 12 + z * 8)) + 0.6 * calc.sin(z * 6.283 * 9 + t * 28)) / 1.6
    let defect = 0.42 * calc.exp(-(calc.pow(t - 0.62, 2) * 200 + calc.pow(z - 0.72, 2) * 260))
    base + defect
  })
  for (t, lab) in ((0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2]), (2.5, [2.5])) {
    let x = bx0 + t / 2.5 * bw
    txt(x, by0 + bh + 10, lab, size: 6pt)
  }
  for (t, lab) in ((0, [0]), (1000, [1000]), (2000, [2000]), (3000, [3000]), (4000, [4000]), (5000, [5000])) {
    let y = by0 + bh - t / 5000 * bh
    txt(bx0 - 4, y, lab, size: 6pt, anchor: "east")
  }
  txt(bx0 + bw / 2, by0 - 10, [z], size: 7pt)
  txt(bx0 - 26, by0 + bh / 2, [t], size: 7pt, angle: 90deg)
  colorbar(bx0 + bw + 14, by0 + 16, bh - 32, [b])
  txt(bx0 + bw / 2, 214, [从系统。], size: 8pt)
})