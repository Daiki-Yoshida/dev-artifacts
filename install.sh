#!/bin/sh
set -eu

repository=https://github.com/Daiki-Yoshida/dev-artifacts.git

fail() {
    printf '%s\n' "$1" >&2
    exit 1
}

validate_destination() {
    if [ -L artifacts ] || { [ -e artifacts ] && [ ! -d artifacts ]; }; then
        fail '導入先が通常のディレクトリではありません。 / Invalid documents/artifacts directory.'
    fi
    if [ -d artifacts ]; then
        first=$(find artifacts -mindepth 1 -print -quit)
        [ -n "$first" ] || return 0
        [ ! -L artifacts/INDEX.md ] && [ -f artifacts/INDEX.md ] ||
            fail 'Unrecognized documents/artifacts/ directory. Move local files out before installing.'
        case "$(head -n 1 artifacts/INDEX.md)" in
            '# DevArtifacts'|'# AI Engineering Guidance') ;;
            *) fail 'Refusing to replace an unrecognized documents/artifacts/ directory.' ;;
        esac
    fi
}

usage='Usage: sh install.sh [--ref <branch|refs/tags/tag|full-commit-id>]
Run in the recipient project root with documents/ present. Default: main.
Installation replaces the whole managed documents/artifacts/ directory.'
case "$#:${1-}" in
    0:) requested=main ;;
    1:--help) printf '%s\n' "$usage"; exit 0 ;;
    2:--ref) requested=$2 ;;
    *) fail "$usage" ;;
esac

