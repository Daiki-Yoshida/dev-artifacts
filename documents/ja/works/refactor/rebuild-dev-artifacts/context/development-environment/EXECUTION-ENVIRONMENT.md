# 開発環境の目的と運用

- updated_at: 2026-12-19-06-07-27

創案者は「プロジェクト構造管理方法論」（Project Structure Management、PSM、`project-structure-management`）を採用した。自己包含という性質を持つ構造に、開発対象と、それを開発するための定義や手順を含める。

## プロジェクトが管理する対象

創案者はプロジェクトが製品開発を管理し、その責務にプロジェクト自身も含めることを望んでいる。ゲーム開発であれば、セーブシステムの変更の実装とテストは管理対象となる開発の一部である。同じプロジェクトが、その変更と検証に用いるリポジトリ構造・環境・操作も定義して保守する。他の人やAIへの引継ぎが容易になることも利点の一つである。

## 配置が表す管理方法

創案者は、ワークスペースへの配置に、その対象をどう保守し利用するかというプロジェクトの意図がすでに表れていると指摘している。たとえば、共有設定の見本は設定を保守するリポジトリに置き、ローカルの秘密情報はプロジェクトで一カ所に集めて保護する。配置がこの二つの異なる責務を表す。PSM-ROOT・PSM-LAYOUT・PSM-SECRETSがこの管理範囲の所有・ファイル配置・保護を扱う。

## 技法名と実行基盤

環境の再現・共存・撤収とその確認手順を[DIM-ENVIRONMENT](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md)で定める。子技法は開発活動の中心（[DIM-CENTER](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md)）とDockerによる実現（[DIM-DOCKER](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md)）を扱う。PSMは環境定義の保守元と版を定める。

創案者は、SERAと開発方法論を一貫して適用できる環境に開発活動を集約したいと考えている。環境固有の機能と操作性は、それぞれ操作を委ねる理由になる。創案者は、WSLで開発しながらWindows側でDunlythのゲームエディタやPlaruのADBを使う例を挙げた。二例は、変更や実行結果を選択した対象と対応付ける二つの方法を示す。各活動に使う環境はプロジェクトが選ぶ。

## 創案者がDockerを選んだ理由

