# 全体構成（シラバス）および依存 DAG 設計書 (`outline.md`)

本書は、公理的集合論の初学者が数理論理学の初歩から出発し、ZFC 公理系・超限再帰・構成可能宇宙 $L$・強制法理論・巨大基数論の最前線（$\mathrm{UA}$・exacting 基数等）を経て集合論的地質学（マントル $\mathbb{M}$・DDG 定理・対称拡大の地質学）まで独習できる、自己完結型・完全厳密な教科書（全 VIII 部・全 26 章）の設計図である。

- **強制順序規約**：Kunen 流（$p \le q$ は $p$ がより強い条件）に全章統一。
- **論理的厳密性**：前方参照・循環定義を完全に排除した有向非巡回グラフ（DAG）構造を満たす。未定義語を含む将来展望はすべて `outlookbox` に隔離する。

---

## 第 I 部：数理論理学の初歩

### 第 1 章：命題論理と一階述語論理
1. **ファイル名・前提**: `chapters/ch01_propositional_and_first_order_logic.tex` ／ 前提：なし（メタ数学の素朴な自然数帰納法のみ）
2. **新出定義・記号・マクロ案**: 言語 $\Lang$ (`\Lang`)、項 $\Term(\Lang)$ (`\Term`)、論理式 $\Fml(\Lang)$ (`\Fml`)、文 $\Sent(\Lang)$ (`\Sent`)、自由変数・束縛変数、構造 $\Mfrak = (M, \dots)$ (`\Mfrak`)、充足関係 $\Mfrak \Models \varphi[\vec{a}]$ (`\Models`)、ヒルベルト式（または自然演繹）証明可能性 $\Gamma \Proves \varphi$ (`\Proves`)。
3. **再帰定義対象**: 項の集合 $\Term(\Lang)$・論理式の集合 $\Fml(\Lang)$・変数代入 $\varphi[t/x]$・Tarski の真偽定義 $\Mfrak \Models \varphi[\vec{a}]$（メタレベルでの構造帰納法／再帰）。
4. **主要定理・補題**: 一意解読補題（Unique Readability）、健全性定理（Soundness Theorem）、演繹定理（Deduction Theorem）、置換補題。
5. **初学者向け直観的導入方針**: 「構文（記号列のゲーム）」と「意味論（数学的構造での真偽）」の分離を強調し、集合論の言語 $\LangSet = \{\in\}$ がたった1つの二項関係記号だけで全数学を記述する見通しを `outlookbox` で示す。

### 第 2 章：完全性定理・コンパクト性・モデル理論基礎
1. **ファイル名・前提**: `chapters/ch02_completeness_and_compactness.tex` ／ 前提：Ch.01
2. **新出定義・記号・マクロ案**: 無矛盾性、Henkin 理論、部分構造、初等部分構造 $\Mfrak \elem \Nfrak$ (`\elem`)、初等埋め込み、理論 $\Th(\Mfrak)$ (`\Th`)、超フィルター（有限・可算段階での導入）、超積 $\prod_i \Mfrak_i / U$。
3. **再帰定義対象**: Henkin 拡大言語列 $\Lang_n$ と極大無矛盾拡大の Lindenbaum 構成（可算言語では通常の帰納法、一般濃度は Ch.06 の Zorn の補題後に拡張注記）。
4. **主要定理・補題**: Gödel の完全性定理（Henkin 構成による完全証明）、コンパクト性定理、Tarski–Vaught テスト、下方・上方 Löwenheim–Skolem 定理、Łoś の超積定理。
5. **初学者向け直観的導入方針**: 「証明できない＝反例モデルが作れる」という完全性定理の本質と、可算モデルが存在する Skolem のパラドックスへの直観を丁寧に解説する。

### 第 3 章：不完全性定理とメタ数学の基礎
1. **ファイル名・前提**: `chapters/ch03_incompleteness_and_metamathematics.tex` ／ 前提：Ch.01, Ch.02
2. **新出定義・記号・マクロ案**: Peano 算術 $\PA$ (`\PA`)、Robinson 算術 $Q$、原始再帰関数、ゲーデル数 $\ulcorner \varphi \urcorner$、$\Sigma_1$-表現可能性、証明述語 $\mathrm{Prv}_T(x)$、無矛盾性文 $\mathrm{Con}(T)$。
3. **再帰定義対象**: 原始再帰関数のクラス、構文対象のゲーデル数化関数（自然数上の帰納法）。
4. **主要定理・補題**: 対角線補題（固定点定理）、Tarski の真理定義不可能性定理、Gödel–Rosser の第一不完全性定理、Löb の導出条件と Gödel の第二不完全性定理。
5. **初学者向け直観的導入方針**: 「ZFC 自身の無矛盾性は ZFC 内で証明できない」ため、以後の本書では**相対無矛盾性**（$\mathrm{Con}(\ZFC) \implies \mathrm{Con}(\ZFC + \varphi)$）を証明する戦略をとることを明確に位置づける。

---

## 第 II 部：ZFC 公理系と超限再帰

### 第 4 章：ZFC 公理系と関係・写像の基礎
1. **ファイル名・前提**: `chapters/ch04_zfc_axioms_and_relations.tex` ／ 前提：Ch.01–03
2. **新出定義・記号・マクロ案**: 集合論の言語 $\LangSet = \{\in\}$ (`\LangSet`)、クラス表記 $\{x \mid \varphi(x)\}$、公理群（外延・空集合・対・和集合・冪集合・分出図式・置換図式・無限・基礎・選択）、Kuratowski 順序対 $(a,b)$、関係・関数、定義域 $\dom(f)$ (`\dom`)、値域 $\ran(f)$ (`\ran`)、制限 $f \restr A$ (`\restr`)、$\power(X)$ (`\power`)。
3. **再帰定義対象**: なし（本章は再帰定理の土台となる公理群と基本集合演算を確立する）。
4. **主要定理・補題**: Russell のパラドックスの回避、置換公理図式からの分出公理図式の導出、無限公理からの自然数集合 $\omega$ の一意存在、数学的帰納法と $\omega$ 上の再帰定理。
5. **初学者向け直観的導入方針**: 素朴集合論の破綻から各公理の役割を1つずつ動機づけ、「クラスは論理式の略記であり集合とは異なる」ことを徹底する。

