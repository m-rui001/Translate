// ============================================================
// 图 5.7 GOSH 诊断图：离群研究识别（Study 3 / 4 / 16）
// 原图：ch05_ch05-0280_0_gosh2_col_sep.png（1060×364）
// 每个面板：灰色为全部子集点云，青色为含目标研究的子集；
// 上方与右侧为两组子集的边缘密度曲线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 1060
#let H = 364
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))
#let gauss4(i, s) = rnd(i, s) + rnd(i + 17, s + 3) + rnd(i + 41, s + 7) + rnd(i + 73, s + 11) - 2

#let teal = rgb("#4fc3c0")
#let panel(ox, study, sel) = {
  // 坐标映射：效应量 0.15..1.15 → ox+2..ox+220；I² 0..100 → 300..78
  let px(x) = ox + 2 + (x - 0.15) / 1.0 * 218
  let py(y) = 300 - y / 100 * 222
  txt(ox + 110, 14, [Study #study], size: 4.8pt)

  // ---- 全部子集（灰）与目标子集（青）散点 ----
  for i in range(0, 520) {
    let y = 100 * calc.pow(rnd(i + 1, 1), 0.85)
    let xc = 0.50 + 0.0008 * y + 0.000012 * y * y
    let sp = 0.03 + 0.0008 * y + 0.00001 * y * y
    let x = xc + sp * gauss4(i + 1, 2)
    let keep = sel(x, y)
    dot(px(x), py(y), 1.25, fill: if keep { teal } else { rgb("#c9c9c9") })
  }

  // ---- 散点坐标轴 ----
  ln((ox + 2, 70), (ox + 2, 302), stroke: st(ink, 0.45pt))
  ln((ox + 2, 302), (ox + 225, 302), stroke: st(ink, 0.45pt))
  for (x, lab) in ((0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) {
    ln((px(x), 302), (px(x), 306), stroke: st(ink, 0.4pt))
    txt(px(x), 314, lab, size: 4.2pt)
  }
  for (y, lab) in ((0, "0"), (25, "25"), (50, "50"), (75, "75")) {
    ln((ox - 2, py(y)), (ox + 2, py(y)), stroke: st(ink, 0.4pt))
    txt(ox - 4, py(y), lab, size: 4.2pt, anchor: "east")
  }
  txt(ox + 112, 335, [Effect Size], size: 4.8pt)
  txt(ox - 10, 190, [$I^2$], size: 4.8pt, angle: -90deg)

  // ---- 上方边缘密度（灰/青） ----
  let gtop = range(0, 120).map(i => {
    let x = 0.15 + i * 1.0 / 119
    let d = calc.exp(-((x - 0.58) * (x - 0.58)) / (2 * 0.13 * 0.13))
    let dt = calc.exp(-((x - (0.58 + (study - 8) * 0.008)) * (x - (0.58 + (study - 8) * 0.008))) / (2 * 0.16 * 0.16))
    (px(x), 68 - 55 * d, 68 - 48 * dt)
  })
  // 灰色全密度（含填充）
  let gp = gtop.map(p => (p.at(0), p.at(1)))
  let tp = gtop.map(p => (p.at(0), p.at(2)))
  let base0 = gtop.at(0).at(0)
  let base1 = gtop.at(-1).at(0)
  draw.line(..(gp + ((base1, 68), (base0, 68))).map(p => P(p.at(0), p.at(1))), fill: rgb("#c9c9c9"), close: true, stroke: none)
  draw.line(..(tp + ((base1, 68), (base0, 68))).map(p => P(p.at(0), p.at(1))), fill: rgb("#8fdcd8"), close: true, stroke: none)
  draw.line(..gp.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.8pt))
  draw.line(..tp.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.8pt))

  // ---- 右侧边缘密度（灰/青） ----
  let rbase = ox + 226
  let gright = range(0, 100).map(i => {
    let y = i * 100 / 99
    let d = calc.exp(-((y - 48) * (y - 48)) / (2 * 20 * 20)) + 0.35 * calc.exp(-((y - 78) * (y - 78)) / (2 * 8 * 8))
    let dt = calc.exp(-((y - 62) * (y - 62)) / (2 * 18 * 18)) + 0.55 * calc.exp(-((y - 82) * (y - 82)) / (2 * 6 * 6))
    (rbase + 34 * d, rbase + 38 * dt, py(y))
  })
  // 灰色填充
  let gpoly = gright.map(p => (p.at(0), p.at(2)))
  draw.line(..(gpoly + ((rbase, py(100)), (rbase, py(0)))).map(p => P(p.at(0), p.at(1))), fill: rgb("#d9d9d9"), close: true, stroke: none)
  // 青色填充
  let tpoly = gright.map(p => (p.at(1), p.at(2)))
  draw.line(..(tpoly + ((rbase, py(100)), (rbase, py(0)))).map(p => P(p.at(0), p.at(1))), fill: rgb("#8fdcd8"), close: true, stroke: none)
  // 轮廓线
  ln((rbase, py(0)), (rbase, py(100)), stroke: st(ink, 0.8pt))
  draw.line(..gpoly.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#555555"), 0.8pt))
  draw.line(..tpoly.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.8pt))
}

// 左上角起始 x
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(40, 3, (x, y) => y > 55 and x > 0.60)
  panel(392, 4, (x, y) => y > 20 and x < 0.56)
  panel(742, 16, (x, y) => y > 55 and x > 0.50 and x < 0.76)
})
