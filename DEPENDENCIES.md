# Define - Package Dependencies

This document lists the required and optional dependencies for the Define CLI tool.

## Required Dependencies

### WordNet (Required)
The core lexical database providing definitions, synonyms, antonyms, and semantic relationships.

| Distribution | Package(s) | Install Command |
|-------------|-----------|-----------------|
| Arch/CachyOS | `wordnet-common`, `wordnet-progs` (AUR) | `yay -S wordnet-common wordnet-cli` |
| Ubuntu/Debian | `wordnet`, `wordnet-base` | `sudo apt install wordnet wordnet-base` |
| Fedora | `wordnet` | `sudo dnf install wordnet` |
| openSUSE | `wordnet` | `sudo zypper install wordnet` |

**Database size:** ~53 MB  
**Words:** 155,000+ English words

## Optional Dependencies

### aspell (Recommended)
Spell checking with suggestions.

| Distribution | Package(s) | Install Command |
|-------------|-----------|-----------------|
| Arch/CachyOS | `aspell`, `aspell-en` | `sudo pacman -S aspell aspell-en` |
| Ubuntu/Debian | `aspell`, `aspell-en` | `sudo apt install aspell aspell-en` |
| Fedora | `aspell`, `aspell-en` | `sudo dnf install aspell aspell-en` |

### hunspell (Recommended)
Advanced spell checking used by LibreOffice.

| Distribution | Package(s) | Install Command |
|-------------|-----------|-----------------|
| Arch/CachyOS | `hunspell`, `hunspell-en_us` | `sudo pacman -S hunspell hunspell-en_us` |
| Ubuntu/Debian | `hunspell`, `hunspell-en-us` | `sudo apt install hunspell hunspell-en-us` |
| Fedora | `hunspell`, `hunspell-en-US` | `sudo dnf install hunspell hunspell-en-US` |

## Language Support

### Spanish (Optional)

| Distribution | Package(s) | Install Command |
|-------------|-----------|-----------------|
| Arch/CachyOS | `aspell-es`, `hunspell-es_any` | `sudo pacman -S aspell-es hunspell-es_any` |
| Ubuntu/Debian | `aspell-es`, `hunspell-es` | `sudo apt install aspell-es hunspell-es` |
| Fedora | `aspell-es`, `hunspell-es` | `sudo dnf install aspell-es hunspell-es` |

## Quick Install (All Dependencies)

### Arch Linux / CachyOS
```bash
# Official repos
sudo pacman -S aspell aspell-en hunspell hunspell-en_us

# AUR (WordNet)
yay -S wordnet-common wordnet-cli

# Optional: Spanish
sudo pacman -S aspell-es hunspell-es_any
```

### Ubuntu / Debian
```bash
sudo apt update
sudo apt install wordnet wordnet-base aspell aspell-en hunspell hunspell-en-us

# Optional: Spanish
sudo apt install aspell-es hunspell-es
```

### Fedora
```bash
sudo dnf install wordnet aspell aspell-en hunspell hunspell-en-US

# Optional: Spanish
sudo dnf install aspell-es hunspell-es
```

## Verifying Installation

After installation, verify everything works:

```bash
# Check WordNet
wn love -over

# Check aspell
echo "test" | aspell -a

# Check hunspell
echo "test" | hunspell -d en_US
```

## Troubleshooting

### WordNet not found
- Make sure `/usr/share/wordnet/` exists and contains `index.noun`, `index.verb`, etc.
- Some distributions install to `/usr/share/WordNet-3.0/` - you may need to create a symlink

### aspell/hunspell dictionary not found
- Check available dictionaries: `aspell dump dicts`
- Install the appropriate language dictionary for your locale
