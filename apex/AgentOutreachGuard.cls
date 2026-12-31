public class AgentOutreachGuard {
    public static Boolean mayProceed(
        Boolean isEligible,
        Boolean hasOptedOut,
        Boolean channelAllowed
    ) {
        // Missing information means do not proceed.
        return isEligible == true
            && hasOptedOut == false
            && channelAllowed == true;
    }
}
