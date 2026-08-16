#!/usr/bin/env bash
# Install research skill packs with verified commands.
#
# Prints every command before running it, and runs nothing without --yes.
# Never pipes a remote script into a shell: packs that document that install
# method are downloaded to disk for you to read first.
#
# Written for macOS's bash 3.2, so no associative arrays.

set -u

YES=0
ACTION=""
PACKS=""
AGENT="claude-code"
MANUAL=""

# Keep in sync with references/packs.md.
ALL_PACKS="bio-tooling figures methodology pipeline polishing citations search"

usage() {
  cat <<'EOF'
Usage:
  install_packs.sh --list
  install_packs.sh [--yes] [--agent NAME] <pack> [<pack> ...]
  install_packs.sh [--yes] --all

Packs that install automatically:
  bio-tooling   K-Dense-AI/scientific-agent-skills     bioinformatics and chemistry tooling (~241 MB)
  figures       Yuan1z0825/nature-skills               figure validation and Nature-family style
  polishing     bahayonghang/academic-writing-skills   LaTeX/Typst polish, GB/T 7714, submission gates
  citations     URneiU1/verifying-citations            does the cited work exist (DBLP+OpenAlex+Crossref)
  search        ykdojo/paper-search                    OpenAlex literature search, 10 KB

Packs that need one manual step (the script prepares it and tells you):
  methodology   Boom5426/Nature-Paper-Skills           upstream installs via curl|bash - you review it first
  pipeline      Imbad0202/academic-research-skills     installs via Claude Code slash commands, not a shell

Recommended starting points:
  computer science   citations search figures
  biology            bio-tooling citations search
  CS + biology       bio-tooling citations figures
  thesis in Chinese  polishing citations

Options:
  --yes           actually run the commands (default is a dry run)
  --agent NAME    target agent host: claude-code (default), codex, cursor, '*'
  --all           every pack; rarely a good idea, they contradict each other
  --list          describe the packs and exit
EOF
}

say()  { printf '%s\n' "$*"; }
step() { printf '\n== %s\n' "$*"; }
warn() { printf 'warning: %s\n' "$*" >&2; }

# Show a command, then run it only when --yes was given.
run() {
  printf '   $ %s\n' "$*"
  if [ "$YES" -eq 1 ]; then
    "$@" || { warn "command failed: $*"; return 1; }
  fi
}

need() {
  if ! command -v "$1" >/dev/null 2>&1; then
    warn "$1 is not installed. $2"
    return 1
  fi
  return 0
}

# Each host reads a different directory. Only matters for packs installed by
# git clone; npx skills resolves the host itself.
skills_home() {
  case "$AGENT" in
    codex)  printf '%s/.codex/skills' "$HOME" ;;
    cursor) printf '%s/.cursor/skills' "$HOME" ;;
    *)      printf '%s/.claude/skills' "$HOME" ;;
  esac
}

