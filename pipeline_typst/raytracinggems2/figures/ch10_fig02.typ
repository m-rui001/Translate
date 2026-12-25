// ============================================================
// 图 10-2：棋盘格 Cornell 盒光线追踪测试场景
// 原图 ch10_fig02.png（849×376）：白色页面中央为黑白棋盘格房间
// （后墙、左右墙、天花板与地面），房间内悬浮一个棋盘格立方体，
// 右侧一个带径向棋盘格纹理的球体；底部为深绿色分隔线。
// 渲染图为矢量几何示意近似。
// ============================================================
#set page(width: 849pt, height: 376pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let whitec = rgb(238, 238, 238)
#let darkc = rgb(52, 52, 52)

// 四边形（4 个屏幕点）
#let quad(pts, fill, stroke: none) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.line(..q, close: true, fill: fill, stroke: stroke)
}
// 双线性插值：在四点四边形 A,B,C,D（按左上、右上、右下、左下）内取 (u,v)
#let bilerp(A, B, C, D, u, v) = {
  let x0 = A.at(0) + (B.at(0) - A.at(0)) * u
  let y0 = A.at(1) + (B.at(1) - A.at(1)) * u
  let x1 = D.at(0) + (C.at(0) - D.at(0)) * u
  let y1 = D.at(1) + (C.at(1) - D.at(1)) * u
  (x0 + (x1 - x0) * v, y0 + (y1 - y0) * v)
}

// 绘制透视棋盘格面：A 左上、B 右上、C 右下、D 左下；cols×rows 格
#let checker-face(A, B, C, D, cols, rows, c1: whitec, c2: darkc) = {
  for i in range(cols) {
    for j in range(rows) {
      let u0 = i / cols
      let u1 = (i + 1) / cols
      let v0 = j / rows
      let v1 = (j + 1) / rows
      let p00 = bilerp(A, B, C, D, u0, v0)
      let p10 = bilerp(A, B, C, D, u1, v0)
      let p11 = bilerp(A, B, C, D, u1, v1)
      let p01 = bilerp(A, B, C, D, u0, v1)
      quad((p00, p10, p11, p01), if calc.rem(i + j, 2) == 0 { c1 } else { c2 })
    }
  }
}
// 平面矩形棋盘（用于立方体面）
#let checker-rect(x0, y0, x1, y1, cols, rows, c1: whitec, c2: darkc) = {
  for i in range(cols) {
    for j in range(rows) {
      let xa = x0 + (x1 - x0) * i / cols
      let xb = x0 + (x1 - x0) * (i + 1) / cols
      let ya = y0 + (y1 - y0) * j / rows
      let yb = y0 + (y1 - y0) * (j + 1) / rows
      draw.rect(P(xa, ya), P(xb, yb), fill: if calc.rem(i + j, 2) == 0 { c1 } else { c2 }, stroke: none)
    }
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 376), fill: white, stroke: none)

  // ===== 房间各面（透视棋盘格） =====
  // 后墙
  checker-face((270, 44), (584, 44), (584, 281), (270, 281), 8, 8, c1: rgb(232, 232, 232), c2: rgb(62, 62, 62))
  // 天花板
  checker-face((242, 15), (608, 15), (584, 44), (270, 44), 9, 3, c1: rgb(214, 214, 214), c2: rgb(70, 70, 70))
  // 地面
  checker-face((270, 281), (584, 281), (608, 331), (242, 331), 8, 4, c1: rgb(226, 226, 226), c2: rgb(78, 78, 78))
  // 左墙
  checker-face((242, 15), (270, 44), (270, 281), (242, 331), 3, 8, c1: rgb(206, 206, 206), c2: rgb(56, 56, 56))
  // 右墙
  checker-face((608, 15), (584, 44), (584, 281), (608, 331), 3, 8, c1: rgb(214, 214, 214), c2: rgb(48, 48, 48))

  // ===== 房间开口边框 =====
  draw.rect(P(242, 15), P(608, 331), fill: none, stroke: 2pt + rgb(30, 30, 30))

  // ===== 悬浮立方体 =====
  // 顶面（透视四边形）
  let top = ((330, 112), (470, 112), (494, 90), (352, 90))
  // 顶面棋盘格（双线性）
  checker-face((352, 90), (494, 90), (470, 112), (330, 112), 5, 2, c1: rgb(242, 242, 242), c2: rgb(120, 120, 120))
  // 右侧面
  checker-face((470, 112), (494, 90), (494, 232), (470, 252), 2, 5, c1: rgb(206, 206, 206), c2: rgb(84, 84, 84))
  // 正面
  checker-rect(330, 112, 470, 252, 5, 5, c1: rgb(240, 240, 240), c2: rgb(42, 42, 42))
  draw.rect(P(330, 112), P(470, 252), fill: none, stroke: 1.4pt + rgb(24, 24, 24))
  // 立方体在地面的阴影
  quad(((340, 305), (486, 305), (510, 320), (322, 320)), rgb(40, 40, 40, 120))

  // ===== 右侧反射球（径向/环向棋盘格） =====
  let cx = 544
  let cy = 150
  let R = 48
  // 球体底色
  draw.circle(P(cx, cy), radius: R, fill: rgb(232, 232, 232), stroke: none)
  // 环 × 扇区棋盘格（仅绘制圆内部分）
  let rings = 5
  let sectors = 10
  for ri in range(rings) {
    let r0 = R * ri / rings
    let r1 = R * (ri + 1) / rings
    for si in range(sectors) {
      if calc.rem(ri + si, 2) == 0 {
        let a0 = si / sectors * 2 * calc.pi
        let a1 = (si + 1) / sectors * 2 * calc.pi
        let pts = ()
        let n = 5
        for k in range(n + 1) {
          let a = a0 + (a1 - a0) * k / n
          pts += (P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)),)
        }
        for k in range(n + 1) {
          let a = a1 + (a0 - a1) * k / n
          pts += (P(cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)),)
        }
        draw.line(..pts, close: true, fill: rgb(48, 48, 48), stroke: none)
      }
    }
  }
  // 球体高光与边缘
  draw.circle(P(cx - 16, cy - 18), radius: 14, fill: rgb(255, 255, 255, 150), stroke: none)
  draw.circle(P(cx, cy), radius: R, fill: none, stroke: 1.4pt + rgb(30, 30, 30))
  // 球体地面阴影
  quad(((516, 300), (572, 300), (590, 313), (498, 313)), rgb(30, 30, 30, 130))

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 352), P(836, 352), stroke: 5pt + rgb(0, 71, 49))
})
