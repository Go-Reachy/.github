<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./reachy-banner-dark.svg">
    <img alt="reachy. — Everything your car needs. Within reach." src="./reachy-banner-light.svg" width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://goreachy.com"><b>goreachy.com</b></a> &nbsp;·&nbsp;
  <a href="https://github.com/Go-Reachy/reachy-translations">Translate Reachy</a> &nbsp;·&nbsp;
  <a href="mailto:hello@goreachy.com">hello@goreachy.com</a>
</p>

---

### A city full of cars, and zero ways to talk to the person who owns one.

Your driveway is blocked. The car has no note, no number, no driver. Your choices are knocking on every door on the block — or calling 311 and waiting.

**Reachy is the missing link between people and the cars around them.** We started with one moment that every New Yorker knows, and we're building the layer underneath it: a car that can be reached, a curb that can be read, and a phone that knows where you parked.

## How it works

```mermaid
sequenceDiagram
    participant R as 🙋 Reacher
    participant Q as QR sticker
    participant X as reachy.
    participant D as 🚗 Driver
    R->>Q: scans with the phone camera (no app)
    Q->>X: random token — never a driver id, never a plate
    X->>D: "Someone needs you to move"
    D-->>X: Moving now
    X-->>R: On the way · 10 min clock
```

1. **Drivers** put a Reachy QR sticker in the windshield.
2. **A Reacher** scans it — no app, no sign-up — and sends one pre-written request.
3. **The driver** answers with one tap. The clock starts. The car moves.

## Privacy isn't a setting. It's the schema.

We designed the data model so that the dangerous thing *can't* be stored, rather than promising not to look at it.

```ts
// What a Reacher is allowed to say — and what a driver can answer.
type Request = Preset;                                   // pre-written. no free text. ever.
type Reply   = 'moving_now' | 'need_15' | 'not_near_car';

interface Case {
  token:    QrToken;   // random, revocable — not the driver id
  reacher:  never;     // we don't store who scanned
  plate:    never;     // not shown to anyone, not in any notification
  location: never;     // we don't track where you or the car are
  consent:  ConsentRecord; // written on every sign-up, kept forever
}
```

No harassment channel, no doxxing surface, nothing to leak. Every claim on our privacy page maps to a fact the test suite checks.

## What we're building

| | |
|---|---|
| 📱 **Reachy** | iOS + Android app and web — QR reach, replies, move clocks, your cars and NYC violations in one place |
| 🗺️ **Curb** | Every side of every NYC street as a number line: street cleaning, hydrants, rules, metre by metre — built from NYC open data and verified cell by cell before it reaches a phone |
| 🅿️ **Live Parking** | Someone leaves, you see the spot. Anonymous curb points, gone in 15 minutes |
| 🧠 **Parking intelligence** | The phone notices you parked — motion, car audio, GPS and the street graph fused into one answer, so the reminder to move comes before the ticket |
| 🌍 **Every language** | Every string ships in every language, every release — translated in the open |

## Under the hood

<p>
  <img src="https://img.shields.io/badge/React_Native-Expo-14181A?style=flat-square&logo=expo&logoColor=white" alt="Expo">
  <img src="https://img.shields.io/badge/TypeScript-14181A?style=flat-square&logo=typescript&logoColor=white" alt="TypeScript">
  <img src="https://img.shields.io/badge/Cloudflare-Workers_·_Durable_Objects_·_D1_·_R2-14181A?style=flat-square&logo=cloudflare&logoColor=white" alt="Cloudflare">
  <img src="https://img.shields.io/badge/Postgres-Supabase-14181A?style=flat-square&logo=supabase&logoColor=white" alt="Supabase">
  <img src="https://img.shields.io/badge/OpenTofu-infra_as_code-14181A?style=flat-square&logo=opentofu&logoColor=white" alt="OpenTofu">
  <img src="https://img.shields.io/badge/Maestro-e2e_on_real_simulators-16653C?style=flat-square" alt="Maestro">
</p>

- **Edge-first.** The API runs on Workers; Live Parking is one Durable Object per ~500 m of city, pushing freed spots over WebSockets.
- **One door.** Apps and sites carry no backend address and no key — everything goes through our gateway.
- **Nothing ships red.** Every bug starts as a failing test named after its ticket. Every ship runs the app on real iPhone and Android simulators. Every map update is checked across every cell of the city before a phone can download it.
- **Infra is code.** Database changes are migrations, Cloudflare is OpenTofu, secrets never touch git.

## Be part of it

We're a small team in New York building something people use every single day, at street level, with privacy as a hard constraint instead of a footnote. If that's your kind of problem:

- 🌍 **Speak another language?** Help translate the app → [reachy-translations](https://github.com/Go-Reachy/reachy-translations)
- 🛠️ **Want to build with us?** Tell us what you'd build → [hello@goreachy.com](mailto:hello@goreachy.com)
- 🚗 **Live in NYC?** Get a sticker and try it → [goreachy.com](https://goreachy.com)

<p align="center"><sub>Reachy is made by Gezi Labs Inc. · New York</sub></p>