remember_manual() { MANUAL="$MANUAL
  $1"; }

# --global, or npx installs into whatever project directory you happen to be in.
# --yes, or it stops on an interactive prompt and the script hangs.
install_npx_pack() {
  repo="$1"; shift
  need npx "Install Node.js 18 or newer from https://nodejs.org/" || return 1
  run npx skills add "$repo" --global --agent "$AGENT" --yes "$@"
}

pack_bio_tooling() {
  step "bio-tooling  K-Dense-AI/scientific-agent-skills"
  say "   148 skills over ~78 databases. The repository is about 241 MB, so"
  say "   expect a slow first install."
  say "   Do NOT install K-Dense-AI/claude-scientific-writer instead - that is a"
  say "   shell whose core features require paid Parallel and OpenRouter keys."
  install_npx_pack K-Dense-AI/scientific-agent-skills || return 1
  say "   Many of its skills shell out to Python through uv. If you need those:"
  say "     curl -LsSf https://astral.sh/uv/install.sh | sh"
  say "   Review that installer yourself before running it."
}

pack_figures() {
  step "figures  Yuan1z0825/nature-skills"
  say "   Installing nature-figure plus the shared support pack it depends on."
  say "   Deliberately NOT installing nature-writing and nature-polishing: they"
  say "   duplicate ~22 fragment pairs that have already drifted apart, and"
  say "   installing both makes the agent contradict itself. Pick one by hand:"
  say "     npx skills add Yuan1z0825/nature-skills --global --agent $AGENT \\"
  say "       --skill nature-writing --skill nature-shared --yes --copy"
  install_npx_pack Yuan1z0825/nature-skills \
    --skill nature-figure --skill nature-shared --copy || return 1
  say "   See every skill this pack offers with:"
  say "     npx skills add Yuan1z0825/nature-skills --list"
}

pack_methodology() {
  step "methodology  Boom5426/Nature-Paper-Skills"
  say "   Upstream documents 'curl ... | bash'. This script will not do that."
  say "   Downloading the installer so you can read it first:"
  tmp="${TMPDIR:-/tmp}/nature-paper-skills-install.sh"
  need curl "Install curl, or clone the repository by hand." || return 1
  run curl -fsSL -o "$tmp" \
    https://raw.githubusercontent.com/Boom5426/Nature-Paper-Skills/main/install.sh || return 1
  if [ "$YES" -eq 1 ] && [ -s "$tmp" ]; then
    say "   saved to $tmp ($(wc -l <"$tmp" | tr -d ' ') lines)"
  fi
  say "   MANUAL STEP - read it, then run it yourself:"
  say "     less $tmp && bash $tmp"
  remember_manual "methodology: read then run  bash $tmp"
}

pack_pipeline() {
  step "pipeline  Imbad0202/academic-research-skills"
  say "   Context cost: its SKILL.md files are 36-50 KB each (~13k tokens), and"
  say "   there are four. Invoke it deliberately rather than leaving it resident."
  say "   Licence is NOASSERTION - read its terms before reusing content."
  if [ "$AGENT" = "codex" ]; then
    # Codex has its own distribution, installed by real shell commands.
    say "   Using the Codex-native distribution (single \$academic-research-suite"
    say "   skill with ars-* aliases) rather than the Claude Code plugin."
    need codex "Install the Codex CLI first." || return 1
    run codex plugin marketplace add Imbad0202/academic-research-skills-codex --ref main || return 1
    run codex plugin add ars-codex@ars-codex
  else
    say "   MANUAL STEP - these are Claude Code slash commands, not shell commands."
    say "   Paste them into a Claude Code session:"
    say "     /plugin marketplace add Imbad0202/academic-research-skills"
    say "     /plugin install academic-research-skills"
    remember_manual "pipeline: paste the two /plugin commands into Claude Code"
  fi
}

pack_polishing() {
  step "polishing  bahayonghang/academic-writing-skills"
  say "   Improves an existing draft; it does not write papers."
  say "   Ships no licence file, so default copyright applies: use as published,"
  say "   do not vendor its content into your own project."
  install_npx_pack bahayonghang/academic-writing-skills
}

pack_citations() {
  step "citations  URneiU1/verifying-citations"
  say "   Zero dependencies, Python 3.8+."
  need git "Install git, or download the repository as a zip." || return 1
  dest="$(skills_home)/verifying-citations"
  if [ -e "$dest" ]; then
    say "   already present at $dest - updating instead"
    run git -C "$dest" pull --ff-only
  else
    run mkdir -p "$(skills_home)"
    run git clone https://github.com/URneiU1/verifying-citations "$dest"
  fi
}

pack_search() {
  step "search  ykdojo/paper-search"
  install_npx_pack ykdojo/paper-search
}

install_pack() {
  case "$1" in
    bio-tooling) pack_bio_tooling ;;
    figures)     pack_figures ;;
    methodology) pack_methodology ;;
    pipeline)    pack_pipeline ;;
    polishing)   pack_polishing ;;
    citations)   pack_citations ;;
    search)      pack_search ;;
    *) warn "unknown pack: $1"; say "Run --list to see the available packs."; return 2 ;;
  esac
}

while [ $# -gt 0 ]; do
  case "$1" in
    --yes)  YES=1 ;;
    --all)  PACKS="$ALL_PACKS" ;;
    --list) ACTION=list ;;
    --agent)
      shift
      [ $# -gt 0 ] || { warn "--agent needs a value"; exit 2; }
      AGENT="$1" ;;
    -h|--help) usage; exit 0 ;;
    -*) warn "unknown option: $1"; usage; exit 2 ;;
    *)  PACKS="$PACKS $1" ;;
  esac
  shift
done

if [ "$ACTION" = list ] || [ -z "$(printf '%s' "$PACKS" | tr -d ' ')" ]; then
  usage
  exit 0
fi

if [ "$YES" -eq 0 ]; then
  say "DRY RUN - showing what would happen. Add --yes to run it."
fi
say "Target agent: $AGENT   (change with --agent)"

status=0
for pack in $PACKS; do
  install_pack "$pack" || status=$?
done

step "done"
if [ "$YES" -eq 0 ]; then
  say "Nothing was installed. Re-run with --yes once the plan looks right."
else
  say "Installed globally for $AGENT. Restart your agent session to pick them up."
  say "Check what landed:  npx skills list --global --agent $AGENT"
fi

if [ -n "$(printf '%s' "$MANUAL" | tr -d ' \n')" ]; then
  say ""
  say "STILL TO DO BY HAND:$MANUAL"
fi

say ""
say "Read references/packs.md before adding more; the packs contradict each other."
exit $status
