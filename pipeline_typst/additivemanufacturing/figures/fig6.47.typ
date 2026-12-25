// =====================================================================
// 图 6.47 —— 五件金属增材制造试样（矢量示意）
// 原图：figures/fig6.47.jpg（510×445）。上方：带方格筋的矩形框板；
// 左：扇形网格盘；左下：阶梯状多孔块；中右：方形多孔平板；
// 右：金属球。照片以灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 445
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let g1 = rgb("#8a8a8a")
#let g2 = rgb("#a6a6a6")
#let g3 = rgb("#c4c4c4")
#let g4 = rgb("#626262")
#let bg = rgb("#f6f6f6")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // ============ 上方：方格筋矩形框板 ============
  rect(166, 32, 380, 176, fill: g1, stroke: st(g4, 0.8pt))
  // 内部 4×2 方格
  for r in range(2) {
    for c in range(4) {
      let x0 = 186 + c * 44
      let y0 = 42 + r * 66
      rect(x0, y0, x0 + 38, y0 + 58, fill: rgb("#4a4a4a"), stroke: st(g4, 0.7pt))
      // 格内深度渐变
      pl(((x0, y0), (x0 + 38, y0), (x0 + 38, y0 + 14), (x0, y0 + 14)), close: true, fill: rgb("#5e5e5e"), stroke: none)
    }
  }
  // 四角螺钉孔
  for (hx, hy) in ((178, 60), (370, 60), (178, 150), (370, 150)) {
    circle(hx, hy, 5, fill: white, stroke: st(g4, 0.6pt))
  }

  // ============ 左：扇形网格盘 ============
  pl(((44, 150), (90, 136), (160, 178), (172, 240), (150, 296), (84, 304), (40, 262), (40, 200)), close: true, fill: g2, stroke: st(g4, 0.8pt))
  // 放射状网格纹
  for k in range(16) {
    let a = -100 + k * 14
    let rad = a * calc.pi / 180
    ln((102, 220), (102 + 62 * calc.cos(rad), 220 + 62 * calc.sin(rad)), stroke: st(rgb("#6a6a6a"), 0.45pt))
  }
  for k in range(7) {
    ln((44 + k * 2, 154 + k * 22), (110 + k * 8, 140 + k * 22), stroke: st(rgb("#6a6a6a"), 0.45pt))
  }
  // 左缘细密齿
  for k in range(14) {
    ln((42, 160 + k * 10), (36, 164 + k * 10), stroke: st(g4, 0.6pt))
  }
  // 中央浅色圆斑（缺陷/标记）
  ell(96, 210, 22, 26, fill: none, stroke: st(rgb("#d0d0d0"), 1.2pt))

  // ============ 左下：阶梯状多孔块 ============
  // 底层
  pl(((110, 336), (252, 310), (270, 356), (128, 396)), close: true, fill: g4, stroke: st(rgb("#4a4a4a"), 0.7pt))
  pl(((110, 336), (128, 360), (128, 396), (110, 372)), close: true, fill: rgb("#525252"), stroke: none)
  // 中层
  pl(((118, 304), (240, 282), (256, 320), (132, 350)), close: true, fill: g1, stroke: st(g4, 0.7pt))
  // 顶层多孔板
  pl(((126, 282), (232, 264), (244, 296), (136, 320)), close: true, fill: rgb("#3e3e3e"), stroke: st(g4, 0.7pt))
  // 孔点阵列
  for r in range(5) {
    for c in range(7) {
      circle(142 + c * 13 + r * 1.5, 288 - c * 3.2 + r * 5, 1.8, fill: rgb("#c8c8c8"), stroke: none)
    }
  }

  // ============ 中右：方形多孔平板 ============
  pl(((214, 240), (356, 178), (462, 242), (318, 344)), close: true, fill: g2, stroke: st(g4, 0.8pt))
  // 侧厚度
  pl(((214, 240), (318, 344), (318, 360), (214, 256)), close: true, fill: g4, stroke: st(rgb("#4a4a4a"), 0.7pt))
  pl(((318, 344), (462, 242), (462, 258), (318, 360)), close: true, fill: g1, stroke: st(rgb("#4a4a4a"), 0.7pt))
  // 板上密集小孔（规则点阵）
  for r in range(12) {
    for c in range(14) {
      let ux = 224 + c * 10
      let uy = 238 - c * 2.2 + r * 8.6
      let vx = 302 + r * 6.4
      if r < 10 {
        circle(252 + c * 11.5 + r * 2.2, 250 + r * 6.2 - c * 1.2, 1.7, fill: rgb("#3a3a3a"), stroke: none)
      }
    }
  }

  // ============ 右：金属球 ============
  circle(462, 188, 50, fill: g1, stroke: st(g4, 0.8pt))
  // 球面明暗分面
  ell(446, 166, 24, 16, ang: -30, fill: rgb("#c8c8c8"), stroke: none)
  ell(478, 216, 28, 20, ang: 20, fill: rgb("#7a7a7a"), stroke: none)
  ell(470, 176, 12, 8, ang: -30, fill: rgb("#b0b0b0"), stroke: none)
})
