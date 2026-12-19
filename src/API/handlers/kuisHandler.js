import { errorResponse } from "../errors.js";
import { quizService } from "../services/quizService.js";
import {
  validateQuizAnswerBody,
  validateQuizBody,
} from "../validators/index.js";

export async function handleBuatKuis(request, locals) {
  try {
    const input = validateQuizBody(await request.json());
    const data = await quizService.createQuiz(locals.visitorId, input);
    return Response.json(data);
  } catch (err) {
    return errorResponse(err);
  }
}

export async function handleJawabKuis(request, locals) {
  try {
    const input = validateQuizAnswerBody(await request.json());
    const data = await quizService.submitAnswers(locals.visitorId, input);
    return Response.json(data);
  } catch (err) {
    return errorResponse(err);
  }
}
