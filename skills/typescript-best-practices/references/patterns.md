# TypeScript patterns

A don't and a do for each rule of `SKILL.md`, in the same order.

## Tagged unions

```ts
// Don't: { sending: true, error: "…" } compiles
type MailBag = { sending: boolean; sentAt?: Date; error?: string };

// Do
type Mail =
  | { kind: "draft" }
  | { kind: "sent"; sentAt: Date }
  | { kind: "bounced"; error: string };
```

## Branded types

```ts
type TeamId = string & { readonly __brand: "TeamId" };

const isTeamId = (value: string): value is TeamId => /^t-\d+$/.test(value);

function teamId(value: string): TeamId {
  if (!isTeamId(value)) throw new TypeError(`not a team id: ${value}`);
  return value;
}
```

## Legal by construction

```ts
// Don't: the end can come before the start
type LoosePeriod = { from: Date; to: Date };

// Do: work the end out when it is needed
type Period = { from: Date; minutes: number };

type NonEmpty<T> = readonly [T, ...T[]];
```

## No stronger than needed

```ts
// Fine as it is: an empty list gives 0
const totalWeight = (weights: readonly number[]) => weights.reduce((sum, w) => sum + w, 0);

// Don't: the comment and the `!` stand in for a type
/** There is always one. */
const cheapestLoose = (prices: readonly number[]) => [...prices].sort((a, b) => a - b)[0]!;

// Do: the caller proves it once
const cheapest = (prices: NonEmpty<number>) => prices.reduce((low, p) => (p < low ? p : low));

const isNonEmpty = <T>(items: readonly T[]): items is NonEmpty<T> => items.length > 0;
```

A result of `T | undefined` is the other honest answer, when an empty list can happen.

## `unknown`, not `any`

```ts
// Don't
const portLoose = (config: any) => config.server.port;

// Do
function port(config: unknown): number {
  if (typeof config === "object" && config !== null && "port" in config && typeof config.port === "number") {
    return config.port;
  }
  throw new TypeError("port: expected a number");
}
```

## Schema before guard

With zod; use the library the project has.

```ts
const guest = z.object({ email: z.string(), role: z.enum(["reader", "editor"]) });
type Guest = z.infer<typeof guest>;

const readGuest = (input: unknown): Guest => guest.parse(input);
```

## No casts

```ts
// Don't
const loadLoose = (body: string) => JSON.parse(body) as Guest;

// Do
const load = (body: string) => readGuest(JSON.parse(body));
```

With no schema library, `in` narrows an object of unknown shape one key at a time, as in `port` above. The other usual cases:

```ts
// One value among a known set: `find` returns the typed member
const SIZES = ["small", "large"] as const;
type Size = (typeof SIZES)[number];
const parseSize = (input: unknown): Size | undefined => SIZES.find((size) => size === input);

// The keys of a type, where `Object.keys` gives `string[]`
const FIELDS = ["email", "role"] as const satisfies readonly (keyof Guest)[];

// An object filled in a loop: write its first value in full
const seats: Record<Size, string[]> = { small: [], large: [] };
```

To take an `as` out of existing code, find what the compiler lacks: a tag on the union, a source type that is too wide, or a parse where the data enters.

## Narrowing order

```ts
function mailLine(mail: Mail): string {
  switch (mail.kind) {
    case "draft":
      return "Draft";
    case "sent":
      return `Sent ${mail.sentAt.toISOString()}`;
    case "bounced":
      return `Bounced: ${mail.error}`;
  }
}

// No tag: `in` tells them apart
const label = (target: { email: string } | { phone: string }) => ("email" in target ? target.email : target.phone);
```

## Honest guards

```ts
type Point = { x: number; y: number };

// Don't: y is claimed and never checked
const isPointLoose = (v: unknown): v is Point => typeof v === "object" && v !== null && "x" in v;

// Do
const isPoint = (v: unknown): v is Point =>
  typeof v === "object" && v !== null && "x" in v && typeof v.x === "number" && "y" in v && typeof v.y === "number";
```

## Exhaustive switches

```ts
function notify(mail: Mail, bell: { ring(): void }): void {
  switch (mail.kind) {
    case "bounced":
      bell.ring();
      break;
    case "draft":
    case "sent":
      break;
    default: {
      const missing: never = mail;
      throw new Error(`unhandled mail: ${JSON.stringify(missing)}`);
    }
  }
}
```

## `satisfies`, not `as`

```ts
const COLORS = { ok: "#0a0", late: "#a00" } satisfies Record<string, `#${string}`>;
type ColorName = keyof typeof COLORS; // "ok" | "late"
```

## Parse at the edge

```ts
// Don't: every reader checks again
const greetLoose = (raw: Record<string, unknown>) => (typeof raw.email === "string" ? `Hello ${raw.email}` : "");

// Do: `readGuest` ran where the data came in
const greet = (guest: Guest) => `Hello ${guest.email}`;
```

For data you stored yourself, keep a version number in it and handle a parse that fails. For a format others extend, accept the fields you do not know.

## Derived types

```ts
// Don't: a second copy that will drift
type GuestRowLoose = { email: string };

// Do
type GuestRow = Pick<Guest, "email">;
type Loaded = ReturnType<typeof load>;
```

## Named arguments

```ts
// Don't: moveLoose(to, from) compiles
declare function moveLoose(file: string, from: string, to: string): Promise<void>;

// Do
declare function move(change: { file: string; from: string; to: string }): Promise<void>;
```

## Real tests

```ts
async function withServer(answer: unknown, run: (url: string) => Promise<void>): Promise<void> {
  const server = createServer((_, response) => response.end(JSON.stringify(answer)));
  await new Promise<void>((ready) => server.listen(0, ready));
  const address = server.address();
  if (address === null || typeof address === "string") throw new Error("no port");
  try {
    await run(`http://localhost:${address.port}`);
  } finally {
    server.close();
  }
}
```

Check a change to a screen in the running app.

## Structured logs

```ts
// Don't
console.log("sending failed for " + mailId);

// Do
log("mail.failed", { mailId, attempt, reason: String(error) });
```
