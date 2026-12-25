// 图 5.2 方波的傅里叶分析（最高到 7 次谐波）
// 原图 675x371 像素；坐标沿用原图像素，y 向下。
#import "./_kit.typ": *
#fig(675, 371, 12.0, u => {
  // 坐标轴（原点在左下方）
  let ox = 75.0
  let oy = 272.0
  let axis-x = 590.0
  let axis-y = 60.0
  // 水平网格与 y 轴刻度（-0.8 ~ 1.2，步长 0.2）
  let vals = (-0.8, -0.6, -0.4, -0.2, 0.0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2)
  let ypix(v) = oy - (v + 0.8) / 2.0 * 214.0
  for v in vals {
    let y = ypix(v)
    if v == 0.0 {
      ln(u, (ox - 4, y), (axis-x, y), stroke: 0.9pt + ink)
    } else {
      ln(u, (ox - 4, y), (ox, y), stroke: 0.6pt + ink)
      ln(u, (ox, y), (axis-x, y), stroke: 0.35pt + rgb("#e2e2e2"))
    }
    txt(u, ox - 10, y, str(v), size: 6pt, anchor: "right")
  }
  txt(u, ox - 10, ypix(-0.8) + 12, "-0.8", size: 6.5pt, anchor: "right")
  // 轴与轴标题
  arr(u, (ox, oy + 12), (ox, axis-y), t: 0.8pt)
  arr(u, (ox, oy), (axis-x + 8, oy), t: 0.8pt)
  txt(u, 100, 55, "幅度[V]", size: 7.5pt, anchor: "left")
  txt(u, axis-x + 12, oy + 16, "时间[秒]", size: 8pt, anchor: "right")
  txt(u, ox - 30, 75, "1.2", size: 6.5pt)

  // 各次谐波与合成波（用周期函数采样，周期约 210px）
  let period = 262.0
  let x0 = 96.0
  let t(x) = (x - x0) / period
  // 方波（合成波）：占空比约 50%，带 7 次谐波纹波
  let smp = range(0, 90).map(i => {
    let x = x0 + i * 5.9
    let ph = calc.rem(t(x), 1.0)
    let s = 0.0
    for n in (1, 3, 5, 7) {
      s += 4.0 / (n * calc.pi) * calc.sin(2 * calc.pi * n * (ph - 0.05))
    }
    (x, s * 0.74)
  })
  // 黑色基线 n=0 DC
  ln(u, (ox, ypix(0.52)), (axis-x, ypix(0.52)), stroke: 1.2pt + rgb("#222222"))
  // 叠加各谐波：先画小谐波，再画 1 次与合成总波
  curve(u, smp.map(p => (p.at(0), ypix(p.at(1)))), stroke: 1.2pt + rgb("#1f6fb2"))
  let harmonic(n, amp, col) = {
    let pts = range(0, 90).map(i => {
      let x = x0 + i * 5.9
      let ph = calc.rem(t(x), 1.0)
      (x, ypix(amp * calc.sin(2 * calc.pi * n * (ph - 0.05))))
    })
    curve(u, pts, stroke: 1.0pt + col)
  }
  harmonic(1, 0.62, rgb("#d97706"))
  harmonic(3, 0.21, rgb("#8a8a8a"))
  harmonic(5, 0.14, rgb("#d9b20b"))
  harmonic(7, 0.11, rgb("#4f9a3d"))

  // 图例
  let lx = 330.0
  let ly = 52.0
  let items = (
    (rgb("#222222"), "n=0（直流）"),
    (rgb("#d97706"), "n=1（第一个谐波）"),
    (rgb("#8a8a8a"), "n=3（三次谐波）"),
    (rgb("#d9b20b"), "n=5（第五次谐波）"),
    (rgb("#4f9a3d"), "n=7（第七次谐波）"),
    (rgb("#1f6fb2"), "谐波总数"),
  )
  for (i, it) in items.enumerate() {
    let y = ly + i * 30
    ln(u, (lx, y), (lx + 26, y), stroke: 1.4pt + it.at(0))
    txt(u, lx + 30, y, it.at(1), size: 6.4pt, anchor: "left")
  }
})
