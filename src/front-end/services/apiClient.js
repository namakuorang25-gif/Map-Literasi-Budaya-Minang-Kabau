export async function apiRequest(path, options = {}) {
	const res = await fetch(path, {
		headers: {
			'Content-Type': 'application/json',
			...(options.headers ?? {})
		},
		...options
	});
	if (!res.ok) {
		const err = await res.json().catch(() => ({}));
		throw new Error(err?.error?.message ?? `HTTP ${res.status}`);
	}
	return res.json();
}
