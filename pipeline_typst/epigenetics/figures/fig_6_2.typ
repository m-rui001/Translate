// 图 6.2：不同真核生物 DICERLIKE（DCL）蛋白的结构域组织
// 九行结构域示意（拟南芥 DCL1–4、线虫、果蝇、小鼠、人 Dicer）+ 底部图例。
#set page(width: 13cm, height: (13 * 1370 / 1402) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1402
#let H = 1370
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// ===== 结构域配色（纵向光泽渐变：深—浅—深） =====
#let fill-hel = gradient.linear(rgb("#0a6c84"), rgb("#a9bcc8"), rgb("#0a6c84"))
#let fill-duf = gradient.linear(rgb("#b0b0b0"), rgb("#f2f2f2"), rgb("#b0b0b0"))
#let fill-paz = gradient.linear(rgb("#5b4c77"), rgb("#b2aebb"), rgb("#5b4c77"))
#let fill-rn = gradient.linear(rgb("#177a40"), rgb("#a8b6a6"), rgb("#177a40"))
#let fill-ds = gradient.linear(rgb("#d6251c"), rgb("#f6d2c3"), rgb("#d6251c"))
#let fill-hel-s = gradient.linear(rgb("#2a8ba5"), rgb("#bfe0ea"), rgb("#2a8ba5"))
#let legend-bg = rgb("#f3f3f3")

#let bh = 54                       // 普通结构域框高（像素）
#let box-h(x0, x1, yc, fill, stripe: false) = {
  let y0 = yc - bh / 2
  let y1 = yc + bh / 2
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 1.1pt + ink,
    radius: 0pt)
  if stripe {
    // 截短解旋酶结构域：叠加白色斜条纹
    let w = x1 - x0
    let h = y1 - y0
    for k in range(0, 8) {
      let xb = x0 + 10 + k * 17
      if xb < x1 {
        let xt = xb + 18
        if xt <= x1 {
          draw.line(P(xb, y1 - 3), P(xt, y0 + 3), stroke: 3.2pt + rgb("#f4fbfd"))
        } else {
          let yr = y1 - 3 - (x1 - xb) * (h - 6) / 18
          draw.line(P(xb, y1 - 3), P(x1, yr), stroke: 3.2pt + rgb("#f4fbfd"))
        }
      }
    }
  }
}

// 一行：物种/基因名（右对齐）+ 骨架线 + 各结构域
#let row(name, yc, xstart, xend, domains) = {
  draw.content(P(300, yc), text(size: 7.6pt, fill: ink, name), anchor: "east")
  draw.line(P(xstart, yc), P(xend, yc), stroke: 2.2pt + ink)
  for d in domains {
    let (x0, x1, fill) = d
    box-h(x0, x1, yc, fill)
  }
}