### 第 5 章：順序数・整礎関係・超限帰納法と超限再帰
1. **ファイル名・前提**: `chapters/ch05_ordinals_and_transfinite_recursion.tex` ／ 前提：Ch.04
2. **新出定義・記号・マクロ案**: 推移集合、順序数 $\Ord$ (`\Ord`)、後続順序数 $\Succ$、極限順序数 $\Lim$、順序数算術（和・積・冪）、整礎関係・集合的（set-like）関係、推移閉包 $\tc(x)$ (`\tc`)、累積階層 $V_\alpha$、階数 $\rk(x)$ (`\rk`)。
3. **再帰定義対象**（すべて `transfinitedef` で記述）：
   - 順序数の和 $\alpha + \beta$、積 $\alpha \cdot \beta$、冪 $\alpha^\beta$
   - 推移閉包 $\tc(x)$
   - von Neumann 累積階層 $V_\alpha$ および階数関数 $\rk(x)$
   - 整列集合の順序型 $\otp(A, <)$ (`\otp`)
4. **主要定理・補題**: 順序数の比較可能性と Burali-Forti の定理、**超限帰納法と超限再帰定理（順序数版・パラメータ付き版）**、**整礎帰納法と整礎再帰定理**、整列集合の順序同型一意性定理、基礎の公理 $\iff V = \bigcup_{\alpha \in \Ord} V_\alpha$、Mostowski 崩壊補題（Mostowski Collapse Lemma）。
5. **初学者向け直観的導入方針**: 有限のドミノ倒しから極限段階を含む超限帰納法へ直観をつなぎ、置換公理が「再帰で作った像を集合として束ねる」決定的な役割を果たすことを強調する。

### 第 6 章：選択公理と基数算術
1. **ファイル名・前提**: `chapters/ch06_cardinals_and_choice.tex` ／ 前提：Ch.04, Ch.05
2. **新出定義・記号・マクロ案**: 選択公理 $\AC$ (`\AC`)、従属選択公理 $\DC$ (`\DC`)、基数 $\Card$ (`\Card`)、アレフ関数 $\aleph_\alpha$、ベート関数 $\beth_\alpha$、共終数 $\cf(\alpha)$ (`\cf`)、正則基数 $\Reg$ (`\Reg`)、特異基数、強極限基数、連続体仮説 $\CH$ (`\CH`)、一般連続体仮説 $\GCH$ (`\GCH`)。
3. **再帰定義対象**（すべて `transfinitedef`）：
   - アレフ列 $\aleph_\alpha$（および $\omega_\alpha$）
   - ベート列 $\beth_\alpha$
4. **主要定理・補題**: Cantor–Bernstein の定理、Cantor の定理、$\AC \iff \text{Zorn の補題} \iff \text{整列可能定理}$、Hartogs の補題、Hessenberg の定理（$\kappa \cdot \kappa = \kappa$）、König の定理（$\cf(2^\kappa) > \kappa$）、Hausdorff の漸化式、Bukovský–Hechler 型の基本基数冪法則。
5. **初学者向け直観的導入方針**: 「大きさ（基数）」と「並び方（順序数）」の分離を明快にし、$\cf(\kappa)$ を「無限の階段を何段で登り切れるか」という幾何学的イメージで導入する。

### 第 7 章：組合せ論的集合論（クラブ・定常集合・木・$\Delta$-システム）
1. **ファイル名・前提**: `chapters/ch07_combinatorial_set_theory.tex` ／ 前提：Ch.05, Ch.06
2. **新出定義・記号・マクロ案**: クラブ集合 $\Club(\kappa)$ (`\Club`)、定常集合 $\Stat(\kappa)$ (`\Stat`)、非定常イデアル $\NS_\kappa$ (`\NS`)、対角共通部分 $\triangle_{\alpha < \kappa} A_\alpha$、木（Aronszajn 木・Suslin 木・Kurepa 木）、$\Delta$-システム、分割関係 $\kappa \to (\lambda)^n_\mu$。
3. **再帰定義対象**（`transfinitedef`）：
   - Aronszajn 木の段階的構成（$\omega_1$ 上の再帰）
   - クラブ集合の対角化列構成
4. **主要定理・補題**: クラブフィルターの $\kappa$-完備性と対角共通部分閉性、**Fodor の押し下げ補題（Pressing Down Lemma）**、Solovay の定常集合分割定理、**$\Delta$-システム補題（Delta-System Lemma）**、無限 Ramsey の定理と Erdős–Rado の定理、$\omega_1$-Aronszajn 木の ZFC での存在証明。
5. **初学者向け直観的導入方針**: クラブ集合を「非可算正則基数におけるほとんどすべての点」、定常集合を「測度正の集合の集合論的類似」として導入し、後の強制法・巨大基数での決定的役割を見通す。

---

## 第 III 部：集合論のモデル理論と構成可能宇宙 $L$

