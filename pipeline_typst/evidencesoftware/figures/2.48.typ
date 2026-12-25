// 图 2.48 —— 容器相对宽度对“杯/碗”分类选择的影响
// 原图：figures/2.48.png（744×1493）
// 说明：上方为不同宽度的杯形/碗形刺激（红/绿轮廓），下方折线图为选择占比（%）；
// 实线为“杯”，虚线为“碗”，红=杯，青=碗。
#import "hug13_kit.typ": *

#fig(744, 1493, wcm: 10.5, (u, P) => {
  let redc = rgb("#e02020")
  let cyanc = rgb("#00d0e0")

  // 画一个杯子：cx, cy 为杯身中心，w/h 为尺寸，col 为轮廓色，squash 控制碗化程度
  let cup(cx, cy, w, h, col, bowl: 0.0) = {
    let hw = w / 2
    let hh = h / 2
    let top-w = hw * (1.0 + 0.18 * bowl)
    let bot-w = hw * (0.72 - 0.30 * bowl)
    // 杯身轮廓（上宽下窄，碗则更扁更圆）
    poly(u, ((cx - top-w, cy - hh), (cx + top-w, cy - hh), (cx + bot-w, cy + hh - 6 * bowl), (cx - bot-w, cy + hh - 6 * bowl)), fill: white, color: col, w: 2.4pt)
    // 杯口椭圆
    let rim = ()
    for i in range(41) {
      let a = i / 40 * 2 * calc.pi
      rim.push((cx + top-w * calc.cos(a), cy - hh + 5 * calc.sin(a)))
    }
    line(u, rim, color: col, w: 2.4pt)
    // 右侧把手（椭圆环）
    let hx = cx + top-w + 9
    let hy = cy - 2
    let handle = ()
    for i in range(33) {
      let a = i / 32 * 2 * calc.pi
      handle.push((hx + 14 * calc.cos(a), hy + (hh * 0.52) * calc.sin(a)))
    }
    line(u, handle, color: col, w: 2.4pt)
  }
  // 上排 5 个杯（宽度逐渐增加，颜色黑→暗红→红）
  cup(172, 72, 44, 42, ink)
  cup(290, 78, 58, 50, rgb("#5a1010"))
  cup(405, 80, 72, 58, rgb("#8a1818"))
  cup(520, 76, 86, 68, rgb("#b01818"))
  cup(636, 62, 96, 82, redc)
  // 左侧竖列 4 个杯（绿色系，宽度逐渐增加）
  cup(172, 200, 48, 42, rgb("#1a5a1a"))
  cup(172, 322, 58, 50, rgb("#1a7a1a"))
  cup(172, 442, 70, 58, rgb("#20a020"))
  cup(172, 562, 84, 66, rgb("#30d030"))

  // ============ 下方折线图 ============
  let X(v) = 137 + (v - 1.0) / 1.5 * 593
  let Y(v) = 1440 - v * 6.9
  line(u, ((135, 750), (135, 1440)), color: ink, w: 1.6pt)
  line(u, ((135, 1440), (730, 1440)), color: ink, w: 1.6pt)
  for v in (1.0, 1.2, 1.4, 1.6, 1.8, 2.0, 2.2, 2.4) {
    line(u, ((X(v), 1440), (X(v), 1431)), color: ink, w: 1.3pt)
    txt(u, X(v), 1472, str(v), size: 8.5pt)
  }
  for v in (0, 20, 40, 60, 80, 100) {
    line(u, ((135, Y(v)), (144, Y(v))), color: ink, w: 1.3pt)
    txt(u, 120, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 420, 1484, [容器相对宽度], size: 9.75pt)
  txt(u, 50, 1100, [选择占比（%）], size: 9.75pt, rot: -90deg)

  // 实线：杯（红）、碗（青）
  let cup-solid = ((1.0, 70), (1.2, 70), (1.5, 20), (2.0, 0), (2.5, 0))
  let bowl-solid = ((1.0, 0), (1.2, 10), (1.5, 50), (2.0, 60), (2.5, 50))
  let cup-dash = ((1.0, 100), (1.2, 87), (1.5, 87), (1.8, 30), (2.0, 28), (2.5, 20))
  let bowl-dash = ((1.8, 0), (2.0, 4), (2.3, 12), (2.5, 24))
  line(u, cup-solid.map(p => (X(p.at(0)), Y(p.at(1)))), color: redc, w: 1.8pt)
  line(u, bowl-solid.map(p => (X(p.at(0)), Y(p.at(1)))), color: cyanc, w: 1.8pt)
  line(u, cup-dash.map(p => (X(p.at(0)), Y(p.at(1)))), color: redc, w: 1.8pt, dash: "dashed")
  line(u, bowl-dash.map(p => (X(p.at(0)), Y(p.at(1)))), color: cyanc, w: 1.8pt, dash: "dashed")

  // 图例
  swatch(u, 495, 860, 26, fill: redc, color: ink, w: 1.8pt)
  txt(u, 590, 880, [杯], size: 11pt)
  swatch(u, 495, 912, 26, fill: cyanc, color: ink, w: 1.8pt)
  txt(u, 590, 932, [碗], size: 11pt)
})