// 图例项：色块 + 中文标注
#let leg-item(x0, x1, y0, y1, fill, label, tx: 155, stripe: false, yc: none) = {
  let cy = if yc == none { (y0 + y1) / 2 } else { yc }
  if stripe {
    let yc2 = cy
    box-h(x0, x1, yc2, fill, stripe: true)
  } else {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 1.1pt + ink)
  }
  draw.content(P(tx, cy), text(size: 7.6pt, fill: ink, label), anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ----- 九行结构域 -----
  row("拟南芥 DCL1", 46, 337, 1384, (
    (406, 550, fill-hel), (589, 643, fill-duf), (771, 882, fill-paz),
    (927, 1038, fill-rn), (1083, 1194, fill-rn), (1236, 1286, fill-ds), (1330, 1380, fill-ds)))
  row("拟南芥 DCL2", 167, 540, 1384, (
    (589, 733, fill-hel), (777, 831, fill-duf), (864, 975, fill-paz),
    (1020, 1131, fill-rn), (1175, 1286, fill-rn), (1330, 1380, fill-ds)))
  row("拟南芥 DCL3", 279, 485, 1381, (
    (523, 667, fill-hel), (796, 907, fill-paz),
    (972, 1083, fill-rn), (1130, 1241, fill-rn), (1294, 1344, fill-ds)))
  row("拟南芥 DCL4", 404, 351, 1381, (
    (390, 535, fill-hel), (574, 628, fill-duf), (839, 950, fill-paz),
    (1000, 1111, fill-rn), (1156, 1267, fill-rn), (1294, 1344, fill-ds)))
  row("秀丽隐杆线虫 Dicer", 520, 465, 1389, (
    (484, 628, fill-hel), (664, 718, fill-duf), (781, 891, fill-paz),
    (1000, 1111, fill-rn), (1168, 1279, fill-rn), (1335, 1384, fill-ds)))
  // 果蝇 Dicer-1：截短解旋酶结构域（高度略大，带斜条纹）
  draw.content(P(300, 625), text(size: 7.6pt, fill: ink, "黑腹果蝇 Dicer-1"), anchor: "east")
  draw.line(P(415, 625), P(1389, 625), stroke: 2.2pt + ink)
  draw.rect(P(488, 594), P(588, 660), fill: fill-hel-s, stroke: 1.1pt + ink)
  for k in range(0, 7) {
    let xb = 497 + k * 17
    if xb < 588 {
      let xt = xb + 17
      if xt <= 588 {
        draw.line(P(xb, 657), P(xt, 597), stroke: 3.2pt + rgb("#f4fbfd"))
      } else {
        let yr = 657 - (588 - xb) * 60 / 17
        draw.line(P(xb, 657), P(588, yr), stroke: 3.2pt + rgb("#f4fbfd"))
      }
    }
  }
  box-h(604, 678, 625, fill-duf)
  box-h(781, 891, 625, fill-paz)
  box-h(1059, 1170, 625, fill-rn)
  box-h(1192, 1303, 625, fill-rn)
  box-h(1335, 1384, 625, fill-ds)

  row("黑腹果蝇 Dicer-2", 744, 466, 1389, (
    (540, 684, fill-hel), (707, 755, fill-duf), (875, 986, fill-paz),
    (1063, 1174, fill-rn), (1195, 1306, fill-rn), (1335, 1384, fill-ds)))
  row("小鼠 Dicer", 855, 466, 1389, (
    (534, 678, fill-hel), (697, 745, fill-duf), (781, 891, fill-paz),
    (989, 1141, fill-rn), (1182, 1293, fill-rn), (1335, 1384, fill-ds)))
  row("人 Dicer", 966, 466, 1389, (
    (534, 678, fill-hel), (694, 742, fill-duf), (781, 891, fill-paz),
    (989, 1141, fill-rn), (1182, 1293, fill-rn), (1335, 1384, fill-ds)))

  // ----- 底部图例（左列：RNase III / PAZ / 解旋酶；右列：dsRNA 结合 / DUF283 / 截短解旋酶） -----
  draw.rect(P(13, 1100), P(130, 1152), fill: fill-rn, stroke: 1.1pt + ink)
  draw.content(P(155, 1126), text(size: 7.6pt, "RNase III 结构域"), anchor: "west")
  draw.rect(P(13, 1188), P(130, 1240), fill: fill-paz, stroke: 1.1pt + ink)
  draw.content(P(155, 1214), text(size: 7.6pt, "PAZ 结构域"), anchor: "west")
  draw.rect(P(13, 1272), P(130, 1324), fill: fill-hel, stroke: 1.1pt + ink)
  draw.content(P(155, 1298), text(size: 7.6pt, "解旋酶结构域"), anchor: "west")

  draw.rect(P(593, 1096), P(662, 1150), fill: fill-ds, stroke: 1.1pt + ink)
  draw.content(P(723, 1123), text(size: 7.6pt, "dsRNA 结合结构域"), anchor: "west")
  draw.rect(P(593, 1192), P(662, 1246), fill: fill-duf, stroke: 1.1pt + ink)
  draw.content(P(723, 1219), text(size: 7.6pt, "DUF283"), anchor: "west")
  draw.rect(P(593, 1276), P(662, 1334), fill: fill-hel-s, stroke: 1.1pt + ink)
  for k in range(0, 6) {
    let xb = 600 + k * 12
    let xt = xb + 9
    if xt <= 662 {
      draw.line(P(xb, 1331), P(xt, 1279), stroke: 2.6pt + rgb("#f4fbfd"))
    } else {
      let yr = 1331 - (662 - xb) * 52 / 9
      draw.line(P(xb, 1331), P(662, yr), stroke: 2.6pt + rgb("#f4fbfd"))
    }
  }
  draw.content(P(723, 1305), text(size: 7.6pt, "截短解旋酶结构域"), anchor: "west")
})
