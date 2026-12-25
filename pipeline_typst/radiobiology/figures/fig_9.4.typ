// =====================================================================
// 图 9.4 —— 不同生物分类群的急性致死剂量范围（对数坐标，Gy）
// 原图：fig_9.4.png（1242×705 px）
// 纯 CeTZ 手绘：13 个分类群的横向对数范围条与粗略图标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1242
#let H = 705
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 11pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let purple = rgb("#6a4a8a")
// log10 dose 0..4 → x 106..908
#let X(v) = 106 + v / 4 * 802

// 范围条
#let bar(y, lo, hi) = {
  draw.rect(P(X(lo), y - 6), P(X(hi), y + 6), fill: purple, stroke: none)
}

// 简单代表图标（示意）
#let icon(kind, x, y) = {
  if kind == "virus" {
    draw.circle(P(x, y), radius: 20 * u, fill: rgb("#9fd0e8"), stroke: rgb("#4a8ab0"))
    for k in range(10) {
      let a = k * 36deg
      draw.line(P(x, y), P(x + 26 * calc.cos(a), y + 26 * calc.sin(a)), stroke: (paint: rgb("#4a8ab0"), thickness: 2pt))
    }
  } else if kind == "mollusc" {
    draw.circle(P(x, y), radius: 15 * u, fill: rgb("#f2e0c0"), stroke: rgb("#c0a070"))
  } else if kind == "protozoa" {
    draw.circle(P(x, y), radius: 10 * u, fill: rgb("#c8b8e0"), stroke: rgb("#8a7ab0"))
    draw.line(P(x - 12, y), P(x - 30, y - 6), stroke: (paint: rgb("#8a7ab0"), thickness: 2pt))
  } else if kind == "bacteria" {
    draw.rect(P(x - 18, y - 7), P(x + 18, y + 7), fill: rgb("#c95a5a"), stroke: rgb("#8a3a3a"), radius: 7pt)
  } else if kind == "insect" {
    draw.line(P(x - 18, y), P(x + 18, y), stroke: (paint: rgb("#6a5a3a"), thickness: 5pt))
    for k in range(3) {
      draw.line(P(x - 10 + k * 9, y), P(x - 14 + k * 9, y + 12), stroke: (paint: rgb("#6a5a3a"), thickness: 1.6pt))
    }
  } else if kind == "crustacean" {
    draw.circle(P(x, y), radius: 13 * u, fill: rgb("#d97a4a"), stroke: rgb("#8a4a2a"))
    draw.line(P(x + 12, y - 4), P(x + 30, y - 10), stroke: (paint: rgb("#8a4a2a"), thickness: 3pt))
    draw.line(P(x + 12, y + 4), P(x + 30, y + 10), stroke: (paint: rgb("#8a4a2a"), thickness: 3pt))
  } else if kind == "reptile" {
    draw.line(P(x - 26, y + 4), P(x + 20, y - 4), stroke: (paint: rgb("#4a9a4a"), thickness: 10pt, cap: "round"))
    draw.line(P(x + 20, y - 4), P(x + 36, y - 10), stroke: (paint: rgb("#4a9a4a"), thickness: 6pt))
  } else if kind == "amphibian" {
    draw.circle(P(x, y), radius: 14 * u, fill: rgb("#8ac86a"), stroke: rgb("#4a8a3a"))
    draw.circle(P(x - 12, y - 8), radius: 6 * u, fill: rgb("#8ac86a"), stroke: rgb("#4a8a3a"))
    draw.circle(P(x + 12, y - 8), radius: 6 * u, fill: rgb("#8ac86a"), stroke: rgb("#4a8a3a"))
  } else if kind == "fish" {
    draw.line(P(x - 30, y), P(x + 24, y), stroke: (paint: rgb("#8ab8d8"), thickness: 14pt, cap: "round"))
    draw.line(P(x + 22, y), P(x + 38, y - 12), stroke: (paint: rgb("#8ab8d8"), thickness: 7pt))
    draw.line(P(x + 22, y), P(x + 38, y + 12), stroke: (paint: rgb("#8ab8d8"), thickness: 7pt))
  } else if kind == "plant" {
    draw.line(P(x, y + 18), P(x, y - 8), stroke: (paint: rgb("#4a7a3a"), thickness: 5pt))
    for k in range(4) {
      draw.line(P(x, y + 4 - k * 8), P(x - 16, y - 4 - k * 8), stroke: (paint: rgb("#4a8a3a"), thickness: 6pt))
      draw.line(P(x, y + 4 - k * 8), P(x + 16, y - 4 - k * 8), stroke: (paint: rgb("#4a8a3a"), thickness: 6pt))
    }
  } else if kind == "bird" {
    draw.line(P(x - 20, y + 4), P(x, y - 8), P(x + 24, y - 2), stroke: (paint: rgb("#3a6ab5"), thickness: 7pt, cap: "round"))
    draw.line(P(x, y - 8), P(x - 6, y - 20), stroke: (paint: rgb("#3a6ab5"), thickness: 5pt))
  } else if kind == "mammal" {
    draw.circle(P(x, y), radius: 14 * u, fill: rgb("#e8d8d0"), stroke: rgb("#a08a80"))
    draw.circle(P(x + 16, y - 6), radius: 10 * u, fill: rgb("#e8d8d0"), stroke: rgb("#a08a80"))
    draw.line(P(x - 12, y), P(x - 30, y + 6), stroke: (paint: rgb("#a08a80"), thickness: 3pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  let hpts = ()
  for i in range(30) {
    let t = i / 29
    hpts.push(P(300 + t * 620, 32 + 6 * calc.sin(t * 720deg)))
  }
  draw.line(..hpts, stroke: (paint: purple, thickness: 3pt))
  T(620, 20, [各生物分类群的大致急性致死剂量范围], size: 15pt, fill: purple, weight: "bold")

  // 分类
  let rows = (
    ("病毒", 82, 1.32, 4.0, "virus", 190),
    ("软体动物", 126, 1.32, 2.2, "mollusc", 152),
    ("原生动物", 160, 1.0, 4.0, "protozoa", 142),
    ("细菌", 196, 1.32, 4.6, "bacteria", 150),
    ("苔藓、地衣、藻类", 246, 1.39, 4.0, "plant", 186),
    ("昆虫", 290, 1.22, 4.0, "insect", 156),
    ("甲壳动物", 326, 1.32, 2.4, "crustacean", 172),
    ("爬行动物", 380, 1.39, 1.8, "reptile", 196),
    ("两栖动物", 410, 1.39, 2.8, "amphibian", 196),
    ("鱼类", 464, 1.39, 3.0, "fish", 172),
    ("高等植物", 520, 1.0, 3.5, "plant", 138),
    ("鸟类", 560, 0.76, 1.8, "bird", 164),
    ("哺乳动物", 606, 0.64, 2.2, "mammal", 104),
  )
  for (name, yy, lo, hi, kind, ix) in rows {
    T(12, yy, name, size: 12pt, fill: rgb("#4a4a6a"), anchor: "west")
    bar(yy, lo, hi)
    icon(kind, ix, yy - 26)
  }

  // x 轴
  draw.line(P(106, 646), P(908, 646), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  for (lab, v) in (("10", 0), ("10", 1), ("10", 2), ("10", 3), ("10", 4)) {
    let xx = X(v)
    draw.line(P(xx, 646), P(xx, 652), stroke: 1.6pt)
    T(xx - 14, 666, lab, size: 13pt)
    T(xx + 6, 656, str(v), size: 8pt)
  }
  T(560, 688, [急性致死剂量（Gy）], size: 14pt)
  T(1236, 690, [（经 UNSCEAR 许可转载，改编自 UNSCEAR 2008 报告附件 E）], size: 7.5pt, anchor: "east")
})
