import { appConfig } from "../../configurate/app.js";
import { visitorsRepo } from "../../database/repositories/visitors.js";

export async function ensureVisitor(cookies) {
  const cookieName = appConfig.visitorCookieName;
  let visitorId = cookies.get(cookieName);

  if (!visitorId) {
    visitorId = crypto.randomUUID();
    cookies.set(cookieName, visitorId, {
      path: "/",
      httpOnly: true,
      sameSite: "lax",
      maxAge: 60 * 60 * 24 * 365,
    });
  }

  await visitorsRepo.upsert(visitorId);
  return visitorId;
}
