#!/bin/bash
# Runtime data file for darktheme-apply: only the CSS heredoc below is
# used (extracted by darktheme-apply). There is no build-time patch any
# more - do not source/run this as a patches/scripts/ script.
# Add Fluent 2 style dark-theme overrides (after LazuliKao/luci-theme-fluent)
# to the JS3 stylesheet.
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

/* FRITZ!Box dark theme patch for the JS3 shadow root, Fluent 2 edition.
   Neutral greys + Fluent brand blue; AVM primary blue and semantic status
   colours are preserved where possible. */

:host {
    color-scheme: dark;

    --charcoal-gray-100: #f3f2f1;
    --charcoal-gray-73: rgba(243, 242, 241, .73);
    --charcoal-gray-60: rgba(243, 242, 241, .60);
    --charcoal-gray-45: rgba(243, 242, 241, .45);
    --charcoal-gray-30: rgba(243, 242, 241, .30);
    --charcoal-gray-20: rgba(243, 242, 241, .20);
    --charcoal-gray-16: rgba(243, 242, 241, .16);
    --charcoal-gray-14: rgba(243, 242, 241, .14);
    --charcoal-gray-12: rgba(243, 242, 241, .12);
    --charcoal-gray-11: rgba(243, 242, 241, .11);
    --charcoal-gray-8: rgba(243, 242, 241, .08);
    --charcoal-gray-6: rgba(243, 242, 241, .06);
    --charcoal-gray-5: rgba(243, 242, 241, .05);
    --charcoal-gray-3: rgba(243, 242, 241, .03);

    --charcoal-gray-tints-73-tint: #727272;
    --charcoal-gray-tints-45-tint: #5e5e5e;
    --charcoal-gray-tints-30-tint: #4a4a4a;
    --charcoal-gray-tints-20-tint: #404040;
    --charcoal-gray-tints-8-tint: #393939;
    --charcoal-gray-tints-5-tint: #333333;
    --charcoal-gray-tints-3-tint: #2d2d2d;

    --white-100: #292929;
    --white-95: rgba(41, 41, 41, .95);
    --white-90: rgba(41, 41, 41, .90);
    --white-80: rgba(41, 41, 41, .80);
    --white-60: rgba(41, 41, 41, .60);
    --white-40: rgba(243, 242, 241, .40);
    --white-20: rgba(243, 242, 241, .20);
    --white-10: rgba(243, 242, 241, .10);

    --white-shades-73-shade: #aeaeae;
    --white-shades-45-shade: #747474;
    --white-shades-30-shade: #5e5e5e;
    --white-shades-20-shade: #4f4f4f;
    --white-shades-16-shade: #444444;
    --white-shades-10-shade: #3d3d3d;
    --white-shades-8-shade: #393939;
    --white-shades-5-shade: #333333;
    --white-shades-3-shade: #2d2d2d;

    --rice-gray-100: #292929;
    --color-html-background: #292929;
    --color-text: #f3f2f1;
    --color-text-bright: #ffffff;

    /* Keep AVM blue and blue-dark base tokens unchanged. */
    --blue-tints-10-tint: #1d3347;
    --blue-tints-20-tint: #234059;
    --blue-tints-30-tint: #2a4d6b;
    --blue-tints-40-tint: #31597c;
    --blue-dark-tints-10-tint: #1f3040;
    --blue-dark-tints-20-tint: #27405a;
    --blue-dark-tints-80-tint: #78b9ff;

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

    --white-darkmode-only-3: rgba(243, 242, 241, .03);
    --white-darkmode-only-5: rgba(243, 242, 241, .05);
    --white-darkmode-only-8: rgba(243, 242, 241, .08);
    --white-darkmode-only-30: rgba(243, 242, 241, .30);
    --white-darkmode-only-45: rgba(243, 242, 241, .45);
    --white-darkmode-only-73: rgba(243, 242, 241, .73);

    --color-link: #4da6ff;
    --color-link-hover: #78b9ff;

    --dark-gray-shadows-only-35: rgba(0, 0, 0, .45);
    --dark-gray-shadows-only-45: rgba(0, 0, 0, .55);
}

/* JS3 main stylesheet overrides */

:host a {
    color: #4da6ff;
}

:host .home-list__header-box,
:host .topology__master-middle-container,
:host .wctbl caption {
    color: #fff;
}

:host .form-field.form-field--error,
:host .form-field.form-field--error .form-field {
    --form-field-color: #f1707b;
}

:host .form-field__error,
:host .usb-overview-status-led__subtitle {
    color: #f1707b;
}

:host .online-monitor-tooltip {
    background-color: #292929;
    border: 1px solid #4d4d4d;
}

:host .online-monitor-tooltip__title {
    color: rgba(243, 242, 241, 0.73);
}

:host .text-block__container.text-block__container--success {
    color: #a5dc72;
}

:host .js3-accordion-item__header {
    color: #4da6ff;
}