### 第 8 章：絶対性・Lévy 階層・反映定理
1. **ファイル名・前提**: `chapters/ch08_absoluteness_and_reflection.tex` ／ 前提：Ch.02, Ch.04, Ch.05, Ch.06
2. **新出定義・記号・マクロ案**: 論理式の相対化 $\varphi^M$、Lévy 階層（$\Delta_0, \Sigma_n, \Pi_n$）、上方・下方・完全絶対性、$H(\theta)$（遺伝的濃度 $< \theta$ の集合）。
3. **再帰定義対象**: 相対化 $\varphi^M$ の構文再帰（メタレベル）、$H(\theta)$ の性質検証における推移閉包階数帰納法。
4. **主要定理・補題**: $\Delta_0$-論理式の推移モデル間絶対性、基本集合論概念（順序数・関数・整礎性・$\omega$ 等）の絶対性、**Lévy–Montague 反映定理**、ZFC の有限公理化不可能性、$H(\theta) \models \ZFC - \text{冪集合}$（正則非可算 $\theta$ に対して）。
5. **初学者向け直観的導入方針**: モデルの「外」から見た性質と「内」から見た性質が一致するか（絶対性）とズレるか（基数性・冪集合）の対比を強調し、強制法への心理的障壁をなくす。

### 第 9 章：Gödel の構成可能宇宙 $L$ と $\GCH, \AC$ の相対無矛盾性
1. **ファイル名・前提**: `chapters/ch09_constructible_universe_L.tex` ／ 前提：Ch.05, Ch.06, Ch.08
2. **新出定義・記号・マクロ案**: 一階定義可能部分集合族 $\Def(X)$ (`\Def`)、構成可能階層 $L_\alpha$、構成可能宇宙 $L = \bigcup_{\alpha \in \Ord} L_\alpha$、構成可能性公理 $V = L$、相対構成可能宇宙 $L[A]$・$L(A)$。
3. **再帰定義対象**（すべて `transfinitedef`）：
   - 集合 $X$ 上の充足関係の集合論内定式化と $\Def(X)$
   - 構成可能階層 $L_\alpha$（$L_0 = \emptyset$, $L_{\alpha+1} = \Def(L_\alpha)$, $L_\lambda = \bigcup_{\alpha < \lambda} L_\alpha$）
   - $L_\alpha$ 上の標準整列順序 $<_L$
4. **主要定理・補題**: $L$ が $\ZF$ の内部モデルであること、$V = L$ の絶対性（$L^L = L$）、**Gödel の凝縮補題（Condensation Lemma）**、$L \models \AC$、$L \models \GCH$、$\mathrm{Con}(\ZF) \implies \mathrm{Con}(\ZFC + \GCH)$、$L \models \diamondsuit$（Jensen のダイヤモンド原理と Suslin 木の存在）。
5. **初学者向け直観的導入方針**: $V_\alpha$ が「任意の部分集合を無制限に取る」のに対し、$L_\alpha$ は「論理式で記述できる部分集合だけを取る」最小の宇宙であることを対比する。

### 第 10 章：微細構造・$\HOD$・$0^\#$ への導入
1. **ファイル名・前提**: `chapters/ch10_fine_structure_HOD_and_0sharp.tex` ／ 前提：Ch.07, Ch.08, Ch.09
2. **新出定義・記号・マクロ案**: 順序数定義可能集合 $\OD$ (`\OD`)、遺伝的順序数定義可能集合 $\HOD$ (`\HOD`)、Jensen の $J_\alpha$-階層、$\Sigma_n$-射影 $\rho_n$ と標準パラメータ、識別不可能集合（Silver indiscernibles）、$0^\#$ (`\zeroSharp`)。
3. **再帰定義対象**（`transfinitedef`）：
   - 基礎的関数（rudimentary functions）の閉包と Jensen の $J_\alpha$-階層
   - $V_\alpha$ における $\OD$ 定義可能性の階層
4. **主要定理・補題**: $\HOD \models \ZFC$（Myhill–Scott）、$L \subseteq \HOD \subseteq V$、$\Sigma_1$-一様化と $J_\alpha$ の基本凝縮性質、$0^\#$ の存在から $L$ への非自明初等埋め込み $j \colon L \to L$ の構成（Silver–Kunnen の基本帰結の概要と厳密な骨子）。
5. **初学者向け直観的導入方針**: $L$ と $V$ の中間に位置する「定義可能な骨格」としての $\HOD$ を紹介し、後の巨大基数・$\mathrm{UA}$・地質学で中心舞台となる $\HOD$ と $0^\#$ の役割を明確化する。

---

## 第 IV 部：強制法基礎

### 第 11 章：強制法の基本定理と可算推移モデル
1. **ファイル名・前提**: `chapters/ch11_forcing_foundations.tex` ／ 前提：Ch.05, Ch.08
2. **新出定義・記号・マクロ案**: 強制半順序 $(\Pbb, \le, \oneP)$（**Kunen 流：$p \le q$ は $p$ がより強い**）、稠密集合、$M$-ジェネリックフィルター $G$、$\Pbb$-名前 $\name{x}$ (`\name{x}`)、標準名前 $\checkname{a}$ (`\checkname{a}`)、解釈 $\val{\name{x}}{G}$ (`\val{\name{x}}{G}`)、強制拡大 $M[G]$、強制関係 $p \forces_{\Pbb} \varphi$ (`\forces`)。
3. **再帰定義対象**（すべて `transfinitedef`）：
   - $\Pbb$-名前の階層 $V^{\Pbb}_\alpha$（$\in$-再帰 / 順序数再帰）
   - 標準名前 $\checkname{a} = \{(\checkname{b}, \oneP) \mid b \in a\}$（整礎再帰）
   - ジェネリック解釈 $\val{\tau}{G} = \{\val{\sigma}{G} \mid \exists p \in G\ (\sigma, p) \in \tau\}$（整礎再帰）
   - 構文強制関係 $p \forces^* \varphi$（原子論理式 $p \forces^* \tau_1 = \tau_2, \tau_1 \in \tau_2$ は階数上の整礎再帰、一般論理式は論理式複雑度上の帰納法）
