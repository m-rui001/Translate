// 图 8.1：二维格点渗流的跨越团簇（蓝色）及其骨架（红色），其余团簇为绿色
// 原图 1401×987 px；图形为大量格点键构成的团簇网络，此处用确定性伪随机行走生成同密度的格点键网络。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1401
#let H = 987
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)

#let green = rgb("#56ad5a")
#let blue = rgb("#3a4fa0")
#let red = rgb("#df3224")

// 确定性伪随机数：返回 [0, 1)
#let rv(k) = {
  // 整数混洗：平方-乘法取模，伪随机且避免浮点运算
  let x = calc.rem(k * 123457 + 7919, 2147483648)
  for r in range(0, 3) {
    x = calc.rem(x * x + 12345, 2147483648)
    x = calc.rem(x * 1103515245 + 12345, 2147483648)
  }
  x / 2147483648
}

// 网格步长与原点（使团簇铺满边框内区域）
#let gx0 = 24
#let gy0 = 24
#let dx = 7.6
#let dy = 7.6
#let nx = 178
#let ny = 124
#let sx = (1, -1, 0, 0)
#let sy = (0, 0, 1, -1)
// 越界检查
#let inside(x, y) = x >= 0 and x < nx and y >= 0 and y < ny
// 读取某格点的状态（1 表示有团簇键）
#let f1 = (x, y) => P(gx0 + x * dx, gy0 + y * dy)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(14, 14), P(1386, 972), stroke: 1.2pt + black)

  // ---- 绿色背景团簇：多株随机行走的键 ----
  let seed = 1000
  for w in range(0, 30) {
    seed += 1
    let gx = calc.floor(rv(seed) * nx)
    seed += 1
    let gy = calc.floor(rv(seed) * ny)
    for t in range(0, 26) {
      seed += 1
      let d = calc.floor(rv(seed) * 4)
      let x2 = gx + sx.at(d)
      let y2 = gy + sy.at(d)
      if inside(gx, gy) and inside(x2, y2) {
        draw.line(f1(gx, gy), f1(x2, y2), stroke: 1.15pt + green)
      }
      gx = x2
      gy = y2
      // 偶尔吸附回边界内，避免漂出画面浪费步数
      if not inside(gx, gy) {
        seed += 1
        gx = 2 + calc.floor(rv(seed) * (nx - 4))
        seed += 1
        gy = 2 + calc.floor(rv(seed) * (ny - 4))
      }
    }
  }

  // ---- 蓝色跨越团簇：自左边界横贯到右边界的有偏随机行走 + 分叉 ----
  seed = 50000
  for branch in range(0, 4) {
    seed += 1
    let bx = 0
    seed += 1
    let by = 14 + branch * 26 + calc.floor(rv(seed) * 12)
    let gx = bx
    let gy = by
    for t in range(0, 260) {
      seed += 1
      let r = rv(seed)
      // 向右偏置：右 46%，上/下各 24%，左 6%
      let d = if r < 0.62 { 0 } else if r < 0.81 { 2 } else if r < 0.99 { 3 } else { 1 }
      let x2 = gx + sx.at(d)
      let y2 = gy + sy.at(d)
      if inside(gx, gy) and inside(x2, y2) {
        draw.line(f1(gx, gy), f1(x2, y2), stroke: 1.35pt + blue)
      }
      gx = x2
      gy = y2
      if gy < 8 { gy = 9 }
      if gy > 114 { gy = 113 }
      if gx >= nx - 1 { break }
    }
  }

  // ---- 蓝色孤立团簇（内部小团簇） ----
  seed = 70000
  for k in range(0, 4) {
    seed += 1
    let gx = 20 + calc.floor(rv(seed) * 130)
    seed += 1
    let gy = 12 + calc.floor(rv(seed) * 100)
    for t in range(0, 30) {
      seed += 1
      let d = calc.floor(rv(seed) * 4)
      let x2 = gx + sx.at(d)
      let y2 = gy + sy.at(d)
      if inside(gx, gy) and inside(x2, y2) {
        draw.line(f1(gx, gy), f1(x2, y2), stroke: 1.35pt + blue)
      }
      gx = x2
      gy = y2
    }
  }

  // ---- 红色骨架：沿若干条主路径突出显示 ----
  seed = 90000
  for k in range(0, 2) {
    seed += 1
    let gx = 0
    seed += 1
    let gy = 30 + k * 14 + calc.floor(rv(seed) * 6)
    for t in range(0, 150) {
      seed += 1
      let r = rv(seed)
      let d = if r < 0.64 { 0 } else if r < 0.82 { 2 } else if r < 0.985 { 3 } else { 1 }
      let x2 = gx + sx.at(d)
      let y2 = gy + sy.at(d)
      if inside(gx, gy) and inside(x2, y2) {
        draw.line(f1(gx, gy), f1(x2, y2), stroke: 1.8pt + red)
      }
      gx = x2
      gy = y2
      if gy < 8 { gy = 9 }
      if gy > 110 { gy = 109 }
      if gx >= calc.floor(nx * (0.55 + 0.12 * k)) { break }
    }
  }
})
