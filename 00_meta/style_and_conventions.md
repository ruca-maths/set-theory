# スタイル・組版・表記規約 (`style_and_conventions.md`)

本ファイルは『公理的集合論』教科書プロジェクト全体を通じて厳守すべき記法・規約・LaTeX 運用ルールを固定する。

## 1. 強制順序の向き（Kunen 流に固定）
- 強制半順序（forcing poset）は $(\mathbb{P}, \le, 1_{\mathbb{P}})$ と記し、**Kunen 流**を採用する。
- $p \le q$ は「**$p$ の方が $q$ よりも強い条件**（$p$ extends $q$ / より多くの情報を持つ）」ことを意味する。
- 最大元 $1_{\mathbb{P}}$ は最も弱い条件（自明条件）を表す。
- 両立性：$p \parallel q \iff \exists r \in \mathbb{P}\ (r \le p \land r \le q)$、非両立性：$p \perp q$。
- 稠密集合：$D \subseteq \mathbb{P}$ が稠密 $\iff \forall p \in \mathbb{P}\ \exists q \in D\ (q \le p)$。
- フィルター $G \subseteq \mathbb{P}$ は上方に閉じており（$p \in G \land p \le q \implies q \in G$）、任意の 2 元が $G$ 内で下界を持つ。
- 文献（Jech や Shelah など逆向きの規約を採る文献）を参照する際は、必ず Kunen 流に翻訳して記述すること。

## 2. `\label` 命名規則
全章で以下のプレフィックスを厳守する（`chXX` は2桁の章番号、識別子は `snake_case`）：
- 章：`ch:chXX`（例：`ch:ch05`）
- 節：`sec:chXX_<topic>`（例：`sec:ch05_transfinite_recursion`）
- 公理：`ax:chXX_<name>`（例：`ax:ch04_replacement`）
- 定義：`def:chXX_<name>`（例：`def:ch05_ordinal`）
- 命題：`prop:chXX_<name>`
- 補題：`lem:chXX_<name>`
- 定理：`thm:chXX_<name>`
- 系：`cor:chXX_<name>`
- 例：`ex:chXX_<name>`
- 注意：`rem:chXX_<name>`
- 超限再帰定義：`rec:chXX_<name>`（`transfinitedef` 環境の `label={rec:...}` で付与）

## 3. `\cref` 運用規則
- 定理・補題・定義・公理・章・節・超限再帰定義の参照には原則として `\cref{...}` を使用し、番号のハードコード（「定理 5.2」等の直書き）を禁止する。
- **前方参照の厳禁**：本文の論理展開（定理・証明・定義）において、未定義の概念・後続章の定理への前方参照を行ってはならない。将来展望に触れる場合は必ず `outlookbox` 環境内に隔離する。

## 4. 超限再帰定義（`transfinitedef`）運用規則
- 順序数上または整礎関係上の再帰で新たな対象を定義する際は、必ず `transfinitedef` 環境を用い、以下の3コマンドを漏れなく記述する：
  1. `\recbasis{...}`：使用する再帰定理の版を `\cref{...}` 付きで明記
  2. `\recclassfn{...}`：再帰を規定するクラス関数 $G$ の明示的定義式
  3. `\recwelldef{...}`：置換公理による集合性および一意性（Well-definedness）の確認
- 定義後は直ちに `00_meta/recursion_registry.md` へ登録する。

## 5. `\index` 付与規則（`upmendex` 対応）
- 新出の重要術語には必ず初出の定義箇所で読み仮名付き索引を付与する：
  - 日本語術語：`\index{よみがな@漢字術語}`（例：`\index{ちょうげんさいき@超限再帰}`）
  - 英語・記号併用術語：`\index{きょせつ@強制法 (forcing)}` または英字索引 `\index{forcing@forcing}`
- 人名定理は姓の読みで登録する（例：`\index{げーでる@Gödel の構成可能宇宙}`）。

## 6. マクロ・組版規約
- 共通マクロは `macros.tex` に一元管理し、各章ファイル内での局所 `\newcommand` 乱立を禁止する。新マクロを追加する場合は `macros.tex` と `00_meta/glossary_and_symbols.md` を同時更新する。
- ビルドは `latexmk -lualatex -r latexmkrc -interaction=nonstopmode -file-line-error main.tex` を標準とし、各章追加時に **Error 0 / Warning 0 / Missing character 0** を確認する。