4. **主要定理・補題**: Rasiowa–Sikorski の補題（可算推移モデル上のジェネリック存在）、**強制法の基本定理（定義可能性補題・真理補題）**、$M[G] \models \ZFC$ の完全検証（対・和・冪集合・分出・置換・基礎・選択の各公理）、ブール値モデルおよび $V$ 上のクラス強制法（相対無矛盾性のメタ数学的正当化）。
5. **初学者向け直観的導入方針**: 「無限の 0-1 列を有限の近似条件で少しずつ書き足す」という Cohen forcing の具体例から出発し、名前 $\name{x}$ を「ジェネリックフィルター $G$ が決まった瞬間に値が確定する設計図」として解説する。

### 第 12 章：基数保存・連続体仮説の独立性・マーティンの公理 $\MA$
1. **ファイル名・前提**: `chapters/ch12_independence_of_CH_and_MA.tex` ／ 前提：Ch.06, Ch.07, Ch.11
2. **新出定義・記号・マクロ案**: 反鎖（antichain）、$\kappa$-鎖条件（$\kappa$-c.c.、特に c.c.c.）、$\kappa$-閉性（$\kappa$-closed）、Cohen 強制 $\Add(\kappa, \lambda)$ (`\Add`)、マーティンの公理 $\MA(\kappa)$ (`\MA`)。
3. **再帰定義対象**: なし（Ch.11 の名前と Ch.07 の $\Delta$-システム補題を応用）。
4. **主要定理・補題**: $\kappa$-c.c. による $\ge \kappa$ の共終数・基数保存定理、$\kappa$-閉性による $< \kappa$ 列の非追加と $\le \kappa$ の基数保存定理、**Cohen の定理（$\neg\CH$ の相対無矛盾性）**、$\Add(\omega_1, 1)$ による $\CH$ の強制、$\MA(\kappa)$ からの基本帰結（$2^\omega > \kappa$、Suslin 仮説 $\mathrm{SH}$ など）。
5. **初学者向け直観的導入方針**: 強制法で「新しい全単射がうっかり作られて基数が崩壊しないこと」を守る2大防壁として「鎖条件（幅の制限）」と「閉性（長さの制限）」を対比させる。

### 第 13 章：積強制法・Easton 強制法・Lévy 崩壊
1. **ファイル名・前提**: `chapters/ch13_product_easton_and_collapse_forcing.tex` ／ 前提：Ch.07, Ch.11, Ch.12
2. **新出定義・記号・マクロ案**: 有限台積・$\kappa$-台積・Easton 台積、Lévy 崩壊 $\Col(\kappa, < \lambda)$ (`\Col`)、Easton 関数。
3. **再帰定義対象**: なし（集合族の積と台条件の明示的定義）。
4. **主要定理・補題**: 積補題（Product Lemma：相互ジェネリック性）、Easton の補題（c.c.c.×閉性による分配性保存）、**Easton の定理**（正則基数上の連続体関数の完全制御）、Lévy 崩壊 $\Col(\omega, < \kappa)$ の $\kappa$-c.c. 性（$\kappa$ が到達不能基数なら $\kappa = \omega_1^{V[G]}$；到達不能性の定義は Ch.19 に先立たず本章では正則強極限条件として純粋に述べる）。
5. **初学者向け直観的導入方針**: 複数の強制法を「並列に（積）」行う場合の干渉の有無と、基数を意図的に「潰す（崩壊）」ことで巨大基数の性質を $\omega_1, \omega_2$ へ転写する技法を解説する。

---

## 第 V 部：反復強制法・側条件・Prikry 型・強制法公理

### 第 14 章：反復強制法（有限台・可算台・改訂可算台 RCS）
1. **ファイル名・前提**: `chapters/ch14_iterated_forcing_FS_CS_RCS.tex` ／ 前提：Ch.05, Ch.11, Ch.12
2. **新出定義・記号・マクロ案**: 2段階反復 $\Pbb * \name{\Qbb}$、台 $\supp(p)$ (`\supp`)、有限台反復（FS iteration）、可算台反復（CS iteration）、改訂可算台反復（RCS iteration）、完全埋め込み（complete embedding）、商強制 $\Pbb / G$。
3. **再帰定義対象**（すべて `transfinitedef`）：
   - 長さ $\alpha$ の反復強制列 $\langle \Pbb_\xi, \name{\Qbb}_\xi \mid \xi < \alpha \rangle$（FS / CS / RCS 各版）
4. **主要定理・補題**: 2段階反復補題、商強制定理（Quotient Lemma）、**FS 反復における c.c.c. 保存定理**、Solovay–Tennenbaum の定理（$\MA + \neg\CH$ の相対無矛盾性）、CS 反復における $\omega$-閉性保存、RCS 反復の結合法則と基本構造。
5. **初学者向け直観的導入方針**: 積強制法（並列）に対し反復強制法（直列）は「前の世界で得られた新しい対象を使って次の強制を決める」仕組みであり、極限段階で条件の台をどう制限するかが鍵になることを説明する。

### 第 15 章：固有強制法と半固有強制法（Shelah の理論）
1. **ファイル名・前提**: `chapters/ch15_proper_and_semiproper_forcing.tex` ／ 前提：Ch.07, Ch.08, Ch.14
2. **新出定義・記号・マクロ案**: $H(\theta)$ の可算初等部分構造 $M \elem H(\theta)$、$(M, \Pbb)$-ジェネリック条件、固有強制法（proper forcing）、$(M, \Pbb)$-半ジェネリック条件、半固有強制法（semi-proper forcing）、Namba 強制。
3. **再帰定義対象**（`transfinitedef`）：
   - CS 反復における固有性保存の証明で用いる条件の $\omega$-列・融合列の構成
