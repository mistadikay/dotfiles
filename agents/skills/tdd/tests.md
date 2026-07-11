# Choosing the Test Level

## Integration Test

Use an integration test for behavior that crosses meaningful boundaries.

```typescript
test("user can checkout with a valid cart", async () => {
  const cart = createCart()
  cart.add(product)

  const result = await checkout(cart, paymentMethod)

  expect(result.status).toBe("confirmed")
})
```

Good integration tests:

- Exercise a public API or workflow.
- Use real application modules and infrastructure where practical.
- Verify an outcome callers care about.
- Survive changes to internal decomposition.

## Unit Test

Use a unit test for nontrivial logic that is naturally isolated.

```typescript
test("volume discount applies at the threshold", () => {
  expect(calculateDiscount({ quantity: 10, unitPrice: 100 })).toBe(100)
})
```

Good unit tests:

- Cover deterministic rules, calculations, parsers, or state transitions.
- Need little or no mocking.
- Exercise edge cases that would be awkward to diagnose only through a larger integration test.
- Test a public function or object rather than private helpers.

## No New Test

A new test is usually unnecessary for a mechanical change already protected elsewhere.

```typescript
const getDisplayName = (user: User) => user.displayName
```

Do not add a unit test solely to repeat that assignment when the type system and existing caller coverage already protect it. Run the relevant existing checks and explain the decision briefly.

Do add a test if apparently simple code carries a meaningful invariant, risk, or regression history.

## Bad Test

Avoid tests coupled to internal structure.

```typescript
test("checkout calls paymentService.process", async () => {
  const payment = mockPaymentService()

  await checkout(cart, payment)

  expect(payment.process).toHaveBeenCalledWith(cart.total)
})
```

Red flags:

- Mocking internal collaborators.
- Testing private methods.
- Asserting internal call counts or order.
- Breaking during a behavior-preserving refactor.
- A test name that describes how the implementation works instead of what callers observe.

Prefer verifying the public outcome:

```typescript
test("created user is retrievable", async () => {
  const user = await createUser({ name: "Alice" })

  expect(await getUser(user.id)).toMatchObject({ name: "Alice" })
})
```
