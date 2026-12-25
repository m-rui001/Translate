// 图 18.6　木雕人物两件（原图 454×872，照片矢量示意近似）
// 语义：白底上左右并排的两件深褐色木雕人像，左高右矮。
#import "_kit_pp.typ": *

#fig(454, 872, wcm: 7.0, h => {
  let (rect, ellipse, pl, ln) = (h.rect, h.ellipse, h.pl, h.ln)
  rect(0, 0, 454, 872, fill: white)
  let dark = rgb("#5e3325")
  let mid = rgb("#7e4934")
  let light = rgb("#a26a4c")

  // 左侧立像
  // 投影
  ellipse(160, 800, 68, 16, fill: rgb("#ececec"))
  // 头部
  ellipse(166, 196, 42, 52, fill: mid, stroke: st(dark, 1pt))
  pl(((124, 168), (140, 140), (196, 142), (210, 170)), fill: dark, stroke: st(dark, 1pt), close: true)
  // 面部（眼、鼻、嘴的简化）
  ln((150, 186), (160, 190), stroke: st(dark, 1.4pt))
  ln((178, 186), (188, 190), stroke: st(dark, 1.4pt))
  pl(((164, 192), (160, 222), (172, 222)), fill: light, stroke: st(dark, 0.6pt), close: true)
  ln((152, 240), (180, 240), stroke: st(dark, 1.2pt))
  // 躯干（上窄下宽的坐姿/立姿）
  pl(((150, 240), (182, 240), (214, 360), (228, 520), (220, 700), (200, 792), (130, 792),
      (112, 700), (106, 520), (120, 360)), fill: mid, stroke: st(dark, 1pt), close: true)
  // 胸腹刻线
  for y in (400, 440, 480, 620, 660) {
    ln((138, y), (196, y + 4), stroke: st(dark, 0.7pt))
  }
  // 手臂
  pl(((122, 300), (96, 470), (104, 650), (128, 640), (130, 470), (146, 320)), fill: dark, stroke: st(dark, 0.8pt), close: true)
  pl(((208, 300), (238, 470), (232, 650), (208, 640), (206, 470), (190, 320)), fill: dark, stroke: st(dark, 0.8pt), close: true)
  // 底座
  pl(((112, 780), (206, 780), (216, 818), (104, 818)), fill: dark, stroke: st(rgb("#3d2016"), 0.8pt), close: true)

  // 右侧小像（坐姿，深色）
  ellipse(312, 742, 50, 13, fill: rgb("#ededed"))
  ellipse(304, 398, 32, 42, fill: dark, stroke: st(rgb("#3d2016"), 1pt))
  pl(((288, 380), (298, 356), (330, 358), (342, 384)), fill: rgb("#4a281c"), stroke: st(dark, 0.8pt), close: true)
  ln((294, 394), (302, 398), stroke: st(rgb("#2e1a12"), 1.2pt))
  ln((314, 394), (322, 398), stroke: st(rgb("#2e1a12"), 1.2pt))
  pl(((300, 430), (336, 430), (354, 520), (362, 660), (350, 734), (294, 734), (282, 660), (286, 520)),
     fill: mid, stroke: st(dark, 1pt), close: true)
  // 手臂抱于胸前
  pl(((286, 480), (330, 520), (356, 560), (348, 580), (316, 548), (286, 510)), fill: dark, stroke: st(dark, 0.7pt), close: true)
  // 双腿
  for y in (640, 680, 712) {
    ln((292, y), (352, y), stroke: st(dark, 0.9pt))
  }
})
