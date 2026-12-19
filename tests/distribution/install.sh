#!/usr/bin/env bash
# Exercise the public installer without network access or changes to the source repository.
set -euo pipefail
trap 'echo "Distribution check failed at line $LINENO" >&2' ERR
cd "$(dirname "$0")/../.."
installer=$PWD/install.sh
mkdir -p ./tmp
trial=$(mktemp -d "$PWD/tmp/distribution-XXXXXXXX")
trap 'rm -rf -- "$trial"' EXIT
src=$trial/source
project="$trial/recipient project"
docs=$project/documents
pack=$docs/artifacts
export GIT_ALLOW_PROTOCOL=file GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=$trial/config
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR GIT_CONFIG_COUNT
git config --file "$GIT_CONFIG_GLOBAL" "url.file://$src.insteadOf" https://github.com/Daiki-Yoshida/dev-artifacts.git
git init -q -b main "$src"
git init -q "$project"
source_git() { git -C "$src" "$@"; }
source_git config uploadpack.allowFilter true
source_git config uploadpack.allowAnySHA1InWant true
snapshot() {
    source_git add -A
    source_git -c user.name=Test -c user.email=test@example.invalid commit -qm "$1"
}
install_pack() { (cd "$project" && sh "$installer" "$@"); }
reject() {
    if install_pack "$@" > "$trial/log" 2>&1; then
        echo "Unexpected success: $*" >&2
        exit 1
    fi
    [[ ! -e "$docs/.dev-artifacts-install" ]]
}

cp -R artifacts "$src/"
mkdir "$src/canon"
echo 'Source only' > "$src/canon/example.md"
snapshot initial
base=$(source_git rev-parse HEAD)
source_git tag initial
source_git switch -qc feature/preview
echo 'Preview' >> "$src/artifacts/INDEX.md"
snapshot preview
preview=$(source_git rev-parse HEAD)

reject
mkdir "$docs"
echo 'Project-owned' > "$docs/other.md"
git -C "$project" add documents/other.md
before=$(git -C "$project" write-tree)
install_pack > "$trial/log"
grep -Fq "$base" "$trial/log"
grep -Fq "$(source_git rev-parse "$base:artifacts")" "$trial/log"
diff -r artifacts "$pack"
install_pack --ref feature/preview > "$trial/log"
grep -Fq "$preview" "$trial/log"
diff -r "$src/artifacts" "$pack"
install_pack --ref refs/tags/initial
diff -r artifacts "$pack"
install_pack --ref "$preview"
diff -r "$src/artifacts" "$pack"
install_pack --ref "$base"
diff -r artifacts "$pack"
[[ $(git -C "$project" write-tree) == "$before" ]]

reject --ref missing
reject --ref main:refs/heads/other

# Fail just the final rename, after the previous directory has moved aside.
mkdir "$trial/bin"
cat > "$trial/bin/mv" <<'SH'
#!/bin/sh
if [ "$1" = ./.dev-artifacts-install/pack ]; then exit 1; fi
exec "$real_mv" "$@"
SH
chmod +x "$trial/bin/mv"
real_mv=$(command -v mv)
export real_mv
PATH="$trial/bin:$PATH" reject --ref feature/preview
diff -r artifacts "$pack"

source_git switch -qc invalid main
for invalid in missing-root empty-index missing-leaf orphan link symlink; do
    case "$invalid" in
        missing-root) mv "$src/artifacts/INDEX.md" "$trial/root" ;;
        empty-index) : > "$src/artifacts/dev-philosophy/INDEX.md" ;;
        missing-leaf) mv "$src/artifacts/dev-philosophy/AJF.md" "$trial/leaf" ;;
        orphan) echo '# Orphan' > "$src/artifacts/EXTRA.md" ;;
        link) echo '[Missing](./missing.md)' >> "$src/artifacts/dev-philosophy/SCB.md" ;;
        symlink) ln -s ../canon/example.md "$src/artifacts/EXTRA.md" ;;
    esac
    snapshot "$invalid"
    reject --ref invalid
    diff -r artifacts "$pack"
    source_git restore --source=main --staged --worktree artifacts
done

mv "$src/artifacts" "$trial/rebuilt"
mkdir "$src/artifacts"
echo '# AI Engineering Guidance' > "$src/artifacts/INDEX.md"
for section in design documentation execution implementation operation project safety; do
    mkdir "$src/artifacts/$section"
    echo "# $section" > "$src/artifacts/$section/INDEX.md"
done
snapshot legacy
reject --ref invalid
diff -r artifacts "$pack"
mv "$pack" "$trial/installed"
ln -s "$trial/installed" "$pack"
reject
unlink "$pack"
mkdir "$pack"
echo '# Project notes' > "$pack/INDEX.md"
reject
mv "$pack" "$trial/notes"
install_pack --ref invalid
install_pack
diff -r artifacts "$pack"
[[ $(cat "$docs/other.md") == Project-owned ]]
[[ ! -e "$docs/.dev-artifacts-install" && ! -e "$docs/canon" ]]
echo 'Distribution checks passed.'
