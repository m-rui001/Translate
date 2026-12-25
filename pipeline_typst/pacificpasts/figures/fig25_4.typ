// 图 25.4　雕花红陶带盖罐（原图 786×917，照片矢量示意近似）
// 语义：白底上的赭红色陶罐，鼓腹、短颈、带钮盖，通体以缠枝花卉浮雕纹装饰。
#import "_kit_pp.typ": *

#fig(786, 917, wcm: 11.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 786, 917, fill: white)

  let clay = rgb("#b25a35")
  let clay-d = rgb("#7d3d22")
  let clay-dd = rgb("#5e2c18")
  let clay-l = rgb("#cf7448")

  // 器身（扁圆鼓腹）
  let body = (
    (112, 520), (64, 600), (48, 680), (76, 770), (150, 840), (260, 886),
    (400, 896), (540, 878), (648, 832), (718, 760), (744, 670), (726, 590),
    (672, 512), (600, 470), (400, 452), (220, 468),
  )
  curve(body, fill: clay, stroke: st(clay-dd, 1.2pt), close: true)
  // 腹部暗部与高光
  curve(((90, 760), (180, 850), (330, 892), (470, 890)), stroke: st(clay-dd, 2.2pt))
  curve(((120, 600), (220, 540), (380, 510), (560, 530)), stroke: st(clay-l, 2pt))

  // 腹部浮雕纹（弧形开光 + 花叶线条）
  for k in range(0, 4) {
    let x0 = 140 + k * 132
    curve(((x0, 820), (x0 + 26, 690), (x0 + 78, 600), (x0 + 124, 640), (x0 + 118, 760), (x0 + 96, 822)),
          stroke: st(clay-dd, 1.4pt))
    curve(((x0 + 46, 760), (x0 + 62, 690), (x0 + 88, 670)), stroke: st(clay-d, 1pt))
    ellipse(x0 + 60, 712, 10, 16, fill: clay-d, stroke: st(clay-dd, 0.6pt))
    ellipse(x0 + 84, 742, 9, 13, fill: clay-d, stroke: st(clay-dd, 0.6pt))
    curve(((x0 + 30, 650), (x0 + 62, 640), (x0 + 90, 660)), stroke: st(clay-dd, 1pt))
  }
  // 肩部连绵卷草
  for i in range(0, 10) {
    let x = 110 + i * 60
    let y = 498 + calc.sin(i * 62deg) * 8
    curve(((x, y + 14), (x + 18, y - 12), (x + 38, y + 4), (x + 52, y + 22)), stroke: st(clay-d, 1pt))
  }

  // 颈部（短直筒）
  pl(((276, 260), (496, 246), (506, 458), (286, 470)), fill: clay, stroke: st(clay-dd, 1.2pt), close: true)
  // 颈部三角纹与叶纹
  for i in range(0, 5) {
    let x = 300 + i * 40
    pl(((x, 300), (x + 20, 360), (x + 40, 300)), fill: clay-l, stroke: st(clay-dd, 0.8pt), close: true)
    pl(((x, 450), (x + 20, 390), (x + 40, 450)), fill: clay-d, stroke: st(clay-dd, 0.8pt), close: true)
  }
  rect(280, 250, 502, 286, fill: clay-d, stroke: st(clay-dd, 1pt))

  // 盖子（伞形，带圆钮）
  let lid = ((268, 250), (282, 196), (348, 148), (400, 134), (462, 148), (522, 194), (532, 246))
  curve(lid, fill: clay, stroke: st(clay-dd, 1.2pt), close: true)
  pl(((268, 250), (532, 246), (528, 268), (272, 272)), fill: clay-d, stroke: st(clay-dd, 1pt), close: true)
  // 盖面刻纹
  for i in range(0, 5) {
    let x = 320 + i * 42
    pl(((x, 170), (x + 12, 208), (x + 24, 170)), fill: clay-l, stroke: st(clay-dd, 0.8pt), close: true)
  }
  // 顶钮
  pl(((378, 140), (376, 102), (420, 96), (424, 140)), fill: clay-d, stroke: st(clay-dd, 1pt), close: true)
  ellipse(400, 96, 24, 12, fill: clay-l, stroke: st(clay-dd, 1pt))
})
