// 图 12.18 鸟类鸣管的肌肉解剖比较：(A) 油鸱（Oilbird）与 (B) 金丝燕（Swiftlet）——气管、鸣管肌与鸣膜示意
#set page(width: 13cm, height: 6.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1000
#let H = 480
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let tissue = rgb("#e8c0a8")
#let muscle = rgb("#c87858")
#let cart = rgb("#d8d8d0")

// 鸣管示意：trachea 在上方，syringeal 结构在下方
#let syrinx(cx, cy, s: 1.0, variant: "a") = {
  // 气管（纵向管）
  draw.line(..(P(cx - 34 * s, cy - 150 * s), P(cx + 34 * s, cy - 150 * s), P(cx + 40 * s, cy - 10 * s), P(cx - 40 * s, cy - 10 * s)), close: true, fill: cart, stroke: 1.2pt + ink)
  // 气管环纹
  for k in range(0, 7) {
    let y = cy - 140 * s + k * 18 * s
    draw.line(P(cx - 34 * s, y), P(cx + 34 * s, y), stroke: 0.6pt + luma(150))
  }
  // 鸣管体（下方球状）
  let body = ()
  for i in range(0, 25) {
    let a = i * 14.4deg
    body.push(P(cx + calc.cos(a) * 62 * s, cy + 34 * s + calc.sin(a) * 46 * s))
  }
  draw.line(..body, close: true, fill: tissue, stroke: 1.2pt + ink)
  // 左右支气管
  draw.line(..(P(cx - 46 * s, cy + 66 * s), P(cx - 58 * s, cy + 150 * s), P(cx - 20 * s, cy + 150 * s), P(cx - 14 * s, cy + 80 * s)), close: true, fill: cart, stroke: 1.0pt + ink)
  draw.line(..(P(cx + 46 * s, cy + 66 * s), P(cx + 58 * s, cy + 150 * s), P(cx + 20 * s, cy + 150 * s), P(cx + 14 * s, cy + 80 * s)), close: true, fill: cart, stroke: 1.0pt + ink)
  // 肌肉（红褐色带）
  draw.line(P(cx - 52 * s, cy - 120 * s), P(cx - 56 * s, cy + 30 * s), stroke: 7pt + muscle)
  draw.line(P(cx + 52 * s, cy - 120 * s), P(cx + 56 * s, cy + 30 * s), stroke: 7pt + muscle)
  if variant == "a" {
    // 油鸱：外侧肌肉 + 腹侧肌
    draw.line(P(cx - 58 * s, cy + 20 * s), P(cx - 40 * s, cy + 120 * s), stroke: 6pt + muscle)
    draw.line(P(cx + 58 * s, cy + 20 * s), P(cx + 40 * s, cy + 120 * s), stroke: 6pt + muscle)
    draw.circle(P(cx, cy + 34 * s), radius: 22 * s * u, fill: luma(230), stroke: 0.8pt + ink)
  } else {
    // 金丝燕：内侧声膜（白色）
    draw.line(..(P(cx - 22 * s, cy + 10 * s), P(cx + 22 * s, cy + 10 * s), P(cx + 16 * s, cy + 70 * s), P(cx - 16 * s, cy + 70 * s)), close: true, fill: white, stroke: 0.8pt + ink)
    draw.line(P(cx - 40 * s, cy + 60 * s), P(cx + 40 * s, cy + 60 * s), stroke: 3pt + muscle)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== A 油鸱 =====
  draw.content(P(16, 24), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[A])
  syrinx(250, 220, s: 1.0, variant: "a")
  draw.content(P(250, 420), anchor: "center", text(size: 9pt, fill: ink)[油鸱])
  // 标签
  draw.content(P(60, 56), anchor: "west", text(size: 7pt, fill: ink)[气管])
  draw.line(P(100, 60), P(230, 100), stroke: 0.6pt + ink)
  draw.content(P(390, 60), anchor: "west", text(size: 7pt, fill: ink)[M. tracheolateralis])
  draw.line(P(390, 64), P(310, 130), stroke: 0.6pt + ink)
  draw.content(P(360, 330), anchor: "west", text(size: 7pt, fill: ink)[M. sternotrachealis])
  draw.line(P(356, 328), P(290, 290), stroke: 0.6pt + ink)
  draw.content(P(70, 350), anchor: "west", text(size: 7pt, fill: ink)[鼓膜])
  draw.line(P(118, 350), P(200, 296), stroke: 0.6pt + ink)

  // ===== B 金丝燕 =====
  draw.content(P(530, 24), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[B])
  syrinx(760, 220, s: 1.0, variant: "b")
  draw.content(P(760, 420), anchor: "center", text(size: 9pt, fill: ink)[金丝燕])
  draw.content(P(580, 56), anchor: "west", text(size: 7pt, fill: ink)[气管])
  draw.line(P(620, 60), P(742, 100), stroke: 0.6pt + ink)
  draw.content(P(890, 60), anchor: "west", text(size: 7pt, fill: ink)[M. tracheolateralis])
  draw.line(P(890, 64), P(816, 130), stroke: 0.6pt + ink)
  draw.content(P(870, 330), anchor: "west", text(size: 7pt, fill: ink)[鼓膜膜])
  draw.line(P(866, 328), P(790, 276), stroke: 0.6pt + ink)
  draw.content(P(580, 350), anchor: "west", text(size: 7pt, fill: ink)[鸣管柱])
  draw.line(P(620, 350), P(700, 300), stroke: 0.6pt + ink)
})
