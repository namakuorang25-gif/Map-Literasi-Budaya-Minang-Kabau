import { errorResponse } from "../errors.js";
import { regionService } from "../services/regionService.js";

export async function handleSearch(url) {
  try {
    const query = url.searchParams.get("q") ?? "";
    const data = await regionService.search(query);
    return Response.json(data);
  } catch (err) {
    return errorResponse(err);
  }
}
