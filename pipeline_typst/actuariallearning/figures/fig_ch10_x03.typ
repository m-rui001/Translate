// 代码截图转录：fig_ch10_x03（R 代码：句子编码与填充示例，14 行）
// 原图 1456×503，顶部横线 (8, 72, 1454)，底部横线 (499, 72, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 503, 72,
  (8, 72, 1454), (499, 72, 1453),
  (
    "maxlen <- max(rowSums(freq.text))",
    "",
    "## encode the sentences",
    "text.seq <- texts_to_sequences(tokenizer, dat$Description)",
    "",
    "## pad the sentences",
    "text.seq.pad <- pad_sequences(text.seq, maxlen = maxlen, padding = \"post\")",
    "",
    "## examples",
    "lightning/hail damage to equip at airport",
    " 5  48   2   6 196   1  40   0   0   0   0",
    "##",
    "garage door damaged",
    " 36 14  3  0  0  0  0  0  0  0  0",
  ),
)
