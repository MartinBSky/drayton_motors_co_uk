
export const bskShortlistConfirm = {
    confirmationMessage : 'Are you sure you want to remove this vehicle from your shortlist?',
    removeButtonText : 'Remove',
    cancelButtonText : 'Cancel',
    $template: /*html*/ `
    <div>
        <style>
            bsk-shortlist-modal .modal-body {
                padding: 1.5rem;
            }

            bsk-shortlist-modal .modal-message {
                margin-bottom: 1rem;
            }
        </style>
        <div class="modal fade" id="shortlistModalConfirm" tabindex="-1" aria-labelledby="shortlistModalConfirmLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-body">
                        <span slot="modal-body">
                        <h5 class="confirmation-message">{{confirmationMessage}}</h5>
                        <button @click.prevent="store.sl.removalConfirmation(true)" class="btn btn-primary">Remove</button>
                        <button @click.prevent="store.sl.removalConfirmation(false)" class="btn btn-secondary">Cancel</button>
                        </span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    `,
};

