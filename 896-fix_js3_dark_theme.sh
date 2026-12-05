#!/bin/bash
# Add dark-theme overrides to the JS3 stylesheet.
# This stylesheet is adopted into the #js3ContentBox Shadow DOM.

WWW="${FILESYSTEM_MOD_DIR}/usr/www/all"
CSS="${WWW}/js3/css/js3-main.css"
BEGIN_MARKER="/* BEGIN FREETZ-NG JS3 DARK THEME */"
END_MARKER="/* END FREETZ-NG JS3 DARK THEME */"

if [ ! -f "$CSS" ]; then
    echo "ERROR: JS3 stylesheet not found: $CSS" >&2
    return 1 2>/dev/null || exit 1
fi

if grep -Fq "$BEGIN_MARKER" "$CSS"; then
    if grep -Fq "$END_MARKER" "$CSS"; then
        echo "JS3 dark theme: already patched."
        return 0 2>/dev/null || exit 0
    fi
    echo "ERROR: incomplete JS3 dark-theme patch detected." >&2
    return 1 2>/dev/null || exit 1
fi

if grep -Fq "$END_MARKER" "$CSS"; then
    echo "ERROR: end marker exists without begin marker." >&2
    return 1 2>/dev/null || exit 1
fi

cat >> "$CSS" <<'CSS'

/* BEGIN FREETZ-NG JS3 DARK THEME */

/* FRITZ!Box dark theme patch for the JS3 shadow root.
   AVM blue and semantic status colours are preserved where possible. */

:host {
    color-scheme: dark;

    --charcoal-gray-100: #e2e8ef;
    --charcoal-gray-73: rgba(226, 232, 239, .73);
    --charcoal-gray-60: rgba(226, 232, 239, .60);
    --charcoal-gray-45: rgba(226, 232, 239, .45);
    --charcoal-gray-30: rgba(226, 232, 239, .30);
    --charcoal-gray-20: rgba(226, 232, 239, .20);
    --charcoal-gray-16: rgba(226, 232, 239, .16);
    --charcoal-gray-14: rgba(226, 232, 239, .14);
    --charcoal-gray-12: rgba(226, 232, 239, .12);
    --charcoal-gray-11: rgba(226, 232, 239, .11);
    --charcoal-gray-8: rgba(226, 232, 239, .08);
    --charcoal-gray-6: rgba(226, 232, 239, .06);
    --charcoal-gray-5: rgba(226, 232, 239, .05);
    --charcoal-gray-3: rgba(226, 232, 239, .03);

    --charcoal-gray-tints-73-tint: #68737d;
    --charcoal-gray-tints-45-tint: #56616b;
    --charcoal-gray-tints-30-tint: #46515c;
    --charcoal-gray-tints-20-tint: #394550;
    --charcoal-gray-tints-8-tint: #2f3c48;
    --charcoal-gray-tints-5-tint: #293642;
    --charcoal-gray-tints-3-tint: #242f3a;

    --white-100: #202a35;
    --white-95: rgba(32, 42, 53, .95);
    --white-90: rgba(32, 42, 53, .90);
    --white-80: rgba(32, 42, 53, .80);
    --white-60: rgba(32, 42, 53, .60);
    --white-40: rgba(226, 232, 239, .40);
    --white-20: rgba(226, 232, 239, .20);
    --white-10: rgba(226, 232, 239, .10);

    --white-shades-73-shade: #aab6c2;
    --white-shades-45-shade: #667482;
    --white-shades-30-shade: #526170;
    --white-shades-20-shade: #465564;
    --white-shades-16-shade: #3d4c5a;
    --white-shades-10-shade: #34424f;
    --white-shades-8-shade: #2f3d4a;
    --white-shades-5-shade: #293642;
    --white-shades-3-shade: #242f3a;

    --rice-gray-100: #202a35;
    --color-html-background: #202a35;
    --color-text: #e2e8ef;
    --color-text-bright: #ffffff;

    /* Keep AVM blue and blue-dark base tokens unchanged. */
    --blue-tints-10-tint: #1d3347;
    --blue-tints-20-tint: #234059;
    --blue-tints-30-tint: #2a4d6b;
    --blue-tints-40-tint: #31597c;
    --blue-dark-tints-10-tint: #1f3040;
    --blue-dark-tints-20-tint: #27405a;
    --blue-dark-tints-80-tint: #6fb1ee;

    --green-tints-10-tint: #1f3326;
    --green-tints-20-tint: #26402d;
    --green-tints-30-tint: #2d4d35;
    --green-tints-40-tint: #365c3f;

    --red-tints-10-tint: #3b2329;
    --red-tints-20-tint: #4a2b32;

    --sunflower-yellow-tints-10-tint: #39331f;
    --sunflower-yellow-tints-30-tint: #4c4423;
    --mustard-yellow-tints-5-tint: #2f2b1f;
    --mustard-yellow-tints-10-tint: #39331f;
    --mustard-yellow-tints-30-tint: #4d4222;
    --mustard-yellow-tints-45-tint: #61522a;

    --white-darkmode-only-3: rgba(226, 232, 239, .03);
    --white-darkmode-only-5: rgba(226, 232, 239, .05);
    --white-darkmode-only-8: rgba(226, 232, 239, .08);
    --white-darkmode-only-30: rgba(226, 232, 239, .30);
    --white-darkmode-only-45: rgba(226, 232, 239, .45);
    --white-darkmode-only-73: rgba(226, 232, 239, .73);

    --color-link: #55b8f2;
    --color-link-hover: #8acfff;

    --dark-gray-shadows-only-35: rgba(0, 0, 0, .45);
    --dark-gray-shadows-only-45: rgba(0, 0, 0, .55);
}

