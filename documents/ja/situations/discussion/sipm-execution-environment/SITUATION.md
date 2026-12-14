# SIPMの実行環境

- updated_at: 2026-12-14-21-22-05

```yaml
importance: 4
```

創案者は開発環境の定義を開発対象と一緒にGitで管理したいと考えている。SIPMではDockerを例に挙げている。Dockerを必須とする条件と、利用できない環境での具体的な手順は未決である。

依存先を導入できる範囲と所定の代替手順の扱いは共通規則で定まっている。資源がプロジェクト・Work・一回の実行のどれに帰属するかはWork方法論で定めている。選んだ環境でそれらの資源をどう用意し、解放するかはSIPMでの検討事項である。

[discussion/sipm-project-commands](../sipm-project-commands/INDEX.md) では、ローカルとCIで確認処理をどう共有するかを検討している。どの処理を共有するかによって、双方の環境で用意するツールや資源が変わる。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — 環境の制約と資源の利用期間に関する事例を整理した。

[Dockerを選んだ理由](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#創案者がdockerを選んだ理由) (`2026-12-09-03-30-01`) · [採用条件と採用依存](../../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存) (`2026-12-13-21-22-55`) · [Workの実行資源の帰属](../../../../../canon/dev-methodology/work/RESOURCES.md) (`2026-12-13-21-15-19`) · [現行のSIPM技法](../../../../../canon/dev-methodology/self-inclusive-project-management/INDEX.md) (`2026-12-13-18-14-25`)
