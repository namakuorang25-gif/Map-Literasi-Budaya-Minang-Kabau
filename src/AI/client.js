import { GoogleGenAI } from "@google/genai";
import { aiConfig } from "../configurate/ai.js";

let clientInstance;

function getClient() {
  if (aiConfig.provider !== "gemini") {
    throw new Error("AI_PROVIDER harus diatur menjadi gemini.");
  }

  if (typeof aiConfig.apiKey !== "string" || !aiConfig.apiKey.trim()) {
    throw new Error("AI_API_KEY belum diisi di file .env.");
  }

  if (typeof aiConfig.model !== "string" || !aiConfig.model.trim()) {
    throw new Error("AI_MODEL belum dikonfigurasi.");
  }

  if (!Number.isInteger(aiConfig.maxTokens) || aiConfig.maxTokens <= 0) {
    throw new Error("AI_MAX_TOKENS harus berupa bilangan bulat positif.");
  }

  if (!clientInstance) {
    clientInstance = new GoogleGenAI({
      apiKey: aiConfig.apiKey,
    });
  }

  return clientInstance;
}

function normalizeInput(input) {
  let system = "";
  let prompt;

  if (typeof input === "string") {
    prompt = input;
  } else if (
    input &&
    typeof input === "object" &&
    !Array.isArray(input) &&
    typeof input.prompt === "string"
  ) {
    prompt = input.prompt;
    system = input.system ?? "";
  } else {
    throw new TypeError(
      "Input AI harus berupa string atau objek { system, prompt }.",
    );
  }

  if (typeof prompt !== "string" || !prompt.trim()) {
    throw new TypeError("Prompt AI tidak boleh kosong.");
  }

  if (typeof system !== "string") {
    throw new TypeError("System instruction harus berupa string.");
  }

  return {
    system: system.trim(),
    prompt: prompt.trim(),
  };
}

function getConfig(system) {
  return {
    maxOutputTokens: aiConfig.maxTokens,
    ...(system ? { systemInstruction: system } : {}),
  };
}

export const aiClient = {
  async generate(input) {
    const { system, prompt } = normalizeInput(input);
    const client = getClient();

    const response = await client.models.generateContent({
      model: aiConfig.model,
      contents: prompt,
      config: getConfig(system),
    });

    return {
      text: response.text ?? "",
      meta: {
        model: aiConfig.model,
        provider: aiConfig.provider,
      },
    };
  },

  async *stream(input) {
    const { system, prompt } = normalizeInput(input);
    const client = getClient();

    const response = await client.models.generateContentStream({
      model: aiConfig.model,
      contents: prompt,
      config: getConfig(system),
    });

    for await (const chunk of response) {
      if (chunk.text) {
        yield chunk.text;
      }
    }
  },
};
