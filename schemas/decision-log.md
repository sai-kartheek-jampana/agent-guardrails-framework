# Decision Log Schema

| Field | Description |
|---|---|
| timestamp | When the disposition was made |
| lead_id / case_id | Record linkage |
| channel | Email / SMS / other |
| intent | Classified intent/topic |
| policy_result | ALLOW / BLOCK / ESCALATE |
| policy_version | Guardrail/config version |
| sources | Knowledge sources used |
| escalation_reason | Why a human took over, if applicable |
| outcome | Sent / suppressed / escalated / failed |
