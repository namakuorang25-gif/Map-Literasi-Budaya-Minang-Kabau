
import assert from 'node:assert/strict';

import { getAIMode, DEFAULT_AI_MODE } from './src/AI/modes.js';
import { hasSufficientContext } from './src/AI/guards.js';
import { chunkText } from './src/AI/rag/chunker.js';
import { formatCitations } from './src/AI/rag/citations.js';

console.log('=== PENGUJIAN AI UTILITIES ===');

// 1. Pengujian mode
assert.equal(getAIMode('umum').id, 'umum');
assert.equal(getAIMode('tidak-ada').id, DEFAULT_AI_MODE);
console.log('Mode AI: LULUS');

// 2. Pengujian chunker
assert.deepEqual(chunkText(''), []);
assert.deepEqual(chunkText('Halo Dunia', {
    chunkSize: 5,
    overlap: 1
}), ['Halo ', ' Dunia']);

assert.throws(() => chunkText('Halo', {
    chunkSize: 5,
    overlap: 5
}));

console.log('Chunker: LULUS');

// 3. Pengujian guards
assert.equal(
    hasSufficientContext([{ id: 1, score: 0.85 }]),
    true
);

assert.equal(
    hasSufficientContext([{ id: 2 }]),
    false
);

assert.equal(hasSufficientContext([]), false);

console.log('AI Guards: LULUS');

// 4. Pengujian citations
const citations = formatCitations([
    { id: 1, title: 'Sejarah Padang' },
    { title: 'Sumber tanpa ID' },
    { id: 2, title: 'Budaya Minangkabau' }
]);

assert.equal(citations.length, 2);
assert.equal(citations[0].id, 1);
assert.equal(citations[1].id, 2);

console.log('Citations: LULUS');

console.log('=== SEMUA PENGUJIAN BERHASIL ===');

assert.deepEqual(formatCitations(null), []);

assert.deepEqual(
    formatCitations([
        { id: 1, title: 'Sejarah Padang' },
        null,
        { title: 'Tanpa ID' }
    ]),
    [
        {
            index: 1,
            id: 1,
            title: 'Sejarah Padang',
            sourceUrl: null
        }
    ]
);

console.log('Citations tambahan: LULUS');