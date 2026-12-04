public with sharing class KYCBatchScheduler implements Schedulable {
    public void execute(SchedulableContext sc) {
        Database.executeBatch(new KYCInfoBatchClass(), 200);
    }
}