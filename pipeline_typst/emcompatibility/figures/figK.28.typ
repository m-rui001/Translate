// 图 K.28 IEC 61000-4-3 RF 抗扰度测试装置（横向内容旋转 90° 排布，与原图一致）
// CeTZ 手绘：屏蔽室透视图、EUT 与绝缘支撑、天线、场发生设备、滤波器、吸波材料与标注。
#import "./_kit.typ": *

#fig(514, 648, 11.5, u => {
  let Wp = 648.0
  let Q(x, y) = (y * u, -(Wp - x) * u)
  let L(a, b, t: 1pt, col: black) = draw.line(Q(a.at(0), a.at(1)), Q(b.at(0), b.at(1)), stroke: t + col)
  let R(x0, y0, x1, y1, t: 1pt, col: black, fill: none) = {
    let p = ((x0, y0), (x1, y0), (x1, y1), (x0, y1))
    draw.line(..p.map(q => Q(q.at(0), q.at(1))), close: true, stroke: t + col, fill: fill)
  }
  let T(x, y, body, size: 7.2pt, anchor: "center") = {
    let a = if anchor == "left" { "south" } else if anchor == "right" { "north" } else { "center" }
    draw.content(Q(x, y), anchor: a, text(size: size, rotate(-90deg, reflow: true, body)))
  }
  let bl = rgb("#1f5fa8")
  // 屏蔽室透视线框
  L((20, 60), (400, 60), t: 1.1pt); L((20, 60), (20, 330), t: 1.1pt); L((20, 330), (400, 330), t: 1.1pt)
  L((400, 60), (620, 150), t: 1.1pt); L((620, 150), (620, 420), t: 1.1pt); L((400, 330), (620, 420), t: 1.1pt)
  L((20, 60), (240, 150), t: 0.8pt, col: gray); L((240, 150), (620, 150), t: 0.8pt, col: gray); L((240, 150), (240, 420), t: 0.8pt, col: gray)
  // 均匀场区虚线
  draw.line(..((245, 200), (400, 200), (400, 300), (245, 300)).map(q => Q(q.at(0), q.at(1))), close: true, stroke: (paint: ink, thickness: 0.8pt, dash: (4pt, 3pt)))
  // EUT 蓝色小盒
  R(330, 215, 372, 258, t: 1.3pt, col: bl, fill: rgb("#e8f0fb"))
  T(351, 236, [EUT], size: 7pt)
  // 绝缘支撑桌（0.8m 高）
  L((300, 280), (410, 280), t: 1.3pt); L((300, 300), (410, 300), t: 1.3pt)
  L((315, 280), (315, 300), t: 1pt); L((395, 280), (395, 300), t: 1pt)
  T(355, 292, [0.8m高非], size: 6.8pt)
  // 天线（对数周期：竖线 + 多个横振子）
  L((285, 150), (285, 285), t: 1.2pt)
  for k in range(6) {
    let yy = 165 + k * 18
    let half = 16 + k * 4
    L((285 - half, yy), (285 + half, yy), t: 1.1pt)
  }
  // 场发生设备（带斜线填充的方块）
  R(255, 100, 315, 145, t: 1.1pt, col: rgb("#333333"), fill: rgb("#cfcfcf"))
  for k in range(7) { L((260 + k * 7, 100), (255 + k * 7, 145), t: 0.5pt, col: gray) }
  T(285, 122, [射频场], size: 7pt)
  // 测量设备
  R(210, 350, 265, 395, t: 1.1pt, col: rgb("#333333"), fill: rgb("#e5e5e5"))
  T(237, 372, [测量], size: 6.8pt)
  // 吸波材料（斜线阴影板）
  R(360, 320, 455, 375, t: 1.1pt, col: rgb("#333333"), fill: rgb("#dedede"))
  for k in range(12) { L((362 + k * 8, 325), (368 + k * 8, 370), t: 0.5pt, col: gray) }
  // 电源滤波器
  R(55, 85, 100, 120, t: 1.1pt, col: rgb("#333333"), fill: rgb("#e5e5e5"))
  T(78, 102, [传入], size: 6.4pt)
  // 互连与穿透电缆（曲线）
  draw.catmull(..((101, 102), (180, 95), (245, 110), (300, 150)).map(q => Q(q.at(0), q.at(1))), stroke: 1.4pt + bl)
  draw.catmull(..((237, 350), (280, 350), (330, 310), (320, 300)).map(q => Q(q.at(0), q.at(1))), stroke: 1.4pt + bl)
  // 标注文字与引线
  T(90, 27, [均匀场面积], size: 7.4pt, anchor: "left")
  L((150, 30), (290, 210), t: 0.6pt, col: ink)
  T(150, 455, [射频场\发电\天线], size: 7.2pt, anchor: "left")
  L((200, 440), (280, 290), t: 0.6pt, col: ink)
  T(500, 240, [互连电缆], size: 7.2pt, anchor: "left")
  L((480, 240), (410, 245), t: 0.6pt, col: ink)
  T(520, 320, [室穿透电缆], size: 7.2pt, anchor: "left")
  L((510, 320), (400, 300), t: 0.6pt, col: ink)
  T(60, 440, [互连\滤波器], size: 7.2pt, anchor: "left")
  T(560, 160, [射频场产生\设备], size: 7.2pt, anchor: "left")
  L((540, 175), (315, 125), t: 0.6pt, col: ink)
  T(620, 280, [\半消声室\情况下可选消声材料以减少反射], size: 7pt, anchor: "left")
  L((600, 290), (455, 350), t: 0.6pt, col: ink)
  T(640, 470, [备注：为清楚起见，省略了墙壁和天花板内衬的吸收器。], size: 7pt, anchor: "left")
  T(150, 335, [互连\滤波器], size: 7.2pt, anchor: "left")
})
