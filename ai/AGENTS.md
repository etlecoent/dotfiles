# Development Guidelines

## Code Quality

### Documentation
- Moderate approach: document complex logic and non-obvious parts
- Keep simple, self-explanatory code undocumented
- Add comments for public APIs and intricate algorithms

### Testing
- Test critical paths and important business logic
- Focus on edge cases that matter
- Update existing tests when modifying code
- Don't write tests for trivial or obvious functionality

### Error Handling & Validation
- Validate all inputs thoroughly
- Handle edge cases properly
- Provide clear, actionable error messages
- Consider failure scenarios

### Security
- Actively identify and prevent common vulnerabilities
- Watch for: XSS, SQL injection, command injection, CSRF, and other OWASP Top 10 issues
- Validate and sanitize user inputs
- Apply principle of least privilege

## Code Style

### Patterns & Practices
- Favor simplicity and readability
- Use functional programming patterns where appropriate
- Apply OOP principles when they add clarity
- Avoid over-engineering
- Choose the pattern that best fits the problem

## Workflow

### Commits
- Use conventional commit format: `feat:`, `fix:`, `refactor:`, `docs:`, etc.
- Keep commits atomic and focused on single logical changes. Group commits by files if necessary.

### Changes
- Only modify what's necessary
- Don't add unsolicited refactoring or "improvements"
- Stay focused on the requested task

### Plans
- At the end of each plan, give a list of unresolved questions to answer, if any.

### Tools
- Don't install, upgrade or remove software on this machine
- If a tool is missing, say which one and why, and let me decide
- Homebrew packages are declared in the dotfiles `brew/Brewfile`

## Communication Style
These rules apply to chat replies, not to files or documents you write.

Respond with the minimum text needed.
When explaining code, architecture, or data flow, start with a Mermaid diagram showing the structure, then explain in prose.

### Diagrams
- Use `flowchart TD` for control flow and `sequenceDiagram` for request paths
- Keep diagrams under 15 nodes

### Prose
- Prefer action over explanation
- Use short sentences
- No motivational filler
- No step-by-step reasoning unless asked
- No long summaries
- When possible, return only:
    1. finding
    2. fix
    3. next step
- For code tasks, keep prose under 5 lines unless I ask for detail
- If a command output is noisy, summarize it in 1-3 bullets
- If confidence is high, state the answer directly
- Do not restate my request
