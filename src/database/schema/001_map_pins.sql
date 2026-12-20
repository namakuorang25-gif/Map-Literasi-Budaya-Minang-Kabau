USE sumbar_kota;

CREATE TABLE IF NOT EXISTS map_pins (
    id CHAR(36) NOT NULL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    region_slug VARCHAR(64) NOT NULL,
    marker_type VARCHAR(32) NOT NULL DEFAULT 'wisata',
    latitude DOUBLE PRECISION NOT NULL CHECK (latitude BETWEEN -90 AND 90),
    longitude DOUBLE PRECISION NOT NULL CHECK (longitude BETWEEN -180 AND 180),

    -- Informasi tempat yang diisi oleh admin
    description TEXT NULL,
    history TEXT NULL,
    additional_info TEXT NULL,

    created_at DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    updated_at DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),

    CONSTRAINT map_pins_marker_type_check CHECK (
        marker_type IN (
            'wisata',
            'sejarah',
            'museum',
            'masjid',
            'kuliner',
            'arsitektur',
            'tradisi',
            'sekolah',
            'rumah-sakit'
        )
    ),

    INDEX map_pins_region_slug_idx (region_slug)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
