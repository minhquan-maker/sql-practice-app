# SQL practice app (Hospital DB)

12 mock sets (A-L), 8 questions each (3 easy, 3 medium, 2 hard). Your SQL runs on an in-memory
PostgreSQL (PGlite) and is checked against the reference answer. Hints are in Vietnamese.

Needs Node.js 18+.

    git clone https://github.com/minhquan-maker/sql-practice-app.git
    cd sql-practice-app
    npm install
    node server.mjs          # then open http://localhost:3131

macOS shortcut: `sh start.command` also opens the browser and lets other devices on the same
WiFi join at the IP it prints. On any OS, share with others by running `HOST=0.0.0.0 node server.mjs`
(Windows: `set HOST=0.0.0.0` first).

`node server.mjs --test` runs every reference answer. `questions.mjs` contains the answers.
Data in `hospital.sql` is invented. There is no password: use only on a trusted network.
