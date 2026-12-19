<script>
  import { onMount } from "svelte";

  let { region = null, onProgress = () => {} } = $props();

  let sessionId = $state(null);
  let questions = $state([]);
  let answers = $state([]);
  let questionIndex = $state(0);
  let selectedAnswer = $state("");
  let feedback = $state(null);
  let finalResult = $state(null);
  let progress = $state(0);
  let loading = $state(false);
  let submitting = $state(false);
  let errorMessage = $state("");
  let requestGeneration = 0;

  let currentQuestion = $derived(questions[questionIndex] ?? null);

  async function requestJson(url, payload) {
    const response = await fetch(url, {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify(payload),
    });
    const result = await response.json();
    if (!response.ok) {
      throw new Error(result?.error?.message ?? "Permintaan kuis gagal.");
    }
    return result;
  }

  async function startQuiz() {
    const generation = ++requestGeneration;
    loading = true;
    errorMessage = "";
    sessionId = null;
    questions = [];
    answers = [];
    questionIndex = 0;
    selectedAnswer = "";
    feedback = null;
    finalResult = null;
    progress = 0;

    try {
      const quiz = await requestJson("/api/ai/kuis", {
        regionSlug: region.slug,
      });
      if (generation !== requestGeneration) return;
      sessionId = quiz.sessionId;
      questions = quiz.questions;
    } catch (error) {
      if (generation === requestGeneration) {
        errorMessage =
          error instanceof Error ? error.message : "Kuis gagal dimuat.";
      }
    } finally {
      if (generation === requestGeneration) loading = false;
    }
  }

  function optionValue(option) {
    const value = typeof option === "string" ? option : option?.value;
    const match =
      typeof value === "string" ? value.match(/^\s*([A-Z])(?:[.)])/) : null;
    return match?.[1] ?? value ?? "";
  }

  function optionLabel(option) {
    const value =
      typeof option === "string"
        ? option
        : (option?.label ?? option?.value ?? "");
    return typeof value === "string"
      ? value.replace(/^\s*[A-Z](?:[.)])\s*/, "")
      : value;
  }

  async function checkAnswer() {
    if (!currentQuestion || !selectedAnswer || submitting) return;

    submitting = true;
    errorMessage = "";
    const updatedAnswers = [
      ...answers,
      { questionId: currentQuestion.id, answer: selectedAnswer },
    ];

    try {
      const result = await requestJson("/api/kuis/jawab", {
        sessionId,
        answers: updatedAnswers,
      });
      answers = updatedAnswers;
      progress = result.progress;
      feedback = {
        correct: result.latestCorrect,
        explanation: result.latestExplanation,
      };
      onProgress({
        regionSlug: region.slug,
        progress: result.progress,
        stamp: result.stamp,
      });
      if (result.complete) finalResult = result;
    } catch (error) {
      errorMessage =
        error instanceof Error ? error.message : "Jawaban gagal diperiksa.";
    } finally {
      submitting = false;
    }
  }

  function nextQuestion() {
    questionIndex += 1;
    selectedAnswer = "";
    feedback = null;
    errorMessage = "";
  }

  onMount(() => {
    if (region) void startQuiz();
    return () => {
      requestGeneration += 1;
    };
  });
</script>

<section
  class="rounded-xl border border-stone-200 bg-white p-5 sm:p-6"
  aria-live="polite"
