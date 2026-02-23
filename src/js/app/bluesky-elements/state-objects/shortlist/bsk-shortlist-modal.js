
export const bskShortlistModal = {
    modalMessage : 'Great news! This vehicle has been added  to your shortlist.',
    ctaOneMessage : 'View shortlist',
    ctaTwoMessage : 'Continue browsing',
    ctaOneLinkUrl : '/shortlist/',
    ctaTwoLinkUrl : '#',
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
                        <span slot="modal-body">
                            <h5>{{modalMessage}}</h5>
                            <a class="btn btn-primary" :href="ctaOneLinkUrl">{{ctaOneMessage}}</a>
                            <a class="btn btn-secondary" :href="ctaTwoLinkUrl" data-bs-dismiss="modal">{{ctaTwoMessage}}</a>
                        </span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    `,
};

