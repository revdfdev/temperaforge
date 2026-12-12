# <project>

Project facts only. The stack pattern (layout, layers, transports) comes from temperaforge's stack
rules and is never repeated or changed here.

## Owns
<what this service or app is responsible for; one line each>

## Does not own
<neighbouring responsibilities and which repo owns them>

## Contracts
<what it serves and calls: API routes, NATS subjects, events, payload fields other repos read>

## Domain rules
<business rules the code must keep; each one testable, with the file that implements it>

## Commands
<test, type-check, run; anything beyond the stack's Done line>
