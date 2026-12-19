export function formatDateId(dateInput) {
	return new Intl.DateTimeFormat('id-ID', {
		dateStyle: 'medium'
	}).format(new Date(dateInput));
}
