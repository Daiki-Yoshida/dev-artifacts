# 作業対象の管理責務と操作権限

- updated_at: 2026-12-20-09-59-18

```yaml
importance: 3
```

一件のWorkでも、作業文書を保守する主体、コードを管理する主体、共有先への変更を認める主体は異なり得る。[再構成のWork `refactor/rebuild-dev-artifacts`](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/ja/works/refactor/rebuild-dev-artifacts/INDEX.md) では、編集・検証・コミット・push・Issueへの投稿・作業場所の撤去を通じて、何を誰が管理し、どの操作をどこまで許され、実際に何へ作用するかを対応付けて維持する方法を継続課題として記録した。

## Plaruで確認したこと

[チームの管理ルートの中に個人用の管理リポジトリがある](https://github.com/Daiki-Yoshida/plaru_root_local/blob/c9db36294425d7b9e89d1bd4de112cf4f10a6f49/documents/project/management-root-design.md#L17-L36)。[一件のWorkの配置](https://github.com/Daiki-Yoshida/plaru_root_local/blob/c9db36294425d7b9e89d1bd4de112cf4f10a6f49/.worktrees/feat/premium-passport/documents/INDEX.md#L22-L31)では、作業文書は個人のGitが追跡し、隣接するExpoとAPIのworktreeはそれぞれ別のチームリポジトリに属する。両方のブランチ名は同じだが、Workの作成・撤去スクリプトが扱うのはExpo側で、API側は手動管理だった。[個人用Issueでの連絡規則](https://github.com/Daiki-Yoshida/plaru_root_local/blob/c9db36294425d7b9e89d1bd4de112cf4f10a6f49/documents/project/agent-comms-issues.md#L106-L133)でも、連絡とチーム資産の変更は別々の承認範囲にある。

## Issue #216でのGit追跡状態と操作権限

[Issue #216](https://github.com/Daiki-Yoshida/dev-artifacts/issues/216)では、管理リポジトリのpush済みのWorkブランチで、すでに32件のWorkドキュメントを追跡していた。ローカルで `main` をチェックアウトした場所では、同じパスが未追跡と表示された。監督側は、その作業場所での状態と、Gitに文書が保存されているかを混同した。所有者がマージを認めたのは管理リポジトリのPRだけで、コンポーネント側のPRはOpenのまま残った。

[後続の報告](https://github.com/Daiki-Yoshida/dev-artifacts/issues/216#issuecomment-6501917782)には、Gitによる再現結果と、[PR #217](https://github.com/Daiki-Yoshida/dev-artifacts/pull/217)で統合した指針が記録されている。独立したAIによる行動評価は未実施だった。現行の配布物と事例だけを渡された初見のAIは、保存された版、基準ブランチへの反映状況、ローカルの作業場所の状態を区別し、許可されたリポジトリだけを操作できるだろうか。

## 再検討する点

[Workの作業場所の選択](../../../../../canon/dev-methodology/work/WORKSPACE.md)と[GVC-PUSHの送信先確認](../../../../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-PUSH.md)を踏まえ、作業の引継ぎや対象の追加時にも、意図した対象と実際の操作先のずれをどう検出するか。PSM・Work・DIM・GVC・ARAの既存の分担で足りるか、どこに補足が必要かは未決である。

## 保留中の論点　破壊的操作の保護

創案者は、破壊的操作の保護もこの論点に含めて保留した。Workで対象を特定できても、その中身を誰が破棄できるかは別途問題になる。Plaruの例で、Expoの撤収依頼は手動管理のAPIのworktreeにも及ぶだろうか。

意図した対象と、実際に解決されるパス、リポジトリ、チェックアウト中のブランチを照合する。リンクが別の場所を指す場合、worktreeにGitの追跡対象外のファイルや未共有のコミットがある場合、撤収操作が他環境と共有する永続ボリュームに及ぶ場合に、何を失い得るかを考える。Work・[DIMの資源保全](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#資源を保全し用途を終えたものを解放する)・GVCでどこまで確認できるか。強制削除や共有履歴の書き換えに、追加の権限が必要ならどの範囲か。
