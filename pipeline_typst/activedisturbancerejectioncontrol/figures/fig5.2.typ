// =====================================================================
// 图 5.2 —— 一阶与二阶对象族的幅频特性 |P(jω)|（dB）
// 原图：figures/fig5.2.png（1404×519）
// 左：一阶对象族（13 条蓝色曲线，直流增益 20 dB → -20 dB）；
// 右：二阶对象族（13 条，直流增益 40 dB → -40 dB，带谐振峰）；
// 红色虚线为 -20 / -40 dB/dec 渐近线，红点为 (ω=1 rad/s, 0 dB)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1404
#let kit = kit(1404, 519, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 519 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#404040")
#let cgrid = rgb("#cfcfcf")
#let cred = rgb("#df3224")
// 13 级蓝色渐变（深 → 浅）
#let blues = (
  rgb("#1e3976"), rgb("#1f4a8e"), rgb("#1f59a3"), rgb("#216aad"),
  rgb("#307ab8"), rgb("#438cc1"), rgb("#579ecb"), rgb("#6cadd4"),
  rgb("#88bedc"), rgb("#a4cbe1"), rgb("#bbd4e9"), rgb("#ccdfef"), rgb("#dae7f2"),
)

// 对数变换：ω 的指数 -> 像素 x
#let lx(e, x0, dec) = x0 + (e + 3) * dec

// 左面板曲线：|P| = K / sqrt(1 + (K ω)^2)，K = 10^((20 - i*40/12)/20)
#let left-curves = {
  for i in range(13) {
    let db = 20 - i * 40 / 12
    let K = calc.pow(10, db / 20)
    let pts = ()
    for j in range(0, 81) {
      let e = -3 + j * 6 / 80
      let w = calc.pow(10, e)
      let g = K / calc.sqrt(1 + (K * w) * (K * w))
      let y = 161.25 - 20 * calc.log(g, base: 10) * 4.2125
      pts.push((lx(e, 78, 96.7), calc.min(413, calc.max(77, y))))
    }
    pl(pts, stroke: st(blues.at(i), 1.4pt))
  }
}

// 右面板曲线（平直段 + 谐振峰 + 并入 -40 dB/dec 渐近线）
#let right-curves = {
  let yred(x) = 161 + 0.871 * (x - 1077)
  for i in range(13) {
    let ydc = 77 + 14.14 * i
    let pts = ()
    if i <= 5 {
      // 过阻尼：平直段后单调下降，约 x=1140 进入公共束
      let xt = 870 + 18 * i
      pts.push((790, ydc))
      pts.push((xt, ydc))
      let yj = 180 + 6 * i
      for m in range(1, 13) {
        let x = xt + (1140 - xt) * m / 12
        let t = (x - xt) / (1140 - xt)
        let s = 3 * t * t - 2 * t * t * t
        pts.push((x, ydc + (yj - ydc) * s))
      }
      for (x, y) in ((1160, 200 + 3 * i), (1180, 230 + 2 * i), (1200, 262), (1220, 287), (1260, 322), (1300, 357), (1340, 392), (1360, 410)) {
        pts.push((x, calc.max(y, yred(x))))
      }
    } else {
      // 欠阻尼：平直 → 谐振峰 → 指数收敛到渐近线
      let k = i - 6
      let xt = 1015 + 14 * k
      let xp = 1090 + 6 * k
      let yp = 150 + 9.8 * k
      pts.push((790, ydc))
      pts.push((xt, ydc))
      for m in range(1, 13) {
        let x = xt + (xp - xt) * m / 12
        let t = (x - xt) / (xp - xt)
        let y = ydc + (yp - ydc) * calc.sin(t * calc.pi / 2)
        pts.push((x, y))
      }
      let amp = yred(xp) - yp
      for m in range(1, 46) {
        let x = xp + m * 6
        if x <= 1364 {
          let y = yred(x) - amp * calc.exp(-(x - xp) / 40)
          pts.push((x, calc.min(413, calc.max(72, y))))
        }
      }
    }
    pl(pts, stroke: st(blues.at(i), 1.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 519), fill: white, stroke: none)

  // ================= 左面板 =================
  // 网格
  for k in range(7) {
    let xg = 78 + k * 96.7
    ln((xg, 77), (xg, 414), stroke: st(cgrid, 0.8pt))
  }
  for k in range(5) {
    let yg = 77 + k * 84.25
    ln((78, yg), (658, yg), stroke: st(cgrid, 0.8pt))
  }
  // 边框
  rect(78, 77, 658, 414, fill: none, stroke: st(caxis, 0.9pt))
  // 红色渐近线与红点
  pl(((271.5, 77), (658, 414)), stroke: st(cred, 2.6pt, dash: (5pt, 4pt)))
  circle(78 + 3 * 96.7, 161.25, 8, fill: cred, stroke: none)
  // 左曲线
  left-curves
  // y 轴刻度标签
  let ylabs = ("20", "0", "-20", "-40", "-60")
  for k in range(5) {
    draw.content(P(66, 77 + k * 84.25 + 2), anchor: "east", text(size: 7.2pt, fill: ink, ylabs.at(k)))
  }
  // x 轴标题与面板标题
  txt(368, 486, [$ω " (rad/s)"$], size: 8.6pt)
  txt(368, 30, [$|P(j ω)| " (dB), first-order plants"$], size: 9.0pt)

  // ================= 右面板 =================
  for k in range(7) {
    let xg = 787 + k * 96.7
    ln((xg, 77), (xg, 414), stroke: st(cgrid, 0.8pt))
  }
  for k in range(5) {
    let yg = 77 + k * 84.25
    ln((787, yg), (1366, yg), stroke: st(cgrid, 0.8pt))
  }
  rect(787, 77, 1366, 414, fill: none, stroke: st(caxis, 0.9pt))
  // 红色渐近线（-40 dB/dec 过 (ω=1, 0 dB)）与红点
  pl(((980, 77), (1366, 413)), stroke: st(cred, 2.6pt, dash: (5pt, 4pt)))
  circle(787 + 3 * 96.7, 161.25, 8, fill: cred, stroke: none)
  right-curves
  // y 轴刻度标签
  let yrlabs = ("40", "0", "-40", "-80", "-120")
  for k in range(5) {
    draw.content(P(775, 77 + k * 84.25 + 2), anchor: "east", text(size: 7.2pt, fill: ink, yrlabs.at(k)))
  }
  txt(1076, 486, [$ω " (rad/s)"$], size: 8.6pt)
  txt(1076, 30, [$|P(j ω)| " (dB), second-order plants"$], size: 9.0pt)

  // 两个面板的 x 轴 10 的幂刻度标签（统一精确排版）
  for (x0, dec) in ((78, 96.7), (787, 96.7)) {
    for k in range(7) {
      let e = -3 + k
      let xg = x0 + k * dec
      draw.content(P(xg, 437), text(size: 6.8pt, fill: ink)[10#super[#e]])
    }
  }
})
