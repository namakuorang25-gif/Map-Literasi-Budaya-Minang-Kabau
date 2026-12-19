const logoModules = import.meta.glob("#lib/assets/logo/*", {
  eager: true,
  query: "?url",
  import: "default",
});

const fileBySlug = {
  agam: "LogoKabupatenAgam.png",
  dharmasraya: "LogoKabupatenDharmasraya.png",
  "kepulauan-mentawai": "LogoKabupatenKepulauanMentawai.jpg",
  "lima-puluh-kota": "LogoKabupaten50Kota.png",
  "padang-pariaman": "LogoKabupatenPadangPariaman.png",
  pasaman: "LogoKabupatenPasaman.png",
  "pasaman-barat": "LogoKabupatenPasamanBarat.jpg",
  "pesisir-selatan": "LogoKabupatenPesisirSelatan.png",
  sijunjung: "LogoKabupatenSijunjung.webp",
  solok: "LogoKabupatenSolok.png",
  "solok-selatan": "LogoKabupatenSolokSelatan.jpg",
  "tanah-datar": "LogoKabupatenTanahDatar.png",
  bukittinggi: "LogoKotaBukitTinggi.png",
  padang: "LogoKotaPadang.png",
  "padang-panjang": "LogoKotaPadangPanjang.png",
  pariaman: "LogoKotaPariaman.png",
  payakumbuh: "LogoKotaPayakumbuh.jpg",
  sawahlunto: "LogoKotaSawahlunto.png",
  "kota-solok": "LogoKotaSolok.png",
};

const logoByFilename = new Map(
  Object.entries(logoModules).map(([path, url]) => [
    path.split("/").at(-1),
    url,
  ]),
);

export function getRegionLogo(slug) {
  const filename = fileBySlug[slug];
  return filename ? (logoByFilename.get(filename) ?? null) : null;
}
