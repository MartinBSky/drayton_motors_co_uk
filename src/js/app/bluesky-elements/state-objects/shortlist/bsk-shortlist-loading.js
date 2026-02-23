export const bskShortlistLoading = {
    loading: true,
    init(el) {
        // listen for event emitted from shortlist ajax when fetch is complete and before items added to dom
        document.addEventListener("shortlistLoaded", e => this.loading = false)
    },
    $template: /*html*/ `
    <div v-if="loading" class="w-100 flex-c m-5 p-5" @vue:mounted="init($el)" style="min-height : 50vh;">
        <div class="spinner-border text-secondary" style="width: 5rem; height: 5rem" role="status">
            <span class="visually-hidden">Loading...</span>
        </div>
    </div>
    `,
}