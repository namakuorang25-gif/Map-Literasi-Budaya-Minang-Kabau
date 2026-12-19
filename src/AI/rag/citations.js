/**
 * Mengubah metadata chunk menjadi daftar sitasi.
 */
export function formatCitations(chunks = []) {
  if (!Array.isArray(chunks)) {
    return [];
  }

  return chunks
    .filter((chunk) => chunk && chunk.id != null)
    .map((chunk, index) => ({
      index: index + 1,
      id: chunk.id,
      title:
        typeof chunk.title === "string" ? chunk.title : "Sumber tanpa judul",
      sourceUrl: chunk.source_url ?? chunk.sourceUrl ?? null,
    }));
}