:host .js3-accordion-item__header:focus {
    border: 1px solid #3f3f3f;
}

:host .js3-button {
    --button-text-color: #4da6ff;
}

:host .js3-button.js3-button--back,
:host .js3-button.js3-button--primary,
:host .js3-button.js3-button--critical.js3-button--primary {
    --button-text-color: #fff;
}

:host .js3-button.js3-button--tertiary {
    --button-text-color: #4da6ff;
}

:host .js3-button.js3-button--tertiary.js3-button--hovered,
:host .js3-button.js3-button--tertiary.js3-button--pressed {
    --button-text-color: #78b9ff;
}

:host .js3-button-group__tab.js3-button-group__tab--active {
    color: #fff;
}

:host .js3-button-group__scroll-button,
:host .js3-tabs__scroll-button {
    color: #4da6ff;
}

:host .js3-collapsable__link:hover {
    color: #4da6ff;
}

:host .js3-help-link {
    color: #4da6ff;
}

:host .js3-hintbox.js3-hintbox--priority-high {
    --hint-font-color: #f1707b;
}

:host .js3-input-checkbox.js3-input-checkbox--error,
:host .js3-input-radio.js3-input-radio--error {
    --checkbox-text-color: #f1707b;
}

:host .js3-input-checkbox.js3-input-checkbox--checked,
:host .js3-input-radio.js3-input-radio--checked {
    --checkbox-icon-color: #fff;
}

:host .js3-input-checkbox.js3-input-checkbox--indeterminate {
    --checkbox-icon-color: #4da6ff;
}

:host .js3-input-file__message.js3-input-file__message--error,
:host .js3-input__password-bar.js3-input__password-bar--state-invalid + .js3-input__message.js3-input__message--password {
    color: #f1707b;
}

:host .js3-input__select-option.js3-input__select-option--selected {
    --input-text-color: #fff;
}

:host .js3-tile.js3-tile--info {
    --tile-label-slot-color: #4da6ff;
}

:host .js3-tile.js3-tile--info.js3-tile--focused,
:host .js3-tile.js3-tile--info.js3-tile--hovered,
:host .js3-tile.js3-tile--info.js3-tile--pressed,
:host .js3-tile.js3-tile--info.js3-tile--hovered {
    --tile-label-slot-color: #78b9ff;
}

:host .js3-tile.js3-tile--icon.js3-tile--checked {
    --tile-label-slot-color: #4da6ff;
}

:host .js3-topology-node__tooltip-container--visible {
    background-color: #292929;
}

:host .js3-timer {
    --timer-text-color: #f3f2f1;
}

:host .js3-timer__state {
    --timer-state-color: #f3f2f1;
}

:host .js3-timer__state-input:checked + .js3-timer__state-label {
    --timer-state-color: #4da6ff;
}

:host .js3-timer__state .js3-timer__state-example {
    stroke: #f3f2f1;
}

:host .js3-timer__tooltip {
    color: #fff;
}

:host .js3-timer__graph .js3-timer__cursor,
:host .js3-timer__graph .js3-timer__overlay {
    stroke: #f3f2f1;
}

:host .js3-icon-select,
:host .js3-icon-select-dialog__icon-container:hover,
:host .js3-icon-select-dialog__icon-container--active {
    --button-text-color: #4da6ff;
}

/* Additional JS3 fixes */

:host .js3-button.js3-button--disabled,
:host .js3-button.js3-button--hovered.js3-button--disabled,
:host .js3-button.js3-button--pressed.js3-button--disabled {
    --button-text-color: rgba(243, 242, 241, .35);
    --button-bg-color: #333333;
}

:host .js3-button.js3-button--tertiary.js3-button--disabled,
:host .js3-button.js3-button--tertiary.js3-button--processing {
    --button-text-color: rgba(243, 242, 241, .35);
}

:host .js3-button.js3-button--tertiary.js3-button--pressed {
    --button-text-color: #99ccff;
}

:host .js3-input-switch:not(.js3-input-switch--checked) {
    --input-point-background-color: #f3f2f1;
}

:host .js3-input-switch.js3-input-switch--disabled:not(.js3-input-switch--checked) {
    --input-point-background-color: #878787;
}

:host .js3-input-switch.js3-input-switch--checked {
    --input-point-background-color: var(--green-100);
}

:host .wctbl .wctbl__footer:after {
    background: linear-gradient(
        180deg,
        rgba(41, 41, 41, 0),
        rgba(41, 41, 41, .9) 10%
    );
}

:host .js3-input__small-label {
    background-image: linear-gradient(
        0deg,
        rgba(41, 41, 41, 0) 42%,
        #292929 43%,
        #292929 55%,
        rgba(41, 41, 41, 0) 56%
    );
}

:host .js3-time-scale__time-mark {
    background-color: #f3f2f1;
}

:host ::placeholder {
    color: #979797;
    opacity: 1;
}

:host option,
:host optgroup {
    background-color: #2f2f2f;
    color: #f3f2f1;
}

