import assert from 'node:assert/strict';
import {
    hasSufficientContext,
    filterValidCitations
} from './src/AI/guards.js';

console.log('=== TEST AI GUARDS ===');

assert.equal(
    hasSufficientContext([{ id: 1, score: 0.85 }], 0.72),
    true
);

assert.equal(
    hasSufficientContext([{ id: 2, score: 0.50 }], 0.72),
    false
);

assert.equal(
    hasSufficientContext([{ id: 3 }], 0.72),
    false
);

assert.equal(
    hasSufficientContext([], 0.72),
    false
);

const valid = filterValidCitations(
    [{ id: 1 }, { id: 2 }, { id: 99 }],
    [{ id: 1 }, { id: 2 }]
);

assert.deepEqual(valid, [{ id: 1 }, { id: 2 }]);

console.log('AI Guards: SEMUA LULUS');