創案者は、開発対象の各版に対応する開発環境の定義をGitから取得できるようにしたいと考えている。GitHub上のリポジトリを正本とする運用を定める場合、[PSMの採用依存](../../../../../../../canon/dev-methodology/project-structure-management/PSM.md#採用条件と採用依存)に従い、該当する技法にGitHubへの依存を記す。プロジェクト固有の依存先はDocker環境に置く。ビルド方法と実行方法を定めるファイルをGitで追跡する。開発者は、前回利用したマシンの構成を再現する手間をかけずに、特定の版に対応する定義を取得できる。

## Dockerでの開発から要件を整理する

創案者の開発はおおよそ90%がWSLで、9%はWindowsを使う場合もビルドなどを主にWSL側で行い、Windows側ではゲームエディタなどを利用する。残りの約1%には権限が制限された環境があり、WSLで作った成果物を渡すだけで足りる場合もある。これらは設計の背景である。

[Dockerを使った開発手順](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#dockerを使った開発手順)を正式採用した。操作の分担はDIM-CENTERに従い、展開と撤収はそれぞれ主体が必要なときに行う。再現性・並行環境の独立性・保持対象の保全・撤収の完全性を、各プロジェクトが使う資源に合わせて確かめる。これらの要求は将来ほかの実行基盤を検討する際にも使える。

今回の再構成では、技法間の整合性、文書内の参照、Composeの構成例を確認して制定の判断材料とした。別ホストでの再現、Windows側のエディタ・ADB・デバッガとの連携、実際のツールが生成した補助コンテナの撤収は、この確認の範囲外である。[環境運用の決定](./ENVIRONMENT-OPERATIONS.md)と[一台のホストでの撤収検証](./TEARDOWN.md)に判断の根拠と検証範囲を記した。

[責務範囲の対話（発言8〜13）](../../../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md) · [Dockerによる実現方法の対話](../../../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-03-environment-and-docker/DIALOGUE.md)

## ホストの依存とデータの置き場所

創案者が求めるのは、別のホストにリポジトリをcloneした人が、元の開発者の記憶やマシン固有の設定に頼らず開発を始められることである。ホストにプロジェクト固有の依存や恒久的な変更を求めない。Docker、Bash、SSH、Make、tmuxは、必要な操作で利用できると想定してよい共通ツールの例である。準備や診断の補助スクリプトも含めて、元のマシンの設定やキャッシュがなくても初回の検証まで進められるかを確認する。

創案者は、別のホストで再現できることと、[同じホストで他のプロジェクトと共存できること](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#同じホストで複数のプロジェクトを並行して開発できるようにする)を同じ重さで求めている。プロジェクトはJavaの版を自分のコンテナ内で選び、ホストに作成するファイルをプロジェクトルート内に収め、定期処理もコンテナの管理下に置く。Dockerの一覧でコンテナ、ボリューム、ネットワークの帰属が見分けられないこと自体が、ホストを使う他の主体への影響となる。そこでプロジェクトを識別できる接頭辞を付ける。

[最近の3プロジェクト](./DOCKER-BOUNDARIES.md)を調べ、処理の実行場所とデータの保存先を分けて検討した。著者は、管理境界を実際の作用で確かめ、その内側で配置を自由に選び、日常の開発支援機能を維持することに合意した。たとえば、依存の導入スクリプトはDockerで実行し、エディタの補完とエラー表示のためにプロジェクトルート配下の `./node_modules/` を共有できる。確認するのはホストの共通設定への影響とエディタでの使い勝手の両方である。保存先の表は配置例を示す。

マップ変換例を `docker compose config` で展開した。`maple-game` と `maple-game-save-test` のボリューム名とネットワーク名は分かれた。同じ作業ツリーで両方の出力先が `./tmp/map-preview/` に解決されたため、実行ごとに出力先を変更し、別のパスに解決されることを確認した。マウントは実行時にも検証した。

同じホストで、手元のAlpineイメージとサンプルデータ、例の三つのマウントを使い、二つの独立したComposeプロジェクトを起動した。入力先への書き込みは拒否された。コンテナの実行ユーザーに合わせてボリュームの権限を整えると、そのユーザーで確認用のファイルと出力を作成できた。ホストの作業者が出力を編集・削除し、コンテナから再生成できた。コンテナを再作成しても確認用のファイルは残った。片方の環境とボリュームを撤去した後も、もう片方はデータを保ったまま稼働した。ホストには両方の出力が残った。検証用の資源と一時ファイルは撤去した。

## 必要なときに環境を展開・撤収する

[一括展開・撤収](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#開発環境を任意のタイミングで一括展開撤収できるようにする)の実行時期は主体が決める。展開と撤収を毎回繰り返す負担を避け、複数のセッションにわたって同じ環境を使い続けられるようにする。静的調査では二つの実装を確認した。

- [foodcome-fomac](https://github.com/Daiki-Yoshida/foodcome-fomac/blob/f7c74eb434eb2939009a72bec65c51b76f2b9404/scripts/local-lifecycle.sh#L38-L65) では、`app-dev` 内のCLIでローカルのSupabaseを止めてから、Composeの稼働環境を撤去する。
- [plaru_root_local](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/scripts/docker/local-aws-all-down.sh#L1-L36) では、ローカルAWS環境の撤収に、SAMが動的に生成した関数コンテナと補助処理も含める。名前付きボリュームは保持する。

## 開発手順とその実装

創案者は、開発手順も開発環境に含まれると捉え、[DIM-PROCEDURE技法](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md)と命名した。人間・AI・CIが個別に手順を組み立てると、指定した版の取り違え、本番環境への誤操作、ログの欠落が起こり得る。手順を共通化すると、同じ条件で原因を調べ、改善を以後の実行に反映できる。

[DIM-MAKE技法](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-MAKE.md)では `Makefile` に入口を集約し、`scripts/` の実装を呼び出す。スクリプト群自体を開発対象として設計する。一つの操作に複数のファイルを使い、複数の手順から `source` で共通関数を読み込める。公開する操作の単位と内部の分割はそれぞれの責務で決める。

同じ契約の手順は、管理ルートでもコンポーネントでも対象を明示した同じ名前で公開する。たとえば `backend-unit-test` なら、ログに名前だけが残っても対象と範囲が分かる。利用主体が名称から候補を選べるよう、識別に必要な違いを簡潔に表す。各入口には実行前に操作と使い方を確認できる手段を設け、Makeでは入口自身の案内に共通名 `make help` を使う。上位の入口から下位の操作を発見できることと、上位でその操作の実行を引き受けることは区別する。

創案者は、人間・AI・CIが作業範囲の入口と各入口が引き受ける行為を把握することを重視している。担当範囲が不明なら実行前に公開された案内を辿る。汎用のコマンド実行機能から同じテストを呼び出せても、検証手順に含まれるDBの選択やログの保存が抜けることがある。履行する契約に合わせて入口を選ぶ。

明示的な指示は、一つの操作について個別に出すことも、Workで事前に定めることもできる。たとえば、検証環境でログ出力を調査するため、スクリプトの直接実行をWorkで認める場合がある。結合テスト自体は引き続き公開された入口から行う。手順が失敗した原因を調査するときも、内部実装を開発するときも同じ規則を適用する。

新たに公開する手順の範囲は、創案者の意向に従い、主体がSERAに基づいて決める。今後2回以上の利用機会が見込まれる場合は原則として公開する。一度の調査で試験を3回繰り返す場合は毎回、既存の入口を使う。反復を含む調査手順を公開するかは今後の利用見込みで判断する。

必要な公開手順がないときは、対応前にユーザーに不足を明示する。今回の操作と手順の整備は別々に時期を決められる。たとえば今回は既存の入口を組み合わせて暫定的に実行し、足りない一括操作の整備をSituationに残せる。先に手順を公開して実行することも、両方を保留して記録することもできる。

初版ではDIM-ENVIRONMENTとDIM-DOCKERの分担に倣い、Makeを利用できる環境でDIM-PROCEDUREとDIM-MAKEをともに必須とする。環境の利用規則と権限に従って導入・利用できる場合も含む。入口の利用・整備は親技法が定め、Makeを必須とする環境とMakeへの依存は子技法が定める。

## 公開手順の管理とCIの検討

創案者は、GitHub Actionsを十分に活用できる準備が整っておらず、ほかのCI環境も未構築のため、[CI技法の検討](../../../../../situations/discussion/continuous-integration/INDEX.md)を保留した。公開手順の制定をAIが担えるかは[ARA-AUTONOMY](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-AUTONOMY.md)で委任の範囲を確認する。検証の実行だけを任された場合は、入口の新設についても合意を得る。[以前の公開操作の規則](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md#public-commands-are-the-execution-interface)

CIでの署名例では、PSM-SECRETSは署名を依頼する権限と署名鍵を読み取る権限を分けている。CIの議論を再開する際には、単一リポジトリでローカルとCIが共有する確認と、複数リポジトリにまたがる操作の両方で、公開手順がこの区別を保てるか確かめる。[PSM-SECRETSの署名例](../../../../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md#署名を依頼する場合の例)

## 以前の配布物での根拠

以前のパックではプロジェクトのランタイムをリポジトリ管理の実行環境に置き、Makeなどの公開インターフェイスで操作を提供し、ローカル開発とCIで同じ最終確認を使っていた。共有できる資源を再利用し、選択した変更可能な資源を起動・検証・停止・後片付けで一貫して識別していた。[以前の実行モデル](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/EXECUTION_MODEL.md)・[コマンドとCI](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md)・[ホストとコンテナの資源](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/HOST_AND_CONTAINER.md)

具体的な出発点となる事例が二つある。一つは、ローカルとCIの両方から管理された環境で `make verify` を実行する事例である。もう一つは、同じWorkの起動と停止で異なるCompose設定を参照した事例である。現行のWorkの指針は、一件のWorkに専用資源が必要となる条件と、終了時の扱いをすでに定めている。資源の利用期間を通じてプロジェクトがどのように操作を提供するかは、後者の事例から残る論点である。[過去の評価](EARLIER-PRACTICES.md#過去の評価で確認できること)・[現行のWorkの資源規則](../../../../../../../canon/dev-methodology/work/RESOURCES.md)
