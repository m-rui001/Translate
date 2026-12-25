// =====================================================================
// 图 ch04_fig06 —— 有无 IPD 输入时 30 次训练的角度误差与相关系数
// 原图 806×623：上图 误差（°） 0~40；下图 相关系数 0.7~1
// 蓝=IPD，橙=No IPD；红色圈标出各自最佳训练序号
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 806
#let H = 623
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 30 次训练的数据（按原图逐点近似）
#let err-ipd = (12.5, 12.0, 16.0, 13.0, 11.5, 11.0, 11.0, 11.8, 11.5, 12.3, 12.5, 13.5, 13.5, 10.0, 11.5, 12.5, 13.0, 11.3, 10.8, 10.5, 11.0, 12.3, 13.5, 11.8, 10.5, 11.0, 11.2, 11.0, 12.3, 13.5)
#let err-niped = (17.5, 25.0, 20.5, 19.0, 16.5, 19.0, 21.0, 19.5, 21.0, 22.5, 19.5, 20.0, 30.0, 21.0, 20.0, 21.0, 15.0, 22.0, 18.0, 24.0, 25.5, 23.0, 20.0, 22.5, 19.0, 20.0, 40.0, 26.0, 24.0, 21.0)
#let corr-ipd = (0.985, 0.975, 0.980, 0.985, 0.978, 0.986, 0.988, 0.982, 0.985, 0.983, 0.980, 0.982, 0.990, 0.985, 0.986, 0.978, 0.987, 0.988, 0.984, 0.986, 0.980, 0.978, 0.985, 0.988, 0.982, 0.984, 0.986, 0.983, 0.981, 0.980)
#let corr-niped = (0.965, 0.955, 0.930, 0.952, 0.965, 0.968, 0.955, 0.945, 0.948, 0.960, 0.955, 0.945, 0.905, 0.948, 0.955, 0.942, 0.948, 0.972, 0.962, 0.952, 0.940, 0.925, 0.946, 0.958, 0.952, 0.955, 0.812, 0.925, 0.930, 0.950)

#let blue = rgb("#3050c8")
#let orange = rgb("#d05020")
#let X(x0, x1, d) = x0 + d / 30 * (x1 - x0)
#let series(x0, x1, y0, y1, vmin, vmax, data, col) = {
  let pp = ()
  for i in range(data.len()) {
    let d = i + 1
    let y = y1 - (data.at(i) - vmin) / (vmax - vmin) * (y1 - y0)
    pp.push((X(x0, x1, d), y))
  }
  ln(pp, stroke: (paint: col, thickness: 1.4pt))
  for p in pp { circ(p.at(0), p.at(1), 3.8, fill: col, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上图：误差（°） =================
  let x0 = 96; let x1 = 766; let y0 = 22; let y1 = 246
  rect(x0, y0, x1, y1, fill: white, stroke: 0.7pt)
  for i in range(5) {
    let v = i * 10
    let y = y1 - v / 40 * (y1 - y0)
    ln(((x0, y), (x0 + 5, y)), stroke: 0.6pt)
    txt(x0 - 6, y, str(v), size: 9pt, anchor: "east")
  }
  for d in (0, 5, 10, 15, 20, 25, 30) {
    let x = X(x0, x1, d)
    ln(((x, y1), (x, y1 - 5)), stroke: 0.6pt)
    txt(x, y1 + 14, str(d), size: 9pt)
    ln(((x, y0), (x, y0 + 5)), stroke: 0.6pt)
  }
  draw.content(P(26, (y0 + y1) / 2), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[误差（°）]))
  series(x0, x1, y0, y1, 0, 40, err-ipd, blue)
  series(x0, x1, y0, y1, 0, 40, err-niped, orange)
  // 红圈标记最佳点（IPD 第 13 次，No IPD 第 17 次）
  circ(X(x0, x1, 13), y1 - 10.0 / 40 * (y1 - y0), 11, fill: none, stroke: (paint: rgb("#d02020"), thickness: 1.4pt))
  circ(X(x0, x1, 17), y1 - 15.0 / 40 * (y1 - y0), 11, fill: none, stroke: (paint: rgb("#d02020"), thickness: 1.4pt))

  // ================= 下图：相关系数 =================
  let yb0 = 320; let yb1 = 532
  rect(x0, yb0, x1, yb1, fill: white, stroke: 0.7pt)
  for i in range(4) {
    let v = 0.7 + i * 0.1
    let y = yb1 - (v - 0.7) / 0.3 * (yb1 - yb0)
    ln(((x0, y), (x0 + 5, y)), stroke: 0.6pt)
    txt(x0 - 6, y, str(v), size: 9pt, anchor: "east")
  }
  for d in (0, 5, 10, 15, 20, 25, 30) {
    let x = X(x0, x1, d)
    ln(((x, yb1), (x, yb1 - 5)), stroke: 0.6pt)
    txt(x, yb1 + 14, str(d), size: 9pt)
  }
  draw.content(P(26, (yb0 + yb1) / 2), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[相关系数]))
  txt((x0 + x1) / 2, 594, [训练次数], size: 11pt)
  series(x0, x1, yb0, yb1, 0.7, 1.0, corr-ipd, blue)
  series(x0, x1, yb0, yb1, 0.7, 1.0, corr-niped, orange)

  // 图例
  rect(138, 436, 286, 494, fill: white, stroke: 0.7pt)
  ln(((150, 452), (182, 452)), stroke: (paint: blue, thickness: 1.4pt))
  circ(166, 452, 3.8, fill: blue, stroke: none)
  txt(190, 452, [IPD], size: 9pt, anchor: "west")
  ln(((150, 478), (182, 478)), stroke: (paint: orange, thickness: 1.4pt))
  circ(166, 478, 3.8, fill: orange, stroke: none)
  txt(190, 478, [No IPD], size: 9pt, anchor: "west")
})
