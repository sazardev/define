# Contributing to Define

Thank you for your interest in contributing to Define! 🎉

## How to Contribute

### Reporting Bugs

1. Check if the bug has already been reported in [Issues](https://github.com/sazardev/define/issues)
2. If not, create a new issue with:
   - Clear description of the bug
   - Steps to reproduce
   - Expected vs actual behavior
   - Your OS and shell version

### Suggesting Features

1. Open an issue with the `enhancement` label
2. Describe the feature and why it would be useful
3. Provide examples of how it would work

### Pull Requests

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/my-feature`
3. Make your changes
4. Test your changes thoroughly
5. Commit with clear messages: `git commit -m 'Add feature X'`
6. Push to your fork: `git push origin feature/my-feature`
7. Open a Pull Request

### Code Style

- Use bash best practices
- Add comments for complex logic
- Follow existing code formatting
- Test on multiple distributions if possible

### Testing

Before submitting:

```bash
# Test basic functionality
./bin/define love
./bin/define -s happy
./bin/define -f test
./bin/define -b love

# Test edge cases
./bin/define ""
./bin/define nonexistentword123
./bin/define --invalid-option
```

## Development Setup

```bash
git clone https://github.com/sazardev/define.git
cd define

# Make the script executable
chmod +x bin/define

# Test locally
./bin/define --help
```

## Questions?

Feel free to open an issue for any questions!
