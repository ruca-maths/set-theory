# 用語・記号・公理依存台帳 (`review_logs/symbols_and_defs.md`)

バッチを跨いだ前方参照・記号矛盾・暗黙の公理依存を防ぐための横断索引。既存メタ台帳 `00_meta/glossary_and_symbols.md`・`00_meta/style_and_conventions.md` と同期して運用する。

## 全体統一規約
- **強制順序**: Kunen 流（$(\mathbb{P}, \le, 1_{\mathbb{P}})$ で $p \le q$ は $p$ がより強い条件、最大元 $1_{\mathbb{P}}$ が最弱条件）。
- **クラス関数・超限再帰**: `transfinitedef` 環境で再帰定理の版・クラス関数 $G$・Well-definedness（置換公理による集合性＋一意性）を明示。
- **前方参照**: 本文中禁止。将来展望は `outlookbox` に隔離。

## 章別導入記録

| 初出章 | 用語・記号 | 定義・規約の要約 | 依存する公理・主要定理 | 主な参照文献 |
| :--- | :--- | :--- | :--- | :--- |
| 前付 | $\ZFC, \ZF, \Ord, \Card, \aleph_\alpha, \beth_\alpha, f\restr A, L, \HOD, p\forces_{\Pbb}\varphi, \name{x}, \checkname{a}, \PFA, \MM, \MMpp, \Ult(V,U), \crit(j), \UA, \Mantle, \gMantle, \Mfrak, \LangSet, \power(X)$ | 記号一覧表（導入箇所は各部で正式定義） | - | `main.tex`, `macros.tex` |
