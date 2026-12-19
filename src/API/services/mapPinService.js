import { AppError } from '../errors.js';
import { regionsRepo } from '../../database/repositories/regions.js';
import { mapPinsRepo } from '../../database/repositories/mapPins.js';
import { validateMapPinBody, validateMapPinId } from '../validators/mapPin.js';

async function validateRegion(regionSlug) {
	if (!(await regionsRepo.findBySlug(regionSlug))) {
		throw new AppError('Kabupaten atau kota tidak ditemukan.', 400, 'BAD_REQUEST');
	}
}

export const mapPinService = {
	list() {
		return mapPinsRepo.findAll();
	},

	async create(body) {
		const pin = validateMapPinBody(body);
		await validateRegion(pin.regionSlug);
		return mapPinsRepo.create(pin);
	},

	async update(id, body) {
		const pinId = validateMapPinId(id);
		const pin = validateMapPinBody(body);
		await validateRegion(pin.regionSlug);
		const updatedPin = await mapPinsRepo.update(pinId, pin);
		if (!updatedPin) {
			throw new AppError('Pin tidak ditemukan.', 404, 'NOT_FOUND');
		}
		return updatedPin;
	},

	async delete(id) {
		const pinId = validateMapPinId(id);
		if (!(await mapPinsRepo.delete(pinId))) {
			throw new AppError('Pin tidak ditemukan.', 404, 'NOT_FOUND');
		}
	}
};
