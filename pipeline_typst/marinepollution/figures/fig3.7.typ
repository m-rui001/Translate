// =====================================================================
// 图 3.7 —— 原位加标沉积物测试的代表性实验设计
// 原图：figures/fig3.7.jpg（1007×781 px，书内英文原图）
// a) 单一污染物铜（Cu 1–Cu 4 四种浓度 + 对照，各 5 个平行）；
// b) 两种污染物：上排为 Cu 1–Cu 4 与对照，下排为对照、Endo 1 单
//    独处理，以及四种 Cu 浓度分别与 Endo 1 组合（各 5 个平行）。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let px-w = 1007
#let px-h = 781
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-ink = rgb("#1a1a1a")
#let c-edge = rgb("#5a5a5a")
// 铜浓度由浅到深的填充色（原图 Cu3、Cu4 同色）
#let fill-cu = (rgb("#d4e7f8"), rgb("#a8cbe9"), rgb("#6ea4d5"), rgb("#6ea4d5"))
// 下排含硫丹组合由浅绿到深绿
#let fill-cue = (rgb("#d8e8d0"), rgb("#b8d8a8"), rgb("#a0c880"), rgb("#589830"))
#let fill-endo = rgb("#f0f0c8")
#let fill-ctrl = rgb("#fafafa")

// 画一张卡片（矩形 + 居中文字）
#let card(x0, y0, w, h, fill, lines, sz: 9.2pt) = {
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: fill, stroke: (paint: c-edge, thickness: 0.8pt))
  if lines.len() == 1 {
    draw.content(P(x0 + w / 2, y0 + h / 2), anchor: "center", text(size: sz, fill: c-ink, lines.at(0)))
  } else {
    let lh = 24
    for i in range(lines.len()) {
      draw.content(P(x0 + w / 2, y0 + h / 2 + (i - (lines.len() - 1) / 2) * lh), anchor: "center",
        text(size: sz, fill: c-ink, lines.at(i)))
    }
  }
}

// 一叠 5 张卡片（从后往前画，前面的白底/色底遮住后面的文字，形成原图的层叠效果）
#let stack(x0, y0, w, h, dx, dy, fill, lines, sz: 9.2pt) = {
  for k in range(5) {
    card(x0 + k * dx, y0 + k * dy, w, h, fill, lines, sz: sz)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 面板 a) 单一污染物：5 个浓度/对照 × 5 个平行 ----------
  draw.content(P(8, 18), anchor: "west", text(size: 11pt, fill: c-ink, weight: "bold")[a)])
  let names = ("对照", "铜 1", "铜 2", "铜 3", "铜 4")
  let xs = (228, 378, 540, 694, 840)
  for r in range(5) {
    let y0 = 3 + r * 93
    for c in range(5) {
      let w = if c == 0 { 110 } else { 86 }
      let fill = if c == 0 { fill-ctrl } else { fill-cu.at(c - 1) }
      card(xs.at(c) - w / 2, y0, w, 32, fill, (names.at(c),))
    }
  }

  // ---------- 面板 b) 两种污染物：层叠卡片表示平行 ----------
  draw.content(P(8, 480), anchor: "west", text(size: 11pt, fill: c-ink, weight: "bold")[b)])

  // 上排：对照 + 4 个 Cu 浓度
  // 对照卡片较宽（含文字 Control），Cu 卡片较窄
  stack(137, 463, 102, 52, 14.5, 13, fill-ctrl, ("对照",))
  let xs-b-top = (306, 464, 616, 777)
  for c in range(4) {
    stack(xs-b-top.at(c), 463, 93, 52, 18, 13, fill-cu.at(c), ("铜 " + str(c + 1),))
  }

  // 下排：对照、Endo 1、以及 Cu 1–4 + Endo 1 组合
  stack(14, 608, 106, 52, 13, 11, fill-ctrl, ("对照",))
  stack(158, 612, 90, 52, 12, 11, fill-endo, ("硫丹 1",))
  let xs-b-bot = (306, 490, 644, 802)
  for c in range(4) {
    stack(xs-b-bot.at(c), 594, 90, 72, 12, 15, fill-cue.at(c), ("铜 " + str(c + 1), "硫丹 1"))
  }

  // 底部说明文字（原图英文）
  draw.content(P(28, 768), anchor: "west",
    text(size: 7.3pt, fill: c-ink,
      [现在考虑硫丹的多个浓度，并将每个浓度分别与多个铜浓度组合。]))
})
