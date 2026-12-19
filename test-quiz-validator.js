import assert from "node:assert/strict";
import { validateQuizAnswerBody } from "./src/API/validators/index.js";

console.log("=== TEST QUIZ VALIDATOR ===");

// 1. Jawaban valid
const valid = validateQuizAnswerBody({
  sessionId: "session-123",
  answers: [
    { questionId: "agam-1", answer: "A" },
    { questionId: "agam-2", answer: "C" },
  ],
});

assert.equal(valid.sessionId, "session-123");
assert.equal(valid.answers.length, 2);
assert.equal(valid.answers[0].answer, "A");
console.log("Jawaban valid: LULUS");

// 2. Session ID kosong
assert.throws(() =>
  validateQuizAnswerBody({
    sessionId: "",
    answers: [{ questionId: "agam-1", answer: "A" }],
  }),
);
console.log("Session ID kosong: LULUS");

// 3. Pilihan jawaban di luar rentang
assert.throws(() =>
  validateQuizAnswerBody({
    sessionId: "session-123",
    answers: [{ questionId: "agam-1", answer: "E" }],
  }),
);
console.log("Pilihan tidak valid: LULUS");

// 4. Question ID duplikat
assert.throws(() =>
  validateQuizAnswerBody({
    sessionId: "session-123",
    answers: [
      { questionId: "agam-1", answer: "A" },
      { questionId: "agam-1", answer: "C" },
    ],
  }),
);
console.log("Question ID duplikat: LULUS");

console.log("=== SEMUA TEST BERHASIL ===");
