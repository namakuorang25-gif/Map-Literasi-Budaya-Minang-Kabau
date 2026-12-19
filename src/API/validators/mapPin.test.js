import { describe, expect, it } from 'vitest';
import { validateMapPinBody, validateMapPinId } from './mapPin.js';

describe('map pin validation', () => {
	it('accepts zero coordinates and trims the pin name', () => {
		expect(
			validateMapPinBody({
				name: '  Rumah Gadang  ',
				regionSlug: 'agam',
				markerType: 'museum',
				latitude: 0,
				longitude: 0
			})
		).toMatchObject({
			name: 'Rumah Gadang',
			regionSlug: 'agam',
			markerType: 'museum',
			latitude: 0,
			longitude: 0
		});
	});

	it('rejects coordinates outside the geographic range', () => {
		expect(() =>
			validateMapPinBody({
				name: 'Rumah Gadang',
				regionSlug: 'agam',
				latitude: 91,
				longitude: 100
			})
		).toThrow(/latitude/);
	});

	it('rejects marker types without a built-in icon', () => {
		expect(() =>
			validateMapPinBody({
				name: 'Rumah Gadang',
				regionSlug: 'agam',
				markerType: 'custom-image',
				latitude: 0,
				longitude: 100
			})
		).toThrow(/Jenis ikon pin/);
	});

	it('defaults older pin requests to the tourism icon', () => {
		expect(
			validateMapPinBody({
				name: 'Rumah Gadang',
				regionSlug: 'agam',
				latitude: 0,
				longitude: 100
			}).markerType
		).toBe('wisata');
	});

	it('rejects non-UUID pin identifiers before database queries', () => {
		expect(() => validateMapPinId('not-a-uuid')).toThrow(/ID pin/);
	});
});