# Resolve just one remote ref. Never interpret user input as a Git refspec.
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR GIT_OBJECT_DIRECTORY GIT_ALTERNATE_OBJECT_DIRECTORIES
export GIT_TERMINAL_PROMPT=0
case "$requested" in
    ''|-*) fail "$usage" ;;
    refs/heads/*|refs/tags/*) ref=$requested ;;
    refs/*) fail "$usage" ;;
    *[!0-9a-f]*) ref=refs/heads/$requested ;;
    *) if [ "${#requested}" -eq 40 ]; then ref=$requested; else ref=refs/heads/$requested; fi ;;
esac
if [ "${ref#refs/}" != "$ref" ]; then
    git check-ref-format "$ref" || fail 'Invalid branch or tag.'
fi
project=$(pwd -P)
[ "$project" != / ] || fail 'プロジェクトルートで実行してください。 / Refusing to install at the filesystem root.'
[ ! -L ./documents ] || fail './documents/ がsymlinkです。 / ./documents/ is a symlink.'
[ -d ./documents ] || fail './documents/ フォルダがありません。Project Rootで実行してください。 / ./documents/ directory was not found. Run this command from the Project Root.'
cd ./documents
validate_destination

# A single staging directory also serializes updates to this installation.
stage=./.dev-artifacts-install
mkdir -m 700 "$stage" || fail '作業ディレクトリを作成できません。 / Cannot start installation or another install is in progress.'
cleanup() {
    status=$?
    trap - 0
    trap '' HUP INT TERM
    if [ -d "$stage/previous" ] && [ ! -e artifacts ] && [ ! -L artifacts ]; then
        mv "$stage/previous" artifacts || {
            printf '%s\n' '旧版を作業ディレクトリに保全しました。 / Recover the previous pack from documents/.dev-artifacts-install/previous.' >&2
            exit 1
        }
    fi
    rm -rf "$stage"
    exit "$status"
}
trap cleanup 0
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM

printf 'Fetching DevArtifacts from %s (%s)\n' "$repository" "$ref"
pack="$stage/pack"
source_git() {
    git --git-dir="$stage/source" -c core.autocrlf=false "$@"
}

# Keep the project Git index untouched. Fetch metadata first, then materialize
# only the files in the artifacts tree of this exact commit.
git init -q --bare --template= "$stage/source"
source_git remote add origin "$repository"
source_git config remote.origin.promisor true
source_git config remote.origin.partialclonefilter blob:none
source_git fetch -q --depth=1 --filter=blob:none --no-tags origin "$ref" ||
    fail '配布元の取得に失敗しました。 / Failed to fetch the distribution source.'
revision=$(source_git rev-parse --verify 'FETCH_HEAD^{commit}')
tree=$(source_git rev-parse --verify "$revision:artifacts") || fail 'Missing artifacts directory.'
source_git ls-tree -r "$tree" > "$stage/members"
LC_ALL=C awk '
    NF != 4 || $1 != "100644" || $2 != "blob" || $4 !~ /^([a-zA-Z0-9_-]+\/)*[a-zA-Z0-9_-]+\.md$/ { exit 1 }
    { print $4 }
' "$stage/members" > "$stage/files" || fail 'The pack must contain only regular Markdown documents.'
mkdir "$pack"
source_git --work-tree="$(pwd -P)/$pack" read-tree --reset -u "$tree"

validate_pack() (
    cd "$pack"
    [ -s INDEX.md ] || fail 'Missing or empty artifacts/INDEX.md.'
    case "$(head -n 1 INDEX.md)" in
        '# DevArtifacts')
            for entry in dev-philosophy/INDEX.md dev-methodology/INDEX.md; do
                [ -s "$entry" ] || fail "Missing or empty $entry."
            done ;;
        '# AI Engineering Guidance')
            # The previous public pack uses a table of routes rather than labels.
            for section in design documentation execution implementation operation project safety; do
                [ -s "$section/INDEX.md" ] || fail "Missing $section/INDEX.md."
            done
            exit 0 ;;
        *) fail 'Unknown DevArtifacts pack format.' ;;
    esac

    # The pack uses relative Markdown links. Only index labels establish reachability.
    awk '
        function destination(file, link,    dir) {
            sub(/#.*/, "", link)
            if (!length(link)) return file
            dir = file
            sub(/[^/]+$/, "", dir)
            while (sub(/^\.\.\//, "", link)) {
                if (!length(dir)) return ""
                sub(/[^/]+\/$/, "", dir)
            }
            sub(/^\.\//, "", link)
            return dir link
        }
        { files[$0] = 1 }
        END {
            queue[++last] = "INDEX.md"
            for (i = 1; i <= last; i++) {
                file = queue[i]
                if (seen[file]++) continue
                if (!(file in files) || (getline line < file) <= 0 || line !~ /^# .+/) {
                    print "Missing or invalid document: " file
                    exit 1
                }
                code = 0
                while ((getline line < file) > 0) {
                    if (line ~ /^```/) code = !code
                    if (code) continue
                    label = file ~ /(^|\/)INDEX\.md$/ && line ~ /^- \[[^]]+\]\(\.\//
                    while (match(line, /\]\([^)]+\)/)) {
                        link = substr(line, RSTART+2, RLENGTH-3)
                        line = substr(line, RSTART+RLENGTH)
                        target = destination(file, link)
                        if (!(target in files)) {
                            print "Broken pack link in " file ": " link
                            exit 1
                        }
                        if (label) queue[++last] = target
                        label = 0
                    }
                }
                close(file)
            }
            for (file in files) if (!(file in seen)) {
                print "Unreachable from INDEX.md: " file
                exit 1
            }
        }
    ' ../files >&2
)
validate_pack

if [ -L "$project/documents" ] || ! [ "$project/documents" -ef . ]; then
    fail '取得中に導入先が変わりました。 / Project documents directory changed during download.'
fi
validate_destination
if [ -f artifacts/INDEX.md ] && [ "$(head -n 1 artifacts/INDEX.md)" = '# DevArtifacts' ] &&
   [ ! -f "$pack/dev-philosophy/INDEX.md" ]; then
    fail 'Refusing to replace the SERA pack with a legacy distribution.'
fi
if [ -d artifacts ]; then
    mv artifacts "$stage/previous"
fi
mv "$pack" artifacts
printf 'Installed documents/artifacts/ from %s at %s (artifacts tree %s).\n' "$ref" "$revision" "$tree"
