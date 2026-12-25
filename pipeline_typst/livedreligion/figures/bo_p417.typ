// =====================================================================
// 图（第 19 章 图 1）—— Praetextatus 地下墓穴最早三个核心的阶段
// 原图：pipeline_typst/livedreligion/figures/bo_p417.jpg（747×1030）
// 平面图：上部为带编号墓室的核心区（A1–I5 等），下部为扩展后的完整
// 墓道网络；左侧为阶段图例（Phase 1–5），中下部有铭文位置标记。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 747
#set page(width: W * 1cm, height: 1030 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let wall = rgb("#222222")
#let gal = rgb("#c8c8c8")
#let oc = rgb("#6b6b6b")

// 小墓室方块
#let cubicle(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: 0.9pt + oc)
}

#context canvas({
  draw.rect(P(0, 0), P(747, 1030), fill: white, stroke: none)

  // ================= 上半：核心区（带编号墓室） =================
  // 主要廊道（灰色）
  let cor(pts, w: 5) = {
    for i in range(pts.len() - 1) {
      draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: w * 1pt + gal)
      draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: 0.7pt + oc)
    }
  }
  cor(((30, 60), (300, 66), (420, 60)), w: 6)
  cor(((120, 40), (120, 120)), w: 5)
  cor(((196, 38), (196, 118)), w: 5)
  cor(((270, 36), (270, 110), (350, 96)), w: 5)
  cor(((60, 130), (360, 140), (520, 128)), w: 6)
  cor(((160, 140), (150, 220)), w: 5)
  cor(((230, 140), (238, 226)), w: 5)
  cor(((310, 140), (306, 232)), w: 5)
  cor(((390, 132), (380, 200)), w: 5)
  // 右侧 “9000” 结构
  draw.line(P(430, 84), P(540, 76), P(560, 120), P(440, 132), close: true, stroke: 0.8pt + oc)
  draw.line(P(470, 82), P(478, 124), stroke: 0.8pt + oc)
  draw.line(P(506, 80), P(514, 120), stroke: 0.8pt + oc)
  draw.content(P(496, 70), text(size: 8pt, weight: "bold")[9000], anchor: "center")
  // 编号小室
  for (x, y, lab) in (
    (34, 40, "A1"), (62, 40, "A2"), (90, 40, "A3"), (118, 40, "A4"), (146, 40, "A5"),
    (36, 96, "B1"), (64, 96, "B2"), (92, 96, "B3"), (120, 96, "B4"), (148, 96, "B5"),
    (210, 40, "C1"), (238, 40, "C2"), (266, 40, "C3"), (294, 40, "C4"), (322, 40, "C5"),
    (210, 94, "D1"), (238, 94, "D2"), (266, 94, "D3"), (294, 94, "D4"), (322, 94, "D5"),
    (60, 150, "E1"), (88, 150, "E2"), (116, 150, "E3"), (144, 150, "E4"), (172, 150, "E5"),
    (60, 176, "F1"), (88, 176, "F2"), (116, 176, "F3"), (144, 176, "F4"), (172, 176, "F5"),
    (190, 190, "G1"), (218, 190, "G2"), (246, 190, "G3"), (274, 190, "G4"), (302, 190, "G5"),
    (330, 190, "H1"), (358, 190, "H2"), (386, 190, "H3"), (414, 190, "H4"), (442, 190, "H5"),
    (190, 218, "I1"), (218, 218, "I2"), (246, 218, "I3"), (274, 218, "I4"), (302, 218, "I5"),
    (330, 246, "L1"), (358, 246, "L2"),
  ) {
    cubicle(x - 12, y - 8, 22, 14)
    draw.content(P(x - 1, y - 1), text(size: 5.5pt)[#lab], anchor: "center")
  }
  // 上方区域标题
  draw.content(P(580, 40), text(size: 9pt, weight: "bold")[普拉泰克斯塔图斯], anchor: "west")
  draw.content(P(580, 56), text(size: 8pt)[最早核], anchor: "west")

  // ================= 左侧图例（Phase 1–5） =================
  draw.rect(P(8, 268), P(196, 392), fill: white, stroke: 0.8pt + oc)
  draw.content(P(18, 282), text(size: 9pt, weight: "bold")[阶段], anchor: "west")
  for k in range(5) {
    let yy = 306 + k * 17
    draw.rect(P(20, yy - 6), P(46, yy + 4), fill: if k == 0 { rgb("#f2f2f2") } else if k == 1 { rgb("#d0d0d0") } else if k == 2 { rgb("#b0b0b0") } else if k == 3 { rgb("#909090") } else { rgb("#707070") }, stroke: 0.5pt + oc)
    draw.content(P(54, yy - 1), text(size: 8pt)[阶段 #(k + 1)], anchor: "west")
  }

  // ================= 下半：完整墓道网络 =================
  // 上部长条区域（早期核心）
  cor(((24, 430), (720, 430)), w: 9)
  cor(((24, 460), (720, 460)), w: 5)
  for k in range(0, 14) {
    let x = 46 + k * 48
    draw.line(P(x, 436), P(x, 456), stroke: 1pt + oc)
  }
  // 中央大矩形与内部房间
  draw.rect(P(150, 500), P(560, 700), stroke: 1pt + oc, fill: none)
  for r in range(0, 4) {
    for c in range(0, 7) {
      let x = 170 + c * 55
      let y = 520 + r * 42
      cubicle(x, y, 42, 28)
      // 室内小隔间
      draw.line(P(x + 14, y), P(x + 14, y + 28), stroke: 0.5pt + oc)
      draw.line(P(x + 28, y), P(x + 28, y + 28), stroke: 0.5pt + oc)
    }
  }
  // 四周放射廊道与墓室群
  for k in range(0, 22) {
    let x = 26 + k * 32
    draw.rect(P(x, 740), P(x + 20, 780), stroke: 0.8pt + oc, fill: white)
    draw.line(P(x + 10, 720), P(x + 10, 740), stroke: 0.8pt + oc)
  }
  for k in range(0, 17) {
    let y = 810 + k * 12
    draw.line(P(40, y), P(700, y + 4 * calc.sin(k * 0.6)), stroke: 0.7pt + oc)
    if calc.rem(k, 2) == 0 {
      draw.circle(P(80 + calc.rem(k * 83, 580), y + 2), radius: 8pt, stroke: 0.7pt + oc, fill: white)
    }
  }
  // 铭文框
  draw.rect(P(330, 590), P(374, 624), fill: rgb("#c9c98a"), stroke: 1pt + oc)
  draw.content(P(352, 606), text(size: 5.5pt)[铭文], anchor: "center")
  // 下方主廊道
  draw.line(P(20, 892), P(730, 892), stroke: 2pt + oc)
  draw.line(P(20, 904), P(730, 904), stroke: 2pt + oc)
  for k in range(0, 26) {
    let x = 34 + k * 27
    draw.rect(P(x, 860), P(x + 17, 888), stroke: 0.7pt + oc, fill: white)
  }
  for k in range(0, 20) {
    let x = 44 + k * 34
    draw.line(P(x, 910), P(x, 962), stroke: 0.8pt + oc)
    draw.rect(P(x - 7, 944), P(x + 8, 958), stroke: 0.7pt + oc, fill: white)
  }
  // 底部两角区域
  draw.line(P(20, 984), P(730, 984), stroke: 1pt + oc)
  draw.content(P(20, 1002), text(size: 7pt)[0         20         40         60         80        100 m], anchor: "west")
  // 指北针
  draw.content(P(700, 300), text(size: 8pt, weight: "bold")[N], anchor: "center")
  draw.line(P(700, 312), P(700, 352), stroke: 1pt + oc)
  draw.line(P(700, 312), P(692, 330), stroke: 1pt + oc)
  draw.line(P(700, 312), P(708, 330), stroke: 1pt + oc)
})
