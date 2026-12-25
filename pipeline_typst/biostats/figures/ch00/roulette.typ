// 插图 —— 轮盘赌轮盘（原图 709×701，手绘风格；用同心圆、扇形色块与数字重绘示意）
// 用于标示蒙特卡洛模拟方法的图标。
#import "/figures/_vec_common.typ": *
#let W = 709
#let H = 701
#let u = 5.2 / W

// 欧式轮盘数字顺序（顺时针，自 0 起）
#let nums = ("0", "32", "15", "19", "21", "2", "25", "17", "34", "6", "27", "13", "36", "11", "30", "8", "23", "10", "5", "24", "16", "33", "1", "20", "14", "31", "9", "22", "18", "29", "7", "28", "12", "35", "3", "26")
// 红色数字集合（欧式轮盘规则）
#let reds = ("1", "3", "5", "7", "9", "12", "14", "16", "18", "19", "21", "23", "25", "27", "30", "32", "34", "36")

// 屏幕坐标下的扇形（角度单位：度，0° 向右，顺时针为正）
#let wedge(P, cx, cy, r0, r1, a0, a1, fill: none, paint: none, sw: 0.5pt) = {
  let pts = ()
  let n = 6
  for k in range(n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * calc.pi / 180
    pts.push((cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)))
  }
  for k in range(n + 1) {
    let a = (a1 + (a0 - a1) * k / n) * calc.pi / 180
    pts.push((cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)))
  }
  ln(P, pts, closed: true, fill: fill, paint: paint, sw: sw)
}

#fig(W, H, u, P => {
  let cx = 356
  let cy = 352
  // ---------- 木纹外圈与内盘 ----------
  cr(P, cx, cy, 338 * u, fill: rgb("#7A4B2A"), paint: rgb("#3B2414"), sw: 3pt)
  cr(P, cx, cy, 322 * u, fill: rgb("#A87443"), paint: rgb("#3B2414"), sw: 2pt)
  cr(P, cx, cy, 300 * u, fill: rgb("#C99A5B"), paint: rgb("#3B2414"), sw: 2pt)
  // 编号环底色
  cr(P, cx, cy, 262 * u, fill: rgb("#2B1D12"), paint: rgb("#3B2414"), sw: 1.5pt)
  // 内圈米黄色盘面
  cr(P, cx, cy, 208 * u, fill: rgb("#D9C27A"), paint: rgb("#6B4A22"), sw: 2pt)
  cr(P, cx, cy, 150 * u, fill: rgb("#C58A3F"), paint: rgb("#8A5A26"), sw: 1.5pt)

  // ---------- 编号扇形色块 ----------
  let n = nums.len()
  let step = 360 / n
  let a-start = -112 // 0 号位于左上方（原图 0 在约 10 点钟方向）
  for i in range(n) {
    let a0 = a-start + i * step
    let a1 = a0 + step
    let num = nums.at(i)
    let fill = if num == "0" {
      rgb("#3FA36B")
    } else if num in reds {
      rgb("#D8452E")
    } else {
      rgb("#1F1F1F")
    }
    wedge(P, cx, cy, 226, 300, a0, a1, fill: fill)
    // 数字：沿半径方向排布（切向旋转，使数字朝向圆心外侧）
    let am = (a0 + a1) / 2
    let ar = am * calc.pi / 180
    let rr = 263
    let x = cx + rr * calc.cos(ar)
    let y = cy + rr * calc.sin(ar)
    t(P, x, y, num, size: 7.4pt, fill: white, anchor: "center", rot: (am + 90) * 1deg)
  }
  // 细黄色装饰环（原图有两条手绘黄圈）
  cr(P, cx, cy, 300 * u, fill: none, paint: rgb("#E7C55A"), sw: 1.2pt)
  cr(P, cx, cy, 224 * u, fill: none, paint: rgb("#E7C55A"), sw: 1.2pt)
  // 绿色 0 号上的蓝色小圆点
  let a0m = (a-start + 0.5 * step) * calc.pi / 180
  cr(P, cx + 278 * calc.cos(a0m) + 8, cy + 278 * calc.sin(a0m) - 6, 10 * u, fill: rgb("#5BB6D9"), paint: rgb("#2B6C8A"), sw: 1pt)

  // ---------- 骷髅与交叉骨（黄色，中心） ----------
  let bone = rgb("#F1D53B")
  let bst = rgb("#8A6A14")
  // 两根交叉骨头（粗圆头线段）
  ln(P, ((cx - 105, cy - 85), (cx + 105, cy + 85)), paint: bst, sw: 17pt)
  ln(P, ((cx - 105, cy - 85), (cx + 105, cy + 85)), paint: bone, sw: 12pt)
  ln(P, ((cx + 105, cy - 85), (cx - 105, cy + 85)), paint: bst, sw: 17pt)
  ln(P, ((cx + 105, cy - 85), (cx - 105, cy + 85)), paint: bone, sw: 12pt)
  // 骨端圆球
  for (dx, dy) in ((-105, -85), (105, 85), (105, -85), (-105, 85)) {
    cr(P, cx + dx, cy + dy, 19 * u, fill: bone, paint: bst, sw: 2pt)
  }
  // 骷髅头（椭圆）与眼窝
  let ell = ()
  for k in range(32) {
    let a = 2 * calc.pi * k / 32
    ell.push((cx + 44 * calc.cos(a), cy + 52 * calc.sin(a)))
  }
  ln(P, ell, closed: true, fill: bone, paint: bst, sw: 2pt)
  cr(P, cx - 15, cy - 6, 8 * u, fill: rgb("#3B2414"))
  cr(P, cx + 15, cy - 6, 8 * u, fill: rgb("#3B2414"))
  cr(P, cx, cy + 22, 5 * u, fill: rgb("#3B2414"))
  // 盘面上的手绘高光笔触（简化为浅色弧线）
  let arcm(P, r, a0, a1, paint, sw) = {
    let pts = ()
    for k in range(9) {
      let a = (a0 + (a1 - a0) * k / 8) * calc.pi / 180
      pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    ln(P, pts, paint: paint, sw: sw)
  }
  arcm(P, 125, -140, -35, rgb("#E6CF8C"), 3pt)
  arcm(P, 180, 95, 160, rgb("#8E5B25"), 2.5pt)
  arcm(P, 317, 180, 300, rgb("#C99A5B"), 2pt)
}, font: ("Times New Roman", "Noto Serif SC"))
