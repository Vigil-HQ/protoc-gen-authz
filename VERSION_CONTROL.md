# Version Control Strategy

This project uses automated versioning based on commit messages.

## How It Works

When you push to the `main` branch, GitHub Actions automatically:
1. Reads your commit message
2. Determines the version bump type
3. Creates and pushes a new tag
4. Triggers the release workflow to build binaries

## Version Bump Rules

### Patch Bump (v1.0.0 → v1.0.1)
**Default behavior** - used for bug fixes and minor changes.

```bash
git commit -m "fix: correct permission parsing logic"
git commit -m "docs: update README"
git commit -m "chore: update dependencies"
```

### Minor Bump (v1.0.0 → v1.1.0)
Used for new features that are backward compatible.

```bash
# Start commit message with "feat"
git commit -m "feat: add support for wildcard permissions"

# Or use [minor] tag
git commit -m "[minor] add new permission validation"
```

### Major Bump (v1.0.0 → v2.0.0)
Used for breaking changes.

```bash
# Use [major] tag
git commit -m "[major] change permission format to support namespaces"

# Or include "BREAKING CHANGE" in commit body
git commit -m "refactor permission structure

BREAKING CHANGE: permission format changed from domain:resource:action to namespace:domain:resource:action"
```

## Commit Message Format (Recommended)

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Types:
- `feat`: New feature (triggers minor bump)
- `fix`: Bug fix (triggers patch bump)
- `docs`: Documentation only
- `style`: Code style changes (formatting, etc.)
- `refactor`: Code refactoring
- `perf`: Performance improvements
- `test`: Adding or updating tests
- `chore`: Maintenance tasks
- `ci`: CI/CD changes

### Examples:

```bash
# Patch bump
git commit -m "fix: handle nil pointer in permission parser"

# Minor bump
git commit -m "feat: add batch permission validation"

# Major bump
git commit -m "feat: redesign permission system

BREAKING CHANGE: old permission format no longer supported"
```

## Manual Tagging

If you prefer to create tags manually, you can skip the auto-tag workflow:

```bash
# Create tag locally
git tag -a v1.2.3 -m "Release v1.2.3"

# Push to trigger release
git push origin v1.2.3
```

To disable auto-tagging, delete `.github/workflows/auto-tag.yml`.

## Workflow Files

- `.github/workflows/auto-tag.yml` - Automatically creates version tags
- `.github/workflows/release.yml` - Builds and publishes releases when tags are pushed

## Checking Current Version

```bash
# Latest tag
git describe --tags --abbrev=0

# All tags
git tag -l
```