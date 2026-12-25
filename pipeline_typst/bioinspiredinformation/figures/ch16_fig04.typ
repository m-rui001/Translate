// =====================================================================
//  图 ch16_fig04 —— 反应–扩散系统的时空斑图（浓度 a 的时空热图）
//  (a) 定常斑图：较窄的竖向条带/波纹（t 0–3000，z 0–2.5）；
//  (b) 非定常斑图：六角/斑点状非均匀斑图（t 0–1000，z 0–2.5）
//  色标 a 从 0（深蓝）到 1（黄）；参数分别为 (α,β)=(0.02951,0.058) 与 (0.02,0.047)
//  原图：figures/ch16_fig04.png（685×232）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 232, wcm: 14.0)
#let (P, rect, circle, txt, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.u)
#set page(width: 14.0cm, height: 232 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

// 颜色映射：v∈[0,1] 深蓝 -> 青 -> 绿 -> 黄
#let colmap(v) = {
  let vv = calc.min(1, calc.max(0, v))
  let r = calc.round(30 + 225 * vv * vv)
  let g = calc.round(60 + 190 * vv)
  let b = calc.round(150 - 110 * vv * vv)
  rgb(int(r), int(g), int(b))
}

// 画热图：nx×ny 网格，f(t,z) 给出值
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

// 色标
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
  draw.rect(P(0, 0), P(685, 232), fill: white, stroke: none)

  // ================= (a) 定常斑图 =================
  let ax0 = 46
  let ay0 = 30
  let aw = 210
  let ah = 140
  heatmap(ax0, ay0, aw, ah, 84, 40, (t, z) => {
    // 竖向条带（随 z 周期） + 轻微时空漂移
    0.5 + 0.42 * calc.sin(z * 6.283 * 4 + 0.4 * calc.sin(t * 8))
  })
  // 坐标轴刻度
  for (t, lab) in ((0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2]), (2.5, [2.5])) {
    let x = ax0 + t / 2.5 * aw
    txt(x, ay0 + ah + 10, lab, size: 6pt)
  }
  for (t, lab) in ((0, [0]), (1000, [1000]), (2000, [2000]), (3000, [3000])) {
    let y = ay0 + ah - t / 3000 * ah
    txt(ax0 - 4, y, lab, size: 6pt, anchor: "east")
  }
  txt(ax0 + aw / 2, ay0 - 10, [z], size: 7pt)
  txt(ax0 - 26, ay0 + ah / 2, [t], size: 7pt, angle: 90deg)
  colorbar(ax0 + aw + 14, ay0 + 14, ah - 28, [a])
  txt(ax0 + aw / 2, 210, [浓度 a 的稳态图样], size: 7pt)
  txt(ax0 + aw / 2, 222, [α = 0.02951，β = 0.058。], size: 7pt)

  // ================= (b) 非定常斑图 =================
  let bx0 = 390
  let by0 = 30
  let bw = 210
  let bh = 140
  heatmap(bx0, by0, bw, bh, 84, 40, (t, z) => {
    // 六角/斑点状：2D 正弦叠加，随时间轻微变化
    let a = calc.sin(z * 6.283 * 3 + 1.2 * calc.sin(t * 7))
    let b = calc.sin(z * 6.283 * 3 * 2.0 + 1.7 * calc.cos(t * 5))
    let c = calc.sin(z * 6.283 * 5 + t * 3)
    0.5 + 0.20 * a + 0.16 * b + 0.10 * c
  })
  for (t, lab) in ((0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2]), (2.5, [2.5])) {
    let x = bx0 + t / 2.5 * bw
    txt(x, by0 + bh + 10, lab, size: 6pt)
  }
  for (t, lab) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (800, [800]), (1000, [1000])) {
    let y = by0 + bh - t / 1000 * bh
    txt(bx0 - 4, y, lab, size: 6pt, anchor: "east")
  }
  txt(bx0 + bw / 2, by0 - 10, [z], size: 7pt)
  txt(bx0 - 26, by0 + bh / 2, [t], size: 7pt, angle: 90deg)
  colorbar(bx0 + bw + 14, by0 + 14, bh - 28, [a])
  txt(bx0 + bw / 2, 210, [浓度 a 的非稳态图样], size: 7pt)
  txt(bx0 + bw / 2, 222, [α = 0.02，β = 0.047。], size: 7pt)
})