/* JS3 main stylesheet overrides */

:host a {
    color: #5fb4f0;
}

:host .home-list__header-box,
:host .topology__master-middle-container,
:host .wctbl caption {
    color: #fff;
}

:host .form-field.form-field--error,
:host .form-field.form-field--error .form-field {
    --form-field-color: #ff6b6b;
}

:host .form-field__error,
:host .usb-overview-status-led__subtitle {
    color: #ff6b6b;
}

:host .online-monitor-tooltip {
    background-color: #202b35;
    border: 1px solid #435464;
}

:host .online-monitor-tooltip__title {
    color: rgba(227, 232, 236, 0.73);
}

:host .text-block__container.text-block__container--success {
    color: #a5dc72;
}

:host .js3-accordion-item__header {
    color: #5fb4f0;
}

:host .js3-accordion-item__header:focus {
    border: 1px solid #364451;
}

:host .js3-button {
    --button-text-color: #5fb4f0;
}

:host .js3-button.js3-button--back,
:host .js3-button.js3-button--primary,
:host .js3-button.js3-button--critical.js3-button--primary {
    --button-text-color: #fff;
}

:host .js3-button.js3-button--tertiary {
    --button-text-color: #5fb4f0;
}

:host .js3-button.js3-button--tertiary.js3-button--hovered,
:host .js3-button.js3-button--tertiary.js3-button--pressed {
    --button-text-color: #8cc6f7;
}

:host .js3-button-group__tab.js3-button-group__tab--active {
    color: #fff;
}

:host .js3-button-group__scroll-button,
:host .js3-tabs__scroll-button {
    color: #5fb4f0;
}

:host .js3-collapsable__link:hover {
    color: #73abde;
}

:host .js3-help-link {
    color: #5fb4f0;
}

:host .js3-hintbox.js3-hintbox--priority-high {
    --hint-font-color: #ff6b6b;
}

:host .js3-input-checkbox.js3-input-checkbox--error,
:host .js3-input-radio.js3-input-radio--error {
    --checkbox-text-color: #ff6b6b;
}

:host .js3-input-checkbox.js3-input-checkbox--checked,
:host .js3-input-radio.js3-input-radio--checked {
    --checkbox-icon-color: #fff;
}

:host .js3-input-checkbox.js3-input-checkbox--indeterminate {
    --checkbox-icon-color: #5fb4f0;
}

