# C# Code Review Checklist

- [ ] **LINQ Usage**: Are LINQ queries optimized (e.g., `.Any()` vs `.Count() > 0`)?
- [ ] **Async naming**: Do async methods end with the `Async` suffix?
- [ ] **Disposable objects**: Are `IDisposable` objects within `using` blocks?
- [ ] **Properties**: Use auto-properties instead of explicit backing fields where possible.
- [ ] **Pattern Matching**: Utilize modern C# features like `switch` expressions.
- [ ] **Invariants**: Are null checks (`??`, `?.`) used effectively?
