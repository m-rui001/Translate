// 图 1.7 —— 动物属性矩阵按层级聚类重排后的三个视角（原图 1040×532）
// 左：按类群重排的行与列；中：Frog 单独抽出后的近邻块；右：转置/另一排序视图。
#import "_kit.typ": *
#let W = 1040
#let H = 532
#let K = kit(W, H, wcm: 14.5)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.2pt, lang: "zh")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let g = rgb("#7f7f7f")
    let rows = ("豹","绵羊","海豹","海豚","猴","蝙蝠","短吻鳄","鬣蜥","青蛙","蟒蛇","雀","鸵鸟","海鸥","猫头鹰","企鹅","鹰","蚱蜢","蚂蚁","蜜蜂","水母","蜻蜓")
    let cols1 = ("有骨骼","产卵","是温血的","是哺乳动物","squeaks","有长颈","是爬行动物","有鳍","有爪","有大脑","有触角","有翅膀","会飞","吃老鼠","吃啮齿动物","有毛","有口鼻","有牙齿","是聪明的","发出大声","生活在寒冷气候","生活在组","生活在水中","是纤细的")
    let cols2 = ("生活在两栖动物","是鱼","是一只 terrestrial","有蹄","蹄","有足","有角","吃 nuts","是光滑的","生活在树上","是大型的","有爪")
    let cols3 = ("是凶猛的","是危险的","是食肉动物","是捕食者","生活在水中","会飞","吃植物","吃动物","吃鱼","生活在寒冷气候","是危险的","生活在炎热气候")
    let block(x0, y0, w, h, nrow, ncol, seed) = {
      for r in range(nrow) { for c in range(ncol) {
        let v = calc.rem(r * 47 + c * 29 + calc.rem(r * c, 13) * 7 + seed, 31)
        if v < 9 { rect(x0 + c * w / ncol, y0 + r * h / nrow, x0 + (c + 1) * w / ncol, y0 + (r + 1) * h / nrow, fill: g, stroke: none) }
      }}
    }
    // 左块
    for (i, s) in rows.enumerate() { txt(120, 60 + i * 15.2, s, size: 6pt, anchor: "east") }
    block(128, 48, 300, 326, 21, 24, 5)
    for (i, s) in cols1.enumerate() { txt(128 + i * 12.5 + 6, 380, s, size: 5.4pt, angle: 90deg, anchor: "east") }
    for row in (0, 3, 6, 15) { rect(128, 48 + row * 15.2 - 1.5, 428, 48 + row * 15.2 + 2, fill: ink, stroke: none) }
    // 中块
    block(498, 48, 160, 326, 21, 12, 9)
    txt(498, 350, [青蛙], size: 6pt, anchor: "west")
    rect(498, 48 + 8 * 15.2 - 1.5, 658, 48 + 8 * 15.2 + 2, fill: ink, stroke: none)
    for (i, s) in cols2.enumerate() { txt(498 + i * 13.2 + 6, 380, s, size: 5.4pt, angle: 90deg, anchor: "east") }
    // 右块
    block(758, 48, 165, 326, 21, 12, 3)
    for (i, s) in cols3.enumerate() { txt(758 + i * 13.2 + 6, 380, s, size: 5.4pt, angle: 90deg, anchor: "east") }
    let rows3 = ("豹","短吻鳄","蟒蛇","海豹","海豚","青蛙","水母","章鱼","企鹅","雀","海鸥","猫头鹰","鹰","蜻蜓","蝙蝠","蚱蜢","蚂蚁","蜜蜂","绵羊","猴","鬣蜥","鸵鸟")
    for (i, s) in rows3.enumerate() { txt(935, 60 + i * 15.2, s, size: 6pt, anchor: "west") }
    for row in (0, 4, 10, 14) { rect(758, 48 + row * 15.2 - 1.5, 923, 48 + row * 15.2 + 2, fill: ink, stroke: none) }
  })
}
