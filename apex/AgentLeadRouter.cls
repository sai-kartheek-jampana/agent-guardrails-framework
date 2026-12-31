// Illustrative routing sample with generalized names — not production code.
public class AgentLeadRouter {
    public static String routeReply(Boolean eligible, Boolean smsConsent, String intent) {
        if (eligible != true) return 'ESCALATE';
        if (intent == 'RATE_WITH_PII' || intent == 'CREDENTIAL_REQUEST') return 'ESCALATE';
        if (intent == 'OPT_OUT') return 'SUPPRESS';
        if (intent == 'HUMAN_REQUEST') return 'ESCALATE';
        return 'SUB_AGENT';
    }
}
