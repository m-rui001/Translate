// 图 5.7 有振铃信号（蓝色）与无振铃信号（灰色）的仿真数据
// (a) 时域；(b) 频域
#import "./_kit.typ": *
#fig(651, 318, 12.0, u => {
  let bcol = rgb("#1f6fb2")
  let gcol = rgb("#7a7a7a")
  // ---------- (a) 时域 ----------
  let ax = 58.0
  let ay = 128.0
  let xr = 300.0
  let yt = 28.0
  arr(u, (ax, ay), (xr, ay), t: 0.6pt)
  arr(u, (ax, ay), (ax, yt), t: 0.6pt)
  txt(u, ax, 18, "6.0V", size: 6pt)
  txt(u, ax, 96, "1.2V", size: 6pt)
  txt(u, ax, 118, "0.0V", size: 6pt)
  txt(u, 104, 16, "V(3.3v-100khz-振铃)", size: 6.5pt, fill: bcol)
  txt(u, 104, 27, "V(3.3v-100khz-诺林)", size: 6.5pt, fill: gcol)
  // 网格
  for i in range(0, 6) {
    let x = ax + i * 48
    ln(u, (x, yt), (x, ay), stroke: 0.3pt + rgb("#dfdfdf"), dash: (2pt, 2pt))
    txt(u, x, ay + 12, (("0纳秒", "140纳秒", "280纳秒", "420纳秒", "560纳秒", "700纳秒")).at(i), size: 5.8pt)
  }
  for i in range(0, 7) {
    let y = ay - i * 15
    ln(u, (ax, y), (xr, y), stroke: 0.3pt + rgb("#dfdfdf"), dash: (2pt, 2pt))
  }
  // 振铃波形（蓝色）与无振铃波形（灰色）
  let ring = range(0, 100).map(i => {
    let t = i / 99.0
    let x = ax + t * (xr - ax - 6)
    let env = 2.1 - 1.45 * t
    let y = 60 + (6 - t * 5) * calc.sin(t * 2 * calc.pi * 16) * env / 2.1
    (x, y)
  })
  curve(u, ring, stroke: 0.5pt + bcol)
  // 灰色无振铃梯形成分（高频整体包络）
  let nor = range(0, 100).map(i => {
    let t = i / 99.0
    let x = ax + t * (xr - ax - 6)
    let y = 60 + (2.2 - 1.2 * t) * calc.sin(t * 2 * calc.pi * 16) * (if t < 0.55 { 1.0 } else { (1 - t) / 0.45 })
    (x, y)
  })
  curve(u, nor, stroke: 0.5pt + gcol)

  // ---------- (b) 频域 ----------
  let bx = 420.0
  let by = 128.0
  let br = 620.0
  arr(u, (bx, by), (br, by), t: 0.6pt)
  arr(u, (bx, by), (bx, yt), t: 0.6pt)
  txt(u, bx, 18, "20分贝", size: 6pt)
  txt(u, bx, 96, "-100分贝", size: 6pt)
  txt(u, bx, 118, "-180分贝", size: 5.6pt)
  txt(u, bx + 68, 16, "V(3.3v-100khz-振铃)", size: 6.5pt, fill: bcol)
  txt(u, bx + 68, 27, "V(3.3v-100khz-诺林)", size: 6.5pt, fill: gcol)
  for (i, lab) in ((0, "1兆赫兹"), (1, "10兆赫兹"), (2, "100兆赫兹")) {
    let x = bx + 45 + i * 58
    ln(u, (x, yt + 4), (x, by), stroke: 0.3pt + rgb("#dfdfdf"), dash: (2pt, 2pt))
    txt(u, x, by + 12, lab, size: 5.8pt)
  }
  for i in range(0, 7) {
    let y = ay - i * 15
    ln(u, (bx, y), (br, y), stroke: 0.3pt + rgb("#dfdfdf"), dash: (2pt, 2pt))
  }
  // 频谱包络（高频滚降）
  let env = (
    (bx + 8, 32), (bx + 30, 36), (bx + 70, 38), (bx + 110, 44), (bx + 140, 48),
    (bx + 165, 46), (bx + 185, 58), (bx + 196, 86), (bx + 202, 112),
  )
  curve(u, env, stroke: 0.7pt + bcol)
  // 灰色频谱填充区
  let gpts = ((bx + 8, 36), (bx + 40, 52), (bx + 70, 62), (bx + 100, 60), (bx + 130, 70), (bx + 160, 80), (bx + 180, 100), (bx + 190, 118))
  curve(u, gpts, stroke: 0.6pt + gcol)
  // 竖直谱线纹理
  for i in range(0, 80) {
    let x = bx + 10 + i * 2.1
    let t = i / 79.0
    let top = 36 + t * 60 + 6 * calc.sin(i * 1.7)
    ln(u, (x, 120), (x, top), stroke: 0.25pt + rgb("#bdbdbd"))
    if i > 12 and i < 55 {
      ln(u, (x, 34 + t * 45), (x, 118), stroke: 0.25pt + rgb("#7f9fc0"))
    }
  }
})
