# 公理的集合論（Axiomatic Set Theory Textbook）

数理論理学の初歩から ZFC 公理系・超限再帰・構成可能宇宙 $L$・強制法・反復強制法・側条件法・Prikry 型強制法・強制法公理・巨大基数論（超冪公理 $\mathrm{UA}$・exacting / ultraexacting 基数を含む 2024–2026 最前線）・巨大基数と強制法の相互作用・集合論的地質学（$\mathrm{DDG}$・岩盤・対称拡大の地質学）までを完全自己完結で展開する日本語 LaTeX 教科書（全 VIII 部・全 26 章・274 ページ）です。

## 構成

- **第 I 部**：数理論理学の初歩（第 1〜3 章）
- **第 II 部**：ZFC 公理系と超限再帰（第 4〜7 章）
- **第 III 部**：集合論のモデル理論と構成可能宇宙 $L$（第 8〜10 章）
- **第 IV 部**：強制法基礎（第 11〜13 章）
- **第 V 部**：反復強制法・側条件・Prikry 型・強制法公理（第 14〜18 章）
- **第 VI 部**：巨大基数論と現代最前線（第 19〜22 章）
- **第 VII 部**：巨大基数と強制法の相互作用（第 23 章）
- **第 VIII 部**：集合論的地質学（第 24〜26 章）

## 記法・規約

- **強制順序**：Kunen 流（$p \le q$ は「$p$ の方が $q$ より強い条件」、最弱元 $1_{\mathbb{P}}$）
- **超限再帰・整礎再帰**：全 38 件の再帰定義を専用環境 `transfinitedef` で明示し、`00_meta/recursion_registry.md` と 1 対 1 同期
- **完成版 PDF**：[`main.pdf`](./main.pdf)（274 ページ、A4、Error 0 / Warning 0 / Overfull 0 検証済）

## ビルド方法

```bash
latexmk -C && latexmk -lualatex -r latexmkrc -interaction=nonstopmode -file-line-error main.tex
```
