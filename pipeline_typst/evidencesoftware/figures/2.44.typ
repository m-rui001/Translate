// 图 2.44 —— 概念学习中的全等、不一致与同质关系（6 面板）
// 原图：figures/2.44.png（744×1189）
// 说明：每个方框表示一个二维特征空间，红点为样例（X/Y/Z），
// 绿线为规则边界，底部标注全等/不一致/同质。
#import "hug13_kit.typ": *

#fig(744, 1189, wcm: 10.0, (u, P) => {
  let boxc = rgb("#aaaaaa")
  let grn = rgb("#00e000")
  // 单个面板
  let panel(ox, oy, rule, pts, label) = {
    rect(u, ox, oy, ox + 317, oy + 286, fill: none, color: boxc, w: 1.5pt)
    txt(u, ox + 10, oy + 26, [阿尔法], size: 8.5pt, anchor: "west")
    txt(u, ox + 10, oy + 56, [国家], size: 8.5pt, anchor: "west")
    txt(u, ox + 252, oy + 248, [Beta], size: 8.5pt, anchor: "west")
    txt(u, ox + 252, oy + 278, [国家], size: 8.5pt, anchor: "west")
    // 规则线
    if rule == "v" {
      line(u, ((ox + 172, oy), (ox + 172, oy + 286)), color: grn, w: 2.0pt)
    } else if rule == "h" {
      line(u, ((ox, oy + 156), (ox + 317, oy + 156)), color: grn, w: 2.0pt)
    } else if rule == "s" {
      curve(u, t => (ox + 157 + 95 * calc.sin((t - oy) / 42), t), oy, oy + 286, n: 90, color: grn, w: 2.0pt)
    } else if rule == "w" {
      curve(u, t => (ox + 10 + (t - 0), oy + 145 + 78 * calc.sin((t - ox) / 62) - 55 * calc.exp(-((t - ox - 130) / 50) * ((t - ox - 130) / 50))), ox, ox + 317, n: 90, color: grn, w: 2.0pt)
    }
    // 样例点与标签
    for p in pts {
      let x = ox + p.at(0)
      let y = oy + p.at(1)
      rect(u, x - 4, y - 4, x + 4, y + 4, fill: red, color: red, w: 0pt)
      txt(u, x + (if p.at(2) == "Z" { 8 } else { 0 }), y + 18, p.at(2), size: 11pt, color: blue)
    }
    txt(u, ox + 158, oy + 322, label, size: 9.75pt)
  }

  let p1 = ((145, 190, "X"), (258, 106, "Z"), (175, 266, "Y"))
  let p2 = ((85, 80, "Z"), (160, 176, "X"), (278, 146, "Y"))
  panel(18, 14, "v", p1, [全等])
  panel(408, 14, "h", p2, [全等])
  panel(18, 370, "s", ((145, 196, "X"), (258, 114, "Z"), (175, 272, "Y")), [不一致])
  panel(408, 370, "w", ((85, 96, "Z"), (160, 204, "X"), (278, 156, "Y")), [不一致])
  panel(18, 740, none, ((145, 180, "X"), (258, 98, "Z"), (175, 256, "Y")), [同质])
  panel(408, 740, none, ((85, 88, "Z"), (160, 196, "X"), (278, 150, "Y")), [同质])
})