>
  {#if !region}
    <p class="text-sm text-stone-600">
      Pilih kabupaten atau kota di atas untuk mulai kuis.
    </p>
  {:else}
    <header class="mb-4 flex flex-wrap items-start justify-between gap-3">
      <div>
        <h2 class="font-semibold text-stone-900">Kuis: {region.name}</h2>
        <p class="mt-1 text-sm text-stone-600">
          Progres logo mengikuti jumlah jawaban benar.
        </p>
      </div>
      <span
        class="rounded-full bg-amber-50 px-3 py-1 text-sm font-semibold tabular-nums text-amber-900"
      >
        {Math.round(progress)}%
      </span>
    </header>

    <div class="mb-5 h-2 overflow-hidden rounded-full bg-stone-100">
      <div
        class="h-full rounded-full bg-amber-700 transition-[width] duration-300"
        style:width={`${progress}%`}
      ></div>
    </div>

    {#if loading}
      <p class="text-sm text-stone-600">Menyiapkan kuis...</p>
    {:else if errorMessage && !questions.length}
      <div
        class="flex flex-wrap items-center justify-between gap-3"
        role="alert"
      >
        <p class="text-sm text-red-700">{errorMessage}</p>
        <button
          type="button"
          class="rounded-full border border-stone-300 px-4 py-2 text-sm font-medium text-stone-800 hover:bg-stone-50 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-700"
          onclick={startQuiz}
        >
          Coba lagi
        </button>
      </div>
    {:else if currentQuestion}
      <p class="mb-3 text-xs font-medium text-stone-500">
        Soal {questionIndex + 1} dari {questions.length}
      </p>
      <h3 class="mb-4 font-medium text-stone-900">{currentQuestion.prompt}</h3>

      <fieldset disabled={Boolean(feedback) || submitting} class="space-y-2">
        <legend class="sr-only">Pilih jawaban</legend>
        {#each currentQuestion.options as option (optionValue(option))}
          <label
            class={`flex cursor-pointer items-start gap-3 rounded-xl border p-3 text-sm transition ${
              selectedAnswer === optionValue(option)
                ? "border-amber-700 bg-amber-50 text-amber-950"
                : "border-stone-200 text-stone-700 hover:border-amber-400 hover:bg-amber-50/50"
            }`}
          >
            <input
              type="radio"
              name={`quiz-${sessionId}-${questionIndex}`}
              value={optionValue(option)}
              bind:group={selectedAnswer}
              class="mt-0.5 accent-amber-700"
            />
            <span>{optionLabel(option)}</span>
          </label>
        {/each}
      </fieldset>

      {#if feedback}
        <div
          class={`mt-4 rounded-lg p-3 text-sm ${
            feedback.correct
              ? "bg-emerald-50 text-emerald-800"
              : "bg-amber-50 text-amber-900"
          }`}
          role="status"
        >
          <p class="font-semibold">
            {feedback.correct ? "Jawaban benar." : "Jawaban belum tepat."}
          </p>
          {#if feedback.explanation}
            <p class="mt-1">{feedback.explanation}</p>
          {/if}
        </div>
      {/if}

      {#if errorMessage}
        <p class="mt-3 text-sm text-red-700" role="alert">{errorMessage}</p>
      {/if}

      <div class="mt-5 flex flex-wrap items-center justify-between gap-3">
        {#if feedback?.correct === false}
          <p class="text-sm text-stone-600">
            Logo bertambah jelas saat jawaban benar.
          </p>
        {:else}
          <span></span>
        {/if}

        {#if feedback && finalResult}
          <div class="flex flex-wrap items-center gap-3">
            <p class="text-sm font-medium text-stone-700">
              {#if finalResult.passed}
                Stempel berhasil didapat.
              {:else}
                Skor akhir {finalResult.score}%. Coba lagi untuk mendapat
                stempel.
              {/if}
            </p>
            <button
              type="button"
              class="rounded-full border border-stone-300 px-4 py-2 text-sm font-medium text-stone-800 hover:bg-stone-50 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-700"
              onclick={startQuiz}
            >
              Ulangi kuis
            </button>
          </div>
        {:else if feedback}
          <button
            type="button"
            class="rounded-full bg-amber-800 px-4 py-2 text-sm font-semibold text-white hover:bg-amber-900 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-700"
            onclick={nextQuestion}
          >
            Soal berikutnya
          </button>
        {:else}
          <button
            type="button"
            class="rounded-full bg-amber-800 px-4 py-2 text-sm font-semibold text-white transition hover:bg-amber-900 disabled:cursor-not-allowed disabled:opacity-50 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-amber-700"
            disabled={!selectedAnswer || submitting}
            onclick={checkAnswer}
          >
            {submitting ? "Memeriksa..." : "Periksa jawaban"}
          </button>
        {/if}
      </div>
    {/if}
  {/if}
</section>
