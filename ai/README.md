# How I work with AI agents

I say what I want. One agent writes it, others try to prove it wrong, and I decide what gets merged. The agents never merge anything.

| Step | Who | What happens |
| --- | --- | --- |
| Plan | me | A bigger change starts with a short written plan. No code until a person says yes. |
| Write | [builder](agents/builder.md) | Makes one change, following the project's own rules. |
| Try | [verifier](agents/verifier.md) | Uses it the way a person would, and adds the tests that are missing. |
| Security | [security-checker](agents/security-checker.md) | Runs it the way it runs online, and tries to open everything as a stranger. |
| Quality | [principle-checker](agents/principle-checker.md) | Looks for code that will be hard to change later. |
| Attack | [devils-advocate](agents/devils-advocate.md) | Assumes the change is wrong and tries to prove it. |
| Decide | [arbiter](agents/arbiter.md) | Tests every finding. Only the real ones get fixed. |
| Ready? | [pr-checker](agents/pr-checker.md) | Checks the pull request: right branch, passing checks, small, honestly described. |
| Merge | me | I read it and decide. |

[explainer](agents/explainer.md) helps at any step. It rewrites tasks and pull requests in plain words, and explains code.

The agents are written for [omp](https://github.com/can1357/oh-my-pi).

## Start a change

> Use builder to add …, then verifier, security-checker, principle-checker, devils-advocate and arbiter. Let builder fix what the arbiter confirms, in at most two rounds. Then open a pull request and use pr-checker.

Keep the limit, because reviewers can always find something smaller to fix.

## Skills

A skill is a short guide that an agent reads before a certain kind of work. Two are read whenever they fit: [react-best-practices](https://github.com/vercel-labs/agent-skills/tree/18e8440f8e9eebe072fe1617bf19af957e942a97/skills/react-best-practices) and [fastify](https://github.com/mcollina/skills/tree/80b0da77af6efaed18e8741d9905cac5b95ead08/skills/fastify).

The rest come from Lauren Tan's [pstack](https://github.com/cursor/plugins/tree/515153c48278e228906827ef27ff4b20584603b8/pstack/skills), and wait until they are called. Her talk [All Code Is Slop (Except Mine)](https://www.youtube.com/watch?v=O_zcc6Xl12g) explains the thinking behind them. Some rules in my agents come from pstack and from that talk. In omp, type `/skill:` and the name:

| To | Use |
| --- | --- |
| Understand code before changing it | `how`, `why`, `teach` |
| Compare designs before writing code | `architect`, `arena` |
| Find what a change could break elsewhere | `blast-radius` |
| Fix a bug, starting with a test that fails | `tdd` |
| Make a repeated mistake impossible | `correct` |
| Teach agents to run an app like a user | `create-verification-skill`, `maintain-verification-skill` |
| Write better TypeScript | `typescript-best-practices` |
| Make writing sound less like AI | `unslop` |

The 14 skills that start with `principle-` are coding principles. `principle-checker` reads the ones that apply.

## Set up a new computer

Install omp, `stow`, and `gh` 2.96 or newer, and sign in to `gh`. Then:

```sh
git clone https://github.com/graciasc/dotfiles.git ~/dotfiles
~/dotfiles/ai/setup.zsh
```

If it stops because an agent file already exists, compare that file with the one here, delete it, and run the script again.

Run it again after you add or remove an agent, or change a version in it. It overwrites the skills it lists, so your own edits to those are lost.

## Before adding anything here

This repository is public. Never add anything from work, from a private project, or written by somebody else. The rest of `~/.omp` holds logins and chats, so leave that out too.
