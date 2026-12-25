// =====================================================================
// 图 ch10_fig03 —— 全球中尺度涡（AE 反气旋涡 / CE 气旋涡）空间分布
// 原图 925×487：全球投影地图（60°S~60°N），陆地灰，海洋白，
// 紫点=AE，青点=CE；图例左上
// 注：底图海岸线与涡旋散点为示意近似（按纬度带密度分布生成）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 487
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 地图边界（椭圆投影近似）
#let mx0 = 30
#let mx1 = 895
#let my0 = 34
#let my1 = 448
#let cx = (mx0 + mx1) / 2
#let cy = (my0 + my1) / 2
#let rx = (mx1 - mx0) / 2
#let ry = (my1 - my0) / 2
// 经纬度 → 像素（等距圆柱裁剪到椭圆内）
#let Lon(lon) = mx0 + (lon + 180) / 360 * (mx1 - mx0)
#let Lat(lat) = my1 - (lat + 70) / 140 * (my1 - my0)

// 简化大陆多边形（经度, 纬度）
#let land = (
  // 北美
  ((-168, 65), (-140, 70), (-95, 72), (-60, 60), (-55, 48), (-75, 25), (-97, 18), (-105, 30), (-125, 45), (-150, 60)),
  // 南美
  ((-82, 12), (-60, 10), (-35, -8), (-40, -25), (-55, -40), (-70, -55), (-75, -20), (-80, 0)),
  // 欧洲+亚洲
  ((-10, 36), (-10, 60), (10, 70), (40, 72), (100, 75), (160, 72), (175, 62), (150, 40), (120, 30), (105, 10), (95, 20), (75, 8), (60, 25), (35, 30), (25, 40), (10, 45)),
  // 非洲
  ((-17, 32), (10, 36), (35, 30), (50, 12), (42, -15), (32, -32), (18, -35), (8, -5), (-10, 5)),
  // 澳洲
  ((115, -20), (130, -12), (145, -18), (153, -30), (145, -39), (128, -34), (114, -28)),
  // 格陵兰
  ((-52, 60), (-22, 65), (-20, 80), (-50, 82), (-62, 72)),
  // 南极洲（底部带状）
  ((-180, -62), (-120, -70), (-60, -64), (0, -70), (60, -68), (120, -70), (180, -64), (180, -75), (-180, -75)),
  // 日本列岛小简化
  ((130, 32), (142, 34), (145, 42), (140, 44), (132, 38)),
)
// 转换并填充陆地
#let to-px(poly) = {
  let arr = ()
  for p in poly { arr.push((Lon(p.at(0)), Lat(p.at(1)))) }
  arr
}

#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 椭圆海洋底
  ell(cx, cy, rx, ry, fill: white, stroke: 0.8pt)
  // 陆地
  for l in land { poly(to-px(l), fill: rgb("#c8c8c8"), stroke: rgb("#9a9a9a")) }
  // 裁剪到椭圆内：先不严格裁剪，用白色边角遮盖（椭圆外）——简化处理
  // 经纬网
  for lat in (-60, -30, 0, 30, 60) {
    let y = Lat(lat)
    let halfw = rx * calc.sqrt(calc.max(0.0, 1 - ((y - cy) / ry) * ((y - cy) / ry)))
    ln(((cx - halfw, y), (cx + halfw, y)), stroke: (paint: rgb("#999999"), thickness: 0.5pt))
    txt(cx - halfw - 8, y, if lat == 0 { "0°" } else { str(calc.abs(lat)) + "°" + (if lat > 0 { "N" } else { "S" }) }, size: 7.5pt, anchor: "east")
  }
  for lon in (-120, -60, 0, 60, 120) {
    let x = Lon(lon)
    ln(((x, my0 + 12), (x, my1 - 12)), stroke: (paint: rgb("#999999"), thickness: 0.5pt))
    txt(x, my1 + 14, if lon == 0 { "0°" } else { str(calc.abs(lon)) + "°" + (if lon > 0 { "E" } else { "W" }) }, size: 7.5pt)
  }
  txt(Lon(180), my1 + 14, [180°], size: 7.5pt)

  // 散点涡旋：按纬度带密集（30-50°N/S 以及南极绕极流 40-60S）
  let purple = rgb("#c060d0")
  let cyan = rgb("#40c8c8")
  for i in range(1300) {
    let r1 = rnd(i * 3 + 1 + 1000)
    let r2 = rnd(r1 + 7)
    let r3 = rnd(r2 + 13)
    let r4 = rnd(r3 + 19)
    let lon = -180 + calc.rem(r1, 10000) / 10000 * 360
    // 纬度分布：集中在 30-50 与 -30~-55
    let band = calc.rem(r2, 100) / 100
    let lat = if band < 0.55 { 25 + calc.rem(r3, 100) / 100 * 30 } else if band < 0.9 { -25 - calc.rem(r3, 100) / 100 * 33 } else { -20 + calc.rem(r3, 100) / 100 * 55 }
    let x = Lon(lon)
    let y = Lat(lat)
    // 落在陆地近似区域则跳过（简化：北美/欧亚/非洲/南美大致判断）
    let on-land = false
    if (lon > -168 and lon < -55 and lat > 15 and lat < 72) { on-land = true }
    if (lon > -82 and lon < -35 and lat > -55 and lat < 12) { on-land = true }
    if (lon > -10 and lon < 175 and lat > 5 and lat < 75) { on-land = true }
    if (lon > -17 and lon < 50 and lat > -35 and lat < 35) { on-land = true }
    if (lon > 114 and lon < 153 and lat > -39 and lat < -12) { on-land = true }
    if (lat < -62) { on-land = true }
    if not on-land {
      let is-ae = calc.rem(r4, 100) / 100 < 0.52
      let col = if is-ae { purple } else { cyan }
      // 椭圆小斑点
      ell(x, y, 4.2 + calc.rem(r4, 3), 2.6 + calc.rem(r4, 2), fill: col, stroke: none)
    }
  }

  // 图例
  rect(146, 8, 330, 38, fill: white, stroke: 0.5pt)
  rect(156, 16, 180, 28, fill: purple, stroke: none)
  txt(186, 22, [AE], size: 10pt, anchor: "west")
  rect(236, 16, 260, 28, fill: cyan, stroke: none)
  txt(266, 22, [CE], size: 10pt, anchor: "west")
})
