// =====================================================================
// 图 10.24 —— 双尾与单侧检验的拒绝域
// 原图：figures/10.24.png（760×1543）
// 上：双尾检验（两侧拒绝域）；下：单侧检验（右尾拒绝域）。
// 蓝线为正态密度曲线，红线为临界值，绿色区域为拒绝域。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 760
#let H = 1543
#let wcm = 11.5
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00f000")
  let gray = rgb("#bbbbbb")
  let x0 = 28
  let x1 = 710

  let X(v) = x0 + v / 8 * (x1 - x0)
  // (ybaseline, ypeak, cutoff1, cutoff2, two-sided)
  let panel(yb, ypeak, cuts, twoside) = {
    let mu = 4.0
    let sig = 1.03
    let Yp(v) = yb - (ypeak - 30) * calc.exp(-0.5 * calc.pow((v - mu) / sig, 2)) * (1 / (sig * calc.sqrt(2 * 3.14159)))
    // 坐标轴
    draw.line(P(x0, yb), P(x1, yb), stroke: st(c: gray, w: 2.4))
    for tk in (0, 2, 4, 6, 8) {
      draw.line(P(X(tk), yb), P(X(tk), yb + 8), stroke: st(c: gray, w: 2.4))
      txt(X(tk), yb + 32, str(tk), px: 30, c: gray)
    }
    // 拒绝域填充（在曲线下）
    for cut in cuts {
      let pts = ()
      if cut < mu {
        for i in range(0, 61) {
          let v = cut * i / 60
          pts.push((X(v), Yp(v)))
        }
        pts.push((X(cut), yb))
        pts.push((X(0), yb))
      } else {
        pts.push((X(cut), yb))
        for i in range(0, 61) {
          let v = cut + (8 - cut) * i / 60
          pts.push((X(v), Yp(v)))
        }
        pts.push((X(8), yb))
      }
      line(pts, close: true, fill: grn, c: grn, w: 0.5)
    }
    // 蓝色密度曲线
    let cv = ()
    for i in range(241) {
      let v = i / 240 * 8
      cv.push((X(v), Yp(v)))
    }
    line(cv, c: blue, w: 2.8)
    // 红线临界值
    for cut in cuts {
      draw.line(P(X(cut), yb), P(X(cut), ypeak - 20), stroke: st(c: red, w: 2.8))
    }
  }

  // 上图：双尾（临界值 2 与 6）
  panel(680, 180, (2.0, 6.0), true)
  txt(X(4), 280, [未能拒绝\ 零假设], px: 32)
  txt(X(0.72), 470, [拒绝零假设\ 假设], px: 32)
  txt(X(6.6), 470, [拒绝零假设\ 假设], px: 32)
  txt(X(4), 730, [双尾], px: 32)

  // 下图：单侧（临界值 5.75）
  panel(1460, 970, (5.75,), false)
  txt(X(2.6), 1120, [未能拒绝零假设], px: 32)
  txt(X(6.3), 1270, [拒绝零假设\ 假设], px: 32)
  txt(X(4), 1510, [单侧], px: 32)
})
