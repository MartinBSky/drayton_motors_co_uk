
export const bskShortlistConfirm = {
    confirmationMessage : 'Are you sure you want to remove this vehicle from your shortlist?',
    $template: /*html*/ `
    <div>
        <h5 class="confirmation-message">{{confirmationMessage}}</h5>
        <button @click.prevent="store.sl.removalConfirmation(true)" class="btn btn-primary btn-sm">Yes</button>
        <button @click.prevent="store.sl.removalConfirmation(false)" class="btn btn-secondary btn-sm">No</button>
    </div>
    `,
};

