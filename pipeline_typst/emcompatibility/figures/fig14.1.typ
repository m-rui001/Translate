// 图 14.1 常用接地符号 (a)–(g)
#import "./_kit.typ": *
#fig(650, 584, 11.0, u => {
  let gc = rgb("#444444")
  let t = 1.4pt
  // 公共：竖线与横线地符号
  let earth(cx, cy, w) = {
    ln(u, (cx, cy - 26), (cx, cy), stroke: t + gc)
    ln(u, (cx - w, cy), (cx + w, cy), stroke: t + gc)
    ln(u, (cx - w * 0.62, cy + 8), (cx + w * 0.62, cy + 8), stroke: t + gc)
    ln(u, (cx - w * 0.28, cy + 15), (cx + w * 0.28, cy + 15), stroke: t + gc)
  }
  // (a)-(d) 左上 2x2
  earth(110, 96, 32)
  txt(u, 110, 140, "(a)", size: 9pt)
  // (b) 外壳接地：半圆 + 地
  ln(u, (332, 70), (332, 96), stroke: t + gc)
  draw.arc(P(u, 332, 96), start: 0deg, stop: 180deg, radius: 34 * u, stroke: t + gc)
  ln(u, (316, 96), (316, 120), stroke: t + gc)
  ln(u, (304, 120), (328, 120), stroke: t + gc)
  ln(u, (309, 127), (323, 127), stroke: t + gc)
  ln(u, (314, 133), (318, 133), stroke: t + gc)
  txt(u, 332, 154, "(b)", size: 9pt)
  // (c) 圆圈内接地
  circ(u, 110, 250, 32, stroke: t + gc)
  earth(110, 252, 18)
  txt(u, 110, 306, "(c)", size: 9pt)
  // (d) 机架/机壳接地（横线 + 斜脚）
  ln(u, (320, 224), (320, 250), stroke: t + gc)
  ln(u, (296, 250), (344, 250), stroke: t + gc)
  ln(u, (300, 250), (294, 266), stroke: t + gc)
  ln(u, (312, 250), (308, 266), stroke: t + gc)
  ln(u, (328, 250), (332, 266), stroke: t + gc)
  ln(u, (340, 250), (346, 266), stroke: t + gc)
  txt(u, 320, 292, "(d)", size: 9pt)
  // (e) 三角形接地
  ln(u, (110, 384), (110, 412), stroke: t + gc)
  pl(u, ((84, 412), (136, 412), (110, 452)), close: true, stroke: t + gc)
  earth(110, 428, 12)
  txt(u, 110, 476, "(e)", size: 9pt)
  // (f) 跨接/屏蔽接地（圆圈 + 交叉线）
  circ(u, 332, 414, 38, stroke: t + gc)
  ln(u, (302, 384), (362, 444), stroke: t + gc)
  ln(u, (362, 384), (302, 444), stroke: t + gc)
  ln(u, (332, 384), (332, 414), stroke: t + gc)
  earth(332, 414, 16)
  txt(u, 332, 476, "(f)", size: 9pt)
  // (g) 方形框屏蔽接地
  rect(u, 300, 510, 364, 574, stroke: t + gc)
  rect(u, 310, 520, 354, 564, stroke: t + gc)
  ln(u, (332, 512), (332, 528), stroke: t + gc)
  earth(332, 538, 14)
  txt(u, 332, 594, "(g)", size: 9pt)
})
