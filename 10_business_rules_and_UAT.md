# Steps 10 and 11: Business Rules and UAT

## Business rules
- BRU-01: Send a reminder only with the subscriber's consent.
- BRU-02: Send at most 2 reminders per expiry cycle.
- BRU-03: Do not send a reminder to a subscriber who has already renewed.
- BRU-04: Plans and prices stay unchanged in this project.

## UAT scenarios
| ID | Scenario | Expected result | Status |
|---|---|---|---|
| UAT-01 | Plan expires in 3 days, unfinished show | Reminder names the show | Not run |
| UAT-02 | Subscriber has opted out | No reminder is sent | Not run |
| UAT-03 | Subscriber already renewed | No reminder is sent | Not run |
| UAT-04 | Expired user taps a title | Renewal screen shows title and plans | Not run |
| UAT-05 | No watch history | Default renewal screen shown | Not run |
| UAT-06 | Payment fails | Clear error message, retry allowed | Not run |

## Sign-off
Product Manager, Finance, Tech and CRM leads.
