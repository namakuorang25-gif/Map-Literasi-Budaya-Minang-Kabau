import { randomUUID } from 'node:crypto';
import { getMysqlPool } from '../mysql.server.js';
import { getMapPinTypeLabel } from '../../shared/mapPinTypes.js';

function mapPinRow(row) {
    return {
        id: row.id,
        name: row.name,
        regionSlug: row.region_slug,
        markerType: row.marker_type,
        categoryName: getMapPinTypeLabel(row.marker_type),
        latitude: row.latitude,
        longitude: row.longitude,
        description: row.description ?? '',
        history: row.history ?? '',
        additionalInfo: row.additional_info ?? '',
        createdAt: row.created_at,
        updatedAt: row.updated_at,
        editorManaged: true
    };
}

async function findPinById(id) {
    const [rows] = await getMysqlPool().execute(
        `SELECT *
         FROM map_pins
         WHERE id = ?`,
        [id]
    );

    return rows[0] ? mapPinRow(rows[0]) : null;
}

export const mapPinsRepo = {
    async findAll() {
        const [rows] = await getMysqlPool().execute(
            `SELECT *
             FROM map_pins
             ORDER BY name, id`
        );

        return rows.map(mapPinRow);
    },

    async create({
        name,
        regionSlug,
        markerType,
        latitude,
        longitude,
        description,
        history,
        additionalInfo
    }) {
        const id = randomUUID();

        await getMysqlPool().execute(
            `INSERT INTO map_pins (
                id, name, region_slug, marker_type,
                latitude, longitude,
                description, history, additional_info
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
            [
                id,
                name,
                regionSlug,
                markerType,
                latitude,
                longitude,
                description,
                history,
                additionalInfo
            ]
        );

        return findPinById(id);
    },

    async update(id, {
        name,
        regionSlug,
        markerType,
        latitude,
        longitude,
        description,
        history,
        additionalInfo
    }) {
        await getMysqlPool().execute(
            `UPDATE map_pins
             SET name = ?,
                 region_slug = ?,
                 marker_type = ?,
                 latitude = ?,
                 longitude = ?,
                 description = ?,
                 history = ?,
                 additional_info = ?,
                 updated_at = CURRENT_TIMESTAMP(3)
             WHERE id = ?`,
            [
                name,
                regionSlug,
                markerType,
                latitude,
                longitude,
                description,
                history,
                additionalInfo,
                id
            ]
        );

        return findPinById(id);
    },

    async delete(id) {
        const [result] = await getMysqlPool().execute(
            'DELETE FROM map_pins WHERE id = ?',
            [id]
        );

        return result.affectedRows > 0;
    }
};
