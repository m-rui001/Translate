// =====================================================================
// 图 6.14 —— 温度-压力-转变率三维响应曲面（三幅并列，CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_14.png（1050×340 px）
//
// 绘制约定：
//   * 三幅子图横向等距排布（每幅宽 350 px），坐标系与投影完全相同；
//   * 三维盒体：底面菱形四角 A(左)、B(前)、C(右)、D(后)，竖轴高 H=175 px；
//     温度沿 A→B 方向（85~120 ℃），压力沿 B→C 方向（20~30 bar），
//     竖轴为转变率（0.3~1.0）；
//   * 灰色网格曲面由高度场 h(u,v) 投影生成（13×13 网格，逐格浅灰填充 +
//     灰色网线）；第一幅图叠加黑色实验点，第三幅图叠加蓝色高值区域。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1050×340，宽 18 cm
#let u = 18 / 1050
#set page(width: 18cm, height: 340 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: black, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 三维投影（局部坐标，单位 px）：
// 底面 A=(15,232) 左后、B=(200,312) 前、C=(340,252) 右、D=(155,172) 后
// 竖直方向 (0,-H)，H=175
// ---------------------------------------------------------------------
// 每幅子图占宽 350 px：盒体右缘 C 取 x≈284，使刻度与“转变/压力”均落在本幅内
#let H = 125
#let AX = 15;  #let AY = 220
#let E1X = 190; #let E1Y = 60   // A→B：温度方向
#let E2X = 79; #let E2Y = -60   // B→C：压力方向
// 任意 (u 温度 0~1, v 压力 0~1, h 转变率 0.3~1) → 局部像素坐标
#let proj(uu, vv, h) = {
  let zn = (h - 0.3) / 0.7
  (AX + uu * E1X + vv * E2X, AY + uu * E1Y + vv * E2Y - H * zn)
}

// 高度场：转变率随压力显著上升（S 形）、随温度略升
//   v=0 时 0.36~0.51；v=1 时 0.79~1.0
#let hfield(uu, vv) = {
  let s0 = 1 / (1 + calc.exp(2.25))
  let s1 = 1 / (1 + calc.exp(-2.75))
  let s = (1 / (1 + calc.exp(-(vv - 0.42) * 9)) - s0) / (s1 - s0)
  0.36 + 0.15 * uu + (0.43 + 0.06 * uu) * s
}

// 网格线样式
#let wire = stroke(paint: rgb("#6E6E6E"), thickness: 0.55pt)
#let boxl = stroke(paint: rgb("#7A7A7A"), thickness: 0.6pt)

