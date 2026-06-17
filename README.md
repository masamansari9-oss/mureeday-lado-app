# Mureeday Personal Ludo Platform

A full-stack Ludo gaming platform prototype with offline play, player-vs-computer, 2/3/4 player private rooms, matchmaking, realtime turns, bot AI, leaderboard, coins, chat, and admin controls.

## Run

```bash
npm install
npm run dev
```

Open `http://127.0.0.1:5173`.

The API and realtime server runs at `http://127.0.0.1:4000`.

## Admin

The admin panel is built into the app under the Admin tab. It lets you view active rooms, users, coin balances, and moderate active rooms.

## Active Ludo Rules

- Each match starts with opening die rolls; the highest roll starts.
- Turns move clockwise in board order: Red, Blue, Yellow, Green.
- A token leaves base only on a 6.
- Rolling a 6 gives another turn.
- Three consecutive 6s cancel the third roll and pass the turn.
- Capturing on a non-safe square sends opponent tokens back to base and gives another turn.
- Star squares are safe from capture.
- Two same-color tokens on one main-track square form a block. Opponents cannot pass, land on, or capture a block.
- Blocks move one token at a time.
- Tokens enter only their own colored home path.
- Tokens need an exact roll to reach Home.
- Reaching Home gives another turn unless that player has already completed all 4 tokens.
- The game continues after first place until all ranks are decided.
