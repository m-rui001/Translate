#import "../_vec_common.typ": *
// 二分网络：达尔文雀物种（Taxa）与岛屿（Sites）的取食关联
#fig(818, 778, 11.5 / 818, P => {
  // 绿色黑板背景
  draw.rect(P(0, 0), P(818, 778), fill: rgb("#4a6741"), stroke: none)
  // 左侧米色横线纸条
  draw.rect(P(0, 80), P(280, 730), fill: rgb("#f3efb0"), stroke: none)
  for k in range(15) {
    draw.line(P(0, 130 + k * 42), P(280, 130 + k * 42), stroke: (paint: rgb("#d8cfa8"), thickness: 1pt))
  }
  let chalk = ("Segoe Print", "Comic Sans MS", "Georgia")
  draw.content(P(30, 55), anchor: "west", text(font: chalk, size: 26pt, fill: rgb("#d63a2f"))[Taxa])
  draw.content(P(460, 55), anchor: "west", text(font: chalk, size: 26pt, fill: rgb("#2db34a"))[Sites])
  // 物种名（红点）
  let taxa = (("vegetarian finch", 130, 126), ("ground finch", 175, 256), ("cocos finch", 240, 398),
    ("mangrove finch", 270, 502), ("tree finch", 190, 602), ("cactus finch", 238, 702))
  for (s, y, top) in (("vegetarian finch", 130, 126), ("ground finch", 175, 256), ("cocos finch", 240, 398),
    ("mangrove finch", 270, 502), ("tree finch", 190, 602), ("cactus finch", 238, 702)) {
    draw.circle(P(top + 10, y - 6), radius: 7pt, fill: rgb("#e02020"), stroke: none)
    draw.content(P(10, y - 8), anchor: "west", text(font: chalk, size: 17pt, fill: black)[#s])
  }
  // 右侧岛屿轮廓（黑色粗线）
  let outline = ((390, 160), (440, 80), (520, 70), (560, 110), (600, 160), (660, 200), (690, 280),
    (670, 360), (700, 450), (680, 540), (620, 620), (540, 640), (460, 600), (400, 620), (350, 580),
    (370, 500), (390, 420), (360, 340), (380, 260))
  draw.line(..outline.map(((x, y)) => P(x, y)), closed: true, fill: rgb("#3f5c38"), stroke: (paint: rgb("#101010"), thickness: 3.2pt))
  // 岛屿位点（绿色星形）
  let sites = ((485, 120), (420, 210), (575, 235), (500, 330), (580, 445), (460, 480), (680, 480), (380, 600), (610, 600))
  for (x, y) in sites {
    draw.line(P(x, y - 12), P(x + 4, y - 3), P(x + 13, y - 3), P(x + 6, y + 3), P(x + 8, y + 12),
      P(x, y + 7), P(x - 8, y + 12), P(x - 6, y + 3), P(x - 13, y - 3), P(x - 4, y - 3), closed: true,
      fill: rgb("#35b050"), stroke: (paint: rgb("#1d7a35"), thickness: 1pt))
  }
  // 紫色关联线
  let edges = ((0, 0), (0, 2), (0, 1), (0, 3), (1, 2), (1, 3), (1, 4), (2, 1), (2, 3), (3, 0), (3, 1), (3, 3), (3, 4), (3, 5),
    (4, 2), (4, 5), (4, 6), (4, 8), (5, 7), (0, 8), (3, 8))
  let tx = (140, 185, 250, 280, 200, 248)
  let ty = (126, 256, 398, 502, 602, 702)
  for (a, b) in edges {
    draw.line(P(tx.at(a), ty.at(a)), P(sites.at(b).at(0), sites.at(b).at(1)),
      stroke: (paint: rgb("#6a3fb5"), thickness: 1.6pt))
  }
})
