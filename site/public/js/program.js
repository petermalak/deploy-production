(function () {
    'use strict';

    document.addEventListener('click', function (event) {
        var opener = event.target.closest('[data-program-modal-open]');
        var closer = event.target.closest('[data-program-modal-close]');

        if (opener) {
            var modal = document.getElementById(opener.getAttribute('data-program-modal-open'));
            if (modal) {
                modal.hidden = false;
                modal.querySelector('button, input, a')?.focus();
            }
        }

        if (closer) {
            closer.closest('.program-modal').hidden = true;
        }

        if (event.target.classList && event.target.classList.contains('program-modal')) {
            event.target.hidden = true;
        }
    });

    document.addEventListener('keydown', function (event) {
        if (event.key === 'Escape') {
            document.querySelectorAll('.program-modal:not([hidden])').forEach(function (modal) {
                modal.hidden = true;
            });
        }
    });
}());
