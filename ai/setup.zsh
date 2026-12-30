#!/usr/bin/env zsh
# Links my agents into omp and installs the skills listed below.
# Needs omp, stow, and gh 2.96 or newer, signed in to GitHub.
# Safe to run again, but it overwrites the skills listed here, your own edits included.
set -e

agents=~/.omp/agent/agents
mkdir -p $agents
stow -R -d ${0:A:h} -t $agents agents

# Other people's skills stay in their own repositories. Each one is fixed to an
# exact version, so nobody can change what my agents are told without me knowing.
add() {
  local repo=$1 version=$2 folder=$3
  shift 3
  for skill in $@; do
    gh skill install $repo $folder/$skill --pin $version --dir ~/.agents/skills --force
  done
}

add vercel-labs/agent-skills 18e8440f8e9eebe072fe1617bf19af957e942a97 skills \
  react-best-practices

add mcollina/skills 80b0da77af6efaed18e8741d9905cac5b95ead08 skills \
  fastify

add cursor/plugins 515153c48278e228906827ef27ff4b20584603b8 pstack/skills \
  how why teach \
  architect arena blast-radius \
  tdd correct \
  create-verification-skill maintain-verification-skill \
  typescript-best-practices unslop \
  principle-boundary-discipline \
  principle-encode-lessons-in-structure \
  principle-fix-root-causes \
  principle-foundational-thinking \
  principle-laziness-protocol \
  principle-make-operations-idempotent \
  principle-migrate-callers-then-delete-legacy-apis \
  principle-minimize-reader-load \
  principle-model-the-domain \
  principle-redesign-from-first-principles \
  principle-separate-before-serializing-shared-state \
  principle-subtract-before-you-add \
  principle-test-behavior-not-implementation \
  principle-type-system-discipline
