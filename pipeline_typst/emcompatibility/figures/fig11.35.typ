// 图 11.35 常用共模扼流圈/共模电感实物（矢量示意近似照片）
#import "./_kit.typ": *
#fig(477, 106, 12.0, u => {
  let copper = rgb("#b06438")
  let dark = rgb("#3a3a3a")
  let gray = rgb("#9a9a9a")
  // 左侧三个环形线圈
  circ(u, 36, 44, 20, fill: rgb("#e8e8e8"), stroke: 2.2pt + rgb("#555555"))
  for i in range(0, 10) { ln(u, (36 + 18 * calc.cos(i * 36deg), 44 - 18 * calc.sin(i * 36deg)), (36 + 22 * calc.cos(i * 36deg), 44 - 22 * calc.sin(i * 36deg)), stroke: 1.4pt + copper) }
  // 下方小环
  circ(u, 30, 80, 15, fill: rgb("#e8e8e8"), stroke: 2.0pt + rgb("#555555"))
  for i in range(0, 9) { ln(u, (30 + 13 * calc.cos(i * 40deg), 80 - 13 * calc.sin(i * 40deg)), (30 + 17 * calc.cos(i * 40deg), 80 - 17 * calc.sin(i * 40deg)), stroke: 1.2pt + copper) }
  // 第二个大环
  circ(u, 76, 48, 18, fill: rgb("#e8e8e8"), stroke: 2.0pt + rgb("#555555"))
  for i in range(0, 10) { ln(u, (76 + 16 * calc.cos(i * 36deg), 48 - 16 * calc.sin(i * 36deg)), (76 + 20 * calc.cos(i * 36deg), 48 - 20 * calc.sin(i * 36deg)), stroke: 1.2pt + copper) }
  // 中间贴片电感群（黑色/橙色小方块）
  let chip(x, y, w, h, col) = {
    rect(u, x, y, x + w, y + h, fill: col, stroke: 0.4pt + ink)
    rect(u, x, y, x + w * 0.2, y + h, fill: rgb("#c8c8c8"))
    rect(u, x + w * 0.8, y, x + w, y + h, fill: rgb("#c8c8c8"))
  }
  chip(108, 42, 22, 12, dark)
  chip(124, 64, 20, 12, rgb("#c07830"))
  chip(152, 34, 18, 10, dark)
  chip(164, 56, 18, 10, dark)
  chip(186, 46, 16, 10, rgb("#c07830"))
  chip(200, 64, 16, 10, rgb("#c07830"))
  chip(220, 38, 18, 10, dark)
  chip(228, 58, 16, 10, dark)
  chip(248, 46, 18, 12, rgb("#c07830"))
  chip(266, 60, 16, 10, rgb("#333333"))
  // 两只蓝紫色大尺寸电感
  let big(x, y) = {
    pl(u, ((x, y), (x + 26, y - 8), (x + 44, y + 2), (x + 18, y + 10)), close: true, fill: rgb("#6a6aa8"), stroke: 0.5pt + ink)
    pl(u, ((x, y), (x + 18, y + 10), (x + 18, y + 26), (x, y + 16)), close: true, fill: rgb("#8a8ac0"), stroke: 0.5pt + ink)
    pl(u, ((x + 18, y + 10), (x + 44, y + 2), (x + 44, y + 18), (x + 18, y + 26)), close: true, fill: rgb("#5a5a98"), stroke: 0.5pt + ink)
    rect(u, x + 22, y + 12, x + 30, y + 20, fill: rgb("#c8c8d8"), stroke: 0.4pt + gray)
  }
  big(288, 48)
  big(330, 60)
  big(366, 72)
  // 两个黑色小变压器
  for (x, y) in ((410, 40), (432, 64)) {
    rect(u, x, y, x + 28, y + 16, fill: dark, stroke: 0.4pt + ink)
    circ(u, x + 8, y + 8, 4, fill: rgb("#c07830"))
    circ(u, x + 20, y + 8, 4, fill: rgb("#c07830"))
    ln(u, (x - 4, y + 4), (x, y + 4), stroke: 0.6pt + gray)
    ln(u, (x - 4, y + 12), (x, y + 12), stroke: 0.6pt + gray)
    ln(u, (x + 28, y + 4), (x + 32, y + 4), stroke: 0.6pt + gray)
    ln(u, (x + 28, y + 12), (x + 32, y + 12), stroke: 0.6pt + gray)
  }
})
