// 图 2.84 —— 正文截图：选择与随机漂移共同作用的多代模拟说明
// 原图 908×341
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 908
#let H = 341
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lines = (
    "Now, let's look at selection and random drift together, over multiple",
    "generations. The next figure shows simulated trajectories from a start-",
    "ing frequency of 0.5, for a range of different selection coefficients. In the",
    "left panel, selection is strong enough that drift has little impact on the se-",
    "lected alleles (blue and red curves). In contrast, in the right panel, selec-",
    "tion is just 1/10th as strong, and while the blue curves tend to be higher",
    "than the red curves on average, the randomness of drift means that some",
    "favored alleles (blue) fare worse than some deleterious alleles (red):",
  )
  for (i, t) in lines.enumerate() {
    txt(12, 28 + i * 39, t, size: 11.8pt, anchor: "west")
  }
  // 加粗的 selection and random drift
  txt(202, 28, "selection and random drift", size: 11.8pt, anchor: "west", weight: "bold")
  // 底部面板标题
  txt(230, 325, "Strong selection (and neutral)", size: 6.2pt)
  txt(735, 325, "Weak selection", size: 6.2pt)
})
