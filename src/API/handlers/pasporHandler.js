import { errorResponse } from "../errors.js";
import { passportService } from "../services/passportService.js";

export async function handleGetPaspor(locals) {
  try {
    const data = await passportService.getPassport(locals.visitorId);
    return Response.json(data);
  } catch (err) {
    return errorResponse(err);
  }
}
