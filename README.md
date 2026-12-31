# Talerino: Bank

A plugin for [Talerino](https://github.com/talerino/talerino-server), the self-hosted household management app. It reads your bank accounts through [Enable Banking](https://enablebanking.com) (PSD2) and gives Talerino what your bank has booked. It can only read: there is no code for payments.

Each person chooses where the key to their bank is kept:

- **On their own computer**, with the program `ctrack-bank` from [Releases](https://github.com/talerino/talerino-plugin-bank/releases). The server never has the key.
- **On the server**, in a container of its own, sealed. It opens only with a part that this container has and a part that only the database has.

How it works and what somebody would get who broke in somewhere: [docs/bank-plugin.md](docs/bank-plugin.md).

## Use it

It comes with Talerino; there is nothing to install from here for a server. The administrator turns it on in the console under *Plugins*, then each person under *Settings, Plugins*.

## Build it

Talerino itself is in the folder `core`, for the parts every plugin is made of.

```bash
git clone --recurse-submodules https://github.com/talerino/talerino-plugin-bank
dotnet build talerino-plugin-bank.slnx
```

For the tests that need a database, set `CTRACK_TEST_PG` to a superuser of a throw-away PostgreSQL 17, then `dotnet test tests/Talerino.Bank.Tests`. The bank in them is made up.

A release: run the workflow `release`, then write its number into Talerino's `deploy/docker-compose.yml`.

## Security

Please report a weakness privately: [Talerino's security policy](https://github.com/talerino/talerino-server/security/policy).

MIT licence.
