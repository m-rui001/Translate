// ============================================================
// 图 32-5：List 32-1 的四个包围盒可视化（884×359 像素）
// 紫色/黄色/绿色/青色线框盒内为蓝色斯坦福兔的简化矢量剪影。
// ============================================================
#set page(width: 884pt, height: 359pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(110, 120, 220)
#let purple = rgb(150, 110, 200)
#let yellow = rgb(230, 190, 60)
#let green = rgb(120, 190, 100)
#let cyan = rgb(80, 190, 190)

// 简化兔子剪影：身体椭圆 + 头 + 两耳 + 尾
#let bunny(cx, cy, s, rot: 0deg) = {
  // 用若干圆/椭圆组成，整体旋转近似忽略（斜向用点列绘制）
  draw.circle(P(cx, cy + 8 * s), radius: 34 * s, fill: blue.transparentize(10%), stroke: none)
  draw.circle(P(cx + 20 * s, cy - 22 * s), radius: 18 * s, fill: blue.transparentize(10%), stroke: none)
  // 耳朵
  draw.circle(P(cx + 14 * s, cy - 48 * s), radius: 8 * s, fill: blue.transparentize(10%), stroke: none)
  draw.circle(P(cx + 26 * s, cy - 46 * s), radius: 8 * s, fill: blue.transparentize(10%), stroke: none)
  // 尾巴
  draw.circle(P(cx - 34 * s, cy + 22 * s), radius: 10 * s, fill: blue.transparentize(10%), stroke: none)
  // 高光
  draw.circle(P(cx + 4 * s, cy + 4 * s), radius: 18 * s, fill: blue.lighten(30%).transparentize(30%), stroke: none)
}

// 斜放的平行四边形（模拟 3D 盒）
#let slab(x, y, w, h, dx, dy, col) = {
  // 正面
  draw.line(..(P(x, y), P(x + w, y), P(x + w, y + h), P(x, y + h)), close: true, fill: col.transparentize(85%), stroke: 1.2pt + col)
  // 顶面/侧面偏移
  draw.line(..(P(x, y), P(x + dx, y - dy), P(x + w + dx, y - dy), P(x + w, y)), close: true, fill: col.transparentize(80%), stroke: 1.2pt + col)
  draw.line(..(P(x + w, y), P(x + w + dx, y - dy), P(x + w + dx, y + h - dy), P(x + w, y + h)), close: true, fill: col.transparentize(85%), stroke: 1.2pt + col)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 359), fill: white, stroke: none)
  draw.content(P(20, 22), anchor: "west", text(size: 15pt)[(Listing 32-1) [6]])

  // 四个盒/兔（位置近似原图）
  // 1) 紫色斜放盒（无兔轮廓？原图有兔）
  slab(110, 118, 108, 118, 32, 22, purple)
  bunny(160, 190, 0.85)
  // 2) 黄色斜放盒
  slab(330, 124, 96, 124, 32, 20, yellow)
  bunny(376, 194, 0.85)
  // 3) 绿色+紫色轴对齐盒
  slab(520, 108, 108, 126, 34, 22, green)
  slab(520, 146, 108, 88, 34, 22, purple)
  bunny(572, 186, 0.8)
  // 4) 青色+粉色盒
  slab(716, 108, 106, 122, 34, 22, cyan)
  slab(716, 146, 106, 84, 34, 22, rgb(240, 170, 170))
  bunny(766, 184, 0.8)

  draw.line(P(14, 340), P(836, 340), stroke: 4pt + rgb(0, 71, 49))
})
