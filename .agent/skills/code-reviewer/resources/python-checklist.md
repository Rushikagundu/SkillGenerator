# Python Code Review Checklist

- [ ] **PEP 8**: Does it follow the official style guide?
- [ ] **Type Hinting**: Are types used to improve readability/tooling?
- [ ] **List Comprehensions**: Use for clarity, but avoid nesting too deep.
- [ ] **Docstrings**: Are functions/classes documented using Google or NumPy style?
- [ ] **Performance**: Avoid `for` loops where `any()`, `all()`, or `map()` suffice.
- [ ] **Virtual Environments**: Check if dependencies are properly handled.
