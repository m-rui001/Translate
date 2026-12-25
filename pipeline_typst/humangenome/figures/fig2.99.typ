// 图 2.99 —— 欧洲距今 10000–5000、5000–2500、2500–0 BP 及现代的等位基因频率地理分布
// 原图 1257×849，四面板地图
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1257
#let H = 849
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let grey = rgb("#c8c8c8")
  let cream = rgb("#fdf3ea")
  let blue = rgb("#3a6fd8")
  // 简化欧洲+地中海轮廓（经度 -10..40，纬度 30..70 映射到面板）
  let euro = ((0, 55), (2, 58), (5, 60), (8, 58), (10, 60), (12, 66), (16, 68), (22, 68), (26, 66), (30, 66), (34, 64), (38, 62), (40, 58), (36, 55), (32, 53), (30, 50), (32, 47), (30, 44), (36, 41), (34, 39), (28, 38), (24, 37), (22, 39), (20, 41), (18, 40), (15, 40), (13, 42), (10, 43), (6, 43), (3, 42), (-3, 40), (-6, 37), (-9, 40), (-9, 44), (-2, 46), (-2, 49), (-4, 50), (-6, 52), (-4, 55), (0, 55))
  let uk = ((-8, 50), (-6, 54), (-4, 58), (-2, 58), (0, 55), (-2, 52), (-4, 50), (-8, 50))
  let ire = ((-10, 53), (-9, 56), (-6, 56), (-5, 53), (-8, 51), (-10, 53))
  let scan = ((8, 60), (10, 63), (14, 67), (20, 68), (22, 64), (18, 60), (14, 58), (10, 58), (8, 60))
  let italy = ((9, 45), (12, 46), (14, 44), (17, 41), (18, 44), (14, 46), (12, 43), (10, 43), (9, 45))
  let spain = ((-9, 36), (-4, 37), (2, 37), (4, 42), (0, 44), (-4, 43), (-7, 44), (-9, 38), (-9, 36))
  let turkey = ((28, 41), (34, 42), (42, 40), (38, 37), (33, 38), (28, 40), (28, 41))
  let mapdraw(ox, oy, pw, ph, title, blobs, blueDots, tickVals) = {
    let lx = lonv => ox + (lonv + 12) / 56 * pw
    let ly = latv => oy + (72 - latv) / 44 * ph
    // 背景奶油色
    rect(ox, oy, ox + pw, oy + ph, fill: cream, stroke: st(ink, 0.6pt))
    // 海洋灰色（简化：整个区域为灰，陆地奶油色覆盖）
    rect(ox, oy, ox + pw, oy + ph, fill: rgb("#c2c2c2"), stroke: none)
    rect(ox + 3, oy + 2, ox + pw - 3, oy + ph - 2, fill: cream, stroke: none)
    // 欧洲陆地（奶油色块）
    for poly in (euro, uk, ire, scan, italy, spain, turkey) {
      pl(poly.map((la) => (lx(la.at(0)), ly(la.at(1)))), fill: cream, stroke: st(rgb("#e0d8d0"), 0.4pt), close: true)
    }
    // 灰色其他（北非/东欧）
    pl(((lx(-12), ly(36)), (lx(0), ly(36)), (lx(6), ly(32)), (lx(-12), ly(28))), fill: grey, stroke: none, close: true)
    pl(((lx(38), ly(68)), (lx(44), ly(68)), (lx(44), ly(28)), (lx(40), ly(28))), fill: cream, stroke: none, close: true)
    // 热区椭圆（橙/红）
    for (lon, lat, rx, ry, col, alpha) in blobs {
      let pts = ()
      for i in range(0, 25) {
        let t = i / 24 * 6.283
        pts.push((lx(lon) + rx / 56 * pw * calc.cos(t), ly(lat) + ry / 44 * ph * calc.sin(t)))
      }
      pl(pts, fill: col.transparentize(alpha), stroke: none, close: true)
    }
    // 蓝色采样点
    for (lon, lat) in blueDots {
      circle(lx(lon), ly(lat), 2.6, fill: blue, stroke: none)
    }
    txt(ox + pw / 2, oy - 7, title, size: 10pt, weight: "bold")
    for (i, lab) in ("0", "20", "40", "60", "80").enumerate() {
      let x = lx(i * 1.25)
      txt(x, oy + ph + 14, lab, size: 7pt)
    }
    for (i, lab) in ("30", "40", "50", "60", "70").enumerate() {
      
      let yy = oy + (72 - (30 + i * 10)) / 44 * ph
      txt(ox - 8, yy, lab, size: 7pt, anchor: "east", angle: 90deg)
    }
    // 色条
    let bx = ox + pw + 22
    let by = oy + ph * 0.25
    let bh = ph * 0.5
    let cols = (rgb("#7a1a1a"), rgb("#b83a1a"), rgb("#e07a30"), rgb("#f2b56a"), rgb("#fae0c0"), rgb("#ffffff"))
    for (i, c) in cols.enumerate() {
      rect(bx, by + i * bh / 5, bx + 8, by + (i + 1) * bh / 5, fill: c, stroke: st(ink, 0.3pt))
    }
    rect(bx, by, bx + 8, by + bh, stroke: st(ink, 0.6pt))
    for (i, v) in tickVals.enumerate() {
      let yy = by + (1 - v) * bh
      txt(bx + 12, yy, str(v), size: 6.5pt, anchor: "west")
    }
  }
  let dots1 = ((-2, 48), (-1, 49), (2, 52), (5, 54), (12, 50), (16, 49), (10, 44), (12, 46), (20, 51), (8, 42))
  let dots2 = ((-2, 48), (2, 52), (5, 54), (12, 50), (16, 49), (10, 44), (13, 45), (22, 52), (28, 55))
  let dots3 = ((-2, 48), (2, 52), (5, 54), (8, 56), (12, 50), (16, 49), (10, 46), (13, 44), (18, 48), (22, 52), (28, 56), (34, 50), (-2, 44))
  let dots4 = ((-2, 48), (2, 52), (5, 54), (8, 56), (12, 50), (16, 49), (10, 46), (13, 44), (18, 48), (22, 52), (28, 56), (34, 50), (-2, 44), (20, 60), (25, 62), (8, 58), (36, 55))
  mapdraw(60, 40, 430, 300, "10000–5000 BP", ((30, 50, 4, 4, rgb("#e07a30"), 75%),), dots1, (0.0, 0.1, 0.2, 0.3, 0.4, 0.5))
  mapdraw(680, 40, 430, 300, "5000–2500 BP", ((28, 52, 8, 6, rgb("#e07a30"), 75%), (34, 46, 3, 3, rgb("#e07a30"), 70%), (14, 48, 8, 4, rgb("#e07a30"), 85%),), dots2, (0.2, 0.4, 0.6, 0.8))
  mapdraw(60, 470, 430, 300, "2500–0 BP", ((6, 52, 12, 10, rgb("#f5a040"), 72%), (18, 48, 14, 10, rgb("#f5a040"), 72%), (30, 46, 10, 8, rgb("#f5a040"), 76%), (2, 42, 8, 6, rgb("#f5a040"), 80%), (38, 56, 4, 4, rgb("#f5a040"), 70%),), dots3, (0.2, 0.4, 0.6, 0.8))
  mapdraw(680, 470, 430, 300, "Present", ((4, 58, 10, 8, rgb("#c83a1a"), 60%), (10, 60, 12, 8, rgb("#e07a30"), 68%), (24, 58, 14, 8, rgb("#f5a040"), 72%), (10, 44, 8, 6, rgb("#e07a30"), 62%), (34, 50, 10, 6, rgb("#f5a040"), 74%), (20, 64, 8, 5, rgb("#e07a30"), 70%), (2, 44, 8, 6, rgb("#f5a040"), 78%), (38, 52, 8, 8, rgb("#f5a040"), 78%),), dots4, (0.2, 0.4, 0.6, 0.8))
})