// 绘制一幅子图：ox 为横向偏移；dots 为黑点列表 (u,v)；blue 为蓝色区域列表
#let panel(ox, dots: (), blue: ()) = {
  // 局部 → 画布坐标（像素）
  let Q(x, y) = P(x + ox, y)

  // -------------------------------------------------------------------
  // 1. 盒体：8 个顶点
  // -------------------------------------------------------------------
  let A = (AX, AY)
  let B = (AX + E1X, AY + E1Y)
  let C = (AX + E1X + E2X, AY + E1Y + E2Y)
  let D = (AX + E2X, AY + E2Y)
  let top(p) = (p.at(0), p.at(1) - H)

  // 背面墙与底面的网格（温度 6 等分、压力 4 等分、竖向 6 等分）
  for k in range(1, 6) {
    // 左后墙（A-D 边）：竖线
    let t = k / 6
    let p0 = (A.at(0) + t * (D.at(0) - A.at(0)), A.at(1) + t * (D.at(1) - A.at(1)))
    draw.line(Q(p0.at(0), p0.at(1)), Q(p0.at(0), p0.at(1) - H), stroke: wire)
    // 右后墙（D-C 边）：竖线
    let t2 = k / 6
    let p1 = (D.at(0) + t2 * (C.at(0) - D.at(0)), D.at(1) + t2 * (C.at(1) - D.at(1)))
    draw.line(Q(p1.at(0), p1.at(1)), Q(p1.at(0), p1.at(1) - H), stroke: wire)
  }
  // 温度方向网格（沿 A→B 与 D→C）
  for k in range(1, 6) {
    let t = k / 6
    // 底面
    draw.line(Q(A.at(0) + t * E1X, AY + t * E1Y), Q(D.at(0) + t * E1X, D.at(1) + t * E1Y), stroke: wire)
    // 左后墙竖网格（温度向）
    draw.line(Q(A.at(0) + t * E1X, AY + t * E1Y), Q(A.at(0) + t * E1X, AY + t * E1Y - H), stroke: wire)
    // 右后墙
    draw.line(Q(D.at(0) + t * E1X, D.at(1) + t * E1Y), Q(D.at(0) + t * E1X, D.at(1) + t * E1Y - H), stroke: wire)
  }
  // 压力方向网格（底面与两侧墙）
  for k in range(1, 4) {
    let t = k / 4
    let ex = E2X * t
    let ey = E2Y * t
    draw.line(Q(AX + ex, AY + ey), Q(AX + E1X + ex, AY + E1Y + ey), stroke: wire)
    draw.line(Q(AX + ex, AY + ey), Q(AX + ex, AY + ey - H), stroke: wire)
    draw.line(Q(AX + E1X + ex, AY + E1Y + ey), Q(AX + E1X + ex, AY + E1Y + ey - H), stroke: wire)
  }
  // 盒体主棱
  draw.line(Q(A.at(0), A.at(1)), Q(D.at(0), D.at(1)), Q(C.at(0), C.at(1)), stroke: boxl)
  draw.line(Q(A.at(0), A.at(1)), Q(B.at(0), B.at(1)), Q(C.at(0), C.at(1)), stroke: boxl)
  draw.line(Q(A.at(0), A.at(1)), Q(A.at(0), A.at(1) - H), stroke: boxl)
  draw.line(Q(D.at(0), D.at(1)), Q(D.at(0), D.at(1) - H), stroke: boxl)
  draw.line(Q(C.at(0), C.at(1)), Q(C.at(0), C.at(1) - H), stroke: boxl)
  draw.line(Q(A.at(0), A.at(1) - H), Q(D.at(0), D.at(1) - H), Q(C.at(0), C.at(1) - H), stroke: boxl)

  // -------------------------------------------------------------------
  // 2. 曲面：13×13 网格，逐格填充浅灰 + 灰色网线
  // -------------------------------------------------------------------
  let n = 12
  // 从远端（v 大）向近端（v 小）绘制，保证遮挡关系正确
  for jj in range(0, n) {
    let j = n - 1 - jj
    for ii in range(0, n) {
      let i = n - 1 - ii
      let u0 = i / n; let u1 = (i + 1) / n
      let v0 = j / n; let v1 = (j + 1) / n
      let p00 = proj(u0, v0, hfield(u0, v0))
      let p10 = proj(u1, v0, hfield(u1, v0))
      let p11 = proj(u1, v1, hfield(u1, v1))
      let p01 = proj(u0, v1, hfield(u0, v1))
      // 按局部高度做灰阶明暗（高值区偏亮，低值区偏暗）
      let hm = (hfield(u0, v0) + hfield(u1, v0) + hfield(u1, v1) + hfield(u0, v1)) / 4
      let g = int(calc.round(178 + 58 * (hm - 0.36) / 0.64))
      draw.line(
        Q(p00.at(0), p00.at(1)), Q(p10.at(0), p10.at(1)),
        Q(p11.at(0), p11.at(1)), Q(p01.at(0), p01.at(1)),
        close: true,
        fill: rgb(g, g, g),
        stroke: stroke(paint: rgb("#6E6E6E"), thickness: 0.5pt),
      )
    }
  }

  // -------------------------------------------------------------------
  // 3. 蓝色高值区域（第三幅图）
  // -------------------------------------------------------------------
  for (ua, ub, va, vb) in blue {
    // 按网格小格填充蓝色（覆盖相应 (u,v) 区域）
    let m = 10
    for ii in range(0, m) {
      for jj in range(0, m) {
        let u0 = ua + (ub - ua) * ii / m
        let u1 = ua + (ub - ua) * (ii + 1) / m
        let v0 = va + (vb - va) * jj / m
        let v1 = va + (vb - va) * (jj + 1) / m
        let p00 = proj(u0, v0, hfield(u0, v0))
        let p10 = proj(u1, v0, hfield(u1, v0))
        let p11 = proj(u1, v1, hfield(u1, v1))
        let p01 = proj(u0, v1, hfield(u0, v1))
        draw.line(
          Q(p00.at(0), p00.at(1)), Q(p10.at(0), p10.at(1)),
          Q(p11.at(0), p11.at(1)), Q(p01.at(0), p01.at(1)),
          close: true, fill: rgb("#4FA8E0"), stroke: none,
        )
      }
    }
  }

  // -------------------------------------------------------------------
  // 4. 黑色数据点（第一幅图）
  // -------------------------------------------------------------------
  for (du, dv) in dots {
    let p = proj(du, dv, hfield(du, dv))
    draw.circle(Q(p.at(0), p.at(1)), radius: 4 * u, fill: rgb("#333333"), stroke: none)
  }

  // -------------------------------------------------------------------
  // 5. 坐标刻度与文字（位置对应原图）
  // -------------------------------------------------------------------
  // 温度刻度：85、90、95、100、105、110、115、120（沿 A→B 边外侧）
  for (i, txt) in ("85", "90", "95", "100", "105", "110", "115", "120").enumerate() {
    let t = i / 7
    let px = AX + t * E1X
    let py = AY + t * E1Y + 13
    if i == 7 {
      // 末端 “120” 右对齐，给压力轴起点的 “20” 留出空隙（原图两数分开）
      draw.content(Q(px - 3, py), text(size: 7.5pt, txt), anchor: "east")
    } else {
      draw.content(Q(px - 4, py), text(size: 7.5pt, txt), anchor: "center")
    }
  }
  // 压力刻度：20、26、28、30（沿 B→C 边外侧）
  for (i, txt) in ("20", "26", "28", "30").enumerate() {
    let t = i / 3
    // 下移 14px，避免与竖轴底部的 0.3 刻度数字相压
    let px = AX + E1X + t * E2X + 5
    let py = AY + E1Y + t * E2Y + 15
    draw.content(Q(px, py), text(size: 7.5pt, txt), anchor: "west")
  }
  // 竖轴刻度：0.3~1.0（位于 C 棱右侧）
  for (i, txt) in ("0.3", "0.4", "0.5", "0.6", "0.7", "0.8", "0.9", "1.0").enumerate() {
    let h = 0.3 + i * 0.1
    let zn = (h - 0.3) / 0.7
    let py = C.at(1) - H * zn
    draw.content(Q(C.at(0) + 8, py), text(size: 7.5pt, txt), anchor: "west")
  }
  // 轴标题（均须落在本幅 350 px 宽度内）
  draw.content(Q(110, 308), text(size: 18pt)[温度/℃], anchor: "center")
  draw.content(Q(296, 288), text(size: 18pt)[压力], anchor: "center")
  draw.content(Q(333, 124), text(size: 8.5pt)[转变], anchor: "center")
  // 原图“bar”位于压力轴 28 刻度外侧下方（斜排），不得压住竖轴刻度数字
  draw.content(Q(294, 253), text(size: 8.5pt)[bar], anchor: "center", angle: -45deg)
}

#canvas({
  // 白色画布底板：固定边界
  draw.rect(P(0, 0), P(1050, 340), fill: white, stroke: none)

  // 第一幅：实验数据点
  panel(0, dots: (
    (0.08, 0.70), (0.12, 0.48), (0.18, 0.30), (0.28, 0.22), (0.40, 0.25),
    (0.30, 0.55), (0.50, 0.85), (0.62, 0.65), (0.55, 0.42), (0.72, 0.55),
    (0.82, 0.78), (0.90, 0.60), (0.95, 0.40), (0.78, 0.20),
  ))
  // 第二幅：无叠加
  panel(350)
  // 第三幅：蓝色高值区（右上角、中部、左下）
  panel(700, blue: (
    (0.64, 0.86, 0.78, 1.0),   // 右上角（脊顶）小片
    (0.34, 0.54, 0.42, 0.70),  // 中部大块
    (0.34, 0.54, 0.10, 0.26),  // 中下部块
    (0.05, 0.18, 0.04, 0.14),  // 左下角贴边小块
  ))
})
