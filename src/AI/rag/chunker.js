/**
 * Memotong teks menjadi beberapa chunk dengan overlap.
 * Mengutamakan batas kata agar kata tidak terpotong.
 */
export function chunkText(text, { chunkSize = 800, overlap = 120 } = {}) {
  if (typeof text !== "string") {
    throw new TypeError("Teks harus berupa string.");
  }

  if (!Number.isInteger(chunkSize) || chunkSize <= 0) {
    throw new RangeError("chunkSize harus berupa bilangan bulat positif.");
  }

  if (!Number.isInteger(overlap) || overlap < 0 || overlap >= chunkSize) {
    throw new RangeError(
      "overlap harus minimal 0 dan lebih kecil dari chunkSize.",
    );
  }

  const cleaned = text.trim();

  if (!cleaned) return [];

  const chunks = [];
  let start = 0;

  while (start < cleaned.length) {
    let end = Math.min(start + chunkSize, cleaned.length);

    // Jika belum mencapai akhir teks dan potongan berakhir
    // di tengah kata, cari batas kata berikutnya.
    if (end < cleaned.length && !/\s/.test(cleaned[end - 1])) {
      let nextSpace = cleaned.indexOf(" ", end);

      if (nextSpace === -1) {
        nextSpace = cleaned.indexOf("\n", end);
      }

      end = nextSpace === -1 ? cleaned.length : nextSpace + 1;
    }

    chunks.push(cleaned.slice(start, end));

    if (end >= cleaned.length) break;

    start = Math.max(start + 1, end - overlap);
  }

  return chunks;
}
