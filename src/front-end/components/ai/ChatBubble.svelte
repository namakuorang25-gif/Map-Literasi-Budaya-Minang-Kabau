<script>
    import { marked } from 'marked';
    import DOMPurify from 'isomorphic-dompurify';

    let { role = 'assistant', text = '' } = $props();

    marked.setOptions({
        breaks: true,
        gfm: true
    });

    let formattedText = $derived(
        DOMPurify.sanitize(marked.parse(text || ''))
    );
</script>

<div
    class={role === 'user'
        ? 'ml-auto max-w-md rounded-xl bg-amber-700 px-3 py-2 text-sm text-white'
        : 'mr-auto w-full max-w-2xl rounded-xl bg-stone-100 px-4 py-3 text-sm text-stone-800'}
>
    {#if role === 'user'}
        <p class="whitespace-pre-wrap break-words">{text}</p>
    {:else}
        <div class="markdown-content">
            {@html formattedText}
        </div>
    {/if}
</div>

<style>
    .markdown-content {
        line-height: 1.75;
        overflow-wrap: anywhere;
    }

    .markdown-content :global(p) {
        margin-bottom: 0.75rem;
    }

    .markdown-content :global(p:last-child) {
        margin-bottom: 0;
    }

    .markdown-content :global(strong) {
        font-weight: 700;
        color: #292524;
    }

    .markdown-content :global(em) {
        font-style: italic;
    }

    .markdown-content :global(h1),
    .markdown-content :global(h2),
    .markdown-content :global(h3) {
        font-weight: 700;
        color: #3d0c08;
        margin: 1rem 0 0.5rem;
    }

    .markdown-content :global(ul),
    .markdown-content :global(ol) {
        padding-left: 1.5rem;
        margin: 0.5rem 0 0.75rem;
    }

    .markdown-content :global(ul) {
        list-style-type: disc;
    }

    .markdown-content :global(ol) {
        list-style-type: decimal;
    }

    .markdown-content :global(li) {
        margin-bottom: 0.25rem;
    }

    .markdown-content :global(blockquote) {
        border-left: 3px solid #a8a29e;
        padding-left: 0.75rem;
        margin: 0.75rem 0;
        color: #57534e;
    }

    .markdown-content :global(code) {
        background: #e7e5e4;
        padding: 2px 5px;
        border-radius: 4px;
        font-size: 0.9em;
    }

    .markdown-content :global(pre) {
        background: #292524;
        color: #fafaf9;
        padding: 0.75rem;
        border-radius: 8px;
        overflow-x: auto;
        margin: 0.75rem 0;
    }

    .markdown-content :global(pre code) {
        background: transparent;
        padding: 0;
        color: inherit;
    }

    .markdown-content :global(table) {
        width: 100%;
        border-collapse: collapse;
        margin: 0.75rem 0;
    }

    .markdown-content :global(th),
    .markdown-content :global(td) {
        border: 1px solid #d6d3d1;
        padding: 0.5rem;
        text-align: left;
    }

    .markdown-content :global(th) {
        background: #e7e5e4;
        font-weight: 700;
    }

    .markdown-content :global(a) {
        color: #92400e;
        text-decoration: underline;
    }
</style>
