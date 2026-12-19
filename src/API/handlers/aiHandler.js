import { errorResponse } from "../errors.js";
import { chatService } from "../services/chatService.js";
import { routeService } from "../services/routeService.js";
import { summaryService } from "../services/summaryService.js";
import {
  validateChatBody,
  validateRouteBody,
  validateSummaryBody,
} from "../validators/index.js";

export async function handleRingkasan(request) {
  try {
    const input = validateSummaryBody(await request.json());
    const data = await summaryService.getSummary(input);
    return Response.json(data);
  } catch (err) {
    return errorResponse(err);
  }
}

export async function handleTanya(request) {
  try {
    const input = validateChatBody(await request.json());
    const stream = chatService.streamAnswer(input);
    return new Response(stream, {
      headers: {
        "Content-Type": "text/event-stream; charset=utf-8",
        "Cache-Control": "no-cache, no-transform",
        Connection: "keep-alive",
      },
    });
  } catch (err) {
    return errorResponse(err);
  }
}

export async function handleRute(request, locals) {
  try {
    const input = validateRouteBody(await request.json());
    const data = await routeService.planRoute(locals.visitorId, input);
    return Response.json(data);
  } catch (err) {
    return errorResponse(err);
  }
}
