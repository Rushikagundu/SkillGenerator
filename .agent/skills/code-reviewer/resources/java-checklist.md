# Java Code Review Checklist

- [ ] **Thread Safety**: Is shared state handled correctly? (Concurrency/Locking).
- [ ] **Stream usage**: Are streams closed or used efficiently?
- [ ] **Exception Handling**: Avoid catching generic `Exception`. Use specific types.
- [ ] **Memory Management**: Check for potential memory leaks in static collections.
- [ ] **Naming**: Follow camelCase for methods, PascalCase for classes.
- [ ] **Modern Java**: Use `var`, `Optional`, and records where appropriate (Java 11+).
