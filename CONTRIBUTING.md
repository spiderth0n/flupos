# Contributing

Thanks for helping improve flupos.

1. Open an issue first for bugs or larger changes so the approach can be agreed.
2. Create a branch from `main`: `feature/<name>`, `fix/<name>`, `docs/<name>` or `chore/<name>`.
3. Follow the conventions in [CLAUDE.md](CLAUDE.md) and [WORKFLOW.md](WORKFLOW.md).
4. Format with `dart format lib/ test/ --line-length=120`.
5. Run `flutter analyze --no-fatal-infos` and `flutter test` before opening a pull request.
6. Use Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`, `refactor:`, `test:`).
7. Open a pull request into `main`. Changes reach `main` only through pull requests.

Never commit Firebase config generated for a real project unless it is meant to be public, and never commit signing keys or `config.json`.
