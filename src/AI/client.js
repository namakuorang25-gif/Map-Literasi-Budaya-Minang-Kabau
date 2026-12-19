import { GoogleGenAI } from '@google/genai';
import { aiConfig } from '../configurate/ai.js';

function getClient() {
    if (aiConfig.provider !== 'gemini') {
        throw new Error('AI_PROVIDER harus diatur menjadi gemini.');
    }

    if (!aiConfig.apiKey) {
        throw new Error('AI_API_KEY belum diisi di file .env.');
    }

    return new GoogleGenAI({
        apiKey: aiConfig.apiKey
    });
}

function normalizeInput(input) {
    if (typeof input === 'string') {
        return {
            system: '',
            prompt: input
        };
    }

    if (!input || typeof input.prompt !== 'string') {
        throw new Error('Prompt AI harus berupa string atau objek { system, prompt }.');
    }

    return {
        system: input.system ?? '',
        prompt: input.prompt
    };
}

function getConfig(system) {
    return {
        maxOutputTokens: aiConfig.maxTokens,
        ...(system ? { systemInstruction: system } : {})
    };
}

export const aiClient = {
    config: aiConfig,

    async generate(input) {
        const { system, prompt } = normalizeInput(input);
        const client = getClient();

        const response = await client.models.generateContent({
            model: aiConfig.model,
            contents: prompt,
            config: getConfig(system)
        });

        return {
            text: response.text ?? '',
            meta: {
                model: aiConfig.model,
                provider: aiConfig.provider
            }
        };
    },

    async *stream(input) {
        const { system, prompt } = normalizeInput(input);
        const client = getClient();

        const response = await client.models.generateContentStream({
            model: aiConfig.model,
            contents: prompt,
            config: getConfig(system)
        });

        for await (const chunk of response) {
            if (chunk.text) {
                yield chunk.text;
            }
        }
    }
};
