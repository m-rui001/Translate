// =====================================================================
// 图 Sampling_and_Reconstruction__checkerboard-1spp-nojitter —— 棋盘格远景采样重建对比（单样本无抖动采样：棋盘边缘锯齿与横向条纹状走样）
// 原图：figures/Sampling_and_Reconstruction__checkerboard-1spp-nojitter.png（1200×219 px）
// 语义：透视棋盘格地面（白底黑色格块，向顶部灭点收敛）；规则无抖动采样产生的横向走样条纹与阶梯锯齿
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


  // ---------- 无抖动走样：上部横向黑白短条与阶梯边 ----------
  for i in range(90) {
    let y = rnd(i * 5 + 2) * 96
    let x0 = rnd(i * 5 + 3) * 1050
    let w = 50 + rnd(i * 5 + 4) * 320
    let col = if rnd(i * 5 + 5) > 0.5 { ink } else { white }
    draw.rect(P(x0, y), P(x0 + w, y + 2.2), fill: col, stroke: none)
  }
  // 走样造成的水平细线与阶梯错位
  for i in range(40) {
    let y = rnd(i * 9 + 4) * 110
    draw.line(P(0, y), P(W, y), stroke: (paint: if calc.rem(i, 2) == 0 { ink } else { white }, thickness: 1.1pt))
  }
  // 上部行列错位形成的“撕裂”阶梯块
  for i in range(70) {
    let x = rnd(i * 11 + 6) * W
    let y = rnd(i * 11 + 7) * 105
    let w = 18 + rnd(i * 11 + 8) * 60
    let col = if rnd(i * 11 + 9) > 0.5 { ink } else { white }
    draw.rect(P(x, y), P(x + w, y + 4), fill: col, stroke: none)
  }
})
