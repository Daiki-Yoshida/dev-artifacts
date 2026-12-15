# 新しい3プロジェクトに見るDockerの責務境界

- updated_at: 2026-12-15-15-12-21

2026年12月15日の再検討では、直近2か月に作成され、Docker構成を持つ3プロジェクトの既定ブランチだけを根拠にした。下記の日付は各構成ファイルの最終変更日（日本時間）。静的調査であり、実行結果は未確認。

## 実際に境界を越えるもの

- **plaru_root_local（Composeは11月18日）。** VSCode Remote WSLの補完、ESLint、TS Serverが参照するため、`node_modules` は対象の作業ツリーに置く。Metroキャッシュは通常は共有の名前付きボリュームで、分離したい場合は名前空間ごとに `tmp/metro-cache/` 以下をバインドする。一方、ローカルAWSの起動時にはホストの `python3` がテンプレートを加工する。[documents/project/environment.md L111–140](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/documents/project/environment.md#L111-L140) · [scripts/docker/dev-up.sh L14–42](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/scripts/docker/dev-up.sh#L14-L42) · [scripts/docker/local-aws-all-up.sh L92–103](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/scripts/docker/local-aws-all-up.sh#L92-L103)
- **kotoba-rogue（基本構成は10月21日、GUI用は10月28日）。** 常駐環境の識別にはWorkとリポジトリを、実行する作業ツリーの選択には `DIR` を使う。GUI操作時は追加のComposeファイルで表示用マウントを有効にし、通常の作業ツリーとWork用でイメージタグも分けている。[dev.sh L73–100](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/dev.sh#L73-L100) · [scripts/gui-run.sh L45–67](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/scripts/gui-run.sh#L45-L67) · [docker/gui/compose.gui.yml L16–21](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/docker/gui/compose.gui.yml#L16-L21)
- **comfy-ui（Composeは11月3日）。** PythonとROCmはイメージ側で用意し、検証もコンテナ内で行う。Windows側の共有モデルは読み取り専用で接続し、アノテーター用の領域とプロジェクトの `data/` には書き込み先を別に確保する。[README.md L4–6](https://github.com/Daiki-Yoshida/comfy-ui/blob/8248a5423b3a5f29ac7b65aee32747d518c28363/README.md#L4-L6) · [compose.yaml L25–43](https://github.com/Daiki-Yoshida/comfy-ui/blob/8248a5423b3a5f29ac7b65aee32747d518c28363/compose.yaml#L25-L43) · [verify.sh L4–7](https://github.com/Daiki-Yoshida/comfy-ui/blob/8248a5423b3a5f29ac7b65aee32747d518c28363/verify.sh#L4-L7)

## SIPM-ENVIRONMENTへの提案

[SCBの分割判断](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4)と[EICの境界に相対する汚染](../../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#境界に相対する汚染)に従い、操作を引き受ける主体と、その操作が読み書きする対象を区別する。

プロジェクト固有のツールは準備・診断を含めDocker側で実行する。ホストのツールが成果を必要とするときは、必要なファイルと書き込み先を特定して共有する。マウントの範囲とアクセス権、共有する相手、利用終了後の保持範囲を操作に合わせて確認する。たとえばWSL側で補完に必要な依存は作業ツリーに置ける。ホストのPythonに任せたテンプレート加工は、開発用コンテナに移せるか検討する。