:host input[type="range"],
:host input[type="checkbox"],
:host input[type="radio"],
:host progress,
:host meter {
    color-scheme: dark;
}

/* ---------------------------------------------------------------------
   FLUENT 2 LAYER for the JS3 shadow root
   (look & feel of LazuliKao/luci-theme-fluent, values from its DESIGN.md)
   --------------------------------------------------------------------- */

:host {
    /* luci-theme-fluent (DESIGN.md) dark tokens */
    --fluent-font: "Segoe UI", "Segoe UI Web (West European)", -apple-system, BlinkMacSystemFont, Roboto, "Helvetica Neue", sans-serif;
    --fluent-bg: #1b1b1b;
    --fluent-card: #292929;
    --fluent-card-hover: #333333;
    --fluent-stroke: #404040;
    --fluent-stroke-strong: #666666;
    --fluent-primary: #4da6ff;
    --fluent-primary-hover: #78b9ff;
    --fluent-danger: #f1707b;
    --fluent-text: #f3f2f1;
    --fluent-text-secondary: #a0a0a0;
    --fluent-radius-sm: 2px;
    --fluent-radius-md: 4px;
    --fluent-radius-lg: 8px;
    --fluent-radius-xl: 12px;
    --fluent-shadow-2: 0 0 2px rgba(0, 0, 0, .24), 0 1px 2px rgba(0, 0, 0, .28);
    --fluent-shadow-4: 0 0 2px rgba(0, 0, 0, .24), 0 2px 4px rgba(0, 0, 0, .28);
    --fluent-shadow-16: 0 0 2px rgba(0, 0, 0, .24), 0 8px 16px rgba(0, 0, 0, .28);
    --fluent-duration-fast: 150ms;
    --fluent-easing: cubic-bezier(0.33, 0, 0.67, 1);

    font-family: var(--fluent-font);
    scrollbar-width: thin;
    scrollbar-color: #6b6b6b transparent;
}

:host ::selection {
    background: rgba(77, 166, 255, .40);
    color: #fff;
}

:host :focus-visible {
    outline: 2px solid var(--fluent-primary);
    outline-offset: 1px;
}

:host a:hover {
    color: var(--fluent-primary-hover);
}

/* Controls: 4 px */
:host .js3-button {
    border-radius: var(--fluent-radius-md);
}

:host input:not([type="checkbox"]):not([type="radio"]),
:host select,
:host textarea {
    border-radius: var(--fluent-radius-md);
}

:host input:not([type="checkbox"]):not([type="radio"]):focus,
:host select:focus,
:host textarea:focus {
    outline: none;
    border-bottom-color: var(--fluent-primary);
    box-shadow: 0 1px 0 0 var(--fluent-primary);
}

/* Cards: 8 px */
:host .js3-tile,
:host .js3-hintbox {
    border-radius: var(--fluent-radius-lg);
}

/* Overlays: 8 px + elevation 16 */
:host .online-monitor-tooltip,
:host .js3-topology-node__tooltip-container--visible {
    border-radius: var(--fluent-radius-lg);
    box-shadow: var(--fluent-shadow-16);
}

@media (prefers-reduced-motion: no-preference) {
    :host .js3-button,
    :host input,
    :host select,
    :host textarea {
        transition: background-color var(--fluent-duration-fast) var(--fluent-easing),
                    border-color var(--fluent-duration-fast) var(--fluent-easing),
                    box-shadow var(--fluent-duration-fast) var(--fluent-easing),
                    color var(--fluent-duration-fast) var(--fluent-easing);
    }
}

/* Section tabs ("Calls", "Home Network Devices", ...): the title is an <a>
   inside the blue header box, so ":host a" would make it Fluent blue on blue.
   Keep it white, like the non-link tabs. */
:host .home-list__header-box a,
:host .home-list__header-box a:hover,
:host .home-list__header-box a:focus,
:host a.home-list__title,
:host a.home-list__title:hover {
    color: #fff;
}

:host .home-list__header-box {
    border-top-left-radius: var(--fluent-radius-md);
    border-top-right-radius: var(--fluent-radius-md);
}

/* The "To Overview Diagram" style links beside the tab stay Fluent blue. */
:host .home-list__link {
    color: var(--fluent-primary);
}

:host .home-list__link:hover {
    color: var(--fluent-primary-hover);
}

/* Overview illustrations (globe, box, monitor stack): dim the white SVGs */
:host img[src*="assets/views/cockpit/"],
:host img[src*="assets/devices/large/"] {
    filter: brightness(.75);
}

/* END FREETZ-NG JS3 DARK THEME */
CSS

if ! grep -Fq "$BEGIN_MARKER" "$CSS" || ! grep -Fq "$END_MARKER" "$CSS"; then
    echo "ERROR: JS3 dark-theme patch verification failed." >&2
    return 1 2>/dev/null || exit 1
fi

echo "JS3 dark theme: appended successfully to $CSS"
