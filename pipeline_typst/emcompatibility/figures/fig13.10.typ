// 图 13.10 线阵等间距小孔数量 n 对屏蔽效能相对降低量的影响
#import "./_kit.typ": *
#fig(430, 223, 10.0, u => {
  let ox = 72.0
  let oy = 182.0
  let x1 = 414.0
  let y1 = 24.0
  // y: 0..-25 dB（向下），x: 0..120
  let xp(n) = ox + n / 120.0 * (x1 - ox)
  let yp(v) = oy + (-v) / 25.0 * (oy - y1)
  for i in range(0, 13) {
    let x = xp(i * 10)
    ln(u, (x, y1), (x, oy), stroke: 0.35pt + rgb("#cfcfcf"))
    txt(u, x, oy + 12, str(i * 10), size: 5.8pt)
  }
  for i in range(0, 6) {
    let y = yp(-i * 5)
    ln(u, (ox, y), (x1, y), stroke: 0.35pt + rgb("#cfcfcf"))
    txt(u, ox - 6, y, str(-i * 5), size: 5.8pt, anchor: "right")
  }
  rect(u, ox, y1, x1, oy, stroke: 0.5pt + rgb("#aaaabb"))
  txt(u, 242, oy + 28, "等距、紧密间隔的孔径数量 $n$ 在线性阵列中", size: 7pt)
  txt(u, 14, 110, "与仅 1 个单孔径阵列相比，线性孔径阵列的 SE 相对降低 [dB]", size: 6.5pt, angle: 90deg)
  // 曲线：-10 log10(n)（n≥1）
  let pts = range(0, 100).map(i => {
    let n = 1 + i * 119.0 / 99.0
    (xp(n), yp(-10.0 * calc.log(n) / calc.log(10)))
  })
  curve(u, pts, stroke: 1.5pt + rgb("#1f4e9c"))
})
