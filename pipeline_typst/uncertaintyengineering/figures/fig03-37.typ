// =====================================================================
// 图 3.37 —— 3D 伺服压力机研发里程碑时间轴
// 原图：figures/fig03-37.png（1000×637 px）
// 语义：水平时间轴上有 8 个菱形节点（2008–2019），上下引线连接各阶段
//   的机器照片与说明文字（项目启动、详细草案、齿轮箱制造/装配、
//   冷启动、交付、婚礼）；照片以灰阶简化机器示意近似，文字全部保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 637
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1a1a")
#let lw = (paint: ink, thickness: 0.9pt)
#let thin = (paint: ink, thickness: 0.6pt)

#let txt(x, y, body, size: 10.5pt, anchor: "center", angle: 0deg) = {
  let c = text(font: ("Times New Roman", "Noto Sans SC"), size: size, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let ln(a, b, s: lw) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)
#let g(v) = rgb(int(calc.round(v * 255)), int(calc.round(v * 255)), int(calc.round(v * 255)))

// 机器照片简化示意：(x0,y0)-(x1,y1) 区域内绘制灰阶机械轮廓；kind 0..7 区分形态
#let photo(x0, y0, x1, y1, kind) = {
  let w = x1 - x0
  let h = y1 - y0
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#f2f2f2"), stroke: (paint: rgb("#cccccc"), thickness: 0.4pt))
  if kind == 0 {
    // 早期机柜式原型机
    draw.rect(P(x0 + w * 0.18, y0 + h * 0.36), P(x0 + w * 0.82, y0 + h * 0.42), fill: g(0.45), stroke: none)
    draw.rect(P(x0 + w * 0.40, y0 + h * 0.08), P(x0 + w * 0.62, y0 + h * 0.36), fill: g(0.62), stroke: none)
    draw.rect(P(x0 + w * 0.24, y0 + h * 0.46), P(x0 + w * 0.72, y0 + h * 0.90), fill: g(0.80), stroke: none)
    draw.rect(P(x0 + w * 0.32, y0 + h * 0.54), P(x0 + w * 0.50, y0 + h * 0.70), fill: g(0.35), stroke: none)
    draw.rect(P(x0 + w * 0.55, y0 + h * 0.58), P(x0 + w * 0.68, y0 + h * 0.80), fill: g(0.65), stroke: none)
  } else if kind == 1 {
    // 顶部：箱体 + 圆孔
    draw.rect(P(x0 + w * 0.12, y0 + h * 0.10), P(x0 + w * 0.62, y0 + h * 0.72), fill: g(0.66), stroke: none)
    draw.rect(P(x0 + w * 0.62, y0 + h * 0.16), P(x0 + w * 0.88, y0 + h * 0.74), fill: g(0.52), stroke: none)
    draw.circle(P(x0 + w * 0.34, y0 + h * 0.36), radius: w * 0.09 * u, fill: g(0.93), stroke: none)
    draw.circle(P(x0 + w * 0.74, y0 + h * 0.42), radius: w * 0.06 * u, fill: g(0.80), stroke: none)
    draw.rect(P(x0 + w * 0.30, y0 + h * 0.76), P(x0 + w * 0.68, y0 + h * 0.94), fill: g(0.35), stroke: none)
  } else if kind == 2 {
    // 顶部：开式 C 形机架带内部结构
    draw.rect(P(x0 + w * 0.10, y0 + h * 0.06), P(x0 + w * 0.30, y0 + h * 0.94), fill: g(0.62), stroke: none)
    draw.rect(P(x0 + w * 0.10, y0 + h * 0.06), P(x0 + w * 0.90, y0 + h * 0.24), fill: g(0.70), stroke: none)
    draw.rect(P(x0 + w * 0.70, y0 + h * 0.10), P(x0 + w * 0.88, y0 + h * 0.86), fill: g(0.72), stroke: none)
    for i in range(4) {
      let yy = y0 + h * (0.28 + i * 0.14)
      draw.line(P(x0 + w * 0.34, yy), P(x0 + w * 0.68, yy), stroke: (paint: g(0.5), thickness: 1.2pt))
    }
    draw.circle(P(x0 + w * 0.52, y0 + h * 0.52), radius: w * 0.10 * u, fill: g(0.85), stroke: (paint: g(0.5), thickness: 0.6pt))
  } else if kind == 3 {
    // 顶部：对称门式机身（圆角大框架）
    draw.line(P(x0 + w * 0.15, y0 + h * 0.85), P(x0 + w * 0.28, y0 + h * 0.20), P(x0 + w * 0.50, y0 + h * 0.08), P(x0 + w * 0.72, y0 + h * 0.20), P(x0 + w * 0.85, y0 + h * 0.85), close: true, fill: g(0.72), stroke: (paint: g(0.45), thickness: 0.6pt))
    draw.rect(P(x0 + w * 0.36, y0 + h * 0.26), P(x0 + w * 0.64, y0 + h * 0.60), fill: g(0.86), stroke: none)
    draw.circle(P(x0 + w * 0.50, y0 + h * 0.42), radius: w * 0.08 * u, fill: g(0.45), stroke: none)
    for i in range(3) {
      draw.rect(P(x0 + w * (0.34 + i * 0.11), y0 + h * 0.32), P(x0 + w * (0.41 + i * 0.11), y0 + h * 0.38), fill: g(0.55), stroke: none)
    }
    draw.rect(P(x0 + w * 0.30, y0 + h * 0.66), P(x0 + w * 0.70, y0 + h * 0.90), fill: g(0.60), stroke: none)
  } else if kind == 4 {
    // 顶部：车间中的整机（竖向高塔 + 背景）
    draw.rect(P(x0 + w * 0.20, y0 + h * 0.55), P(x0 + w * 0.80, y0 + h * 0.72), fill: g(0.50), stroke: none)
    draw.rect(P(x0 + w * 0.32, y0 + h * 0.14), P(x0 + w * 0.68, y0 + h * 0.55), fill: g(0.70), stroke: none)
    draw.rect(P(x0 + w * 0.42, y0 + h * 0.06), P(x0 + w * 0.58, y0 + h * 0.16), fill: g(0.55), stroke: none)
    draw.line(P(x0 + w * 0.30, y0 + h * 0.72), P(x0 + w * 0.18, y0 + h * 0.94), stroke: (paint: g(0.45), thickness: 1.4pt))
    draw.line(P(x0 + w * 0.70, y0 + h * 0.72), P(x0 + w * 0.82, y0 + h * 0.94), stroke: (paint: g(0.45), thickness: 1.4pt))
    draw.rect(P(x0 + w * 0.05, y0 + h * 0.10), P(x0 + w * 0.16, y0 + h * 0.90), fill: g(0.85), stroke: none)
    draw.rect(P(x0 + w * 0.84, y0 + h * 0.10), P(x0 + w * 0.96, y0 + h * 0.90), fill: g(0.85), stroke: none)
  } else if kind == 5 {
    // 底部：立式机柜原型机（1 t）
    draw.rect(P(x0 + w * 0.12, y0 + h * 0.05), P(x0 + w * 0.88, y0 + h * 0.95), fill: g(0.78), stroke: (paint: g(0.5), thickness: 0.6pt))
    draw.rect(P(x0 + w * 0.22, y0 + h * 0.12), P(x0 + w * 0.78, y0 + h * 0.55), fill: g(0.42), stroke: none)
    draw.rect(P(x0 + w * 0.28, y0 + h * 0.20), P(x0 + w * 0.62, y0 + h * 0.42), fill: g(0.88), stroke: none)
    draw.rect(P(x0 + w * 0.20, y0 + h * 0.62), P(x0 + w * 0.80, y0 + h * 0.88), fill: g(0.62), stroke: none)
    draw.rect(P(x0 + w * 0.34, y0 + h * 0.68), P(x0 + w * 0.66, y0 + h * 0.82), fill: g(0.85), stroke: none)
  } else if kind == 6 {
    // 底部：圆拱形机身
    draw.line(P(x0 + w * 0.10, y0 + h * 0.92), P(x0 + w * 0.16, y0 + h * 0.40), P(x0 + w * 0.34, y0 + h * 0.10), P(x0 + w * 0.66, y0 + h * 0.10), P(x0 + w * 0.84, y0 + h * 0.40), P(x0 + w * 0.90, y0 + h * 0.92), close: true, fill: g(0.70), stroke: (paint: g(0.45), thickness: 0.6pt))
    draw.rect(P(x0 + w * 0.36, y0 + h * 0.24), P(x0 + w * 0.64, y0 + h * 0.56), fill: g(0.86), stroke: none)
    for i in range(3) {
      draw.circle(P(x0 + w * (0.32 + i * 0.18), y0 + h * 0.64), radius: w * 0.07 * u, fill: g(0.42), stroke: none)
    }
    draw.rect(P(x0 + w * 0.42, y0 + h * 0.66), P(x0 + w * 0.58, y0 + h * 0.92), fill: g(0.90), stroke: none)
  } else {
    // 底部：齿轮箱内部装配（对称齿轮 + 框架）
    draw.rect(P(x0 + w * 0.04, y0 + h * 0.10), P(x0 + w * 0.96, y0 + h * 0.94), fill: g(0.55), stroke: none)
    for i in range(5) {
      let xx = x0 + w * (0.12 + i * 0.19)
      draw.line(P(xx, y0 + h * 0.12), P(xx, y0 + h * 0.92), stroke: (paint: g(0.85), thickness: 2.2pt))
    }
    for i in range(3) {
      let yy = y0 + h * (0.22 + i * 0.25)
      draw.line(P(x0 + w * 0.06, yy), P(x0 + w * 0.94, yy), stroke: (paint: g(0.82), thickness: 1.4pt))
    }
    for (cx, cy, rr) in ((0.24, 0.42, 0.13), (0.76, 0.52, 0.15), (0.50, 0.72, 0.11)) {
      draw.circle(P(x0 + w * cx, y0 + h * cy), radius: w * rr * u, fill: g(0.74), stroke: (paint: g(0.35), thickness: 1.2pt))
      draw.circle(P(x0 + w * cx, y0 + h * cy), radius: w * rr * 0.45 * u, fill: g(0.42), stroke: none)
    }
    // 右下角人物剪影
    draw.circle(P(x0 + w * 0.86, y0 + h * 0.80), radius: w * 0.045 * u, fill: g(0.25), stroke: none)
    draw.rect(P(x0 + w * 0.80, y0 + h * 0.84), P(x0 + w * 0.92, y0 + h * 0.98), fill: g(0.25), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 上排四张照片 ----------
  photo(160, 16, 249, 150, 1)   // 2009 研究版本
  photo(396, 16, 479, 144, 2)   // 2015 齿轮箱
  photo(638, 16, 747, 147, 3)   // 2018 下部冷启动
  photo(887, 16, 983, 150, 4)   // 2019 婚礼现场整机
  // ---------- 下排四张照片 ----------
  photo(57, 498, 115, 632, 5)   // 2008 1 t 原型机
  photo(294, 504, 383, 632, 6)  // 2011 详细草案
  photo(527, 498, 721, 622, 7)  // 2017 齿轮箱装配
  photo(779, 498, 970, 632, 0)  // 2019 交付现场

  // ---------- 时间轴主横线与箭头 ----------
  ln((8, 306), (990, 306), s: lw)
  draw.line(P(990, 306), P(970, 297), P(970, 315), close: true, fill: ink, stroke: none)

  // ---------- 8 个菱形节点 ----------
  let dxs = (38, 153, 274, 392, 510, 632, 753, 874)
  for dx in dxs {
    draw.line(P(dx, 306 - 14), P(dx + 14, 306), P(dx, 306 + 14), P(dx - 14, 306), close: true, fill: white, stroke: lw)
  }

  // ---------- 向上的引线（节点 2,4,6,8） ----------
  for dx in (153, 392, 632, 874) {
    ln((dx, 292), (dx, 158), s: thin)
  }
  // ---------- 向下的引线（节点 1,3,5,7） ----------
  for dx in (38, 274, 510, 753) {
    ln((dx, 320), (dx, 472), s: thin)
  }

  // ---------- 轴上/上排说明文字 ----------
  // 2009 项目启动
  txt(255, 196, [项目启动 3D 伺服], size: 10.5pt)
  txt(255, 220, [压力机研究版本], size: 10.5pt)
  txt(255, 244, [160 t], size: 10.5pt)
  txt(255, 268, [2009], size: 10.5pt)
  // 2015 齿轮箱
  txt(485, 196, [已制造并], size: 10.5pt)
  txt(485, 220, [安装齿轮箱], size: 10.5pt)
  txt(485, 268, [2015], size: 10.5pt)
  // 2018 下部冷启动
  txt(695, 196, [下部冷启动], size: 10.5pt)
  txt(695, 220, [与上部], size: 10.5pt)
  txt(695, 268, [2018], size: 10.5pt)
  // 2019 婚礼
  txt(919, 196, [婚礼], size: 10.5pt)
  txt(919, 268, [2019], size: 10.5pt)

  // ---------- 轴下排说明文字 ----------
  // 2008
  txt(72, 340, [2008], size: 10.5pt)
  txt(115, 364, [3D 伺服压力机], size: 10.5pt)
  txt(115, 389, [1 t 原型机], size: 10.5pt)
  // 2011
  txt(310, 340, [2011], size: 10.5pt)
  txt(345, 364, [首个详细草案], size: 10.5pt)
  txt(345, 389, [开始制造], size: 10.5pt)
  // 2017
  txt(535, 340, [2017], size: 10.5pt)
  txt(592, 362, [齿轮箱装配], size: 10.5pt)
  txt(560, 389, [齿轮箱], size: 10.5pt)
  txt(578, 415, [开始制造], size: 10.5pt)
  txt(555, 441, [下部], size: 10.5pt)
  // 2019
  txt(785, 340, [2019], size: 10.5pt)
  txt(785, 364, [交付], size: 10.5pt)
})
