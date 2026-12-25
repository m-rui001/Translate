// =====================================================================
// 图 Sampling_and_Reconstruction__checkerboard-4spp-jitter —— 棋盘格远景采样重建对比（4 样本抖动采样：噪点变细变淡（多点平均），棋盘格更可辨）
// 原图：figures/Sampling_and_Reconstruction__checkerboard-4spp-jitter.png（1200×219 px）
// 语义：透视棋盘格地面（白底黑色格块，向顶部灭点收敛）；上部为较淡的细密噪点（4 spp 抖动平均），棋盘格可辨
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 219
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
// 确定性伪随机数（0..1）
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 78.233) * 43758.5453
  v - calc.floor(v)
}
// 透视棋盘：行边界（自下而上递减）与列比例
#let rows = (219, 158, 113, 81, 58, 42, 30, 22, 16, 11, 7, 4, 1, 0)
#let vpx = 600
#let vpy = -30
// 某行某列在 y 处的 x 坐标
#let gx(j, y, odd) = vpx + (j + odd) * 0.68 * (y - vpy)
// 裁剪到页面范围，避免画布包围盒被页外图形撑大而整体偏移
#let clx(x) = calc.min(W, calc.max(0, x))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 透视棋盘格 ----------
  for ri in range(rows.len() - 1) {
    let y0 = rows.at(ri + 1)   // 上边界（小 y）
    let y1 = rows.at(ri)       // 下边界（大 y）
    let odd = calc.rem(ri, 2)
    for j in range(-22, 23) {
      // 棋盘黑格：行奇偶决定列偏移，仅画一半格子
      if calc.rem(j + 100, 2) == 0 {
        let xa0 = clx(gx(j, y0, odd))
        let xb0 = clx(gx(j + 1, y0, odd))
        let xa1 = clx(gx(j, y1, odd))
        let xb1 = clx(gx(j + 1, y1, odd))
        if xb0 > xa0 or xb1 > xa1 {
          let a = (xa0, y0)
          let b = (xb0, y0)
          let c = (xb1, y1)
          let d = (xa1, y1)
          draw.line(..(a, b, c, d).map(p => P(p.at(0), p.at(1))), close: true, fill: ink, stroke: none)
        }
      }
    }
  }
  // 白色格子的细灰边（使上部轮廓更清晰，模拟原图细线）
  for ri in range(0, 6) {
    let y1 = rows.at(ri)
    draw.line(P(0, y1), P(W, y1), stroke: (paint: rgb("#c8c8c8"), thickness: 0.5pt))
  }


  // ---------- 4 spp 抖动：较淡较细的噪点 ----------
  for i in range(1600) {
    let x = rnd(i * 3 + 1) * W
    let y = rnd(i * 3 + 2) * 112
    let w = 2 + rnd(i * 3 + 5) * 3
    let pick = rnd(i * 3 + 4)
    let col = if pick > 0.62 { ink } else if pick > 0.30 { rgb("#b0b0b0") } else { white }
    draw.rect(P(x, y), P(x + w, y + 2 + rnd(i + 17) * 2), fill: col, stroke: none)
  }
  // 上部整体轻微灰雾（平均效应）
  draw.rect(P(0, 0), P(W, 80), fill: rgb("#c8c8c8").transparentize(55%), stroke: none)
  // 中下部轻微残留噪点
  for i in range(120) {
    let x = rnd(i * 7 + 3) * W
    let y = 112 + rnd(i * 7 + 4) * 60
    let w = 2 + rnd(i * 7 + 5) * 3
    let col = if rnd(i * 7 + 6) > 0.5 { ink } else { white }
    draw.rect(P(x, y), P(x + w, y + 2), fill: col, stroke: none)
  }
})
