// =====================================================================
// 图 6.2 —— (a)(b) 主动桁架 N=0 与 N=4 的构型对比；
//             (c) 最小桁架体积比 (V+ηN)/V0 随阻塞力 F_Block 与罚参数 η 的变化
// 原图：figures/fig06-02.png（1000×930）
// 说明：(c) 的三维曲面以规则点阵 + 灰度分级示意近似（定性/半定量）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 960
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))

// 顶部三角桁架：局部坐标按 S 缩放，保证 (a)(b) 两幅面板并排不重叠
#let S = 0.6
#let node(x, y, r: 4.5) = draw.circle(P(x, y), radius: r * u, fill: rgb("#f8f8f8"), stroke: st(0.9pt, rgb("#222222")))
#let truss(ox, oy, actuators: false) = {
  let X(x) = ox + x * S
  let Y(y) = oy + (y - 30) * S
  let nodes = ((0, 0), (178, 0), (356, 0), (522, 0), (668, 0), (78, 118), (250, 118), (420, 118), (560, 118),
    (150, 236), (330, 236), (500, 236), (250, 356), (410, 356))
  // 细灰腹杆（三角形网格）
  let thin = ((0, 5), (5, 1), (1, 6), (6, 2), (2, 7), (7, 3), (3, 8), (8, 4),
    (5, 6), (6, 7), (7, 8), (5, 9), (6, 9), (6, 10), (7, 10), (7, 11), (8, 11),
    (9, 10), (10, 11), (9, 12), (10, 12), (10, 13), (11, 13))
  for (ia, ib) in thin {
    let a = nodes.at(ia)
    let b = nodes.at(ib)
    ln((X(a.at(0)), Y(a.at(1))), (X(b.at(0)), Y(b.at(1))), t: 0.55pt, paint: rgb("#888888"))
  }
  // 粗黑边界杆（左右斜边与底边 V）
  let bold = ((0, 5), (5, 9), (9, 12), (4, 8), (8, 11), (11, 13))
  for (ia, ib) in bold {
    let a = nodes.at(ia)
    let b = nodes.at(ib)
    draw.line(P(X(a.at(0)), Y(a.at(1))), P(X(b.at(0)), Y(b.at(1))), stroke: st(2.6pt, black))
  }
  // 顶部弦杆
  if actuators {
    // 4 段作动器（粗黑）与 4 段被动段（浅灰）
    let top = ((0, 178), (178, 356), (356, 522), (522, 668))
    for (i, (xa, xb)) in top.enumerate() {
      let x0 = X(xa)
      let x1 = X(xb)
      let y = Y(0)
      if calc.rem(i, 2) == 0 {
        ln((x0, y), (x1, y), t: 2.6pt, paint: black)
      } else {
        ln((x0 + 6, y), (x1 - 6, y), t: 4.6pt, paint: rgb("#cccccc"))
        ln((x0, y), (x0 + 6, y), t: 2.6pt, paint: black)
        ln((x1 - 6, y), (x1, y), t: 2.6pt, paint: black)
      }
    }
  } else {
    ln((X(0), Y(0)), (X(668), Y(0)), t: 2.6pt, paint: black)
  }
  // 两内部斜撑（粗黑）
  ln((X(150), Y(236)), (X(250), Y(356)), t: 2.5pt, paint: black)
  ln((X(410), Y(236)), (X(250), Y(356)), t: 2.5pt, paint: black)
  // 节点圆
  for (nx, ny) in nodes { node(X(nx), Y(ny)) }
  // 两侧支座（三角 + 斜线阴影）
  for bx in (250, 410) {
    let x = X(bx)
    let by = Y(356)
    draw.line(P(x, by), P(x - 9 * S, by + 12 * S), P(x + 9 * S, by + 12 * S), close: true, fill: white, stroke: st(0.7pt, black))
    ln((x - 16 * S, by + 12 * S), (x + 16 * S, by + 12 * S), t: 0.9pt)
    for k in range(6) {
      let xx = x - 16 * S + k * 6.4 * S
      ln((xx, by + 12 * S), (xx - 5 * S, by + 20 * S), t: 0.6pt)
    }
  }
  // 两端向下灰色箭头（载荷）
  for (ax, dir) in ((X(0), 1), (X(668), -1)) {
    let ay = Y(0) - 8 * S
    draw.line(P(ax + dir * 4, ay - 4), P(ax + dir * 4, ay + 22), stroke: st(1.3pt, rgb("#888888")), mark: (end: "stealth", fill: rgb("#888888"), scale: 0.45))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a)(b) 桁架对比 ============
  txt(245, 34, [$N = 0 : V_0$], size: 13pt)
  truss(45, 82, actuators: false)
  txt(245, 340, [(a)], size: 12pt)
  txt(745, 34, [$N = 4 : V << V_0$], size: 13pt)
  truss(545, 82, actuators: true)
  txt(745, 340, [(b)], size: 12pt)

  // ============ (c) 三维曲面点阵 ============
  // 坐标轴：原点 (100, 760)；x(F_Block) → (720, 760)；z → (100, 520)；深度方向 η → (280, 670)
  let ox = 100
  let oy = 760
  let dx = 620
  let dz = 240
  let ddep = (180, -90)
  // 底面边框
  ln((ox, oy), (ox + dx, oy), t: 1pt, paint: rgb("#666666"))
  ln((ox, oy), (ox + ddep.at(0), oy + ddep.at(1)), t: 1pt, paint: rgb("#666666"))
  ln((ox + ddep.at(0), oy + ddep.at(1)), (ox + dx + ddep.at(0), oy + ddep.at(1)), t: 1pt, paint: rgb("#666666"))
  ln((ox + dx, oy), (ox + dx + ddep.at(0), oy + ddep.at(1)), t: 1pt, paint: rgb("#666666"))
  // z 轴
  ln((ox, oy), (ox, oy - dz), t: 1pt, paint: rgb("#666666"))
  ln((ox, oy - dz), (ox + dx, oy - dz), t: 0.8pt, paint: rgb("#aaaaaa"))
  ln((ox + dx, oy - dz), (ox + dx + ddep.at(0), oy - dz + ddep.at(1)), t: 0.8pt, paint: rgb("#aaaaaa"))
  ln((ox, oy - dz), (ox + ddep.at(0), oy - dz + ddep.at(1)), t: 0.8pt, paint: rgb("#aaaaaa"))
  ln((ox + ddep.at(0), oy - dz + ddep.at(1)), (ox + dx + ddep.at(0), oy - dz + ddep.at(1)), t: 0.8pt, paint: rgb("#aaaaaa"))
  // 轴标签与刻度（与轴标题保持间距）
  txt(78, oy, "0.93", size: 11.5pt)
  txt(78, oy - dz, "1", size: 11.5pt)
  txt(ox + 18, oy + 22, "0", size: 11.5pt)
  txt(ox + dx, oy + 22, "4", size: 11.5pt)
  txt(ox + dx + ddep.at(0) - 12, oy + ddep.at(1) - 26, "200", size: 11.5pt)
  txt(ox + dx + ddep.at(0) + 14, oy + ddep.at(1) + 22, "0", size: 11.5pt)
  draw.content(P(38, 640), text(size: 12pt, rotate(-90deg, reflow: true)[最小桁架体积 $(V + eta N) \/ V_0$]), anchor: "center", padding: 0pt)
  txt(410, 822, [作动器性能以], size: 12.5pt, style: "italic")
  txt(410, 848, [阻塞力 $F_"Block"$（N）], size: 12.5pt, style: "italic")
  txt(790, 878, [作动器惩罚], size: 12.5pt, style: "italic", rot: -26deg)
  txt(822, 906, [参数 $eta$], size: 12.5pt, style: "italic", rot: -26deg)

  // 曲面点阵：η 方向 0..4（8 步），F_Block 0..200（20 步）
  // 高度 vs(F, η)：随 F 增大而略降、η 增大而下降；小 F 时饱和平坦
  for eta-i in range(0, 9) {
    let eta = eta-i / 2   // 0..4
    for fb-i in range(0, 21) {
      let fb = fb-i * 10
      let loss = 0.022 * (1 - calc.exp(-fb / 55)) + 0.012 * eta * (1 - calc.exp(-fb / 70)) + 0.004 * eta
      let z = 1 - loss
      // 投影
      let px = ox + fb / 200 * dx + (eta / 4) * ddep.at(0)
      let py = oy + (eta / 4) * ddep.at(1) - (z - 0.93) / 0.07 * dz
      // 颜色：顶部前缘（大 F? 实际高值区在左后）→ 黑/灰/白
      let fill = if z > 0.985 { rgb("#111111") } else if z > 0.975 { rgb("#777777") } else if z > 0.965 { rgb("#b8b8b8") } else { rgb("#f4f4f4") }
      draw.circle(P(px, py), radius: (if z > 0.985 { 6 } else { 4.8 }) * u, fill: fill, stroke: st(0.5pt, rgb("#999999")))
    }
  }

  // 右侧图例（N = 0..4）
  txt(925, 468, [$N$], size: 13pt)
  ln((925, 488), (925, 640), t: 0.8pt, paint: rgb("#999999"))
  for (i, col) in ((0, rgb("#111111")), (1, rgb("#555555")), (2, rgb("#888888")), (3, rgb("#b8b8b8")), (4, rgb("#f4f4f4"))) {
    let yy = 640 - i * 38
    ln((925, yy), (939, yy), t: 0.6pt, paint: rgb("#999999"))
    draw.circle(P(949, yy), radius: 6 * u, fill: col, stroke: st(0.5pt, rgb("#999999")))
    txt(966, yy, str(4 - i), size: 11.5pt)
  }
  txt(500, 920, [(c)], size: 12pt)
})
