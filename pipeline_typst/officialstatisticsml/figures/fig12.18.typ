// 图 12.18　隐私增强技术：输入隐私技术（左）与输出隐私技术（右）
// 顶栏 Privacy Enhancing Technologies；下方分为 Input Privacy（4 项）与 Output Privacy（2 项）。
#set page(width: 15cm, height: 15cm * 368 / 1382, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 368
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let tile(x1, y1, x2, y2, body, fill: luma(100)) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: none, radius: 5pt)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 6.8pt, fill: white, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题条
  draw.rect(P(10, 12), P(1372, 78), fill: luma(55), stroke: none, radius: 4pt)
  draw.content(P(691, 45), text(size: 11.5pt, fill: white)[Privacy Enhancing Technologies])

  // 两个子标题条
  draw.rect(P(10, 92), P(910, 146), fill: luma(100), stroke: none, radius: 4pt)
  draw.content(P(460, 119), text(size: 9.6pt, fill: white)[Input Privacy])
  draw.rect(P(928, 92), P(1372, 146), fill: luma(100), stroke: none, radius: 4pt)
  draw.content(P(1150, 119), text(size: 9.6pt, fill: white)[Output Privacy])

  // 输入隐私 4 个方块
  let iw = (910 - 10 - 5 * 6) / 4
  let names = ([Secure Multi \ Party \ Computation], [Federated \ Learning], [Homomorphic \ Encryption], [Secure \ Enclave])
  for k in range(4) {
    let x1 = 10 + k * (iw + 6)
    tile(x1, 160, x1 + iw, 355, names.at(k), fill: luma(88))
  }
  // 输出隐私 2 个方块（与输入区域之间有 18px 间隙）
  let ow = (1372 - 928 - 6) / 2
  tile(928, 160, 928 + ow, 355, [Differential Privacy], fill: luma(88))
  tile(928 + ow + 6, 160, 1372, 355, [Statistical \ Disclosure \ Control], fill: luma(88))
})
