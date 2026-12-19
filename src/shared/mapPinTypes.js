export const MAP_PIN_TYPES = [
	{ value: 'wisata', label: 'Tempat wisata' },
	{ value: 'sejarah', label: 'Tempat bersejarah' },
	{ value: 'museum', label: 'Museum' },
	{ value: 'masjid', label: 'Masjid atau surau' },
	{ value: 'kuliner', label: 'Kuliner' },
	{ value: 'arsitektur', label: 'Bangunan berarsitektur khas' },
	{ value: 'tradisi', label: 'Tradisi atau kesenian' },
	{ value: 'sekolah', label: 'Pendidikan' },
	{ value: 'rumah-sakit', label: 'Kesehatan' }
];

export const MAP_PIN_TYPE_VALUES = MAP_PIN_TYPES.map(({ value }) => value);

export function getMapPinTypeLabel(value) {
	return MAP_PIN_TYPES.find((type) => type.value === value)?.label ?? 'Tempat wisata';
}
