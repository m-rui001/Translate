// 图 13.19：1D-CNN 模型 summary 输出（三卷积层 + 两个前馈层）
#import "../fig_common.typ": *
#let W = 1381
#let H = 976
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rows = (
    (0, 38, "Model: \"sequential_9\""),
    (0, 120, "Layer (type)                 Output Shape              Param #"),
    (0, 168, "================================================================="),
    (0, 214, "conv1d_14 (Conv1D)           (None, 99, 32)            320"),
    (0, 306, "max_pooling1d_14 (MaxPooling1D)  (None, 49, 32)        0"),
    (0, 398, "conv1d_15 (Conv1D)           (None, 47, 64)            6208"),
    (0, 490, "max_pooling1d_15 (MaxPooling1D)  (None, 23, 64)        0"),
    (0, 582, "conv1d_16 (Conv1D)           (None, 21, 128)           24704"),
    (0, 674, "max_pooling1d_16 (MaxPooling1D)  (None, 10, 128)       0"),
    (0, 766, "flatten_5 (Flatten)          (None, 1280)              0"),
    (0, 830, "dense_9 (Dense)              (None, 384)               491904"),
    (0, 900, "dropout_5 (Dropout)          (None, 384)               0"),
    (0, 950, "dense_10 (Dense)             (None, 1)                 385"),
  )
  for (x, y, s) in rows { ltext(P, x + 4, y, s, size: 12.5pt) }
})
