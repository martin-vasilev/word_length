---
title: Do readers use word length information to guide their eyes to a new line of
  text?
author: "Rachel Lee, Sumaya Musse, Adam Parker, Martin Vasilev"
bibliography: references.bib
output:
  pdf_document: default
  word_document: default
  html_document:
    df_print: paged
csl: apa.csl
header-includes:
- \usepackage{setspace}
- \doublespacing
---

<style>
table {
  border-collapse: collapse;
}

th, td {
  border: none;
  padding: 6px;
}

thead {
  border-top: 2px solid black;
  border-bottom: 1px solid black;
}

tbody tr:last-child {
  border-bottom: 2px solid black;
}

</style>




## Introduction




## Method
The study protocol was pre-registered prior to data collection (https://osf.io/vntsj/overview). 

### Participants




A total of 82 English speakers (24 male, 57 female, 1 non-binary) were recruited from the London UCL area to participate in the study for a payment of £7.50. Their average age was 23.9 years (*SD*= 7.26 years; *range*= 18 - 52 years). Participants reported normal (or corrected-to-normal) vision and no history of reading disorders. The study was approved by the Research Ethics Committee chair at the Department of Experimental Psychology, UCL (# EP_2024_01).

The final sample size was determined using Bayesian sequential sampling [@schonbrodt2017sequential] during data collection. After an initial sample of *N*= 40, Bayes Factors (BFs) were calculated for the two dependent variables (return-sweep landing positions and corrective saccade landing positions). Data collection then continued by checking the BFs every 4 participants (1 counterbalanced run of the experiment) until all slope coefficients had a BF of >3 or <1/3, or until *N*= 100 was reached, whichever came first.

### Design and Materials

The study had 2 (*Word 1 length*: short vs long) x 2 (*Word 2 length*: short vs long) within-subject design.
The reading materials consisted of 92 declarative sentences written specifically for this study (23 per condition). The sentences all spanned two lines of text. The length of the first two words on the second line were experimentally manipulated to differ in their length, but were otherwise matched on their lexical frequency and predictability given the preceding context. Lexical frequencies were measured with the SUBTLEX-UK database [@van2014subtlex]. Word predictabilities were generated with closed-form norming [@taylor1953cloze] using an independent sample of participants recruited from Prolific.com (*N=* 40, 31 female, 8 male, 1 non-binary; Mean~age~= 34.25 years, SD~age~= 7.6 years, range: 21-49 years). An example sentence is shown in Table 1 and the descriptive statistics for the two target words are shown in Table 2.

\

Table 1 \
*An Example Sentence Used in the Study*


```
## Warning in paste0("\\bgroup\\fontsize{", font_size, "}{", as.numeric(font_size)
## + : NAs introduced by coercion
```


\begin{tabular}{ll>{}l}
\toprule
\multicolumn{1}{center}{First word} & \multicolumn{1}{center}{Second word} & \multicolumn{1}{center}{Sentence}\\
\midrule
short & short & \bgroup\fontsize{Consolas}{NA}\selectfont The company banquet yesterday offered a selection of\textbackslash{}\textbackslash{}\textbackslash{}\textbackslash{}\textbackslash{}underline\{fancy wines\} and several delicious desserts.\egroup{}\\
short & long & \bgroup\fontsize{Consolas}{NA}\selectfont The company banquet yesterday offered a selection of\textbackslash{}\textbackslash{}\textbackslash{}\textbackslash{}\textbackslash{}underline\{fancy cocktails\} and two delicious desserts.\egroup{}\\
long & short & \bgroup\fontsize{Consolas}{NA}\selectfont The company banquet yesterday offered a selection of\textbackslash{}\textbackslash{}\textbackslash{}\textbackslash{}\textbackslash{}underline\{expensive wines\} and two delicious desserts.\egroup{}\\
long & long & \bgroup\fontsize{Consolas}{NA}\selectfont The company banquet yesterday offered a selection of\textbackslash{}\textbackslash{}\textbackslash{}\textbackslash{}\textbackslash{}underline\{expensive cocktails\} and delicious desserts.\egroup{}\\
\bottomrule
\end{tabular}
*Note*: The two target words are underlined for illustration purposes, but they appeared normally in the text.

\



The short and long word conditions were matched on lexical frequency (Word 1: *t*(153.79)= -0.74, *p*= 0.46; Word 2: *t*(175.85)= 0.99, *p*= 0.32) and close-form predictability (Word 1: *t*(183)= 3.26, *p*= 0; Word 2: *t*(364.13)= -0.61, *p*= 0.54), but otherwise differed based on their word length ().

\

Table 2  
*Descriptive Statistics for the Two Target Words*

**First target word**

| Variable | Short (Mean) | Short (SD) | Short (Min) | Short (Max) | Long (Mean) | Long (SD) | Long (Min) | Long (Max) |
|:---------:|:------------:|:----------:|:-----------:|:-----------:|:-----------:|:---------:|:----------:|:----------:|
| Word length (letters) | 4.72 | 0.53 | 3 | 5 | 8.28 | 1.06 | 7 | 11 |
| Word frequency (Zipf) | 4.08 | 0.78  | 2.13  | 5.92  | 4.16 | 0.65 | 2.71 | 5.45 |
| Word predictability | 0.01 | 0.02  | 0  | 0.17  | 0.01 | 0.02 | 0 | 0.1 |


**Second target word**

| Variable | Short (Mean) | Short (SD) | Short (Min) | Short (Max) | Long (Mean) | Long (SD) | Long (Min) | Long (Max) |
|:---------:|:------------:|:----------:|:-----------:|:-----------:|:-----------:|:---------:|:----------:|:----------:|
| Word length (letters) | 4.73 | 0.52 | 3 | 5 | 8.26 | 1.06 | 7 | 11 |
| Word frequency (Zipf) | 4.16 | 0.72  | 2.34  | 5.83  | 4.05 | 0.72 | 2.33 | 5.6 |
| Word predictability | 0.05 | 0.13  | 0  | 0.85  | 0.06 | 0.14 | 0 | 0.85 |

\


# References
