import { runAnswerPipeline } from "../../AI/pipelines/answer.js";

export const chatService = {
  streamAnswer({ question, regionSlug }) {
    const encoder = new TextEncoder();
    return new ReadableStream({
      async start(controller) {
        try {
          for await (const event of runAnswerPipeline({
            question,
            regionSlug,
          })) {
            controller.enqueue(
              encoder.encode(
                `event: ${event.type}\ndata: ${JSON.stringify(event.data)}\n\n`,
              ),
            );
          }
          controller.enqueue(encoder.encode("event: done\ndata: {}\n\n"));
        } catch (err) {
          controller.enqueue(
            encoder.encode(
              `event: error\ndata: ${JSON.stringify({ message: err.message })}\n\n`,
            ),
          );
        } finally {
          controller.close();
        }
      },
    });
  },
};
