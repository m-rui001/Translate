// 图 4.x —— 泊松分布系列的小提琴/钻石图（原图 480×960，ggplot 风格）
// 上下面板分别对应 u 与 (1+u) 变换；x 为 λ=10..100，菱形轮廓表示各 λ 下的取值范围。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 960
#let u = 9 / W

#fig(W, H, u, P => {
  let xc(i) = 95 + i * 34
  // ---------- 上方面板：u（线性） ----------
  gpanel(P, 65, 25, 440, 450, xg: (xc(0), xc(4), xc(9)), yg: ())
  let y1(v) = 435 - (v - 5) / 125 * 390
  for i in range(10) {
    let lam = 10 + i * 10
    let cx = xc(i)
    let lo = calc.max(0, lam - 3 * calc.sqrt(lam))
    let hi = lam + 3 * calc.sqrt(lam)
    // 菱形（上下尖）
    let pts = ()
    for j in range(0, 13) {
      let tt = j / 12
      let ww = 15 * calc.pow(calc.sin(calc.pi * tt), 0.8)
      pts.push((cx - ww, y1(lo + (hi - lo) * tt)))
    }
    for j in range(0, 13) {
      let tt = 1 - j / 12
      let ww = 15 * calc.pow(calc.sin(calc.pi * tt), 0.8)
      pts.push((cx + ww, y1(lo + (hi - lo) * tt)))
    }
    ln(P, pts, closed: true, fill: white, paint: black, sw: 1.5pt)
    seg(P, cx, y1(lo), cx, y1(lo) - 10, paint: black, sw: 1.1pt)
    seg(P, cx, y1(hi), cx, y1(hi) + 10, paint: black, sw: 1.1pt)
  }
  for (v, lab) in ((0, "0"), (25, "25"), (50, "50"), (75, "75"), (100, "100"), (125, "125")) {
    t(P, 60, y1(v), lab, size: 8.5pt, anchor: "end")
  }
  t(P, 30, 235, "值", size: 10pt, anchor: "center", rot: 90deg)
  // 右侧分面标签
  box(P, 445, 25, 475, 450, fill: rgb("#EBEBEB"), paint: none)
  t(P, 462, 240, "u", size: 9pt, anchor: "center", rot: 90deg)
  // ---------- 下方面板：(1+u)（变换后） ----------
  gpanel(P, 65, 480, 440, 905, xg: (xc(0), xc(4), xc(9)), yg: ())
  let y2(v) = 890 - (calc.sqrt(calc.max(0.0, v)) - 0.5) / 11.2 * 390
  for i in range(10) {
    let lam = 10 + i * 10
    let cx = xc(i)
    let vlo = calc.max(1.0, lam - 3 * calc.sqrt(lam))
    let vhi = lam + 3 * calc.sqrt(lam)
    let lo = y2(vlo)
    let hi = y2(vhi)
    let mid = y2(lam)
    let pts = ()
    for j in range(0, 13) {
      let tt = j / 12
      let ww = 15 * calc.pow(calc.sin(calc.pi * tt), 0.8)
      pts.push((cx - ww, lo + (hi - lo) * tt))
    }
    for j in range(0, 13) {
      let tt = 1 - j / 12
      let ww = 15 * calc.pow(calc.sin(calc.pi * tt), 0.8)
      pts.push((cx + ww, lo + (hi - lo) * tt))
    }
    ln(P, pts, closed: true, fill: white, paint: black, sw: 1.5pt)
    seg(P, cx, lo, cx, lo - 10, paint: black, sw: 1.1pt)
    seg(P, cx, hi, cx, hi + 10, paint: black, sw: 1.1pt)
  }
  for (v, lab) in ((3, "3"), (6, "6"), (9, "9")) {
    t(P, 60, y2(calc.pow(v / 2.0, 2)), lab, size: 8.5pt, anchor: "end")
  }
  for i in range(10) {
    t(P, xc(i), 925, str(10 + i * 10), size: 7pt, anchor: "center", rot: 90deg)
  }
  t(P, 30, 690, "值", size: 10pt, anchor: "center", rot: 90deg)
  t(P, 255, 950, "λ", size: 11pt, anchor: "center")
  box(P, 445, 480, 475, 905, fill: rgb("#EBEBEB"), paint: none)
  t(P, 462, 692, "sqrt(u)", size: 8.5pt, anchor: "center", rot: 90deg)
}, size: 8pt)
