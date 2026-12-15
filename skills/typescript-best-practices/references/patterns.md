# TypeScript patterns

Examples for the rules in `../SKILL.md`, in the same order.

## Discriminated unions

```ts
// Don't. A loading flag and two optional fields allow contradictory states.
type FetchState = { loading: boolean; data?: Order[]; error?: string };

// Do. Each state carries exactly the fields it has.
type FetchState =
  | { kind: "loading" }
  | { kind: "ready"; data: Order[] }
  | { kind: "failed"; error: string };
```

Use one discriminant name (`kind`) across the codebase.

## Branded types

```ts
type OrderId = string & { readonly __brand: "OrderId" };

function isOrderId(input: string): input is OrderId {
  return /^ord_[a-z0-9]{12}$/.test(input);
}

function parseOrderId(input: string): OrderId {
  if (!isOrderId(input)) throw new Error(`invalid order id: ${input}`);
  return input;
}

function cancelOrder(id: OrderId): void {
  // id was checked where it entered; no check here
}
```

## Constructive modeling

```ts
type NonEmpty<T> = [T, ...T[]];

// Don't. Every caller must remember the length check.
function pickWinner(entries: string[]): string {
  if (entries.length === 0) throw new Error("no entries");
  return entries[Math.floor(Math.random() * entries.length)];
}

// Do. An empty value of this type cannot exist.
function pickWinner(entries: NonEmpty<string>): string {
  return entries[Math.floor(Math.random() * entries.length)];
}

// Where a plain array arrives, narrow once. The type carries the fact afterwards.
const isNonEmpty = <T>(xs: T[]): xs is NonEmpty<T> => xs.length > 0;

// Even length, as pairs.
type Pairs<T> = [T, T][];

// Don't. A comment holds the invariant.
type Range = { start: Date; end: Date }; // start <= end

// Do. A negative range cannot be written. Derive the end when needed.
type Range = { start: Date; durationMs: number };
```

## Simplest total type

```ts
// Fine. An empty array sums to 0, so plain number[] is total.
const sum = (xs: number[]) => xs.reduce((a, b) => a + b, 0);

// Don't. The `!` hides that the input can be empty.
function latest(events: Event[]): Event {
  return events.at(-1)!;
}

// Do. Strengthen the input, and the assertion goes away.
function latest(events: NonEmpty<Event>): Event {
  return events[events.length - 1];
}
```

Returning `Event | undefined` is the other honest signature.

## `unknown` over `any`

```ts
// Don't
function handle(message: any) {
  return message.payload.id;
}

// Do
function handle(message: unknown) {
  if (typeof message === "object" && message !== null && "payload" in message) {
    // narrowed, and the compiler checks each access
  }
}
```

Outside data includes request bodies, `JSON.parse`, `postMessage`, file contents, environment variables, and database rows.

## Schemas before guards

```ts
import { z } from "zod";

const UserSchema = z.object({
  id: z.string().uuid(),
  role: z.enum(["admin", "member"]),
});

type User = z.infer<typeof UserSchema>;

function parseUser(input: unknown): User {
  return UserSchema.parse(input);
}
```

Use `safeParse` when failure is an expected branch. Use the inference helper of whatever schema library the repository already has. Do not add a schema library for one guard.

## No `as` casts

```ts
// Don't
const user = data as User;

// Don't. This guard checks one field and claims the whole type.
function isUser(data: unknown): data is User {
  return typeof data === "object" && data !== null && "id" in data;
}

// Do
const user = UserSchema.parse(data);
```

When the type is written first, annotate the schema with it, so the compiler rejects a schema that checks less than the type:

```ts
type User = { id: string; name: string };
const UserSchema: z.ZodType<User> = z.object({ id: z.string(), name: z.string() });
```

When removing an existing `as`, find why inference failed:

- No discriminant. Add one and use a discriminated union.
- The source type is too wide, such as `Record<string, unknown>`. Narrow it.
- The value crossed a boundary untyped. Parse it with the schema that owns the shape.
- The fact cannot be expressed. Use a branded type or `satisfies`.

## Narrowing order

```ts
type Shape =
  | { kind: "circle"; radius: number }
  | { kind: "rect"; width: number; height: number };

function area(s: Shape): number {
  switch (s.kind) {
    case "circle":
      return Math.PI * s.radius ** 2;
    case "rect":
      return s.width * s.height;
  }
}
```

Reach for `in`, then `typeof` or `instanceof`, then a type guard, only when there is no discriminant.

## Type guards

```ts
function isCircle(s: Shape): s is Extract<Shape, { kind: "circle" }> {
  return s.kind === "circle";
}
```

## Exhaustiveness

```ts
function describe(s: Shape): string {
  switch (s.kind) {
    case "circle":
      return `circle r=${s.radius}`;
    case "rect":
      return `rect ${s.width}x${s.height}`;
    default: {
      const unhandled: never = s;
      return unhandled;
    }
  }
}
```

In a switch that returns nothing, end the default branch with `void unhandled;`.

## `satisfies` over `as`

```ts
// Don't. Widens theme to string and skips the check.
const config = { theme: "dark", columns: 3 } as Config;

// Do. Checks against Config and keeps theme as the literal "dark".
const config = { theme: "dark", columns: 3 } satisfies Config;
```

## Boundary validation

- Wire formats (JSON APIs, protobuf): parse so unknown fields are ignored, so a newer sender does not break an older receiver.
- Persisted JSON: store a version field, and parse inside a try/catch with a migration per version.
- Inside the boundary, do not validate again.

## Derived types

```ts
// Don't. A second copy of the shape drifts when the API changes.
type OrderSummary = { id: string; total: number };

// Do. Derive it from the generated API type.
import type { Order } from "./generated/api";
type OrderSummary = Pick<Order, "id" | "total">;
```

## Object arguments

```ts
// Don't. Swap the two numbers and it still compiles.
resize(image, 800, 600);

// Do. Each value is named at the call site.
resize({ image, width: 800, height: 600 });
```
