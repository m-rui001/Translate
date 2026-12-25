// ============================================================
//  图 13.5（原 ch13_fig5.png） 儿童口腔健康的影响因素：概念模型
//  （来源：Fisher-Owens et al.）。时间/环境丝带环绕社区—家庭—儿童
//  三层嵌套椭圆，口腔健康处细化为微生物—宿主/牙齿—底物三重生态。
//  原图 1293×1250；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1293
#let H = 1250
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let ribbon = rgb("#7d7d7d")
  let oval-fill = rgb("#dedede")
  let rib = st(ribbon, 32pt)

  // ---------- 左上丝带（时间）：在椭圆之前绘制，末端被外层椭圆遮住 ----------
  curve(((165, 160), (172, 75), (255, 26), (420, 12), (555, 28), (650, 150)), stroke: rib)

  // ---------- 三层嵌套椭圆 ----------
  ellipse(645, 407, 630, 290, fill: oval-fill, stroke: st(c-ink, 1.0pt))
  ellipse(669, 434, 458, 244, fill: oval-fill, stroke: st(c-ink, 1.0pt))
  ellipse(744, 445, 336, 157, fill: oval-fill, stroke: st(c-ink, 1.0pt))

  // ---------- 右上斜向与右侧回环丝带（在椭圆之上、口腔椭圆之下）----------
  ln((715, 160), (1040, 375), stroke: rib)
  curve(((1062, 400), (1170, 500), (1270, 640), (1242, 720), (1140, 752), (1020, 725), (930, 675)), stroke: rib)

  // 口腔健康小椭圆（白色，盖住丝带端头）
  ellipse(1034, 430, 136, 86, fill: white, stroke: st(c-ink, 1.0pt))

  // ---------- 从口腔健康到三重生态的引线（先画，文字压在上面）----------
  ln((448, 862), (940, 462), stroke: st(c-ink, 1.0pt))
  ln((908, 1090), (1052, 510), stroke: st(c-ink, 1.0pt))

  // ---------- 全图标题与各层标题 ----------
  txt(390, 88, [时间], size: 9.4pt, weight: "bold", style: "italic")
  txt(1170, 115, [环境], size: 9.4pt, weight: "bold", style: "italic")

  txt(565, 160, [社区层面影响], size: 9.4pt, weight: "bold")
  txt(640, 242, [家庭层面影响], size: 9.4pt, weight: "bold")
  txt(744, 310, [儿童层面影响], size: 9.4pt, weight: "bold")
  txt(1034, 392, [口腔健康], size: 9.6pt, weight: "bold")

  // 社区层面
  mtext(385, 175, ([社会环境],), dy: 20, size: 6.8pt)
  mtext(255, 205, ([牙科保健系统], [特征]), dy: 20, size: 6.6pt)
  mtext(158, 296, ([医疗保健系统], [特征]), dy: 20, size: 6.6pt)
  txt(68, 396, [人身安全], size: 6.8pt)
  mtext(98, 448, ([物质环境],), dy: 20, size: 6.8pt)
  mtext(188, 520, ([社区口腔], [健康环境]), dy: 20, size: 6.6pt)
  txt(278, 615, [社会资本], size: 6.8pt)
  txt(405, 652, [文化], size: 7.0pt)

  // 家庭层面
  mtext(423, 282, ([社会经济], [地位]), dy: 20, size: 6.8pt)
  mtext(965, 235, ([家庭构成],), dy: 20, size: 6.8pt)
  mtext(332, 326, ([社会支持],), dy: 20, size: 6.8pt)
  txt(290, 392, [人身安全], size: 6.8pt)
  mtext(330, 448, ([父母健康], [状况]), dy: 20, size: 6.8pt)
  txt(372, 525, [家庭功能], size: 6.8pt)
  txt(430, 575, [文化], size: 6.8pt)
  txt(738, 616, [家庭健康行为、实践与应对技能], size: 6.6pt)

  // 儿童层面
  mtext(488, 380, ([身体与], [人口学], [特征]), dy: 20, size: 6.4pt)
  mtext(633, 344, ([生物学与], [遗传禀赋]), dy: 20, size: 6.4pt)
  txt(785, 345, [牙科保健利用], size: 6.6pt)
  txt(785, 405, [发展], size: 6.8pt)
  mtext(635, 466, ([健康行为], [与实践]), dy: 20, size: 6.6pt)
  mtext(802, 496, ([牙科], [保险]), dy: 20, size: 6.6pt)

  // 口腔健康小椭圆内的三个小圆（简化示意）
  circle(1016, 416, 17, fill: rgb("#d9d9d9"), stroke: st(luma(120), 0.7pt))
  circle(1052, 416, 17, fill: rgb("#d9d9d9"), stroke: st(luma(120), 0.7pt))
  circle(1034, 438, 17, fill: rgb("#d9d9d9"), stroke: st(luma(120), 0.7pt))

  // ---------- 底部三重生态圆 ----------
  circle(648, 920, 123, fill: rgb("#9c9c9c"), stroke: st(c-ink, 1.8pt))
  txt(648, 920, [微生物群], size: 8.4pt, fill: white)
  circle(555, 1090, 128, fill: rgb("#d0d0d0"), stroke: st(luma(120), 1.4pt))
  txt(555, 1090, [宿主与牙齿], size: 8.4pt)
  circle(735, 1105, 128, fill: white, stroke: st(luma(170), 1.4pt))
  mtext(735, 1082, ([底物], [（饮食）]), dy: 30, size: 8.4pt)
}, length: 1cm))
