// 代码截图转录：fig_ch10_x05（R 代码：分词与 skip-gram 采样，8 行）
// 原图 1440×295，顶部横线 (1, 56, 1438)，底部横线 (293, 56, 1437)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 295, 56,
  (1, 56, 1438), (293, 56, 1437),
  (
    "## applying the tokenizer to the cleaned texts",
    "tokenizer <- text_tokenizer(num_words=142+1) %>% fit_text_tokenizer(dat$clean)",
    "",
    "seqs <- texts_to_sequences(tokenizer, dat$clean)",
    "",
    "## skip-gram of text 1 using a window of size 2",
    "skipgrams(sequence=unlist(seqs[[1]]),",
    "            vocabulary_size=142, window_size=2, negative_samples=0)",
  ),
)