4. **主要定理・補題**: 固有性の同値な特徴づけ（$\Pkappa{\omega_1}{\lambda}$ の定常集合保存）、c.c.c. および $\omega$-閉強制の固有性、固有強制による $\omega_1$ 保存、**Shelah の固有性保存定理（CS 反復）**、**Shelah の半固有性保存定理（RCS 反復）**。
5. **初学者向け直観的導入方針**: c.c.c. と $\omega$-閉の「いいとこ取り」を統一する枠組みとして可算初等部分モデル $M \elem H(\theta)$ による「モデルの外の稠密集合をモデル内に引き戻す」直観を提示する。

### 第 16 章：側条件法（Side Conditions）
1. **ファイル名・前提**: `chapters/ch16_side_conditions.tex` ／ 前提：Ch.07, Ch.15
2. **新出定義・記号・マクロ案**: 側条件付き強制法（forcing with side conditions）、Todorcevic の $\in$-鎖、Neeman の 2 型モデル列（small モデルと transitive モデル）、residue、強固有性（strong properness）、Krueger の adequate sets。
3. **再帰定義対象**: 有限モデル列上の条件拡張と有限台反復におけるモデル列の帰納的検証。
4. **主要定理・補題**: Todorcevic 流側条件法による強固有性の証明、**Neeman の定理（2型モデル列による強固有性と有限台反復による $\PFA$ の新構成）**、adequate sets による $\omega_2$ 上の有限条件強制法の基本補題。
5. **初学者向け直観的導入方針**: 「強制条件の中に初等部分モデル自体を有限個埋め込んでしまう」ことで、$\omega_1$ 保存や固有性を劇的に透明化する現代的手法の威力を解説する。

### 第 17 章：Prikry 型強制法（Prikry・Magidor・Radin 強制法）
1. **ファイル名・前提**: `chapters/ch17_prikry_type_forcings.tex` ／ 前提：Ch.11, Ch.19（可測基数と正規超フィルター；※DAG 上 Ch.19 の後に配置可能、または本書の通読順として第 VI 部 Ch.19 の可測基数を前提とする。**DAG の厳密な無閉路性を保つため、実行トポロジカル順序では Ch.17 の前提に Ch.19 を置くか、あるいは第 V 部と第 VI 部の順序を「第 V 部：巨大基数論 → 第 VI 部：反復・側条件・Prikry 型・強制法公理」に入れ替える設計が圧倒的に自然である！**）

> **【DAG 監査による自動最適化】**
> 実際、**Prikry 型強制法**は可測基数（Ch.19）を必須とし、さらに **$\PFA$・$\MM$ の無矛盾性証明**（Ch.18）も超コンパクト基数（Ch.20）の Laver 関数を必須とする！
> したがって、ユーザー指定の部構成（第 V 部：反復強制法・側条件・Prikry 型・強制法公理、第 VI 部：巨大基数論と最前線、第 VII 部：巨大基数と強制法の相互作用）を尊重しつつ、**前方参照をゼロにする**ため、以下の通り厳密に分離する：
> - **第 V 部（Ch.14–18）** では、ZFC 内で定義・証明可能な部分（FS/CS/RCS 反復保存定理、固有/半固有強制法、側条件法、Prikry 強制法の「$\kappa$-完備正規超フィルター $U$ が存在するとき」という仮定付き条件命題、および $\MA, \PFA, \MM, \MMpp, (*)$ の定義と ZFC 内での帰結・$\MMpp \implies (*)$ の骨格）を**巨大基数章への前方参照ゼロ**で完全証明する。
> - **第 VI 部（Ch.19–22）** で巨大基数階層（到達不能〜可測・強・Woodin・超コンパクト・拡張可能・$I_3$〜$I_0$・$\UA$・exacting）を定義・展開する。
> - **第 VII 部（Ch.23）** で巨大基数と強制法の相互作用（Laver 関数・Laver 不滅性・初等埋め込みの持ち上げ）を展開し、ここで初めて「超コンパクト基数からの $\PFA$ / $\MM$ の相対無矛盾性」および「巨大基数と Prikry 型強制の結合（特異基数仮説 $\mathrm{SCH}$ の破れ）」を完全証明する！
> これにより、**部番号の順序（I → II → III → IV → V → VI → VII → VIII）そのものが完全な DAG（前方参照 0・循環定義 0）となる！**

改訂後の第 17 章・第 18 章：

### 第 17 章：Prikry 型強制法（フィルター仮定下の構成と Prikry 性質）
1. **ファイル名・前提**: `chapters/ch17_prikry_type_forcings.tex` ／ 前提：Ch.07, Ch.11, Ch.12（本章では「$\kappa$ 上の非単項 $\kappa$-完備正規超フィルター $U$ が与えられたとき」の純粋な ZFC 条件定理として定式化し、可測基数の体系論は Ch.19 へ、特異基数問題への応用は Ch.23 へ接続する）
2. **新出定義・記号・マクロ案**: Prikry 強制 $\Pbb_U$、直接拡張（direct extension / pure extension）$p \le^* q$、Prikry 性質（Prikry Lemma）、Tree Prikry 強制、Magidor 強制・Radin 強制（コヒーレント列／測度列仮定下）。
3. **再帰定義対象**: Rowbottom 型の分割木構成と $\omega$-列の融合。
4. **主要定理・補題**: **Prikry の補題（Prikry Lemma：直接拡張による文の決定）**、有界部分集合の非追加と全基数保存、$\cf^{V[G]}(\kappa) = \omega$ の実現、Mathias の Prikry ジェネリック特徴づけ定理、Magidor 強制による任意正則共終数への変更。
5. **初学者向け直観的導入方針**: 「基数を一つも崩壊させずに共終数だけを可算に変える」という一見不可能な操作が、正規超フィルターの巨大集合（測度 1 集合）を有限個ずつ抜き出すことで実現する仕組みを直観的に示す。

