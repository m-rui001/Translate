// ============================================================
//  图 13.6（原 ch13_fig6.png） 美国男性口腔健康与疾病的社会决定因素
//  （来源：Tomar 2010）。四层嵌套椭圆：社会—家庭—个体—牙周状况，
//  底部三类生物学因素以箭头指向牙周三圆交叠。
//  原图 1049×752；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1049
#let H = 752
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // ---------- 四层嵌套椭圆 ----------
  let os = st(c-ink, 0.8pt)
  ellipse(525, 317, 517, 272, fill: white, stroke: os)
  ellipse(534, 336, 346, 231, fill: white, stroke: os)
  ellipse(540, 388, 265, 155, fill: white, stroke: os)
  ellipse(522, 438, 213, 98, fill: white, stroke: os)

  // ---------- 层标题 ----------
  txt(525, 32, [社会决定因素], size: 8.8pt, weight: "bold")
  txt(534, 133, [家庭决定因素], size: 8.4pt, weight: "bold")
  txt(540, 257, [个体决定因素], size: 8.0pt, weight: "bold")
  txt(522, 366, [牙周状况], size: 8.2pt, weight: "bold")

  // ---------- 社会决定因素层 ----------
  mtext(290, 80, ([教育], [系统]), dy: 20, size: 7.0pt)
  txt(528, 80, [公共政策], size: 7.0pt)
  mtext(760, 80, ([经济], [系统]), dy: 20, size: 7.0pt)
  mtext(160, 140, ([卫生保健], [系统]), dy: 20, size: 7.0pt)
  mtext(880, 155, ([公共卫生], [基础设施]), dy: 20, size: 7.0pt)
  mtext(100, 222, ([政治], [系统]), dy: 20, size: 7.0pt)
  mtext(940, 230, ([社会], [不平等]), dy: 20, size: 7.0pt)
  mtext(95, 292, ([就业], [状况]), dy: 20, size: 7.0pt)
  mtext(940, 318, ([物质], [环境]), dy: 20, size: 7.0pt)
  mtext(140, 390, ([社会], [结构]), dy: 20, size: 7.0pt)
  mtext(900, 405, ([社会], [规范]), dy: 20, size: 7.0pt)

  // ---------- 家庭决定因素层 ----------
  txt(400, 170, [家庭结构], size: 7.0pt)
  mtext(670, 160, ([家庭健康], [状况]), dy: 20, size: 7.0pt)
  txt(310, 222, [行为], size: 7.0pt)
  mtext(760, 222, ([家庭], [规范]), dy: 20, size: 7.0pt)
  txt(255, 270, [文化], size: 7.0pt)
  txt(807, 300, [SES], size: 7.0pt)

  // ---------- 个体决定因素层 ----------
  txt(460, 285, [性别], size: 7.0pt)
  txt(565, 285, [口腔卫生], size: 7.0pt)
  txt(365, 312, [吸烟], size: 7.0pt)
  txt(515, 320, [应激], size: 7.0pt)
  mtext(685, 310, ([牙科服务], [利用]), dy: 19, size: 7.0pt)
  txt(350, 350, [糖尿病], size: 7.0pt)
  txt(762, 388, [SES], size: 7.0pt)

  // ---------- 牙周三圆（Ven 图）----------
  circle(480, 435, 42, fill: none, stroke: st(c-ink, 0.8pt))
  circle(550, 435, 42, fill: none, stroke: st(c-ink, 0.8pt))
  circle(515, 475, 42, fill: none, stroke: st(c-ink, 0.8pt))

  // ---------- 底部生物学因素与箭头 ----------
  txt(235, 700, [宿主与遗传因素], size: 8.6pt, weight: "bold")
  txt(528, 700, [细菌生物膜], size: 8.6pt, weight: "bold")
  mtext(870, 692, ([免疫与炎症], [因素]), dy: 24, size: 8.6pt, weight: "bold")
  arr((245, 660), (442, 492), ink: c-ink, t: 1.0pt, scale: 0.32)
  arr((520, 665), (520, 532), ink: c-ink, t: 1.0pt, scale: 0.32)
  arr((855, 668), (622, 482), ink: c-ink, t: 1.0pt, scale: 0.32)
}, length: 1cm))
