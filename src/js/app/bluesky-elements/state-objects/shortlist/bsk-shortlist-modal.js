
export const bskShortlistModal = {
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
        <div class="modal fade" id="shortlistModal" tabindex="-1" aria-labelledby="shortlistModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-body">
                        <slot name="modal-body"></slot>
                    </div>
                </div>
            </div>
        </div>
    </div>
    `,
};

