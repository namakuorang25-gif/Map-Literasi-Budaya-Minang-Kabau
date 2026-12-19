import { aiService } from "../services/aiService.js";
import { validateChatBody, validateSummaryBody } from "../validators/index.js";
import { sendSuccess } from "../utils/response.js";

export async function handleSummary(req, res, next) {
  try {
    const body = validateSummaryBody(req.body);
    const data = await aiService.generateSummary(body);
    return sendSuccess(res, data, "Ringkasan berhasil dibuat");
  } catch (error) {
    return next(error);
  }
}

export async function handleChat(req, res, next) {
  try {
    const body = validateChatBody(req.body);
    const data = await aiService.askQuestion(body);
    return sendSuccess(res, data, "Jawaban berhasil dibuat");
  } catch (error) {
    return next(error);
  }
}
