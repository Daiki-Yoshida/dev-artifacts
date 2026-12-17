# 開発方法論の実用性と抽象度の関係

- updated_at: 2026-12-18-05-44-21

## DevArtifactsにとっての重要性

創案者は、LinuxやWSL上でのDocker、Make、CI、テストなど、実際のプロジェクトで培った具体的な開発手法を他の人やAIにも再現してほしいと考えている。これらの手法を伝えることはDevArtifactsの主要な目的である。別の主体が新しい場面で判断し、手法の曲解にも気付けるよう、理由と優先する価値をSERAとして明文化した。判断には開発哲学を優先し、手法には実践に必要な具体性を保つ。

## 今後も踏まえるべき認識の修正

以前の草案は一般的な指針にとどまり、読み手が実行に移せなかった。これに対処する過程で、あらゆる方法論や技法に具体的な技術指定が必要だと過度に一般化した。創案者は、この点にSERAの適用上の誤りがあったと指摘した。

[SCB D0.5](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d0-5)は開発哲学との関係で開発方法論を具象側に位置付ける。[D1.3](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d1-3)が扱うフラクタル性に照らすと、選んだ階層の間にも別のまとまりを捉えられ、同じ高さでも意味の方向を変えられる。どこで区切るかは主体・欲求・責務によって決まる。ある方法論が哲学を具象化しながら、別の方法論や技法が利用する抽象を定義することもできる。「哲学」「方法論」「技法」という名称から抽象度は一意に定まらない。

例えば、主体が必要なときに開発環境を一括撤収できるという契約は、ホストからの独立性を具象化し、実現方法に自由を残す。[現在のDockerでの実践](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#docker環境の一括撤収を確認する)では、履行結果を確認できる。対象に帰属する停止済み・動的生成のコンテナも含めて `docker ps -a` から消え、永続データと他の環境は引き続き利用できる。実用的な抽象は、利用する側が何を期待できるかを示す。実現を担う手法では、その結果を得られるだけの具体性を確保する。

## 設計の議論を再開するとき

各責務と、その責務に照らして主体が捉えるまとまりから出発する。続いて、それぞれの契約を実体でどう履行するかを考える。Workは一件の仕事の管理を定め、文書の扱いをAODに委譲する。PSMでは、配置、実行、秘密情報の保護が同じ `compose.yaml` をそれぞれ異なる意味で捉え得る。ファイルの共有だけでは、統合すべき責務は決まらない。

[SCB D4.4](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4)に、創案者が採用した判断指針を記した。依存先が契約を履行していても、その変化によって依存する側の履行が阻害される、または阻害され得ると認識したときは、定義・契約・境界・依存関係を再検討する根拠がある。境界の見直しであらゆる干渉を解消できるかは未確定である。契約に織り込んだ相互作用と、内部事情への依存を区別する。同じ実態の共有が必要なら、[SCB D4.3](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-3)と[EICの独立と相互干渉](../../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#独立と相互干渉)にある共通契約を検討する。インターフェイスの考え方でこの契約を表現できるかは検証を要する。

責務の分割・統合は[SCB D5.4](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4)に照らして判断する。[開発環境に関する六つの提案](../development-environment/ENVIRONMENT-OPERATIONS.md)を、それぞれの利用主体が必要とする契約と照らし合わせる。創案者は、プロジェクトの管理対象、変更の保守元、対応する版の辿り方を扱うプロジェクト構造管理方法論（PSM）を採用した。[現在の構成](../development-environment/RESPONSIBILITIES.md)では環境の運用と公開操作をDIMにまとめている。

[共通規則](../../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論技法間の関係)では、包含に沿って採用条件・採用依存を継承する。具体化は契約と実践手順を結び、依存は必要な提供元を示す。DIM-DOCKERは親技法の契約を具体化する。WORK-CONTEXTは親技法からAODへの依存を引き継ぎ、文書の保全にはAODの手順を使う。

[依存と技法の対話](../../../../../../records/dev-methodology-common-rules/2026-12-18-01-dependencies-and-techniques/INDEX.md)・[責務と具体性の対話](../../../../../../records/dev-methodology-common-rules/2026-12-18-02-scope-and-concreteness/INDEX.md)

[開発環境の対話](../../../../../../records/dev-methodology-self-inclusive-project-management/2026-12-16-01-docker-environment/DIALOGUE.md)・[方法論の境界をめぐる対話](../../../../../../records/dev-methodology-common-rules/2026-12-16-01-relative-abstraction/DIALOGUE.md)（発言10〜20）。
