// =====================================================================
// 图 13.35 —— 各测试题目正确概率随受试者能力的变化（IRT 模型）
// 原图：figures/13.35.png（758×762）
// 多条彩色 S 形曲线；沿曲线附有题目文本标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 758
#let H = 762
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#e01010"), rgb("#f0a010"), rgb("#e8e010"), rgb("#40e010"), rgb("#10e0a0"), rgb("#10c8e0"), rgb("#1020e0"), rgb("#8010e0"), rgb("#e010c0"), rgb("#e01060"), rgb("#c06040"), rgb("#10a020"), rgb("#d0d010"), rgb("#a040e0"), rgb("#40a0d0"), rgb("#e04040"))
  let x0 = 110
  let x1 = 430
  let yb = 640
  let yt = 30
  let X(v) = x0 + (v + 3.8) / 8.0 * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(-3), "-3"), (X(-2), "-2"), (X(-1), "-1"), (X(0), "0"), (X(1), "1"), (X(2), "2"), (X(3), "3")),
    yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 3.0, tick: 12, px: 29, xlabel: [受试者能力], ylabel: [正确概率])
  // 16 条 2PL/3PL S 形曲线
  let labs = (
    "完成程序并用 lib.2.0.jar 执行",
    "完成程序并用 lib.1.0.jar 执行",
    "在 2.0.jar 环境下编译程序",
    "编译程序并与 lib.2.0.jar 链接",
    "用 2.0.jar 编译程序",
    "用 1.0.jar 编译程序",
    "存在用 vs.3.0 编译的程序版本",
    "完成程序并用指定库执行",
    "用指定库编译程序",
    "用某个库编译程序",
    "完成程序并用 2.0.jar 执行",
    "完成程序并用 1.0.jar 执行",
    "存在用该版本库编译的程序版本",
    "用 jar 文件编译程序",
    "用其中一个库编译程序",
    "用该库完成程序编译",
  )
  for k in range(16) {
    let b = 0.9 + calc.rem(k, 5) * 0.35
    let a = -2.2 + k * 0.26
    let lo = 0.02 + calc.rem(k, 3) * 0.06
    let pts = ()
    for i in range(61) {
      let t = -3.8 + i / 60 * 7.6
      let v = lo + (1 - lo) / (1 + calc.exp(-b * (t - a)))
      pts.push((X(t), Y(v)))
    }
    line(pts, c: cols.at(k), w: 2.6)
  }
  // 右侧图例：色线 + 中文题目标签
  for k in range(16) {
    let ly = 60 + k * 34
    line(((466, ly), (496, ly)), c: cols.at(k), w: 3.0)
    txt(504, ly, labs.at(k), px: 13.5, anchor: "west")
  }
})
