import { getMysqlPool } from '../mysql.server.js';

async function migrate() {
    const pool = getMysqlPool();

    try {
        // Pastikan tabel map_pins tersedia.
        const [tables] = await pool.execute(`
            SELECT TABLE_NAME
            FROM INFORMATION_SCHEMA.TABLES
            WHERE TABLE_SCHEMA = DATABASE()
              AND TABLE_NAME = 'map_pins'
        `);

        if (tables.length === 0) {
            throw new Error(
                'Tabel map_pins tidak ditemukan pada database yang sedang digunakan.'
            );
        }

        // Kolom yang harus tersedia.
        const columns = [
            {
                name: 'description',
                definition: 'TEXT NULL'
            },
            {
                name: 'history',
                definition: 'TEXT NULL'
            },
            {
                name: 'additional_info',
                definition: 'TEXT NULL'
            }
        ];

        for (const column of columns) {
            const [existing] = await pool.execute(
                `SELECT COLUMN_NAME
                 FROM INFORMATION_SCHEMA.COLUMNS
                 WHERE TABLE_SCHEMA = DATABASE()
                   AND TABLE_NAME = 'map_pins'
                   AND COLUMN_NAME = ?`,
                [column.name]
            );

            if (existing.length === 0) {
                await pool.execute(
                    `ALTER TABLE map_pins
                     ADD COLUMN ${column.name} ${column.definition}`
                );

                console.log(`Kolom ${column.name} berhasil ditambahkan.`);
            } else {
                console.log(`Kolom ${column.name} sudah tersedia. Dilewati.`);
            }
        }

        console.log('Migrasi informasi map_pins selesai.');
    } finally {
        await pool.end();
    }
}

migrate().catch((error) => {
    console.error('Migrasi gagal:', error.message);
    process.exitCode = 1;
});