:host .js3-input-file__message.js3-input-file__message--error,
:host .js3-input__password-bar.js3-input__password-bar--state-invalid + .js3-input__message.js3-input__message--password {
    color: #ff6b6b;
}

:host .js3-input__select-option.js3-input__select-option--selected {
    --input-text-color: #fff;
}

:host .js3-tile.js3-tile--info {
    --tile-label-slot-color: #5fb4f0;
}

:host .js3-tile.js3-tile--info.js3-tile--focused,
:host .js3-tile.js3-tile--info.js3-tile--hovered,
:host .js3-tile.js3-tile--info.js3-tile--pressed,
:host .js3-tile.js3-tile--info.js3-tile--hovered {
    --tile-label-slot-color: #8cc6f7;
}

:host .js3-tile.js3-tile--icon.js3-tile--checked {
    --tile-label-slot-color: #5fb4f0;
}

:host .js3-topology-node__tooltip-container--visible {
    background-color: #202b35;
}

:host .js3-timer {
    --timer-text-color: #e2e8ef;
}

:host .js3-timer__state {
    --timer-state-color: #e2e8ef;
}

:host .js3-timer__state-input:checked + .js3-timer__state-label {
    --timer-state-color: #5fb4f0;
}

:host .js3-timer__state .js3-timer__state-example {
    stroke: #f0f2f5;
}

:host .js3-timer__tooltip {
    color: #fff;
}

:host .js3-timer__graph .js3-timer__cursor,
:host .js3-timer__graph .js3-timer__overlay {
    stroke: #e2e8ef;
}

:host .js3-icon-select,
:host .js3-icon-select-dialog__icon-container:hover,
:host .js3-icon-select-dialog__icon-container--active {
    --button-text-color: #5fb4f0;
}

/* Additional JS3 fixes */

:host .js3-button.js3-button--disabled,
:host .js3-button.js3-button--hovered.js3-button--disabled,
:host .js3-button.js3-button--pressed.js3-button--disabled {
    --button-text-color: rgba(226, 232, 239, .35);
    --button-bg-color: #2a3541;
}

:host .js3-button.js3-button--tertiary.js3-button--disabled,
:host .js3-button.js3-button--tertiary.js3-button--processing {
    --button-text-color: rgba(226, 232, 239, .35);
}

:host .js3-button.js3-button--tertiary.js3-button--pressed {
    --button-text-color: #a9d4ff;
}

:host .js3-input-switch:not(.js3-input-switch--checked) {
    --input-point-background-color: #dde4eb;
}

:host .js3-input-switch.js3-input-switch--disabled:not(.js3-input-switch--checked) {
    --input-point-background-color: #7b8794;
}

:host .js3-input-switch.js3-input-switch--checked {
    --input-point-background-color: var(--green-100);
}

:host .wctbl .wctbl__footer:after {
    background: linear-gradient(
        180deg,
        rgba(32, 42, 53, 0),
        rgba(32, 42, 53, .9) 10%
    );
}

:host .js3-input__small-label {
    background-image: linear-gradient(
        0deg,
        rgba(32, 42, 53, 0) 42%,
        #202a35 43%,
        #202a35 55%,
        rgba(32, 42, 53, 0) 56%
    );
}

:host .js3-time-scale__time-mark {
    background-color: #e2e8ef;
}

:host ::placeholder {
    color: #8c9aa8;
    opacity: 1;
}

:host option,
:host optgroup {
    background-color: #26323e;
    color: #e2e8ef;
}

:host input[type="range"],
:host input[type="checkbox"],
:host input[type="radio"],
:host progress,
:host meter {
    color-scheme: dark;
}

/* END FREETZ-NG JS3 DARK THEME */
CSS

if ! grep -Fq "$BEGIN_MARKER" "$CSS" || ! grep -Fq "$END_MARKER" "$CSS"; then
    echo "ERROR: JS3 dark-theme patch verification failed." >&2
    return 1 2>/dev/null || exit 1
fi

echo "JS3 dark theme: appended successfully to $CSS"