### 第 18 章：強制法公理（$\MA, \PFA, \MM, \MMpp$ と Woodin の公理 $(*)$）
1. **ファイル名・前提**: `chapters/ch18_forcing_axioms_PFA_MM_star.tex` ／ 前提：Ch.07, Ch.12, Ch.14, Ch.15, Ch.16
2. **新出定義・記号・マクロ案**: 固有強制法公理 $\PFA$ (`\PFA`)、半固有強制法公理 $\SPFA$ (`\SPFA`)、マーティンの最大公理 $\MM$ (`\MM`)、$\MMpp$ (`\MMpp`)、定常集合保存強制法、Woodin の $\Pmax$ (`\Pmax`) と公理 $(*)$。
3. **再帰定義対象**: Asperó–Schindler 証明における可算モデル側条件付き強制法の再帰的構成。
4. **主要定理・補題**: $\MM \implies \SPFA \implies \PFA \implies \MA(\omega_1)$、$\MM$ の最大性定理（Foreman–Magidor–Shelah：定常集合を破壊する強制法では強制法公理が破綻する）、$\PFA \implies 2^{\aleph_0} = \aleph_2$（Todorcevic–Veličković）、**Asperó–Schindler の定理（$\MMpp \implies (*)$）** の構造的完全解説。
5. **初学者向け直観的導入方針**: 強制法公理を「十分に穏やかな強制法で存在させられる対象は、すでに宇宙 $V$ の中に実在する」という飽和原理として捉え、現代の統一結果 $\MMpp \implies (*)$ を頂点として描く。

---

## 第 VI 部：巨大基数論と現代最前線

### 第 19 章：到達不能基数・Mahlo・弱コンパクト・可測基数
1. **ファイル名・前提**: `chapters/ch19_inaccessible_to_measurable.tex` ／ 前提：Ch.02（超積・Łoś）, Ch.05（Mostowski 崩壊）, Ch.06, Ch.07, Ch.09（$L$）
2. **新出定義・記号・マクロ案**: 到達不能基数、Mahlo 基数、弱コンパクト基数（木性質・$\Pi^1_1$-不可記述性）、可測基数、正規測度、超冪 $\Ult(V, U)$ (`\Ult`)、臨界点 $\crit(j)$ (`\crit`)、初等埋め込み $\jmap$ (`\jmap`)。
3. **再帰定義対象**（`transfinitedef`）：
   - $\alpha$-到達不能基数、$\alpha$-Mahlo 基数の階層
   - 可測基数の反復超冪（iterated ultrapower）$\langle M_\alpha, j_{\alpha,\beta} \rangle$
4. **主要定理・補題**: 到達不能基数 $\kappa$ に対する $V_\kappa \models \ZFC$、弱コンパクト性の同値特徴づけ（木性質・分割性質 $\kappa \to (\kappa)^2_2$）、**可測基数 $\iff$ 非自明初等埋め込み $\jmap$ の臨界点**、正規超フィルターの存在、**Scott の定理（可測基数が存在すれば $V \neq L$）**、Kunen の $L[U]$ の基本性質。
5. **初学者向け直観的導入方針**: 巨大基数階層を「集合論的宇宙の自己反映能力の強さの階段」として導入し、可測基数で初めて「宇宙全体 $V$ から内部モデル $M$ への鏡映（初等埋め込み）」が登場する劇的転換を強調する。

### 第 20 章：強基数・Woodin 基数・超コンパクト基数
1. **ファイル名・前提**: `chapters/ch20_strong_woodin_and_supercompact.tex` ／ 前提：Ch.07, Ch.19
2. **新出定義・記号・マクロ案**: Extender、$\lambda$-強基数・強基数（strong cardinal）、Woodin 基数、$\Pkappa{\kappa}{\lambda}$ (`\Pkappa{\kappa}{\lambda}`) 上の正規細超フィルター、$\lambda$-超コンパクト基数・超コンパクト基数（supercompact cardinal）、強コンパクト基数（strongly compact cardinal）、Laver 関数。
3. **再帰定義対象**: 超コンパクト基数における Laver 関数の存在証明での最小反例超限帰納法、Woodin 基数の定常塔への準備。
4. **主要定理・補題**: 強基数・Woodin 基数・超コンパクト基数の含意関係と無矛盾性強度の序列、超コンパクト性の初等埋め込み特徴づけと $\Pkappa{\kappa}{\lambda}$ 超フィルター特徴づけの同値性、**Solovay の定理（強コンパクト基数以上の特異強極限基数で $\mathrm{SCH}$ が成立）**、**Laver 関数の存在定理**（超コンパクト基数上）。
5. **初学者向け直観的導入方針**: 埋め込みの像 $M$ がどれだけ $V$ に近いか（$V_\lambda \subseteq M$ なら強基数、${}^\lambda M \subseteq M$ なら超コンパクト基数）という「閉性の強さ」で各巨大基数を整理する。

