// =====================================================================
// 图 11.47 —— 表 11.3 中八类增长/衰减函数的示例（3×3 网格）
// 原图：figures/11.47.png（759×1856，裁去上方留白，保留 8 幅函数图）
// 每幅为无量纲坐标下的函数形状（红/绿/蓝三条不同参数的曲线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 759
#let H = 1080
#let oy = 775
#let wcm = 9.5
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, bg, st) = (K.P, K.L, K.line, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(27), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let cols = (red, grn, blue)
  // 每格：x 范围 0..1，y 范围 0..1（相对面板）
  let panel(ix, iy, title, kind) = {
    let x0 = 16 + ix * 248
    let y0 = 10 + iy * 355
    let x1 = x0 + 218
    let y1 = y0 + 335
    draw.line(P(x0, y1), P(x1, y1), stroke: st(c: ink, w: 2.2))
    draw.line(P(x0, y1), P(x0, y0), stroke: st(c: ink, w: 2.2))
    let X(u) = x0 + 6 + u * (x1 - x0 - 12)
    let Y(v) = y1 - 8 - v * (y1 - y0 - 90)
    for k in range(3) {
      let pts = ()
      let p = 0.45 + k * 0.55
      for i in range(61) {
        let u = i / 60
        let v = if kind == "mm" { u * p / (0.35 + u * p) }
        else if kind == "weib" { 1 - calc.exp(-calc.pow(u, p) * 3.2) }
        else if kind == "double" { (calc.exp(-u * (2.0 - 0.9 * k)) - 0.15) * (0.9 + 0.2 * k) }
        else if kind == "exp" { 1 - calc.exp(-u * (1.2 + k * 1.5)) }
        else if kind == "gompertz" { calc.exp(-4.0 * calc.exp(-u * (3.0 + 2.2 * k))) }
        else if kind == "ricker" { u * calc.exp(-u * 4.2) * (4.2 * 2.718 / (1 + k)) }
        else if kind == "logistic" { 1 / (1 + calc.exp(-12 * (u - 0.58 + k * 0.14))) }
        else { calc.exp(-calc.pow((u - 0.5) / (0.30 - 0.07 * k), 2) * (2.5 + k * 0.8)) }
        pts.push((X(u), Y(calc.max(0, calc.min(1, v)))))
      }
      if kind == "double" or kind == "ricker" {
        // 单峰：从高处衰减到 0
        pts = ()
        for i in range(61) {
          let u = i / 60
          let v = if kind == "double" { (calc.exp(-u * (1.6 + 1.2 * k)) - 0.15 * k) * (0.72 + 0.28 * k) }
          else { calc.pow(u, 0.35 + 0.3 * k) * calc.exp(-u * (4.2 - 0.7 * k)) * (1.6 + 0.7 * k) }
          pts.push((X(u), Y(calc.max(0, calc.min(1, v)))))
        }
      }
      line(pts, c: cols.at(k), w: 2.4)
    }
    txt((x0 + x1) / 2 + 8, y1 - 28, title, px: 29)
  }

  panel(0, 0, [米凯利斯-门滕], "mm")
  panel(1, 0, [威布尔], "weib")
  panel(2, 0, [双指数], "double")
  panel(0, 1, [指数], "exp")
  panel(1, 1, [Gompertz], "gompertz")
  panel(2, 1, [里克尔曲线], "ricker")
  panel(0, 2, [Logistic], "logistic")
  panel(1, 2, [钟形], "bell")
})
