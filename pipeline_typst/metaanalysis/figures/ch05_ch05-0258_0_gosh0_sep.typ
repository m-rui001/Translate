// ============================================================
// 图 5.5 GOSH 图：不同研究子集的效应量分布
// 原图：ch05_ch05-0258_0_gosh0_sep.png（1060×982）
// 主面板为效应量–I² 半透明点云；上方/右侧为边缘直方图与密度曲线。
// 点云由确定性伪随机序列生成，保留原图的扇形聚束形状。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 1060
#let H = 982
#let k = kit(W, H, wcm: 10.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot
#let rect = k.rect

#set page(width: 10.0cm, height: 10.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))
#let gauss4(i, s) = rnd(i, s) + rnd(i + 17, s + 3) + rnd(i + 41, s + 7) + rnd(i + 73, s + 11) - 2

// 主面板映射：x 数据 → 像素；y=I² → 像素
#let px(x) = 175 + x * 280
#let py(i2) = 792 - i2 / 100 * 467

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 主面板点云 ----------
  let cloudc = rgb(0, 0, 0, 7%)
  for i in range(0, 1600) {
    let y = 100 * calc.pow(rnd(i + 1, 1), 0.85)
    let xc = 0.50 + 0.0008 * y + 0.000012 * y * y
    let sp = 0.03 + 0.0008 * y + 0.00001 * y * y
    let x = xc + sp * gauss4(i + 1, 2)
    if x > 0.15 and x < 1.55 {
      dot(px(x), py(y), 3.2, fill: cloudc)
    }
  }
  // 底部 y=0 处的密集横带
  for i in range(0, 260) {
    let x = 0.42 + 0.33 * rnd(i + 7, 4)
    dot(px(x), py(0.6), 2.6, fill: rgb(0, 0, 0, 12%))
  }

  // ---------- 主面板坐标轴 ----------
  ln((190, 325), (190, 792), stroke: st(ink, 0.9pt))
  ln((190, 792), (700, 792), stroke: st(ink, 0.9pt))
  for (y, lab) in ((792, "0"), (699, "20"), (606, "40"), (512, "60"), (419, "80"), (325, "100")) {
    ln((178, y), (190, y), stroke: st(ink, 0.8pt))
    txt(165, y, lab, size: 10pt, angle: -90deg)
  }
  for (x, lab) in ((315, "0.5"), (455, "1.0"), (595, "1.5")) {
    ln((x, 792), (x, 804), stroke: st(ink, 0.8pt))
    txt(x, 820, lab, size: 10pt)
  }
  txt(70, 560, [$I^2$], size: 12pt, angle: -90deg)
  txt(445, 880, [Overall Estimate], size: 12pt)

  // ---------- 顶部边缘分布 ----------
  // 基线 y=283
  ln((198, 283), (690, 283), stroke: st(ink, 0.9pt))
  // 直方柱（中心 0.58，sd 0.10，峰值 240px）
  for i in range(8) {
    let xa = 0.40 + i * 0.055
    let xc = xa + 0.0275
    let h = 240 * calc.exp(-((xc - 0.58) * (xc - 0.58)) / (2 * 0.10 * 0.10))
    if h > 6 {
      draw.rect(P(px(xa) + 1, 283 - h), P(px(xa + 0.055) - 1, 283),
        fill: rgb("#808080"), stroke: none)
    }
  }
  // 平滑密度曲线
  let ctop = range(0, 200).map(i => {
    let x = 0.16 + i * 1.5 / 199
    let d = calc.exp(-((x - 0.58) * (x - 0.58)) / (2 * 0.075 * 0.075))
    (px(x), 283 - 262 * d)
  })
  draw.line(..ctop.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.3pt))

  // ---------- 右侧边缘分布 ----------
  // 基线 x=748（竖直）
  ln((748, 325), (748, 792), stroke: st(ink, 0.9pt))
  // 横向直方柱
  for i in range(15) {
    let i2 = i * 6.4
    let x0 = 748
    let x1 = 748 + 205 * calc.exp(-((i2 - 74) * (i2 - 74)) / (2 * 20 * 20)) * (1 + 0.04 * calc.sin(i * 2.1))
    if x1 > 754 {
      draw.rect(P(x0, py(i2 + 5.8)), P(x1, py(i2 + 0.6)), fill: rgb("#808080"), stroke: none)
    }
  }
  // 密度曲线（向右凸出）
  let cright = range(0, 160).map(i => {
    let i2 = i * 100 / 159
    let d = calc.exp(-((i2 - 78) * (i2 - 78)) / (2 * 14 * 14)) + 0.1 * calc.exp(-((i2 - 0) * (i2 - 0)) / (2 * 3 * 3)) + 0.12 * calc.exp(-((i2 - 8) * (i2 - 8)) / (2 * 7 * 7))
    (748 + 250 * d, py(i2))
  })
  draw.line(..cright.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.3pt))
})