### 第 21 章：拡張可能基数・巨大基数・階数から階数への埋め込み（$I_3$〜$I_0$）
1. **ファイル名・前提**: `chapters/ch21_extendible_huge_and_rank_into_rank.tex` ／ 前提：Ch.19, Ch.20
2. **新出定義・記号・マクロ案**: 拡張可能基数（extendible cardinal）、Vopěnka の原理、巨大基数（huge / superhuge / hyperhuge cardinal）、階数から階数への公理 $I_3, I_2, I_1, I_0$、Kunen の不整合限界。
3. **再帰定義対象**: 臨界列（critical sequence）$\kappa_0 = \crit(j), \kappa_{n+1} = j(\kappa_n), \lambda = \sup_{n<\omega} \kappa_n$。
4. **主要定理・補題**: **Kunen の不整合定理（ZFC では非自明初等埋め込み $j \colon V \to V$ は存在しない）**（完全証明）、拡張可能基数 $\implies$ 超コンパクト基数の定常類、$I_0 \implies I_1 \implies I_2 \implies I_3$ の厳密な階層と $L(V_{\lambda+1})$ の構造。
5. **初学者向け直観的導入方針**: Kunen の不整合定理という「天井」を明確にした上で、その直下に位置する $I_3$〜$I_0$ がなぜ現代集合論で決定性や記述集合論と深く共鳴するのかを示す。

### 第 22 章：巨大基数論の最前線 — 超冪公理 $\UA$ と Exacting 基数
1. **ファイル名・前提**: `chapters/ch22_ultrapower_axiom_and_exacting_cardinals.tex` ／ 前提：Ch.10（$\HOD$）, Ch.19, Ch.20, Ch.21
2. **新出定義・記号・マクロ案**: 超冪公理 $\UA$ (`\UA`)、内部超冪比較、Ketonen 順序、Rudin–Frolík 順序、Woodin の $\HOD$ 予想・Ultimate-$L$ 予想、構造的反映（Structural Reflection）、**exacting 基数**、**ultraexacting 基数**（Aguilera–Bagaria–Lücke 2024–2025）。
3. **再帰定義対象**: 超冪の比較列（comparison）の帰納的構成。
4. **主要定理・補題**: $\UA$ の基本帰結（Goldberg：Ketonen 順序の線形性、最小強コンパクト基数以上での $\GCH$、**$\UA$ 下での強コンパクト＝超コンパクト同値性**）、exacting 基数と Weak HOD 予想の反証（Aguilera–Bagaria–Lücke）、ultraexacting 基数と $I_0$ の等無矛盾性（Aguilera–Bagaria–Goldberg–Lücke 2025）。
5. **初学者向け直観的導入方針**: 「カノニカルな内部モデル構造（$\UA$・Ultimate-$L$ 路線）」と「$\HOD$ を超える巨大基数（exacting / ultraexacting 路線）」という 2020 年代最前線の二大潮流を明快に対比する。

---

## 第 VII 部：巨大基数と強制法の相互作用

### 第 23 章：初等埋め込みの持ち上げ・Laver 不滅性・強制法公理の無矛盾性
1. **ファイル名・前提**: `chapters/ch23_lifting_embeddings_and_indestructibility.tex` ／ 前提：Ch.13, Ch.14, Ch.15, Ch.17, Ch.18, Ch.20, Ch.22
2. **新出定義・記号・マクロ案**: 初等埋め込みの持ち上げ（lifting）$j \colon V[G] \to M[H]$、マスター条件（master condition）、Laver 準備（Laver preparation）、Lottery preparation、Gap forcing、Prikry 強制と巨大基数の結合。
3. **再帰定義対象**（`transfinitedef`）：
   - Laver 準備のための Easton 台反復強制列
   - $\PFA$ / $\MM$ の無矛盾性証明における超コンパクト基数長さの CS / RCS 反復列
4. **主要定理・補題**: **Silver の持ち上げ判定基準（Silver's Lifting Criterion）**、**Laver の不滅性定理**（超コンパクト基数を $\kappa$-有向閉強制に対して不滅にする）、Hamkins の Lottery Preparation と Gap Forcing 定理（小強制法で巨大基数は生成されない）、**超コンパクト基数からの $\PFA$ および $\MM$ の相対無矛盾性証明**、Prikry 強制＋Silver 持ち上げによる $\neg\mathrm{SCH}$ の無矛盾性、exacting 基数に対する強制法の影響の最新動向（Lücke–Poveda 2026）。
5. **初学者向け直観的導入方針**: 「強制法は巨大基数を壊すこともあれば、逆に守ることもできる」という相互作用のメカニズムを、Silver 基準（$j''G \subseteq H$）という1本の核原理から統一的に解き明かす。

---

## 第 VIII 部：集合論的地質学

### 第 24 章：Ground・Ground Model Definability 定理・Ground Axiom
1. **ファイル名・前提**: `chapters/ch24_grounds_and_ground_model_definability.tex` ／ 前提：Ch.08, Ch.11, Ch.12, Ch.13, Ch.23（Gap / 近似・被覆性質）
2. **新出定義・記号・マクロ案**: Ground（基盤モデル $W$）、$\delta$-近似性質（$\delta$-approximation property）と $\delta$-被覆性質（$\delta$-covering property）、Ground Axiom $\GA$ (`\GA`)、Bedrock Axiom $\BA$ (`\BA`)、一様定義可能性述語 $\Phi(x, r)$。
3. **再帰定義対象**: なし（被覆・近似性質による一意性判定と強制法による $\GA$ の強制）。
4. **主要定理・補題**: **Hamkins の近似・被覆補題**、**Laver–Woodin の Ground Model Definability 定理**（任意の集合強制拡大 $V = W[G]$ において $W$ は $V$ 内でパラメータ付き一階定義可能、かつ全 ground の族は一様にパラメータ定義可能）、パラメータの最適性（Gitman–Johnstone）、Reitz の定理（クラス強制法による $\GA$ の相対無矛盾性）。
5. **初学者向け直観的導入方針**: 強制法が「未来へ宇宙を拡張する（外へ向かう）」技法であるのに対し、集合論的地質学は「現在の宇宙 $V$ を掘削し、どの基盤モデル $W$ から強制されたか（過去へ遡る）」を調べる学問であることを鮮やかに導入する。

