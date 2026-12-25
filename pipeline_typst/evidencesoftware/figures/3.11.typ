// 图 3.11 —— 国家/地区金额构成（左红右青的弧形堆叠流带图）
// 原图：figures/3.11.png（772×741）
// 说明：左侧红色块与右侧青色块按金额比例堆叠，中部以平滑细曲线连接；
// 两侧沿弧线旋转标注国家/地区与金额（美元）。
#import "hug13_kit.typ": *

#fig(772, 741, wcm: 10.5, (u, P) => {
  let redc = rgb("#ff1a1a")
  let cyanc = rgb("#20e6e6")
  let left = (
    ("Others $4641693", 220), ("Switzerland $118293", 18), ("Malaysia $139213", 22),
    ("Finland $142715", 22), ("UAE $143348", 22), ("UK $252960", 34),
    ("Singapore $262860", 36), ("Russia $303684", 42), ("Germany $456882", 62),
    ("Canada $1201486", 120), ("USA $15970630", 330),
  )
  let right = (
    ("Others $9375656", 250), ("Pakistan $647339", 28), ("Argentina $613403", 28),
    ("Germany $683528", 30), ("Sweden $746326", 32), ("Hong Kong $749771", 32),
    ("UK $916035", 40), ("Russia $1296018", 55), ("Australia $1296411", 55),
    ("India $3098250", 130), ("USA $4150672", 170),
  )
  // 左侧红色堆叠
  let y = 22
  let lx = 172
  let l-h = ()
  for it in left {
    let h = it.at(1) * 0.645
    rect(u, lx, y, lx + 58, y + h, fill: redc, color: redc, w: 0pt)
    l-h.push((y, h))
    y = y + h
  }
  // 右侧青色堆叠
  let ry = 22
  let r-h = ()
  for it in right {
    let h = it.at(1) * 0.71
    rect(u, 445, ry, 565, ry + h, fill: cyanc, color: cyanc, w: 0pt)
    r-h.push((ry, h))
    ry = ry + h
  }
  // 中部连接曲线：各块中心平滑连接，带轻微弧度
  let n = left.len()
  for i in range(n) {
    let a = l-h.at(i)
    let j = if i < right.len() { i } else { right.len() - 1 }
    let b = r-h.at(j)
    let y1 = a.at(0) + a.at(1) / 2
    let y2 = b.at(0) + b.at(1) / 2
    let pts = ()
    for k in range(31) {
      let t = k / 30
      let xx = 230 + t * (445 - 230)
      let st = t * t * (3 - 2 * t)
      let bow = -18 * calc.sin(calc.pi * t) * ((i - 5) / 6)
      let yy = y1 + (y2 - y1) * st + bow
      pts.push((xx, yy))
    }
    line(u, pts, color: rgb("#e08080"), w: 1.1pt)
  }
  // 左侧旋转标签
  let y = 22
  for i in range(left.len()) {
    let h = left.at(i).at(1) * 0.645
    let yy = y + h / 2
    txt(u, 160, yy + 8, left.at(i).at(0), size: 10.5pt, rot: -38deg, anchor: "east")
    y = y + h
  }
  // 右侧旋转标签
  let ry = 22
  for i in range(right.len()) {
    let h = right.at(i).at(1) * 0.71
    let yy = ry + h / 2
    txt(u, 568, yy + 8, right.at(i).at(0), size: 10.5pt, rot: 38deg, anchor: "west")
    ry = ry + h
  }
})
