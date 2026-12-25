// 图 13.21：2D-CNN 模型 summary 输出（三卷积层 + 两个前馈层）
#import "../fig_common.typ": *
#let W = 1381
#let H = 800
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rows = (
    (0, 30, "Model: \"sequential_6\""),
    (0, 86, "_________________________________________________________________"),
    (0, 132, "Layer (type)                 Output Shape              Param #"),
    (0, 178, "================================================================="),
    (0, 222, "conv2d_18 (Conv2D)           (None, 99, 1, 32)         320"),
    (0, 308, "max_pooling2d_18 (MaxPooling2D)  (None, 48, 1, 32)     0"),
    (0, 396, "conv2d_19 (Conv2D)           (None, 46, 1, 64)         6208"),
    (0, 484, "max_pooling2d_19 (MaxPooling2D)  (None, 15, 1, 64)     0"),
    (0, 572, "conv2d_20 (Conv2D)           (None, 13, 1, 128)        24704"),
    (0, 660, "max_pooling2d_20 (MaxPooling2D)  (None, 6, 1, 128)     0"),
    (0, 720, "flatten_6 (Flatten)          (None, 768)               0"),
    (0, 770, "dense_12 (Dense)             (None, 384)               295296"),
    (0, 800, "dropout_6 (Dropout)          (None, 384)               0"),
    (0, 830, "dense_13 (Dense)             (None, 1)                 385"),
  )
  // 因总高 800，将末尾行上移压缩
  let rows2 = (
    (0, 26, "Model: \"sequential_6\""),
    (0, 72, "_________________________________________________________________"),
    (0, 112, "Layer (type)                 Output Shape              Param #"),
    (0, 152, "================================================================="),
    (0, 192, "conv2d_18 (Conv2D)           (None, 99, 1, 32)         320"),
    (0, 272, "max_pooling2d_18 (MaxPooling2D)  (None, 48, 1, 32)     0"),
    (0, 352, "conv2d_19 (Conv2D)           (None, 46, 1, 64)         6208"),
    (0, 432, "max_pooling2d_19 (MaxPooling2D)  (None, 15, 1, 64)     0"),
    (0, 512, "conv2d_20 (Conv2D)           (None, 13, 1, 128)        24704"),
    (0, 592, "max_pooling2d_20 (MaxPooling2D)  (None, 6, 1, 128)     0"),
    (0, 652, "flatten_6 (Flatten)          (None, 768)               0"),
    (0, 698, "dense_12 (Dense)             (None, 384)               295296"),
    (0, 744, "dropout_6 (Dropout)          (None, 384)               0"),
    (0, 790, "dense_13 (Dense)             (None, 1)                 385"),
  )
  for (x, y, s) in rows2 { ltext(P, x + 4, y, s, size: 12.5pt) }
})