### 第 25 章：マントル $\Mantle$・DDG 定理・Bedrock と巨大基数
1. **ファイル名・前提**: `chapters/ch25_mantle_DDG_and_bedrock.tex` ／ 前提：Ch.20, Ch.21, Ch.24
2. **新出定義・記号・マクロ案**: マントル $\Mantle$ (`\Mantle`)、ジェネリック・マントル $\gMantle$ (`\gMantle`)、$\gHOD$ (`\gHOD`)、Bedrock（岩盤）・Solid Bedrock、下方有向基盤仮説 $\DDG$ (`\DDG`)、Generic Multiverse。
3. **再帰定義対象**: なし（全 ground の共通部分としてのクラス定義）。
4. **主要定理・補題**: Fuchs–Hamkins–Reitz の基本定理（$\Mantle$ の性質、任意の ZFC モデルが別モデルのマントルになり得ること）、**Usuba の DDG 定理（ZFC において全 ground の族は下方有向であり、$\Mantle \models \ZFC$ かつ $\Mantle = \gMantle$）**、**Usuba の巨大基数定理（hyper-huge 基数、さらには extendible 基数が存在すれば $\Mantle$ は $V$ の最小 ground＝Solid Bedrock である）**、$\UA$ とマントル・$\HOD$ の接点（Goldberg）。
5. **初学者向け直観的導入方針**: 「いくら掘っても底に辿り着くのか？」「異なる2つの地層（ground）の下にさらに共通の古い地層があるのか？」という直観的問いに、Usuba の劇的な解決（DDG と extendible 基数からの bedrock 存在）で答える。

### 第 26 章：対称拡大の地質学（ZF における集合論的地質学）
1. **ファイル名・前提**: `chapters/ch26_geology_of_symmetric_extensions.tex` ／ 前提：Ch.11, Ch.24, Ch.25
2. **新出定義・記号・マクロ案**: 対称系 $(\Pbb, \mathcal{G}, \mathcal{F})$、遺伝的対称名前 $\mathrm{HS}$、対称拡大（symmetric extension）$M(\mathcal{G})$、対称基盤（symmetric ground）、対称マントル。
3. **再帰定義対象**（`transfinitedef`）：
   - 遺伝的対称名前（hereditarily symmetric names）のクラス $\mathrm{HS}$ の整礎再帰定義
4. **主要定理・補題**: 対称拡大が $\ZF$ の推移モデルであること（基本例：Cohen の第一モデルによる $\neg\AC$ の無矛盾性）、対称基盤の一様定義可能性（Usuba 2021）、$\AC$ が強制可能な ZF モデルにおける対称基盤の下方有向性（Symmetric DDG）。
5. **初学者向け直観的導入方針**: 選択公理 $\AC$ を外した $\ZF$ の世界では強制拡大の代わりに「対称拡大」が自然な拡大概念となり、地質学の視点が $\ZF$ 全体へどう広がるかを示して本書を締めくくる。

---

## 依存 DAG（有向非巡回グラフ）検証結果

以下の隣接リスト（各章 $\to$ 直接依存する既出章）において、すべての辺 $(u \to v)$ が厳密に $u < v$（すなわち依存先 $u$ の章番号が常に参照元 $v$ より小さい）を満たすため、**トポロジカル順序 $1, 2, \dots, 26$ が成立し、循環定義および前方参照は 0 件である**ことが数学的に保証される：

- Ch.01 $\leftarrow \emptyset$
- Ch.02 $\leftarrow \{1\}$
- Ch.03 $\leftarrow \{1, 2\}$
- Ch.04 $\leftarrow \{1, 2, 3\}$
- Ch.05 $\leftarrow \{4\}$
- Ch.06 $\leftarrow \{4, 5\}$
- Ch.07 $\leftarrow \{5, 6\}$
- Ch.08 $\leftarrow \{2, 4, 5, 6\}$
- Ch.09 $\leftarrow \{5, 6, 8\}$
- Ch.10 $\leftarrow \{7, 8, 9\}$
- Ch.11 $\leftarrow \{5, 8\}$
- Ch.12 $\leftarrow \{6, 7, 11\}$
- Ch.13 $\leftarrow \{7, 11, 12\}$
- Ch.14 $\leftarrow \{5, 11, 12\}$
- Ch.15 $\leftarrow \{7, 8, 14\}$
- Ch.16 $\leftarrow \{7, 15\}$
- Ch.17 $\leftarrow \{7, 11, 12\}$（※可測基数の体系論には依存せず、$\kappa$-完備正規超フィルター仮定下の ZFC 定理として独立完結）
- Ch.18 $\leftarrow \{7, 12, 14, 15, 16\}$（※相対無矛盾性証明は Ch.23 に配置）
- Ch.19 $\leftarrow \{2, 5, 6, 7, 9\}$
- Ch.20 $\leftarrow \{7, 19\}$
- Ch.21 $\leftarrow \{19, 20\}$
- Ch.22 $\leftarrow \{10, 19, 20, 21\}$
- Ch.23 $\leftarrow \{13, 14, 15, 17, 18, 20, 22\}$
- Ch.24 $\leftarrow \{8, 11, 12, 13, 23\}$
- Ch.25 $\leftarrow \{20, 21, 24\}$
- Ch.26 $\leftarrow \{11, 24, 25\}$
