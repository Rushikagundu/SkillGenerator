# JS/TS Code Review Checklist

- [ ] **Type Safety (TS)**: Avoid `any`. Use interfaces and generics.
- [ ] **Async/Await**: Ensure all promises are handled or awaited.
- [ ] **Tree Shaking**: Are imports efficient? Avoid importing whole libraries.
- [ ] **Hook Dependencies (React)**: Verify `useEffect` dependency arrays.
- [ ] **Strict Equality**: Always use `===` over `==`.
- [ ] **Naming**: camelCase for variables/functions, PascalCase for components.
