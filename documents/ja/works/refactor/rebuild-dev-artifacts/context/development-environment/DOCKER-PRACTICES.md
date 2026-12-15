# 他プロジェクトでのDocker開発

- updated_at: 2026-12-15-14-20-29

2026年12月15日にDaiki-Yoshidaの7プロジェクトを静的に調査した。リンクは別リポジトリのゲームコンポーネント1件も含め、調査時の既定ブランチの版を指す。ビルドとコンテナの実行は行っていない。SIPM-ENVIRONMENTを改訂するときは、観察結果を[創案者の方針](EXECUTION-ENVIRONMENT.md#ホストの依存とデータの置き場所)と照合する。

## 実行場所と残るファイル

**dots-aivoice-bridge-project。** .NETビルドは二つのソースツリーと外部DLLを読み取り専用でマウントする。`/tmp` に `tmpfs` を使い、NuGetキャッシュ用の書き込み可能なバインドマウントと、実行ごとに用意する `/work/build` の出力先を分ける。起動スクリプトは呼び出し元のユーザーとグループのIDを渡し、Workと実行ごとにCompose名を割り当てる。 [compose.yaml L80–118](https://github.com/Daiki-Yoshida/dots-aivoice-bridge-project/blob/91e515992c2bef6739036bfa3a58a18d68e7760d/compose.yaml#L80-L118) · [scripts/dev.sh L114–128](https://github.com/Daiki-Yoshida/dots-aivoice-bridge-project/blob/91e515992c2bef6739036bfa3a58a18d68e7760d/scripts/dev.sh#L114-L128) · [scripts/dev.sh L204–217](https://github.com/Daiki-Yoshida/dots-aivoice-bridge-project/blob/91e515992c2bef6739036bfa3a58a18d68e7760d/scripts/dev.sh#L204-L217) · [scripts/container-build-net48.sh L4–18](https://github.com/Daiki-Yoshida/dots-aivoice-bridge-project/blob/91e515992c2bef6739036bfa3a58a18d68e7760d/scripts/container-build-net48.sh#L4-L18)

**dunlyth。** 作業ツリーは書き込み可能なバインドマウントで、Godotのデータと取得済みのNuGetパッケージには名前付きボリュームを使う。Windowsエディタの利用に備え、ビルド・テスト・作業ツリー上の中間生成物の削除をまとめたMakeターゲットがある。WSLの起動スクリプトはPowerShellに渡すパスを変換する。通常の停止とボリューム削除の操作も分けている。 [compose.yml L7–22](https://github.com/Daiki-Yoshida/dunlyth/blob/0d66531508cac7da2282c3e10cfddb904fb6f562/compose.yml#L7-L22) · [Makefile L94–98](https://github.com/Daiki-Yoshida/dunlyth/blob/0d66531508cac7da2282c3e10cfddb904fb6f562/Makefile#L94-L98) · [scripts/open-windows-godot.sh L80–112](https://github.com/Daiki-Yoshida/dunlyth/blob/0d66531508cac7da2282c3e10cfddb904fb6f562/scripts/open-windows-godot.sh#L80-L112) · [dev.sh L152–165](https://github.com/Daiki-Yoshida/dunlyth/blob/0d66531508cac7da2282c3e10cfddb904fb6f562/dev.sh#L152-L165)

**kotoba-rogue。** 起動スクリプトはコンテナ内でツールチェーンを用意し、既定のゲーム配置ではマウントした作業ツリーの `game/.toolchain/` に残す。診断処理は作業ツリーの.NETラッパーを直接実行する。GUI操作では別のComposeファイルで表示用のマウントを追加する。 [Makefile L27–33](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/Makefile#L27-L33) · [dev.sh L138–150](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/dev.sh#L138-L150) · [dev.sh L209–217](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/dev.sh#L209-L217) · [game/tools/dotnet.sh L1–8](https://github.com/Daiki-Yoshida/kotoba-rogue-game/blob/dde3b28cf8223162eaec873f62f8aacb028f41c2/tools/dotnet.sh#L1-L8) · [scripts/gui-run.sh L64–67](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/scripts/gui-run.sh#L64-L67) · [docker/gui/compose.gui.yml L17–21](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/docker/gui/compose.gui.yml#L17-L21)

**plaru_root_local。** Expo、Android、Goのキャッシュは用途別のDockerボリュームに置く。DynamoDBとPostgreSQLのデータはそれぞれ別のボリュームで保持する。ローカルAWSの起動ターゲットはホストのスクリプトを呼び、`python3` で生成済みテンプレートを編集する。主要サービスの実行場所だけを見ていると、この依存を見落とす。 [docker/compose.yml L7–39](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/docker/compose.yml#L7-L39) · [docker/compose.yml L109–148](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/docker/compose.yml#L109-L148) · [Makefile L334–335](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/Makefile#L334-L335) · [scripts/docker/local-aws-all-up.sh L93–103](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/scripts/docker/local-aws-all-up.sh#L93-L103)

**money-mira。** 作業ツリーを `/app` にマウントし、依存が未導入なら起動処理がそこで `npm install` を実行する。このため `node_modules` がホストの作業ツリーに残り得る。準備スクリプトはワーカーが最初から稼働していたかを確認し、その状態を維持する。 [docker/compose.yml L10–14](https://github.com/Daiki-Yoshida/money-mira/blob/1927051cdcac599b80b02f95149db6175f0343af/docker/compose.yml#L10-L14) · [docker/Dockerfile L43–54](https://github.com/Daiki-Yoshida/money-mira/blob/1927051cdcac599b80b02f95149db6175f0343af/docker/Dockerfile#L43-L54) · [scripts/bootstrap.sh L53–65](https://github.com/Daiki-Yoshida/money-mira/blob/1927051cdcac599b80b02f95149db6175f0343af/scripts/bootstrap.sh#L53-L65) · [scripts/bootstrap.sh L98–104](https://github.com/Daiki-Yoshida/money-mira/blob/1927051cdcac599b80b02f95149db6175f0343af/scripts/bootstrap.sh#L98-L104)

**agent-beacon。** Makeから.NETのビルドとテストごとに一時コンテナを起動し、ホストのユーザーとグループのIDを渡す。作業ツリーをマウントし、NuGetパッケージはコンテナ内の `/tmp` 以下に置く。生成したアプリをホストに導入する操作は独立したターゲットが担う。 [app/Makefile L3–11](https://github.com/Daiki-Yoshida/agent-beacon/blob/21952613e415e6473134088d46c6dd349bd0720d/app/Makefile#L3-L11) · [app/Makefile L19–42](https://github.com/Daiki-Yoshida/agent-beacon/blob/21952613e415e6473134088d46c6dd349bd0720d/app/Makefile#L19-L42) · [app/compose.yaml L6–13](https://github.com/Daiki-Yoshida/agent-beacon/blob/21952613e415e6473134088d46c6dd349bd0720d/app/compose.yaml#L6-L13)

**comfy-ui。** WSLライブラリと共有モデルのディレクトリは読み取り専用のバインドマウントにする。アノテーターとアプリのデータには別々の書き込み先がある。外部入力についてはComposeでホストのディレクトリの自動作成を無効にし、スクリプトで必要なパスを確認する。 [compose.yaml L25–43](https://github.com/Daiki-Yoshida/comfy-ui/blob/8248a5423b3a5f29ac7b65aee32747d518c28363/compose.yaml#L25-L43) · [scripts/check_host_paths.sh L3–6](https://github.com/Daiki-Yoshida/comfy-ui/blob/8248a5423b3a5f29ac7b65aee32747d518c28363/scripts/check_host_paths.sh#L3-L6)

## 事例に照らして検討する案

1. **ホストから操作を追う。** 準備・診断・データ変換・片付けも含め、想定する最小限のホスト環境で初回の検証まで進めるかを確認する。補助処理にPythonやNodeが必要ならプロジェクトのイメージで提供する。Windowsのエディタは特定のファイルを利用する側として扱う。

2. **書き込み先を追う。** 固定のツールはイメージに組み込む。一時データは使い捨てコンテナ内か `tmpfs` に置く。内部で再利用する状態には名前付きボリュームを使う。キャッシュを初期化してもDBが残るよう、再生成できるキャッシュと永続データを分ける。

3. **バインドマウントごとに利用者を特定する。** 必要な入力だけを読み取り専用でマウントする。成果物の出力、ロックファイルの更新、整形では必要なパスに書き込みを許す。ホストの作業者がファイルを編集でき、キャッシュを破棄しても新たにビルドできるか確認する。既存の[秘密情報の保護規則](../../../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-SECRETS.md)を適用する。

4. **資源の寿命を確かめる。** [Workの実行資源の規則](../../../../../../../canon/dev-methodology/work/RESOURCES.md)に従い、共有・Work専用・実行ごとの資源を選ぶ。二つの作業ツリーを並行して使い、片方を停止したときにもう片方のデータとサービスが維持されるかを確認する。
