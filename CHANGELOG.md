# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2024-11-28

### Added
- Word catalog browsing with pagination (`-b`, `--browse`)
- Interactive browse mode (`-B`, `--browse-interactive`)
- Search words by prefix (`--starts`)
- Search words by suffix (`--ends`)
- Search words containing text (`--contains`)
- Random word feature (`--random`)
- Word of the day (`--wotd`)
- Dictionary statistics (`--stats`)
- Version flag (`-v`, `--version`)
- Dependency check on startup
- Multi-distro installation script

### Changed
- Improved output formatting with better colors
- Enhanced navigation help in browse mode
- Better error messages

### Fixed
- Proper handling of empty search results

## [1.0.0] - 2024-11-28

### Added
- Initial release
- Word definitions from WordNet (`-d`, `--define`)
- Synonyms lookup (`-s`, `--synonyms`)
- Antonyms lookup (`-a`, `--antonyms`)
- Grammar information (`-g`, `--grammar`)
- Spelling check with aspell (`-c`, `--spell`)
- Related words - hypernyms, hyponyms (`-r`, `--related`)
- Semantic tree display (`-t`, `--tree`)
- Full word analysis (`-f`, `--full`)
- Colored terminal output
- English and Spanish spelling support
