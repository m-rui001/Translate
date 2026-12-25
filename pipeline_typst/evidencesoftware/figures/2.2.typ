// 图 2.2 —— 六个灰阶球体（光照与明暗示意）
// 原图：figures/2.2.png（590×512）
// 说明：原图为三维渲染的灰阶球体，重绘采用同心灰阶圆近似球面光照，
// 上排高光偏左上、下排高光偏右下，背景为中灰色。
#import "hug13_kit.typ": *

#fig(590, 512, wcm: 9.5, (u, P) => {
  // 中灰色背景
  rect(u, 0, 0, 590, 512, fill: rgb("#a8a8a8"), color: rgb("#a8a8a8"), w: 0pt)

  let grays = (
    rgb("#2e2e2e"), rgb("#3f3f3f"), rgb("#555555"), rgb("#6e6e6e"),
    rgb("#8a8a8a"), rgb("#a6a6a6"), rgb("#c0c0c0"), rgb("#d6d6d6"),
    rgb("#e8e8e8"), rgb("#f2f2f2"),
  )
  // 单球：用逐层缩小的圆模拟径向渐变，高光位置由 hx, hy 决定
  let sphere(cx, cy, r, hx, hy) = {
    circle(u, cx, cy, r, fill: rgb("#2e2e2e"), color: rgb("#2e2e2e"), w: 0pt)
    for i in range(1, 9) {
      let t = i / 8
      let rr = r * (1 - 0.72 * t)
      let ox = cx + (hx - cx) * t * 0.78
      let oy = cy + (hy - cy) * t * 0.78
      circle(u, ox, oy, rr, fill: grays.at(i), color: grays.at(i), w: 0pt)
    }
  }
  // 上排三个球：高光在左上
  sphere(86, 96, 76, 62, 68)
  sphere(294, 96, 76, 270, 68)
  sphere(497, 96, 76, 473, 68)
  // 下排三个球：高光在右下
  sphere(86, 420, 78, 112, 448)
  sphere(294, 420, 78, 320, 448)
  sphere(497, 420, 78, 523, 448)
})
