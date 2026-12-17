# SQL practice app (Hospital DB)

8 mock sets (A-H), 8 questions each. Runs your SQL on an in-memory PostgreSQL (PGlite), checks it against the reference answer.

    npm install
    sh start.command        # http://localhost:3131 ; other devices on the same WiFi use the printed IP
    node server.mjs --test  # runs every reference answer

`questions.mjs` contains the answers. Data in `hospital.sql` is invented. No password: use on a trusted network only.
