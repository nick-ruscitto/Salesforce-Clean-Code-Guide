public with sharing class ContactController {

	public static ContactDAO contactAccessor = new ContactDataAccessor();

	@AuraEnabled
	public static List<Contact> getContactsByAccountId(Id accountId) {
		if (accountId == null) {
			throw UserFacingError.buildException('Account ID is required');
		}

		return contactAccessor.getContactsByAccountId(accountId);
	}
}