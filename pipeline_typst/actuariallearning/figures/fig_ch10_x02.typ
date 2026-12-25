// 代码截图转录：fig_ch10_x02（R 代码：文本分词与词频矩阵，10 行）
// 原图 1456×367，顶部横线 (1, 72, 1454)，底部横线 (359, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 367, 72,
  (1, 72, 1454), (359, 72, 1454),
  (
    "library(keras)",
    "",
    "## initialize tokenizer and fit",
    "tokenizer <- text_tokenizer() %>% fit_text_tokenizer(dat$Description)",
    "",
    "## number of tokens/words",
    "length(tokenizer$word_index)",
    "",
    "## frequency of word appearances in each text",
    "freq.text <- texts_to_matrix(tokenizer, dat$Description, mode = \"count\")",
  ),
)
