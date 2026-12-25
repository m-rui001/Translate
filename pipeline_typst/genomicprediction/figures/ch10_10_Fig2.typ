// 图 10.2：人脑皮层生物神经网络中的多个层（高尔基染色风格的神经元纤维网络示意）
#import "../fig_common.typ": *
#let W = 1381
#let H = 537
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rnd = lcg(20251010, 4000)
  let R(k) = rnd.at(k)
  // 1) 水平走向的神经纤维（多层）
  for lay in range(18) {
    let yb = 18 + lay * 28
    for rep in range(3) {
      let ph = R(lay * 7 + rep) * 6.28
      let amp = 1.5 + R(lay * 11 + rep + 50) * 4.5
      let pts = range(70).map(j => {
        let x = j * 20
        let y = yb + (R(lay * 13 + rep + 9) - 0.5) * 10 + amp * calc.sin(x / 95 + ph) + 2.2 * calc.sin(x / 31 + ph * 2)
        (x, y)
      })
      poly(P, pts, color: rgb("#2b2b2b"), w: 0.55pt)
    }
  }
  // 2) 纵向纤维束（左侧与中右侧的皮层柱）
  for k in range(70) {
    let xb = 8 + k * 1.7 + R(k + 300) * 4
    let ytop = R(k + 400) * 60
    let ybot = H - R(k + 500) * 50
    let pts = range(16).map(j => {
      let y = ytop + (ybot - ytop) * j / 15
      (xb + 6 * calc.sin(y / 70 + k) + (R(k + 600 + j) - 0.5) * 3, y)
    })
    poly(P, pts, color: rgb("#1a1a1a"), w: 0.6pt)
  }
  for k in range(55) {
    let xb = 1035 + k * 4.2 + R(k + 700) * 8
    let ytop = R(k + 710) * 40
    let ybot = H - R(k + 760) * 35
    let pts = range(14).map(j => {
      let y = ytop + (ybot - ytop) * j / 13
      (xb + 7 * calc.sin(y / 55 + k * 1.3) + (R(k + 800 + j) - 0.5) * 4, y)
    })
    poly(P, pts, color: rgb("#202020"), w: 0.55pt)
  }
  // 3) 星形神经元胞体：向四周放射树突
  let cells = ()
  for i in range(46) {
    let cx = 120 + R(i * 5 + 1) * 1250
    let cy = 25 + R(i * 5 + 2) * (H - 50)
    cells.push((cx, cy))
    // 胞体实心小团
    draw.circle(P(cx, cy), radius: (3.2 + R(i * 5 + 3) * 2.6) * u, fill: rgb("#111111"), stroke: none)
    // 放射状树突
    for b in range(6) {
      let ang = R(i * 19 + b) * 6.28
      let len = 26 + R(i * 23 + b + 7) * 55
      let mid = (cx + calc.cos(ang) * len * 0.5, cy + calc.sin(ang) * len * 0.5)
      let x2 = cx + calc.cos(ang + 0.25) * len
      let y2 = cy + calc.sin(ang + 0.25) * len
      poly(P, ((cx, cy), mid, (x2, y2)), color: rgb("#1c1c1c"), w: 0.55pt)
      // 分叉小枝
      let bx = mid.at(0) + calc.cos(ang + 0.8) * len * 0.35
      let by = mid.at(1) + calc.sin(ang + 0.8) * len * 0.35
      poly(P, (mid, (bx, by)), color: rgb("#2a2a2a"), w: 0.45pt)
    }
  }
  // 4) 弥散的短线状神经毡纹理
  for k in range(160) {
    let x1 = R(k + 1200) * W
    let y1 = R(k + 1300) * H
    let ang = R(k + 1400) * 6.28
    let len = 18 + R(k + 1500) * 40
    let cx = x1 + calc.cos(ang) * len * 0.5
    let cy = y1 + calc.sin(ang) * len * 0.5
    let x2 = cx + calc.cos(ang + 0.5) * len * 0.5
    let y2 = cy + calc.sin(ang + 0.5) * len * 0.5
    poly(P, ((x1, y1), (cx, cy), (x2, y2)), color: rgb("#3a3a3a"), w: 0.4pt)
  }
})
