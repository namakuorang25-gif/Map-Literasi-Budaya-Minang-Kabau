import { AppError } from '../errors.js';
import { requireString } from './index.js';
import { MAP_PIN_TYPE_VALUES } from '../../shared/mapPinTypes.js';

const MIN_LATITUDE = -90;
const MAX_LATITUDE = 90;
const MIN_LONGITUDE = -180;
const MAX_LONGITUDE = 180;
const MAX_NAME_LENGTH = 120;
const UUID_PATTERN =
	/^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

function requireCoordinate(value, fieldName, minimum, maximum) {
	if (
		typeof value !== 'number' ||
		!Number.isFinite(value) ||
		value < minimum ||
		value > maximum
	) {
		throw new AppError(
			`Koordinat "${fieldName}" tidak valid.`,
			400,
			'BAD_REQUEST'
		);
	}
	return value;
}

export function validateMapPinBody(body) {
	const name = requireString(body?.name, 'name');
	if (name.length > MAX_NAME_LENGTH) {
		throw new AppError(
			`Nama pin maksimal ${MAX_NAME_LENGTH} karakter.`,
			400,
			'BAD_REQUEST'
		);
	}

	return {
		name,
		regionSlug: requireString(body?.regionSlug, 'regionSlug'),
		markerType: MAP_PIN_TYPE_VALUES.includes(body?.markerType)
			? body.markerType
			: body?.markerType === undefined
				? 'wisata'
				: invalidMarkerType(),
		latitude: requireCoordinate(
			body?.latitude,
			'latitude',
			MIN_LATITUDE,
			MAX_LATITUDE
		),
		longitude: requireCoordinate(
			body?.longitude,
			'longitude',
			MIN_LONGITUDE,
			MAX_LONGITUDE
		)
	};
}

function invalidMarkerType() {
	throw new AppError('Jenis ikon pin tidak valid.', 400, 'BAD_REQUEST');
}

export function validateMapPinId(id) {
	if (typeof id !== 'string' || !UUID_PATTERN.test(id)) {
		throw new AppError('ID pin tidak valid.', 400, 'BAD_REQUEST');
	}
	return id;
}
