# System Analyst View: Subscription Status Flow

```mermaid
stateDiagram-v2
    [*] --> Active
    Active --> Expiring: 3 days before expiry (reminder sent)
    Expiring --> Expired: plan ends (paywall shown)
    Expiring --> Renewed: subscriber pays early
    Expired --> Renewed: subscriber pays
    Expired --> Lapsed: no payment after expiry
    Lapsed --> WinBack: win-back offer
    Renewed --> Active
```

## Systems involved
- **Subscription service:** plan and expiry
- **Watch-history service:** last and unfinished titles
- **Notification service:** reminder with consent check
- **Payment gateway:** renewal payment
- **Analytics:** renewal and churn by segment
