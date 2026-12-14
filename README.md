# Visualizing Language Connections

**Using distance metrics to reveal linguistic relationships among 232 languages**

Diana E. Dancea · Advisor: Dr. Radleigh Santos, Nova Southeastern University

This repository holds the R code for my senior research project. The project measures how similar 232 languages are to one another by comparing the spelling of 207 basic vocabulary words, then uses hierarchical clustering to draw the result as a tree. The clusters that come out line up closely with geography and with historical contact between peoples.

## Contents

- [Research question](#research-question)
- [Data](#data)
- [Method](#method)
- [Reading the dendrogram](#reading-the-dendrogram)
- [Findings](#findings)
- [Presentations](#presentations)
- [Code](#code)
- [Running the code](#running-the-code)
- [Limitations and further research](#limitations-and-further-research)
- [References](#references)
- [Acknowledgements](#acknowledgements)

## Research question

The project started from a question my advisor asked: is there a way to visualize complex, abstract concepts using a mathematical approach? Language is one such concept, which led to a second question: how can the differences between languages be assessed with math?

**Hypothesis:** languages that interact or share a geographic area will be closer linguistically than those that do not.

## Data

- **Word lists:** Swadesh lists, a standard set of 207 basic concepts (such as "water", "two", "mother") translated into each language. A concept can have more than one word in a language.
- **Starting point:** more than 5,000 languages.
- **Inclusion criteria:**
  1. The language is written in the Latin alphabet (about 2,200 languages remained).
  2. The language has at least 100,000 speakers (232 languages remained).

Each language is stored as one text file (for example `eng-000.txt` for English and `fra-000.txt` for French), with one row per concept and one column per synonym.

## Method

1. **Word distance.** For every pair of languages and every concept, compute the edit distance between the two words: the number of single-character insertions, deletions, or substitutions needed to turn one word into the other. English *soil* and French *sol* are 1 edit apart. When a concept has several synonyms, the smallest distance over all synonym pairs is used.
2. **Matching.** Two languages "match" on a concept if the distance is 3 or less.
3. **Language similarity.** For every pair of languages, calculate the percentage of the Swadesh concepts on which they match.
4. **Clustering.** Build a dendrogram of all 232 languages from those percentages using agglomerative hierarchical clustering with complete linkage, which merges groups according to their two farthest members.

With 232 languages there are 26,796 language pairs, so the full comparison covers about 5.5 million concept-level word comparisons.

Further analysis included:

- A heat map combined with the cluster dendrogram
- A color-coded table of percentage similarity between languages
- A separate distance matrix and dendrogram for each of the 207 concepts

The approach follows earlier work by Serva and Petroni, who used Levenshtein distance on Swadesh lists to compare 50 languages (see [References](#references)).

## Reading the dendrogram

The height at which two languages merge is the share of Swadesh words that are *not* within 3 edits of each other:

| Merge height | Meaning |
|--------------|---------|
| 0.1 | 90% of the two languages' Swadesh words are within 3 edits |
| 0.2 | 80% of the two languages' Swadesh words are within 3 edits |

The higher up the merge, the less similar the languages.

## Findings

Languages in close geographic proximity tended to be more similar. Some languages that are far apart geographically were also strongly similar, and in each case examined there was a historical connection between the peoples who speak them. The case studies below pair clusters from the dendrogram with that history.

| Case study | Languages clustered together | Historical context |
|------------|------------------------------|--------------------|
| Spain and Portugal | Galician, Portuguese, Asturian, Spanish, Catalan, Languedocien, Gascon | Shifting kingdoms and borders on the Iberian Peninsula and in southern France, including the 1659 Treaty of the Pyrenees |
| Turkey and Azerbaijan | Turkish, Azerbaijani, Crimean Tatar, Turkmen, Uzbek, Tatar | Shared Turkic roots, the Ottoman and Soviet periods, and Turkey's adoption of the Latin alphabet in 1928 |
| Finnish and Russian | Finnish, Karelian, Estonian, Võro, Erzya, Udmurt | Finnic languages spoken on both sides of the Finnish-Russian border |
| Albanian and Romani | Romani varieties and Albanian, with the Celtic languages nearby | Romani is slow to join any other language; Albanian is its closest neighbor in the tree |
| Imperialism and colonization | Sranan Tongo, Jamaican Patois, English, Scots | English colonization of Suriname and Jamaica |
| | Afrikaans, Dutch, Limburgish, West Frisian, Yiddish | Dutch colonization of South Africa |
| | Haitian Creole, Wolof | The Atlantic slave trade from Senegal |
| | Danish, Norwegian, Swedish, Icelandic | Centuries of political union among the Nordic countries |

Other pairs that cluster closely include Quechua (Peru) with Imbabura Kichwa (Ecuador), Gedeo with Sidaama (both Ethiopia), and German with Dutch Low Saxon (Nedersaksisch).

## Presentations

| Year | Venue | Title | Slides |
|------|-------|-------|--------|
| 2024 | Crossroads 2024 | Linguistics and Math: Using Math to Understand the Relationship Between Languages | [Prezi](https://prezi.com/view/GZLuCbpCLjvCSLXMTGmT/) |
| 2025 | Sigma Xi Student Research Showcase | Visualizing Language Connections: Using Distance Metrics to Reveal Linguistic Relationships | [Prezi](https://prezi.com/view/iIHpUB1GB6KkXOL8v61a/) |
| 2025 | ASPiRE Conference, FGCU | Letters Apart, Languages Connected: A Mathematical Journey Through History | [Prezi](https://prezi.com/view/UbnMJmz2mtJAorSwHHwl/) |

## Code

| Script | Purpose |
|--------|---------|
| `SWAD_D2D.R` | Proof of concept. Compares English and French on the first 110 concepts and writes the distances to `ENG_FRA.tsv`. |
| `SWAD_D2D-3.R` | Full pairwise run. Reads the list of language files, loops over all 26,796 language pairs and 207 concepts, and fills `DIST`, a 207 × 26,796 matrix of minimum word distances. Concepts missing from either language are recorded as `NA`. |
| `SWAD_Dist2WordMat.R` | First version of the per-concept step. Reshapes each row of `DIST` into a 232 × 232 distance matrix (`M_1` to `M_207`). Superseded by the updated script. |
| `SWAD_Dist2WordMat-UPDATED.R` | Current per-concept step. Builds the same matrices, drops languages with no word for the concept, runs complete-linkage clustering on each one (`Cl_1` to `Cl_207`), and cuts each tree at a distance of 3 to get word-level clusters (`Clust_1` to `Clust_207`). |

**R packages:** `data.table`, `stringdist`, `gdata`

## Running the code

1. Install the packages:

   ```r
   install.packages(c("data.table", "stringdist", "gdata"))
   ```

2. Place the Swadesh list files in the working directory, along with `_LatinLanguages232.txt`, a text file listing the 232 language file names, one per line.
3. Run `SWAD_D2D-3.R` to build `DIST`. This is the slow step.
4. Load `LangNames`, a data frame with a `LangName` column giving the 232 language names in the same order as the file list.
5. Run `SWAD_Dist2WordMat-UPDATED.R` in the same R session to build the per-concept matrices and clusters.

The scripts pass objects to each other through the R workspace, so they need to run in order in one session.

## Limitations and further research

**Limitations**

- Only languages written in the Latin alphabet are included.
- Some non-Indo-European languages in the data, such as Chinese and Vietnamese, appear in romanized form, so their spellings are not direct equivalents of the original writing.
- Spelling-based distance measures how words are written, which does not always reflect how they sound or where they came from.

**Further research**

- Extend the approach to languages that use non-Latin alphabets
- Try other hierarchical clustering techniques and other lexical distance metrics
- Add other statistical methods, such as scatter plots or principal component analysis
- Analyze how languages change over time
- Investigate sociolinguistic factors that influence similarity

## References

Methodological background:

1. Petroni, F. and Serva, M. *Measures of lexical distance between languages.* [arXiv:0912.0884](https://arxiv.org/abs/0912.0884)
2. Serva, M. and Petroni, F. *Indo-European languages tree by Levenshtein distance.* [arXiv:0708.2971](https://arxiv.org/abs/0708.2971)

The full reference list, including the historical sources for each case study, is on the final slide of each presentation.

## Acknowledgements

Thank you to my advisor, Dr. Radleigh Santos, for his help with this research project. I can whole heartedly say that this project is what introduced me to data science and started my love of the field.
