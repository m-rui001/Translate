// 图 1.6 —— 动物属性矩阵：原始特征顺序与按层级聚类重排后的特征顺序（原图 1060×1024）
// 灰色短条 = 动物具备该属性；黑色粗横线分隔重排后的主要类群。
#import "_kit.typ": *
#let W = 1060
#let H = 1024
#let K = kit(W, H, wcm: 14.5)
#let (rect, txt, ln, pl) = (K.rect, K.txt, K.ln, K.pl)
#set page(width: 14.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.2pt, lang: "zh")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let g = rgb("#7f7f7f")
    let animals-top = ("短吻鳄","蚂蚁","蝙蝠","蜜蜂","海豚","蜻蜓","鹰","雀","青蛙","蚱蜢","鬣蜥","水母","豹","猴","章鱼","鸵鸟","猫头鹰","企鹅","蟒蛇","海鸥","海豹","绵羊")
    let feat = ("bites","挖掘 holes","吃昆虫","吃草","吃老鼠","吃啮齿动物","会飞","有 2 腿","有 6 腿","有大脑","有一只鼻子","有一只 spinal cord","有舌","有触角","有爪","有足","有鳍","有蹄","有角","有长腿","有爪","有 subcutaneous fat","有 tentacles","有獠牙","有有蹼足","冬眠","捕猎","是鸟","是食肉动物","是鱼","是哺乳动物","是爬行动物","是两栖动物","是黑色","是棕色","是危险的","是凶猛的","是绿色","是大型的","是长","是有毒的","是纤细的","是小","是光滑的","是强","是有毒的","是温血的","是黄色","生活在寒冷气候","生活在组","生活在炎热气候","生活在 the 森林","生活在树上","生活在水中","生活在陆地","生活在地下","发出大声","roars","鸣唱","游泳")
    let animals-tex = ("豹","绵羊","海豹","海豚","猴","蝙蝠","短吻鳄","鬣蜥","青蛙","蟒蛇","雀","鸵鸟","海鸥","猫头鹰","企鹅","鹰","蚱蜢","蚂蚁","蜜蜂","水母","蜻蜓")
    let feat-tex = ("有喙","有肺","有獠牙","是一只 canine","是啮齿动物","是温血的","squeaks","有长颈","有舌","是一只蜥蜴","有鳍","有爪","有大脑","有毛","吃老鼠","吃啮齿动物","有口鼻","发出大声","有牙齿","是聪明的","迁移在组","生活在水中","生活在寒冷气候","是食草动物","是捕食者","吃植物","是长","吃动物","生活在陆地","生活在炎热气候","是危险的","是食肉动物","有翅膀","会飞","是有毒的","是小","是黑色","是棕色","是绿色","是黄色","是大型的","是光滑的","是纤细的","是鱼","是爬行动物","是两栖动物","是哺乳动物","是凶猛的","是强","有 the following")
    // 画矩阵：每个条目根据属性散列决定是否置灰
    let matrix(x0, y0, cw, ch, labels, ncol, seed, nrow) = {
      for c in range(ncol) {
        // 列标签（竖排）
        txt(x0 + c * cw + cw / 2 + 2, y0 + nrow * ch + 8, labels.at(c), size: 4.3pt, angle: 90deg, anchor: "east")
      }
      for r in range(nrow) {
        for c in range(ncol) {
          let v = calc.rem(r * 53 + c * 37 + calc.rem(r * c, 11) * 13 + seed, 29)
          if v < 8 and c < labels.len() { rect(x0 + c * cw, y0 + r * ch, x0 + (c + 1) * cw, y0 + (r + 1) * ch, fill: g, stroke: none) }
        }
      }
    }
    // (a)
    txt(48, 80, [(一只)], size: 10pt)
    for (i, a) in animals-top.enumerate() {
      txt(140, 104 + i * 12.2, a, size: 5.6pt, anchor: "east")
    }
    matrix(146, 98, 11.4, 12.2, feat, 50, 11, 22)
    // (b)
    txt(48, 548, [(b)], size: 10pt)
    for (i, a) in animals-tex.enumerate() {
      txt(140, 573 + i * 12.2, a, size: 5.6pt, anchor: "east")
    }
    matrix(146, 568, 11.4, 12.2, feat-tex, 50, 7, 21)
    rect(146, 568 + 21 * 12.2, 146 + 50 * 11.4, 568 + 21 * 12.2 + 2, fill: g, stroke: none)
    // 黑色分组粗线
    let yb = 568
    for row in (0, 3, 4, 12) { rect(146, yb + row * 12.2 - 1, 146 + 50 * 11.4, yb + row * 12.2 + 2, fill: ink, stroke: none) }
  })
}
