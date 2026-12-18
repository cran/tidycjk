## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE, message = FALSE, warning = FALSE, comment = "#>"
)

## ----setup--------------------------------------------------------------------
library(tidycjk)

## ----han-info-----------------------------------------------------------------
info <- cjk_han_info(c("中", "學", "学", "红"))
info[, c("char", "radical", "radical_char", "total_strokes", "mandarin",
         "definition")]

## ----han-readings-------------------------------------------------------------
info[, c("char", "cantonese", "korean", "japanese_on", "japanese_kun")]
info[, c("char", "simplified", "traditional", "japanese_new")]

## ----han-join-----------------------------------------------------------------
docs <- data.frame(text = c("学而时习之，不亦说乎", "學而時習之，不亦說乎"))
counts <- cjk_char_counts(docs, text)
han <- counts[counts$script == "han", ]
cbind(han[, c("char", "n")],
      cjk_han_info(han$char)[, c("tgh_level", "joyo", "hk_grade")])

## ----han-script---------------------------------------------------------------
cjk_han_script(c("我们学习", "我們學習", "中文", "我們学习"))

## ----numerals-----------------------------------------------------------------
n <- c(15, 1015, 100010000)
data.frame(
  n,
  zh = cjk_numerals(n),
  ja = cjk_numerals(n, "ja"),
  ko = cjk_numerals(n, "ko")
)
cjk_numerals(107000, style = "financial")
cjk_numerals(2026, style = "digits")

## ----parse--------------------------------------------------------------------
cjk_parse_numerals(c("三千五百", "壹佰", "二〇二六", "1.5万", "３億", "만 이천",
                     "스물다섯"))

## ----parse-fail, warning = TRUE-----------------------------------------------
cjk_parse_numerals("一緒")

## ----josa---------------------------------------------------------------------
w <- c("사과", "책", "서울", "3", "Excel")
cjk_josa(w, "을/를")
cjk_josa(w, "으로")

## ----choseong-----------------------------------------------------------------
menu <- c("라면", "냉면", "만두", "라볶이")
menu[cjk_choseong(menu) == "ㄹㅁ"]

## ----iteration----------------------------------------------------------------
cjk_expand_iteration(c("人々", "時々", "いすゞ", "部分々々"))

