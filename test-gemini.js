
import { aiClient } from './src/ai/client.js';

async function main() {
    console.log('Menguji koneksi Gemini...');

    const result = await aiClient.generate({
        system: 'Jawab dengan singkat.',
        prompt: 'Sebutkan tiga contoh budaya Minangkabau.'
    });

    console.log('\nRespons Gemini:');
    console.log(result.text);
    console.log('\nMetadata:');
    console.log(result.meta);
}

main().catch((error) => {
    console.error('Pengujian gagal:', error.message);
    process.exitCode = 1;
});
