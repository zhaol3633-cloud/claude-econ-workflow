#!/bin/bash
# setup.sh — Install claude-econ-workflow dependencies
set -e

echo "============================================"
echo "  Claude Econ Workflow — Setup"
echo "============================================"
echo ""

SKILLS_DIR="$HOME/.claude/skills"
VAULT_DIR="${RESEARCH_VAULT:-$HOME/research-vault}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# ── Step 1: Install dependency skills (git clone) ──────────────────────

echo ">>> Installing dependency skills (from GitHub)..."

mkdir -p "$SKILLS_DIR"

clone_skill() {
    local name="$1"
    local url="$2"
    local dest="$SKILLS_DIR/$name"

    if [ -d "$dest" ]; then
        echo "  [skip] $name already exists"
    else
        echo "  [clone] $name"
        git clone "$url" "$dest" --depth 1
    fi
}

clone_skill "academic-research-skills" "https://github.com/Imbad0202/academic-research-skills"
clone_skill "aigc-reduce" "https://github.com/xiaofenggan01/aigc-reduce"
clone_skill "gs-skills" "https://github.com/cookjohn/gs-skills"

# Symlink individual gs-* skills
if [ -d "$SKILLS_DIR/gs-skills/skills" ]; then
    for skill_dir in "$SKILLS_DIR/gs-skills/skills/"*; do
        skill_name=$(basename "$skill_dir")
        target="$SKILLS_DIR/$skill_name"
        if [ ! -e "$target" ]; then
            ln -s "$skill_dir" "$target"
            echo "  [link] $skill_name -> gs-skills/skills/$skill_name"
        fi
    done
fi

echo ""
echo ">>> Dependency skills installed."
echo ""

# ── Step 2: Install bundled skills (copy from repo) ────────────────────

echo ">>> Installing bundled skills (from repo)..."

for skill_dir in "$SCRIPT_DIR/skills/"*; do
    [ -d "$skill_dir" ] || continue
    skill_name=$(basename "$skill_dir")
    dest="$SKILLS_DIR/$skill_name"

    if [ -d "$dest" ]; then
        echo "  [skip] $skill_name already exists"
    else
        cp -r "$skill_dir" "$dest"
        echo "  [copy] $skill_name"
    fi
done

echo ""
echo ">>> Bundled skills installed."
echo ""

# ── Step 3: Install doc-tools ──────────────────────────────────────────

echo ">>> Installing doc-tools..."

DOC_TOOLS_DIR="$HOME/.claude/doc-tools"
if [ -d "$DOC_TOOLS_DIR" ]; then
    echo "  [skip] doc-tools already exists at $DOC_TOOLS_DIR"
else
    cp -r "$SCRIPT_DIR/scripts/doc-tools" "$DOC_TOOLS_DIR"
    echo "  [copy] doc-tools -> $DOC_TOOLS_DIR"
fi

# Run install.py to add hooks into ~/.claude/CLAUDE.md + settings.json
if [ -f "$DOC_TOOLS_DIR/install.py" ]; then
    cd "$DOC_TOOLS_DIR"
    python install.py 2>/dev/null || echo "  [warn] install.py failed; you may need to manually configure doc-tools"
    cd "$SCRIPT_DIR"
fi

echo ""

# ── Step 4: Initialize research vault ──────────────────────────────────

echo ">>> Initializing research vault at: $VAULT_DIR"

if [ -d "$VAULT_DIR" ]; then
    echo "  [skip] $VAULT_DIR already exists"
else
    mkdir -p "$VAULT_DIR"/{paper,workspace,schema,templates}

    cp "$SCRIPT_DIR/vault-template/pipeline_status.json" "$VAULT_DIR/"
    cp "$SCRIPT_DIR/vault-template/config.json" "$VAULT_DIR/"
    cp "$SCRIPT_DIR/vault-template/schema/journal_aliases.json" "$VAULT_DIR/schema/"
    cp "$SCRIPT_DIR/sop/实证SOP_DID.md" "$VAULT_DIR/"

    echo "  [created] $VAULT_DIR"
    echo "  [copied] pipeline_status.json, config.json, journal_aliases.json, 实证SOP_DID.md"
fi

echo ""
echo ">>> Research vault ready: $VAULT_DIR"
echo ""

# ── Step 5: Install routing table ───────────────────────────────────────

echo ">>> Installing routing table..."

python "$SCRIPT_DIR/scripts/install_routing.py" 2>/dev/null || {
    echo "  [warn] Routing install failed. To install manually:"
    echo "    Merge $SCRIPT_DIR/claude-routing/CLAUDE.md into ~/.claude/CLAUDE.md"
}
echo ""

# ── Step 6: Journal database (optional) ────────────────────────────────

if [ "$1" = "--with-journal-db" ]; then
    bash "$SCRIPT_DIR/scripts/download_journal_db.sh"
else
    echo ">>> Skipping journal database (use --with-journal-db to install)"
    echo "    Without it, journal ranking queries use web search fallback."
fi

echo ""
echo "============================================"
echo "  Setup complete!"
echo "============================================"
echo ""
echo "  Next steps:"
echo "  1. Restart Claude Code"
echo "  2. Say '开始研究' to begin"
echo ""
echo "  Vault: $VAULT_DIR"
echo "  Skills: $SKILLS_DIR"
