# 📚 Define - Advanced Offline Dictionary CLI

<p align="center">
  <img src="https://img.shields.io/badge/version-2.0.0-blue.svg" alt="Version">
  <img src="https://img.shields.io/badge/license-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/platform-Linux-lightgrey.svg" alt="Platform">
  <img src="https://img.shields.io/badge/shell-bash-orange.svg" alt="Shell">
</p>

<p align="center">
  <strong>A powerful, 100% offline dictionary tool for your terminal</strong><br>
  Definitions • Synonyms • Antonyms • Grammar • Spelling • Word Exploration
</p>

---

## ✨ Features

- 🔌 **100% Offline** - No internet connection required
- 📖 **155,000+ Words** - Complete WordNet 3.1 database
- 🔄 **Synonyms & Antonyms** - Organized by part of speech
- 📝 **Grammar Info** - Verb frames, frequency, usage patterns
- ✏️ **Spelling Check** - English & Spanish support
- 🔗 **Related Words** - Hypernyms, hyponyms, meronyms, holonyms
- 🌳 **Semantic Trees** - Visual word hierarchies
- 📚 **Word Catalog** - Browse and explore with pagination
- 🎲 **Random Words** - Discover new vocabulary
- 📅 **Word of the Day** - Daily learning feature
- 🎨 **Beautiful Output** - Colored, formatted terminal display

## 📸 Screenshots

```
━━━ 📖 DEFINITION: love ━━━

Overview of noun love

The noun love has 6 senses (first 4 from tagged texts)
                                           
1. (42) love -- (a strong positive emotion of regard and affection)
2. (3) love, passion -- (any object of warm affection or devotion)
3. (2) beloved, dear, dearest, honey, love -- (a beloved person)
...
```

```
╔════════════════════════════════════════════════════════════╗
║  📚 WORD CATALOG - Pattern: 'love'                         ║
╚════════════════════════════════════════════════════════════╝

Category: all | Total: 182 words | Page 1 of 19

Words 1-10:

     1. african_love_grass        [noun]
     2. agape_love                [noun]
     3. beloved                   [adj,noun]
...
```

## 🚀 Quick Start

### One-Line Install (Arch Linux / CachyOS)

```bash
curl -fsSL https://raw.githubusercontent.com/sazardev/define/main/install.sh | bash
```

### Manual Installation

```bash
git clone https://github.com/sazardev/define.git
cd define
./install.sh
```

## 📋 Requirements

| Package | Description | Size |
|---------|-------------|------|
| `wordnet-common` | Lexical database | ~53 MB |
| `wordnet-progs` | WordNet CLI tools | ~0.3 MB |
| `aspell` | Spell checker | ~1 MB |
| `aspell-en` | English dictionary | ~1 MB |
| `hunspell` | Advanced spell checker | ~0.5 MB |
| `hunspell-en_us` | US English dictionary | ~0.5 MB |

**Optional (for Spanish support):**
- `aspell-es` - Spanish spell checker
- `hunspell-es_any` - Spanish dictionary

## 📖 Usage

### Basic Definition

```bash
define love              # Quick definition
define -d love           # Full definition with examples
```

### Synonyms & Antonyms

```bash
define -s happy          # Show synonyms
define -a good           # Show antonyms
```

### Grammar & Spelling

```bash
define -g run            # Grammar info (verb frames, frequency)
define -c recieve        # Check spelling (suggests "receive")
```

### Related Words

```bash
define -r computer       # Hypernyms, hyponyms, meronyms
define -t dog            # Semantic tree hierarchy
```

### Complete Analysis

```bash
define -f word           # Full analysis (all features)
```

### Browse & Explore

```bash
define -b love           # Words containing "love" (page 1)
define -b love 2         # Words containing "love" (page 2)
define -b love 1 noun    # Only nouns containing "love"

define --starts pre      # Words starting with "pre"
define --ends tion       # Words ending with "tion"
define --contains work   # Words containing "work"

define --random          # Random word
define --random verb 5   # 5 random verbs
define --wotd            # Word of the day
define --stats           # Database statistics
```

### Interactive Mode

```bash
define -B                # Interactive browse mode
define -B love           # Interactive browse starting with "love"
```

## 🎯 All Options

| Option | Long Form | Description |
|--------|-----------|-------------|
| `-d` | `--define` | Full definition with examples |
| `-s` | `--synonyms` | Show synonyms by part of speech |
| `-a` | `--antonyms` | Show antonyms |
| `-g` | `--grammar` | Grammar info (verb frames, frequency) |
| `-c` | `--spell` | Check spelling (English & Spanish) |
| `-r` | `--related` | Related words (hypernyms, hyponyms) |
| `-t` | `--tree` | Show semantic hierarchy tree |
| `-f` | `--full` | Complete analysis (all of the above) |
| `-b` | `--browse` | Browse words with pagination |
| `-B` | `--browse-interactive` | Interactive browsing mode |
| | `--starts` | Words starting with prefix |
| | `--ends` | Words ending with suffix |
| | `--contains` | Words containing text |
| | `--random` | Get random word(s) |
| | `--wotd` | Word of the day |
| | `--stats` | Dictionary statistics |
| `-h` | `--help` | Show help message |

## 📊 Database Statistics

```
━━━ 📊 DICTIONARY STATISTICS ━━━

WordNet 3.1 Database:

  Nouns:      117,982 words
  Verbs:      11,569 words
  Adjectives: 21,528 words
  Adverbs:    4,504 words
  ─────────────────────
  Total:      155,583 entries

Database size: 53M
Location: /usr/share/wordnet
```

## 🔧 Pattern Tips

When using browse features, you can use regex patterns:

| Pattern | Description | Example |
|---------|-------------|---------|
| `^love` | Words starting with "love" | lovely, lover |
| `love$` | Words ending with "love" | truelove |
| `love` | Words containing "love" | beloved |
| `^..tion$` | Words with specific pattern | action, motion |

## 🌍 Multi-Language Support

Currently supports:
- 🇺🇸 **English** - Full support (definitions, synonyms, spelling)
- 🇪🇸 **Spanish** - Spell checking only

To add Spanish support:
```bash
sudo pacman -S aspell-es hunspell-es_any
```

## 🔄 Updating

```bash
cd ~/Projects/define  # or wherever you cloned it
git pull
./install.sh
```

## 🗑️ Uninstalling

```bash
./uninstall.sh
# Or manually:
sudo rm /usr/local/bin/define
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 Changelog

### v2.0.0 (2024-11-28)
- ✨ Added word catalog browsing with pagination
- ✨ Added interactive browse mode
- ✨ Added `--starts`, `--ends`, `--contains` options
- ✨ Added `--random` and `--wotd` features
- ✨ Added `--stats` for database statistics
- 🎨 Improved output formatting

### v1.0.0 (2024-11-28)
- 🎉 Initial release
- 📖 Basic definitions, synonyms, antonyms
- ✏️ Spelling check
- 🌳 Semantic trees

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [WordNet](https://wordnet.princeton.edu/) - Princeton University's lexical database
- [GNU Aspell](http://aspell.net/) - Spell checker
- [Hunspell](https://hunspell.github.io/) - Spell checker used by LibreOffice

---

<p align="center">
  Made with ❤️ by <a href="https://github.com/sazardev">sazardev</a>
</p>
