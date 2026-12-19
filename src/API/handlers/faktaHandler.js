import { factsRepo } from "../../database/repositories/facts.js";
import { errorResponse } from "../errors.js";

export async function handleGetFakta() {
  try {
    const fact = await factsRepo.getRandom();
    return Response.json(fact);
  } catch (err) {
    return errorResponse(err);
  }
}
