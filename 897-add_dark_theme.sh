# Add a Fluent 2 style dark theme (after LazuliKao/luci-theme-fluent)
# to the classic AVM WebGUI content.

WEBROOT="${FILESYSTEM_MOD_DIR}/usr/www/all"
CONTENT="${WEBROOT}/content.lua"
THEME="${WEBROOT}/custom-dark.css"

if [ ! -f "$CONTENT" ]; then
    echo2 "content.lua not found, skipping dark theme"
    return 0
fi

cat > "$THEME" <<'CSS'
/*
 * FRITZ!Box 7590 / Freetz-NG - complete source-based dark theme, Fluent 2 edition  (v4)
 *
 * Built from the supplied usr.zip WebGUI source tree (usr/www/all) and the
 * previous custom-dark(2).css. The stock custom-dark.css in the archive was
 * intentionally ignored.
 *
 * Load order (usr/www/all/content.lua):
 *   /css/box.css  ->  /css/rd/main.css  ->  /custom-dark.css
 * JS3 components and per-page stylesheets are appended to <head> AFTER this
 * file at runtime, so every selector below is prefixed with ":root" (+1 class
 * of specificity) and wins regardless of load order.
 *
 * Structure
 *   1. Design tokens        - neutral palette + tinted status surfaces
                             (also set on #js3ContentBox: outer rules beat the
                             shadow root's :host token block)
 *   2. Auto-generated       - every hardcoded light colour found in the 141
 *                             stylesheets (backgrounds, borders, text,
 *                             charcoal SVG icons) with a matching dark value
 *   3. Curated rules        - hand-written fixes from v2 (win over section 2)
 *   4. Extra fixes          - white-on-blue text, switches, gradients, native UI
 *   5. Fluent 2 layer       - radii, elevation, focus/tab accents, thin scrollbars
 *
 * v4: the blue-slate neutrals (#202a35 family) of v3 were re-mapped to the
 * neutral greys of luci-theme-fluent; links/accents use Fluent #4da6ff.
 *
 * Deliberately preserved: AVM blue primary actions, red/orange/yellow/green
 * status colours, chart series colours, photos, product illustrations.
 *
 * Known limits (CSS cannot reach these):
 *   - raster icons (PNG/GIF) with dark glyphs
 *   - hardcoded colours inside the CLOSED shadow roots of Popover/InfoBox/
 *     ContentSwitch/ModalView (they use tokens, so the palette applies; only
 *     the popover footer fade is a literal)
 *   - pages that do not load this file: login, logout, surf, resetauth,
 *     firmware_update_notify (they have their own <head>)
 */

/* =====================================================================
   1. DESIGN TOKENS
   ===================================================================== */
html:root,
#js3ContentBox {
    color-scheme: dark;
    /* Charcoal text becomes the light foreground palette */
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
    /* Tint tokens are used as filled neutral surfaces */
    --charcoal-gray-tints-73-tint: #727272;
    --charcoal-gray-tints-45-tint: #5e5e5e;
    --charcoal-gray-tints-30-tint: #4a4a4a;
    --charcoal-gray-tints-20-tint: #404040;
    --charcoal-gray-tints-8-tint: #393939;
    --charcoal-gray-tints-5-tint: #333333;
    --charcoal-gray-tints-3-tint: #2d2d2d;
    /* White tokens become dark surfaces / subtle light overlays */
    --white-100: #292929;
    --white-95: rgba(41, 41, 41, .95);
    --white-90: rgba(41, 41, 41, .90);
    --white-80: rgba(41, 41, 41, .80);
    --white-60: rgba(41, 41, 41, .60);
    --white-40: rgba(243, 242, 241, .40);
    --white-20: rgba(243, 242, 241, .20);
    --white-10: rgba(243, 242, 241, .10);
    /* Shade tokens are used for neutral borders and elevated surfaces */
    --white-shades-73-shade: #aeaeae;
    --white-shades-45-shade: #747474;
    --white-shades-30-shade: #5e5e5e;
    --white-shades-20-shade: #4f4f4f;
    --white-shades-16-shade: #444444;
    --white-shades-10-shade: #3d3d3d;
    --white-shades-8-shade: #393939;
    --white-shades-5-shade: #333333;
    --white-shades-3-shade: #2d2d2d;
    /* Page-level semantic tokens */
    --rice-gray-100: #292929;
    --color-html-background: #292929;
    --color-text: #f3f2f1;
    --color-text-bright: #ffffff;
    /* --blue-* and --blue-dark-* are deliberately untouched:
    preserve AVM blue links, focus states and primary actions. */

    /* --- Tinted status surfaces (pale pastels -> deep tinted surfaces) ---
       Verified usage: info/hint boxes, selected tiles, switch/slider states,
       secondary buttons, table headers, error/warning/success boxes.      */
    --blue-tints-10-tint: #1d3347;
    --blue-tints-20-tint: #234059;
    --blue-tints-30-tint: #2a4d6b;
    --blue-tints-40-tint: #31597c;
    --blue-dark-tints-10-tint: #1f3040;
    --blue-dark-tints-20-tint: #27405a;
    --blue-dark-tints-80-tint: #78b9ff;   /* used as hover text colour */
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

    /* AVM darkmode-only helper tokens that js3-main.css also defines */
    --white-darkmode-only-3: rgba(243, 242, 241, .03);
    --white-darkmode-only-5: rgba(243, 242, 241, .05);
    --white-darkmode-only-8: rgba(243, 242, 241, .08);
    --white-darkmode-only-30: rgba(243, 242, 241, .30);
    --white-darkmode-only-45: rgba(243, 242, 241, .45);
    --white-darkmode-only-73: rgba(243, 242, 241, .73);

    /* Links */
    --color-link: #4da6ff;
    --color-link-hover: #78b9ff;

    /* Shadows: slightly stronger on dark surfaces */
    --dark-gray-shadows-only-35: rgba(0, 0, 0, .45);
    --dark-gray-shadows-only-45: rgba(0, 0, 0, .55);
}

/* =====================================================================
   2. AUTO-GENERATED OVERRIDES (from the stylesheets in usr/www/all)
   ===================================================================== */
:root{
  --dk-ic-1: url("data:image/svg+xml,%3Csvg version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink' viewBox='0 0 22 22' style='enable-background:new 0 0 22 22;' xml:space='preserve'%3E%3Cpath fill='%23f3f2f1' d='M4.1,11L4.1,11L13,0l2.9,2.9L15.8,3l-6.5,8l6.6,8.7L13,22l-0.1-0.1L4.1,11z'/%3E%3C/svg%3E"); /* assets/icons/ic_chevronLeft_black.svg */
  --dk-ic-2: url("data:image/svg+xml,%3Csvg version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink' viewBox='0 0 22 22' style='enable-background:new 0 0 22 22;' xml:space='preserve'%3E%3Cpath fill='%23f3f2f1' d='M17.9,11L17.9,11L9,22l-2.9-2.9L6.2,19l6.5-8L6.1,2.3L9,0l0.1,0.1L17.9,11z'/%3E%3C/svg%3E"); /* assets/icons/ic_chevronRight_black.svg */
  --dk-ic-3: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%23f3f2f1' fill-rule='evenodd' d='M6 3L0 8.668 1.41 10 6 5.673 10.59 10 12 8.668z'/%3E%3C/svg%3E"); /* assets/icons/ic_chevronUp_black.svg */
  --dk-ic-4: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%23f3f2f1' fill-rule='evenodd' d='M10.59 2L6 6.58 1.41 2 0 3.41 6 9.41 12 3.41z'/%3E%3C/svg%3E"); /* assets/icons/ic_chevronDown_black.svg */
  --dk-ic-5: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24'%3E%3Cpath fill='%23f3f2f1' fill-rule='evenodd' d='M20.488 8.488V3.512h-4.976L12 0 8.488 3.512H3.512v4.976L0 12l3.512 3.512v4.976h4.976L12 24l3.512-3.512h4.976v-4.976L24 12l-3.512-3.512zm-2.12 6.144v3.736h-3.736L12 21l-2.632-2.632H5.632v-3.736L3 12l2.632-2.632V5.632h3.736L12 3l2.632 2.632h3.736v3.736L21 12l-2.632 2.632zM12 6c-3.305 0-6 2.695-6 6s2.695 6 6 6 6-2.695 6-6-2.695-6-6-6zm0 9.5c-1.93 0-3.5-1.57-3.5-3.5s1.57-3.5 3.5-3.5 3.5 1.57 3.5 3.5-1.57 3.5-3.5 3.5z'/%3E%3C/svg%3E"); /* assets/icons/ic_brightness_low.svg */
  --dk-ic-6: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24'%3E%3Cpath fill='%23f3f2f1' fill-rule='evenodd' d='M12 0l3.512 3.512h4.976v4.976L24 12l-3.512 3.512v4.976h-4.976L12 24l-3.512-3.512H3.512v-4.976L0 12l3.512-3.512V3.512h4.976L12 0zm0 3L9.368 5.632H5.632v3.736L3 12l2.632 2.632v3.736h3.736L12 21l2.632-2.632h3.736v-3.736L21 12l-2.632-2.632V5.632h-3.736L12 3zm0 3c3.305 0 6 2.695 6 6s-2.695 6-6 6-6-2.695-6-6 2.695-6 6-6z'/%3E%3C/svg%3E"); /* assets/icons/ic_brightness_high.svg */
  --dk-ic-7: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 22 22'%3E%3Cdefs%3E%3Cstyle%3E.a{fill:%23f3f2f1;fill-rule:evenodd;}%3C/style%3E%3C/defs%3E%3Ctitle%3Eic_dropdown%3C/title%3E%3Cpath class='a' d='M5,8L17,8L11,14'/%3E%3C/svg%3E"); /* assets/icons/ic_dropdown.svg */
  --dk-ic-8: url("data:image/svg+xml,%3Csvg width='24px' height='24px' viewBox='0 0 24 24' version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Ctitle%3EDF2F9467-ADEA-4CC6-98DF-7103D05FC91C%3C/title%3E%3Cdesc%3ECreated with sketchtool.%3C/desc%3E%3Cdefs%3E%3Cpath d='M1.33333333,7 L2.66666667,7 C3.40304633,7 4,7.59695367 4,8.33333333 L4,13.6666667 C4,14.4030463 3.40304633,15 2.66666667,15 L1.33333333,15 C0.596953667,15 0,14.4030463 0,13.6666667 L0,8.33333333 C0,7.59695367 0.596953667,7 1.33333333,7 Z M7.33333333,4 L8.66666667,4 C9.40304633,4 10,4.59098413 10,5.32 L10,13.68 C10,14.4090159 9.40304633,15 8.66666667,15 L7.33333333,15 C6.59695367,15 6,14.4090159 6,13.68 L6,5.32 C6,4.59098413 6.59695367,4 7.33333333,4 Z M14.6666667,0 C15.4030463,0 16,0.629599571 16,1.40625 L16,13.59375 C16,14.3704004 15.4030463,15 14.6666667,15 L13.3333333,15 C12.5969537,15 12,14.3704004 12,13.59375 L12,1.40625 C12,0.629599571 12.5969537,0 13.3333333,0 L14.6666667,0 Z' id='path-1'%3E%3C/path%3E%3C/defs%3E%3Cg id='Icons' stroke='none' stroke-width='1' fill='none' fill-rule='evenodd'%3E%3Cg id='Smart-Home-Icons-–-inProgress' transform='translate(-1021.000000, -762.000000)'%3E%3Cg id='Group-6' transform='translate(382.000000, 711.000000)'%3E%3Cg id='Group-4' transform='translate(484.000000, 51.000000)'%3E%3Cg id='2.-Icons-/-1.-Global-/-Connection-Status-/-Connected' transform='translate(159.000000, 4.000000)'%3E%3Cmask id='mask-2' fill='%23292929'%3E%3Cuse xlink:href='%23path-1'%3E%3C/use%3E%3C/mask%3E%3Cuse id='Mask' fill='%23f3f2f1' xlink:href='%23path-1'%3E%3C/use%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_connected.svg */
  --dk-ic-9: url("data:image/svg+xml,%3Csvg width='24px' height='24px' viewBox='0 0 24 24' version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Ctitle%3EEF4A385C-7F96-4C84-9A44-168812B30604%3C/title%3E%3Cdesc%3ECreated with sketchtool.%3C/desc%3E%3Cdefs%3E%3Crect id='path-1' x='10.0719461' y='-3.87366984' width='2' height='23' rx='1'%3E%3C/rect%3E%3C/defs%3E%3Cg id='Icons' stroke='none' stroke-width='1' fill='none' fill-rule='evenodd'%3E%3Cg id='Smart-Home-Icons-–-inProgress' transform='translate(-1140.000000, -762.000000)'%3E%3Cg id='Group-6' transform='translate(382.000000, 711.000000)'%3E%3Cg id='Group-4' transform='translate(484.000000, 51.000000)'%3E%3Cg id='2.-Icons-/-1.-Global-/-Connection-Status-/-No-Connection' transform='translate(274.000000, 0.000000)'%3E%3Cg id='Rectangle' transform='translate(1.210526, 3.315789)'%3E%3Cpath d='M6.78947368,13.6492105 L6.78947368,14.3508772 C6.78947368,15.0872569 6.19252002,15.6842105 5.45614035,15.6842105 L4.12280702,15.6842105 C3.9621289,15.6842105 3.80808903,15.6557888 3.66544058,15.6036985 L6.78947368,13.6492105 Z M12.7894737,9.90021053 L12.7894737,14.3642105 C12.7894737,15.0932264 12.19252,15.6842105 11.4561404,15.6842105 L10.122807,15.6842105 C9.38642735,15.6842105 8.78947368,15.0932264 8.78947368,14.3642105 L8.78947368,12.4002105 L12.7894737,9.90021053 Z M18.7894737,6.15121053 L18.7894737,14.2779605 C18.7894737,15.054611 18.19252,15.6842105 17.4561404,15.6842105 L16.122807,15.6842105 C15.3864274,15.6842105 14.7894737,15.054611 14.7894737,14.2779605 L14.7894737,8.65021053 L18.7894737,6.15121053 Z M5.45614035,7.68421053 C6.16532132,7.68421053 6.74518566,8.23788078 6.78705356,8.93654144 L2.78947368,11.4332105 L2.78947368,9.01754386 C2.78947368,8.28116419 3.38642735,7.68421053 4.12280702,7.68421053 L5.45614035,7.68421053 Z M11.4561404,4.68421053 C11.934956,4.68421053 12.3548226,4.93407756 12.5899586,5.30928786 L8.78947368,7.68321053 L8.78947368,6.00421053 C8.78947368,5.27519466 9.38642735,4.68421053 10.122807,4.68421053 L11.4561404,4.68421053 Z M17.4561404,0.684210526 C17.99593,0.684210526 18.4608011,1.02251669 18.6705408,1.50906084 L14.7894737,3.93321053 L14.7894737,2.09046053 C14.7894737,1.3138101 15.3864274,0.684210526 16.122807,0.684210526 L17.4561404,0.684210526 Z' id='Combined-Shape' fill='%23f3f2f1'%3E%3C/path%3E%3Cg transform='translate(0.000000, 1.000000)'%3E%3Cmask id='mask-2' fill='%23292929'%3E%3Cuse xlink:href='%23path-1'%3E%3C/use%3E%3C/mask%3E%3Cuse id='Mask' fill='%23f3f2f1' transform='translate(11.071946, 7.626330) rotate(58.000000) translate(-11.071946, -7.626330) ' xlink:href='%23path-1'%3E%3C/use%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_connected_none.svg */
  --dk-ic-10: url("data:image/svg+xml,%3Csvg width='22px' height='22px' viewBox='0 0 22 22' version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Ctitle%3E2BE54325-FA37-4D94-B9B2-B43D224D5FED%3C/title%3E%3Cdesc%3ECreated with sketchtool.%3C/desc%3E%3Cg id='Geräteverwaltung' stroke='none' stroke-width='1' fill='none' fill-rule='evenodd'%3E%3Cg id='FD-301-–-Zustände-und-Fehlerzustände' transform='translate(-502.000000, -549.000000)' fill='%23f3f2f1'%3E%3Cg id='2.-Icons-/-Android-/-lock' transform='translate(502.000000, 549.000000)'%3E%3Cpath d='M16.5,7.94444444 L15.5833333,7.94444444 L15.5833333,6.1984127 C15.5833333,3.78888889 13.53,1.83333333 11,1.83333333 C8.47,1.83333333 6.41666667,3.78888889 6.41666667,6.1984127 L6.41666667,7.94444444 L5.5,7.94444444 C4.49166667,7.94444444 3.66666667,8.73015873 3.66666667,9.69047619 L3.66666667,18.4206349 C3.66666667,19.3809524 4.49166667,20.1666667 5.5,20.1666667 L16.5,20.1666667 C17.5083333,20.1666667 18.3333333,19.3809524 18.3333333,18.4206349 L18.3333333,9.69047619 C18.3333333,8.73015873 17.5083333,7.94444444 16.5,7.94444444 L16.5,7.94444444 Z M11,15.5833333 C9.99166667,15.5833333 9.16666667,14.7583333 9.16666667,13.75 C9.16666667,12.7416667 9.99166667,11.9166667 11,11.9166667 C12.0083333,11.9166667 12.8333333,12.7416667 12.8333333,13.75 C12.8333333,14.7583333 12.0083333,15.5833333 11,15.5833333 L11,15.5833333 Z M13.8416667,8.25 L8.15833333,8.25 L8.15833333,6.41666667 C8.15833333,4.84916667 9.4325,3.575 11,3.575 C12.5675,3.575 13.8416667,4.84916667 13.8416667,6.41666667 L13.8416667,8.25 L13.8416667,8.25 Z' id='Shape'%3E%3C/path%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_lock.svg */
  --dk-ic-11: url("data:image/svg+xml,%3Csvg width='20' height='20' xmlns='http://www.w3.org/2000/svg'%3E%3Ctitle%3Eic_eye%3C/title%3E%3Cg fill-rule='evenodd' fill='none' id='ic_eye'%3E%3Cpath fill='%23f3f2f1' id='Eye-Shape' d='m10.01203,4c3.04633,0 6.09266,1.53226 9.13899,4.59677l0.31513,0.32249c0.76534,0.79645 0.74011,2.06252 -0.05634,2.82786c-0.01564,0.01503 -0.03153,0.02981 -0.04766,0.04432c-3.1167,2.80571 -6.23341,4.20856 -9.35012,4.20856c-3.00539,0 -6.01079,-1.30444 -9.01618,-3.91331l-0.33394,-0.29525c-0.82093,-0.73901 -0.88734,-2.0036 -0.14832,-2.82453c0.01452,-0.01613 0.02929,-0.03201 0.04433,-0.04766c3.15137,-3.2795 6.30274,-4.91925 9.45411,-4.91925zm0,1c-2.92083,0 -5.81281,1.57196 -8.78517,4.6558c-0.16492,0.19728 -0.23583,0.4453 -0.19361,0.70427c0.05474,0.3358 0.26997,0.66819 0.6117,0.97674c2.7889,2.41737 5.57041,3.66319 8.36708,3.66319c2.89775,0 5.77752,-1.33807 8.73755,-3.99469c0.17825,-0.18455 0.26639,-0.42656 0.24239,-0.688c-0.0312,-0.34 -0.22345,-0.68862 -0.5442,-1.02325c-2.81179,-2.82406 -5.6112,-4.29406 -8.43574,-4.29406z'/%3E%3Cpath fill='%23f3f2f1' id='Lens' d='m10.01202,4c2.76142,0 5,2.23858 5,5c0,2.76142 -2.23858,5 -5,5c-2.76142,0 -5,-2.23858 -5,-5c0,-2.76142 2.23858,-5 5,-5zm0,3c-1.10457,0 -2,0.89543 -2,2c0,1.10457 0.89543,2 2,2c1.10457,0 2,-0.89543 2,-2c0,-1.10457 -0.89543,-2 -2,-2z'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_eye.svg */
  --dk-ic-12: url("data:image/svg+xml,%3Csvg width='20' height='20' xmlns='http://www.w3.org/2000/svg'%3E%3Ctitle%3Eic_eye_slash%3C/title%3E%3Cg fill-rule='evenodd' fill='none' id='ic_eye_slash'%3E%3Cpath fill='%23f3f2f1' id='Eye-Shape-Slash' d='m4.2015,5.7828l0.72371,0.72416c-1.22404,0.75664 -2.45415,1.7826 -3.69835,3.07346c-0.16492,0.19728 -0.23583,0.4453 -0.19361,0.70427c0.05474,0.3358 0.26997,0.66819 0.6117,0.97674c2.7889,2.41737 5.57041,3.66319 8.36708,3.66319c0.96292,0 1.92385,-0.14775 2.8864,-0.44254l0.79186,0.79124c-1.22608,0.4342 -2.45217,0.6513 -3.67826,0.6513c-3.00539,0 -6.01079,-1.30444 -9.01618,-3.91331l-0.33394,-0.29525c-0.82093,-0.73901 -0.88734,-2.0036 -0.14832,-2.82453c0.01452,-0.01613 0.02929,-0.03201 0.04433,-0.04766c1.21452,-1.26391 2.42905,-2.28426 3.64358,-3.06107zm5.81053,-1.85818c3.04633,0 6.09266,1.53226 9.13899,4.59677l0.31513,0.32249c0.76534,0.79645 0.74011,2.06252 -0.05634,2.82786c-0.01564,0.01503 -0.03153,0.02981 -0.04766,0.04432c-0.94214,0.84814 -1.88428,1.56808 -2.82643,2.15983l-0.72606,-0.72775c0.97347,-0.59211 1.95223,-1.33176 2.93992,-2.21821c0.17825,-0.18455 0.26639,-0.42656 0.24239,-0.688c-0.0312,-0.34 -0.22345,-0.68862 -0.5442,-1.02325c-2.81179,-2.82406 -5.6112,-4.29406 -8.43574,-4.29406c-0.71607,0 -1.4304,0.09448 -2.14461,0.28255l-0.80267,-0.80447c0.98243,-0.31872 1.96486,-0.47808 2.94728,-0.47808z'/%3E%3Cpath fill='%23f3f2f1' id='Lens' d='m5.4022,6.98489l6.54955,6.54955c-0.59646,0.25128 -1.25187,0.39018 -1.93973,0.39018c-2.76142,0 -5,-2.23858 -5,-5c0,-0.68786 0.1389,-1.34327 0.39018,-1.93973zm4.60982,-3.06027c2.76142,0 5,2.23858 5,5c0,0.97765 -0.28059,1.88977 -0.76564,2.66021l-6.89457,-6.89457c0.77044,-0.48505 1.68256,-0.76564 2.66021,-0.76564z'/%3E%3Crect rx='0.5' height='20' width='1' y='11.92462' x='22.51202' transform='rotate(-45 10.51202011108398,9.924621582031248) translate(-12.5,-12) ' fill='%23f3f2f1' id='Slash'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_eye_slash.svg */
  --dk-ic-13: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 6 15'%3E%3Cdefs%3E%3Cstyle%3E.a,.b{fill:%23f3f2f1;fill-rule:evenodd;}.b{opacity:0.39;}%3C/style%3E%3C/defs%3E%3Ctitle%3Eic_sort_tableColumn_decreasingOrder_Zeichenfläche 1%3C/title%3E%3Cpath class='a' d='M3,15,6,9H0l3,6'/%3E%3Cpath class='b' d='M3,0,0,6H6L3,0'/%3E%3C/svg%3E"); /* assets/icons/ic_sort_decreasing.svg */
  --dk-ic-14: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 6 15'%3E%3Cdefs%3E%3Cstyle%3E.a,.b{fill:%23f3f2f1;fill-rule:evenodd;}.b{opacity:0.39;}%3C/style%3E%3C/defs%3E%3Ctitle%3Eic_sort_tableColumn_increasingOrder%3C/title%3E%3Cpath class='a' d='M3,0,0,6H6L3,0'/%3E%3Cpath class='b' d='M3,15,6,9H0l3,6'/%3E%3C/svg%3E"); /* assets/icons/ic_sort_increasing.svg */
  --dk-ic-15: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 6 15'%3E%3Cdefs%3E%3Cstyle%3E.a{fill:%23f3f2f1;fill-rule:evenodd;opacity:0.17;}%3C/style%3E%3C/defs%3E%3Ctitle%3Eic_sort_tableColumn_unselected%3C/title%3E%3Cpath class='a' d='M3,15,6,9H0l3,6'/%3E%3Cpath class='a' d='M3,0,0,6H6L3,0'/%3E%3C/svg%3E"); /* assets/icons/ic_sort_unselected.svg */
  --dk-ic-16: url("data:image/svg+xml,%3Csvg width='22px' height='22px' viewBox='0 0 22 22' version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Ctitle%3E60DFE6FA-692C-45E3-AE7C-FBA53723A5E3%3C/title%3E%3Cdesc%3ECreated with sketchtool.%3C/desc%3E%3Cg id='Geräteverwaltung' stroke='none' stroke-width='1' fill='none' fill-rule='evenodd'%3E%3Cg id='FD-301-–-Zustände-und-Fehlerzustände' transform='translate(-541.000000, -263.000000)'%3E%3Cg id='_icons-/-action-/-settings_24px' transform='translate(541.000000, 263.000000)'%3E%3Cg id='Action/ic_settings'%3E%3Cg id='ic_settings'%3E%3Cg id='Icon-24px'%3E%3Cpolygon id='Shape' points='0 0 22 0 22 22 0 22'%3E%3C/polygon%3E%3Cpath d='M17.8108333,11.8983333 C17.8475,11.605 17.875,11.3116667 17.875,11 C17.875,10.6883333 17.8475,10.395 17.8108333,10.1016667 L19.745,8.58916667 C19.9191667,8.45166667 19.965,8.20416667 19.855,8.0025 L18.0216667,4.83083333 C17.9116667,4.62916667 17.6641667,4.55583333 17.4625,4.62916667 L15.18,5.54583333 C14.7033333,5.17916667 14.19,4.87666667 13.6308333,4.6475 L13.2825,2.21833333 C13.255,1.99833333 13.0625,1.83333333 12.8333333,1.83333333 L9.16666667,1.83333333 C8.9375,1.83333333 8.745,1.99833333 8.7175,2.21833333 L8.36916667,4.6475 C7.81,4.87666667 7.29666667,5.18833333 6.82,5.54583333 L4.5375,4.62916667 C4.32666667,4.54666667 4.08833333,4.62916667 3.97833333,4.83083333 L2.145,8.0025 C2.02583333,8.20416667 2.08083333,8.45166667 2.255,8.58916667 L4.18916667,10.1016667 C4.1525,10.395 4.125,10.6975 4.125,11 C4.125,11.3025 4.1525,11.605 4.18916667,11.8983333 L2.255,13.4108333 C2.08083333,13.5483333 2.035,13.7958333 2.145,13.9975 L3.97833333,17.1691667 C4.08833333,17.3708333 4.33583333,17.4441667 4.5375,17.3708333 L6.82,16.4541667 C7.29666667,16.8208333 7.81,17.1233333 8.36916667,17.3525 L8.7175,19.7816667 C8.745,20.0016667 8.9375,20.1666667 9.16666667,20.1666667 L12.8333333,20.1666667 C13.0625,20.1666667 13.255,20.0016667 13.2825,19.7816667 L13.6308333,17.3525 C14.19,17.1233333 14.7033333,16.8116667 15.18,16.4541667 L17.4625,17.3708333 C17.6733333,17.4533333 17.9116667,17.3708333 18.0216667,17.1691667 L19.855,13.9975 C19.965,13.7958333 19.9191667,13.5483333 19.745,13.4108333 L17.8108333,11.8983333 L17.8108333,11.8983333 Z M11,14.2083333 C9.23083333,14.2083333 7.79166667,12.7691667 7.79166667,11 C7.79166667,9.23083333 9.23083333,7.79166667 11,7.79166667 C12.7691667,7.79166667 14.2083333,9.23083333 14.2083333,11 C14.2083333,12.7691667 12.7691667,14.2083333 11,14.2083333 L11,14.2083333 Z' id='Shape' fill='%23f3f2f1'%3E%3C/path%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_settings_black.svg */
  --dk-ic-17: url("data:image/svg+xml,%3Csvg width='24px' height='24px' viewBox='0 0 24 24' version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Ctitle%3E5DC7884C-9A1D-432D-9654-A9A29544652E%3C/title%3E%3Cdesc%3ECreated with sketchtool.%3C/desc%3E%3Cg id='Icons' stroke='none' stroke-width='1' fill='none' fill-rule='evenodd'%3E%3Cg id='Smart-Home-Icons-–-inProgress' transform='translate(-692.000000, -846.000000)'%3E%3Cg id='Group-6' transform='translate(382.000000, 711.000000)'%3E%3Cg id='Group'%3E%3Cg id='2.-Icons-/-1.-Global-/-Timer-Outline' transform='translate(310.000000, 135.000000)'%3E%3Cg id='Alarm-Outline' transform='translate(-663.000000, -819.000000)'%3E%3C/g%3E%3Cpath d='M11.7949219,21.7539062 C17.15625,21.7539062 21.5898438,17.3203125 21.5898438,11.9589844 C21.5898438,6.59765625 17.15625,2.1640625 11.7851562,2.1640625 C6.42382812,2.1640625 2,6.59765625 2,11.9589844 C2,17.3203125 6.43359375,21.7539062 11.7949219,21.7539062 Z M11.7949219,20.4941406 C7.06835938,20.4941406 3.26953125,16.6855469 3.26953125,11.9589844 C3.26953125,7.23242188 7.06835938,3.43359375 11.7851562,3.43359375 C16.5117188,3.43359375 20.3203125,7.23242188 20.3300781,11.9589844 C20.3300781,16.6855469 16.5214844,20.4941406 11.7949219,20.4941406 Z M6.48242188,12.90625 C6.1796875,12.90625 5.95507812,12.671875 5.95507812,12.3691406 C5.95507812,12.0761719 6.1796875,11.8417969 6.48242188,11.8417969 L11.2578125,11.8417969 L11.2578125,5.5234375 C11.2578125,5.22070312 11.4921875,4.99609375 11.7851562,4.99609375 C12.0976562,4.99609375 12.3320312,5.22070312 12.3320312,5.5234375 L12.3320312,12.3691406 C12.3320312,12.671875 12.0976562,12.90625 11.7851562,12.90625 L6.48242188,12.90625 Z' id='Timer' fill='%23f3f2f1'%3E%3C/path%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_timer_outline.svg */
  --dk-ic-18: url("data:image/svg+xml,%3Csvg version='1.1' xmlns='http://www.w3.org/2000/svg' height='18' width='18' viewBox='0 0 18 18'%3E%3Cpath id='svg_1' d='m14.1,5.01355c-2.1,0 -3.7,1.7 -3.8,3.7c0,0.9 0.3,1.7 0.9,2.4l-4.3,0c1.3,-1.6 1.1,-4 -0.5,-5.3s-4,-1 -5.3,0.6s-1.1,4 0.5,5.3c0.7,0.5 1.5,0.8 2.4,0.8l10.1,0c2.1,0 3.8,-1.7 3.8,-3.8s-1.8,-3.7 -3.8,-3.7zm0,6.1c-1.3,0 -2.4,-1.1 -2.4,-2.4s1.1,-2.4 2.4,-2.4s2.4,1.1 2.4,2.4c0,0 0,0 0,0.1c-0.1,1.3 -1.2,2.3 -2.4,2.3zm-10.1,-4.7c1.3,0 2.4,1.1 2.4,2.4s-1.1,2.4 -2.4,2.4s-2.4,-1 -2.4,-2.3c0,-1.4 1,-2.5 2.4,-2.5l0,0z' fill='%23f3f2f1'/%3E%3C/svg%3E"); /* assets/icons/ic_phone_cassettetape.svg */
  --dk-ic-19: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink' width='26' height='26'%3E%3Cpath fill='%23f3f2f1' d='M11 0C11.552285 0 12 0.44771525 12 1L12 11C12 11.552285 11.552285 12 11 12L1 12C0.44771525 12 0 11.552285 0 11L0 1C0 0.44771525 0.44771525 0 1 0L11 0ZM10 2L2 2L2 10L10 10L10 2ZM8 4L8 8L4 8L4 4L8 4ZM11 14C11.552285 14 12 14.447715 12 15L12 25C12 25.552284 11.552285 26 11 26L1 26C0.44771525 26 0 25.552284 0 25L0 15C0 14.447715 0.44771525 14 1 14L11 14ZM10 16L2 16L2 24L10 24L10 16ZM8 18L8 22L4 22L4 18L8 18ZM25 14C25.552284 14 26 14.447715 26 15L26 25C26 25.552284 25.552284 26 25 26L15 26C14.447715 26 14 25.552284 14 25L14 15C14 14.447715 14.447715 14 15 14L25 14ZM24 16L16 16L16 24L24 24L24 16ZM25 0C25.552284 0 26 0.44771525 26 1L26 11C26 11.552285 25.552284 12 25 12L15 12C14.447715 12 14 11.552285 14 11L14 1C14 0.44771525 14.447715 0 15 0L25 0ZM24 2L16 2L16 10L24 10L24 2ZM22 4L22 8L18 8L18 4L22 4Z'/%3E%3C/svg%3E"); /* assets/icons/ic_qr_code.svg */
  --dk-ic-20: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 20 20'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23f3f2f1' fill-rule='nonzero'%3E%3Cpath d='M19.847 5.246C20 5.088 20 4.993 20 4.769c0-.224 0-.478-.153-.636-2.584-2.706-6.132-4.146-9.804-4.132C6.373-.04 2.84 1.449.239 4.133.087 4.275 0 4.477 0 4.69c0 .212.087.414.239.556.137.158.332.248.536.248.205 0 .4-.09.536-.248 2.285-2.38 5.495-3.67 8.732-3.656 3.238-.01 6.294 1.432 8.578 3.815.151.162.396.169.613.159.236-.022.455-.136.613-.318zm-2.604 2.702c.153-.158.153-.253.153-.477 0-.224 0-.478-.153-.636-3.982-4.111-10.418-4.111-14.4 0-.172.167-.281.393-.306.636 0 .224.153.319.306.477.16.18.378.294.613.318.218 0 .306-.157.46-.318 3.346-3.456 8.755-3.456 12.101 0 .16.18.378.294.613.318.235-.024.453-.138.613-.318zm-5.209 9.218c-.945.978-2.43 1.112-3.523.318-1.121-.783-1.592-2.202-1.072-3.497.52-1.294 1.892-2.182 3.217-1.907 1.325.275 2.144 1.618 2.144 3.02.026.768-.25 1.514-.766 2.066zm2.604-6.516c.154-.158.154-.253.154-.477 0-.224 0-.478-.154-.636-1.22-1.267-2.868-2.066-4.595-2.066-1.727 0-3.374.799-4.596 2.066-.29.308-.288.802.006 1.107.294.305.77.308 1.067.006.954-.927 2.215-1.44 3.523-1.43 1.294 0 2.45.644 3.37 1.589.148.161.398.16.613.159.237-.018.457-.132.612-.318z' transform='translate(0, 1)' /%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wlan_black.svg */
  --dk-ic-21: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24 24' version='1.1' id='svg3851' sodipodi:docname='ic_wlanRSSI_00.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata3855'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_01=mm%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='1920' inkscape:window-height='1137' id='namedview3853' showgrid='false' inkscape:zoom='34.223968' inkscape:cx='14.035055' inkscape:cy='12.697056' inkscape:window-x='-8' inkscape:window-y='-8' inkscape:window-maximized='1' inkscape:current-layer='svg3851' /%3E%3Cdefs id='defs3843'%3E%3Cstyle id='style3841'%3E.a{fill:%23b3b3b3;}%3C/style%3E%3C/defs%3E%3Ctitle id='title3845'%3Eic_wlanRSSI_01=mm%3C/title%3E%3Cpath class='a' d='m 13.91,21.18 a 2.7,2.7 0 1 1 0,-3.82 2.71,2.71 0 0 1 0,3.82 z' id='path3847' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3Cpath class='a' d='m 23.74,8 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 16.63,16.63 0 0 0 0.26,6.91 0.78,0.78 0 0 0 0.24,8 v 0 a 0.76,0.76 0 0 0 1.09,0 v 0 0 a 15.08,15.08 0 0 1 21.3,0 0.79,0.79 0 0 0 1.11,0 z m -2.46,2.38 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 13,13 0 0 0 12,5.44 v 0 a 13,13 0 0 0 -9.28,3.84 0.77429,0.77429 0 0 0 1.09,1.1 v 0 A 11.5,11.5 0 0 1 12,7 v 0 a 11.5,11.5 0 0 1 8.19,3.39 0.7,0.7 0 0 0 0.55,0.22 0.74,0.74 0 0 0 0.54,-0.23 z m -2.45,2.45 a 0.77,0.77 0 0 0 0,-1.09 v 0 a 9.68,9.68 0 0 0 -13.66,0 0.77,0.77 0 0 0 0,1.09 v 0 a 0.77,0.77 0 0 0 1.09,0 v 0 a 8.11,8.11 0 0 1 11.46,0 0.77,0.77 0 0 0 1.09,0 z m -2.46,2.46 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 6.18,6.18 0 0 0 12,12.39 v 0 A 6.18,6.18 0 0 0 7.63,14.2 0.77074639,0.77074639 0 0 0 8.72,15.29 4.69,4.69 0 0 1 12,14 v 0 a 4.67,4.67 0 0 1 3.28,1.35 0.74,0.74 0 0 0 0.54,0.23 0.79,0.79 0 0 0 0.55,-0.29 z' id='path3849' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_00.svg */
  --dk-ic-22: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24 24' version='1.1' id='svg84' sodipodi:docname='ic_wlanRSSI_01.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata88'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_01%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='1920' inkscape:window-height='1137' id='namedview86' showgrid='false' inkscape:zoom='11.8' inkscape:cx='12' inkscape:cy='10' inkscape:window-x='1912' inkscape:window-y='-8' inkscape:window-maximized='1' inkscape:current-layer='svg84' /%3E%3Cdefs id='defs76'%3E%3Cstyle id='style74'%3E.a{fill:%23006ec0;}.b{fill:%23b3b3b3;}%3C/style%3E%3C/defs%3E%3Ctitle id='title78'%3Eic_wlanRSSI_01%3C/title%3E%3Cpath class='a' d='m 13.91,21.18 a 2.7,2.7 0 1 1 0,-3.82 2.69,2.69 0 0 1 0,3.82 z' id='path80' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3Cpath class='b' d='m 23.74,8 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 16.63,16.63 0 0 0 0.26,6.91 0.78,0.78 0 0 0 0.24,8 v 0 a 0.77,0.77 0 0 0 1.11,0 v 0 a 15.08,15.08 0 0 1 21.3,0 0.79,0.79 0 0 0 1.09,0 z m -2.46,2.38 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 13,13 0 0 0 12,5.44 v 0 A 13,13 0 0 0 2.72,9.28 0.77429,0.77429 0 0 0 3.81,10.38 11.49,11.49 0 0 1 12,7 v 0 a 11.5,11.5 0 0 1 8.19,3.39 0.72,0.72 0 0 0 0.55,0.22 0.73,0.73 0 0 0 0.54,-0.23 z m -2.45,2.45 a 0.77,0.77 0 0 0 0,-1.09 v 0 a 9.68,9.68 0 0 0 -13.66,0 0.77,0.77 0 0 0 0,1.09 v 0 a 0.77,0.77 0 0 0 1.1,0 8.11,8.11 0 0 1 11.46,0 0.77,0.77 0 0 0 1.1,0 z m -2.46,2.46 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 6.18,6.18 0 0 0 12,12.39 v 0 A 6.18,6.18 0 0 0 7.63,14.2 0.77074639,0.77074639 0 0 0 8.72,15.29 4.68,4.68 0 0 1 12,14 v 0 a 4.67,4.67 0 0 1 3.28,1.35 0.74,0.74 0 0 0 0.54,0.23 0.78,0.78 0 0 0 0.55,-0.29 z' id='path82' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_01.svg */
  --dk-ic-23: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' version='1.1' id='Ebene_1' x='0px' y='0px' viewBox='0 0 24 24' xml:space='preserve' sodipodi:docname='ic_wlanRSSI_02.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata114'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3E%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Cdefs id='defs112' /%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='640' inkscape:window-height='480' id='namedview110' showgrid='false' inkscape:zoom='11.8' inkscape:cx='12' inkscape:cy='13.389831' inkscape:window-x='2314' inkscape:window-y='191' inkscape:window-maximized='0' inkscape:current-layer='Ebene_1' /%3E%3Cstyle type='text/css' id='style103'%3E .st0{fill:%23b3b3b3;} .st1{fill:%23006EC0;} %3C/style%3E%3Cpath class='st0' d='m 23.7,8 c 0.3,-0.3 0.3,-0.8 0,-1.1 0,0 0,0 0,0 v 0 C 17.2,0.4 6.7,0.4 0.2,6.9 0,7.2 -0.1,7.7 0.2,8 v 0 c 0.3,0.3 0.8,0.3 1.1,0 0,0 0,0 0,0 V 8 C 7.2,2.1 16.7,2.1 22.6,8 23,8.3 23.4,8.3 23.7,8 Z m -2.4,2.4 c 0.3,-0.3 0.3,-0.8 0,-1.1 0,0 0,0 0,0 v 0 C 18.8,6.8 15.5,5.4 12,5.5 v 0 c -3.5,0 -6.8,1.4 -9.3,3.8 -0.3,0.3 -0.3,0.8 0,1.1 0.3,0.3 0.8,0.3 1.1,0 v 0 C 6,8.2 8.9,7 12,7 v 0 c 3.1,0 6,1.2 8.2,3.4 0.1,0.1 0.3,0.2 0.5,0.2 0.2,0 0.4,-0.1 0.6,-0.2 z m -2.5,2.4 c 0.3,-0.3 0.3,-0.8 0,-1.1 0,0 0,0 0,0 v 0 C 15.1,8 8.9,8 5.2,11.7 c -0.3,0.3 -0.3,0.8 0,1.1 0,0 0,0 0,0 v 0 c 0.3,0.3 0.8,0.3 1.1,0 0,0 0,0 0,0 3.2,-3.2 8.3,-3.2 11.5,0 0.2,0.3 0.7,0.3 1,0 0,0 0,0 0,0 z' id='path105' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3Cpath class='st1' d='m 13.9,21.2 c -1.1,1.1 -2.8,1.1 -3.8,0 -1.1,-1.1 -1.1,-2.8 0,-3.8 1.1,-1.1 2.8,-1.1 3.8,0 1.1,1 1.1,2.7 0,3.8 0,0 0,0 0,0 z m 2.5,-5.9 c 0.3,-0.3 0.3,-0.8 0,-1.1 0,0 0,0 0,0 v 0 C 15.2,13 13.7,12.4 12,12.4 v 0 c -1.6,0 -3.2,0.7 -4.4,1.8 -0.3,0.3 -0.3,0.8 0,1.1 0.3,0.3 0.8,0.3 1.1,0 C 9.6,14.4 10.8,14 12,14 v 0 c 1.2,0 2.4,0.5 3.3,1.4 0.1,0.1 0.3,0.2 0.5,0.2 0.2,0 0.4,-0.1 0.6,-0.3 z' id='path107' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_02.svg */
  --dk-ic-24: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' version='1.1' id='Ebene_1' x='0px' y='0px' viewBox='0 0 24 24' xml:space='preserve' sodipodi:docname='ic_wlanRSSI_03.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata140'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3E%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Cdefs id='defs138' /%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='640' inkscape:window-height='480' id='namedview136' showgrid='false' inkscape:zoom='11.8' inkscape:cx='12' inkscape:cy='10' inkscape:window-x='2252' inkscape:window-y='154' inkscape:window-maximized='0' inkscape:current-layer='Ebene_1' /%3E%3Cstyle type='text/css' id='style129'%3E .st0{fill:%23b3b3b3;} .st1{fill:%23006EC0;} %3C/style%3E%3Cpath class='st0' d='m 23.7,8 c 0.3,-0.3 0.3,-0.8 0,-1.1 0,0 0,0 0,0 v 0 C 17.2,0.4 6.7,0.4 0.2,6.9 0,7.2 -0.1,7.7 0.2,8 v 0 c 0.3,0.3 0.8,0.3 1.1,0 0,0 0,0 0,0 V 8 C 7.2,2.1 16.7,2.1 22.6,8 23,8.3 23.4,8.3 23.7,8 Z m -2.4,2.4 c 0.3,-0.3 0.3,-0.8 0,-1.1 0,0 0,0 0,0 v 0 C 18.8,6.8 15.5,5.4 12,5.5 v 0 c -3.5,0 -6.8,1.4 -9.3,3.8 -0.3,0.3 -0.3,0.8 0,1.1 0.3,0.3 0.8,0.3 1.1,0 v 0 C 6,8.2 8.9,7 12,7 v 0 c 3.1,0 6,1.2 8.2,3.4 0.1,0.1 0.3,0.2 0.5,0.2 0.2,0 0.4,-0.1 0.6,-0.2 z' id='path131' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3Cpath class='st1' d='m 18.8,12.8 c 0.3,-0.3 0.3,-0.8 0,-1.1 0,0 0,0 0,0 v 0 C 15.1,8 8.9,8 5.2,11.7 c -0.3,0.3 -0.3,0.8 0,1.1 0,0 0,0 0,0 v 0 c 0.3,0.3 0.8,0.3 1.1,0 0,0 0,0 0,0 3.2,-3.2 8.3,-3.2 11.5,0 0.2,0.3 0.7,0.3 1,0 0,0 0,0 0,0 z m -4.9,8.4 c -1.1,1.1 -2.8,1.1 -3.8,0 -1.1,-1.1 -1.1,-2.8 0,-3.8 1.1,-1.1 2.8,-1.1 3.8,0 1.1,1 1.1,2.7 0,3.8 0,0 0,0 0,0 z m 2.5,-5.9 c 0.3,-0.3 0.3,-0.8 0,-1.1 0,0 0,0 0,0 v 0 C 15.2,13 13.7,12.4 12,12.4 v 0 c -1.6,0 -3.2,0.7 -4.4,1.8 -0.3,0.3 -0.3,0.8 0,1.1 0.3,0.3 0.8,0.3 1.1,0 C 9.6,14.4 10.8,14 12,14 v 0 c 1.2,0 2.4,0.5 3.3,1.4 0.1,0.1 0.3,0.2 0.5,0.2 0.2,0 0.4,-0.1 0.6,-0.3 z' id='path133' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_03.svg */
  --dk-ic-25: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24 24' version='1.1' id='svg168' sodipodi:docname='ic_wlanRSSI_04.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata172'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_04%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='640' inkscape:window-height='480' id='namedview170' showgrid='false' inkscape:zoom='11.8' inkscape:cx='12' inkscape:cy='10' inkscape:window-x='530' inkscape:window-y='162' inkscape:window-maximized='0' inkscape:current-layer='svg168' /%3E%3Cdefs id='defs160'%3E%3Cstyle id='style158'%3E.a{fill:%23b3b3b3;}.b{fill:%23006ec0;}%3C/style%3E%3C/defs%3E%3Ctitle id='title162'%3Eic_wlanRSSI_04%3C/title%3E%3Cpath class='a' d='m 23.74,8 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 16.63,16.63 0 0 0 0.26,6.91 0.78,0.78 0 0 0 0.24,8 v 0 a 0.77,0.77 0 0 0 1.11,0 v 0 a 15.08,15.08 0 0 1 21.3,0 0.79,0.79 0 0 0 1.09,0 z' id='path164' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3Cpath class='b' d='m 21.28,10.38 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 13,13 0 0 0 12,5.44 v 0 A 13,13 0 0 0 2.72,9.28 0.77429,0.77429 0 0 0 3.81,10.38 11.49,11.49 0 0 1 12,7 v 0 a 11.5,11.5 0 0 1 8.19,3.39 0.72,0.72 0 0 0 0.55,0.22 0.73,0.73 0 0 0 0.54,-0.23 z m -2.45,2.45 a 0.77,0.77 0 0 0 0,-1.09 v 0 a 9.68,9.68 0 0 0 -13.66,0 0.77,0.77 0 0 0 0,1.09 v 0 a 0.77,0.77 0 0 0 1.1,0 8.11,8.11 0 0 1 11.46,0 0.77,0.77 0 0 0 1.1,0 z m -4.92,8.35 a 2.7,2.7 0 1 1 0,-3.82 2.69,2.69 0 0 1 0,3.82 z m 2.46,-5.89 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 6.18,6.18 0 0 0 12,12.39 v 0 A 6.18,6.18 0 0 0 7.63,14.2 0.77074639,0.77074639 0 0 0 8.72,15.29 4.68,4.68 0 0 1 12,14 v 0 a 4.67,4.67 0 0 1 3.28,1.35 0.74,0.74 0 0 0 0.54,0.23 0.78,0.78 0 0 0 0.55,-0.29 z' id='path166' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_04.svg */
  --dk-ic-26: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24 24' version='1.1' id='svg200' sodipodi:docname='ic_wlanRSSI_05.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata204'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_05-01%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='640' inkscape:window-height='480' id='namedview202' showgrid='false' inkscape:zoom='11.8' inkscape:cx='12' inkscape:cy='10' inkscape:window-x='628' inkscape:window-y='174' inkscape:window-maximized='0' inkscape:current-layer='svg200' /%3E%3Cdefs id='defs192'%3E%3Cstyle id='style190'%3E.a{fill:%23006ec0;}%3C/style%3E%3C/defs%3E%3Ctitle id='title194'%3Eic_wlanRSSI_05-01%3C/title%3E%3Cpath class='a' d='m 23.74,8 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 16.63,16.63 0 0 0 0.26,6.91 0.78,0.78 0 0 0 0.24,8 v 0 a 0.77,0.77 0 0 0 1.11,0 v 0 a 15.08,15.08 0 0 1 21.3,0 0.79,0.79 0 0 0 1.09,0 z' id='path196' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3Cpath class='a' d='m 21.28,10.38 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 13,13 0 0 0 12,5.44 v 0 A 13,13 0 0 0 2.72,9.28 0.77429,0.77429 0 0 0 3.81,10.38 11.49,11.49 0 0 1 12,7 v 0 a 11.5,11.5 0 0 1 8.19,3.39 0.72,0.72 0 0 0 0.55,0.22 0.73,0.73 0 0 0 0.54,-0.23 z m -2.45,2.45 a 0.77,0.77 0 0 0 0,-1.09 v 0 a 9.68,9.68 0 0 0 -13.66,0 0.77,0.77 0 0 0 0,1.09 v 0 a 0.77,0.77 0 0 0 1.1,0 8.11,8.11 0 0 1 11.46,0 0.77,0.77 0 0 0 1.1,0 z m -4.92,8.35 a 2.7,2.7 0 1 1 0,-3.82 2.69,2.69 0 0 1 0,3.82 z m 2.46,-5.89 a 0.77,0.77 0 0 0 0,-1.09 v 0 A 6.18,6.18 0 0 0 12,12.39 v 0 A 6.18,6.18 0 0 0 7.63,14.2 0.77074639,0.77074639 0 0 0 8.72,15.29 4.68,4.68 0 0 1 12,14 v 0 a 4.67,4.67 0 0 1 3.28,1.35 0.74,0.74 0 0 0 0.54,0.23 0.78,0.78 0 0 0 0.55,-0.29 z' id='path198' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_05.svg */
  --dk-ic-27: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24 24' version='1.1' id='svg36' sodipodi:docname='ic_wlanRSSI_dual_00.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata40'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_dual_00%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='1920' inkscape:window-height='1137' id='namedview38' showgrid='false' inkscape:zoom='22.627417' inkscape:cx='6.4876849' inkscape:cy='8.028002' inkscape:window-x='1912' inkscape:window-y='-8' inkscape:window-maximized='1' inkscape:current-layer='svg36' /%3E%3Cdefs id='defs28'%3E%3Cstyle id='style26'%3E.a{fill:%23b3b3b3;}%3C/style%3E%3C/defs%3E%3Ctitle id='title30'%3Eic_wlanRSSI_dual_00%3C/title%3E%3Cpath class='a' d='m 10.092,17.361624 a 2.7,2.7 0 1 0 3.82,0 2.68,2.68 0 0 0 -3.79,0 z' id='path32' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3Cpath class='a' d='m 16.380056,14.223944 a 0.79,0.79 0 0 1 0,1.13 0.78,0.78 0 0 1 -0.5,0.21 0.74,0.74 0 0 1 -0.54,-0.23 4.74,4.74 0 0 0 -3.36,-1.31 4.61,4.61 0 0 0 -3.2799999,1.33 0.77,0.77 0 0 1 -1.09,0 v 0 a 0.77,0.77 0 0 1 0,-1.09 v 0 a 6.19,6.19 0 0 1 8.7399999,0 h 0.03 z m 7.37,-7.3200001 v 0 a 16.59,16.59 0 0 0 -15.5799999,-4.4 20.51,20.51 0 0 1 1.8599999,1.22 15.07,15.07 0 0 1 12.6,4.3 0.77,0.77 0 0 0 1.09,0 v 0 a 0.76,0.76 0 0 0 0.05,-1.07 h -0.05 z m -2.49,2.39 a 13,13 0 0 0 -9.19,-3.83 v 0 a 2.75,2.75 0 0 1 0.79,1.56 11.39,11.39 0 0 1 7.31,3.3500001 0.83,0.83 0 0 0 1.09,0 0.78,0.78 0 0 0 0,-1.0800001 z m -2.45,2.4600001 a 9.6,9.6 0 0 0 -6.37,-2.7900001 2.89,2.89 0 0 1 -0.38,0.47 l -1.23,1.1300001 a 8.13,8.13 0 0 1 6.88,2.28 0.75,0.75 0 0 0 0.55,0.23 0.77,0.77 0 0 0 0.56,-1.3 v 0 z' id='path34' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_dual_00.svg */
  --dk-ic-28: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24 24' version='1.1' id='svg52' sodipodi:docname='ic_wlanRSSI_dual_01.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata56'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_dual_01_Zeichenfläche 1%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='1920' inkscape:window-height='1137' id='namedview54' showgrid='false' showguides='false' inkscape:zoom='16.68772' inkscape:cx='7.3755879' inkscape:cy='8.1135691' inkscape:window-x='1912' inkscape:window-y='-8' inkscape:window-maximized='1' inkscape:current-layer='svg52' /%3E%3Cdefs id='defs44'%3E%3Cstyle id='style42'%3E.a{fill:%23006ec0;}.b{fill:%23b3b3b3;}%3C/style%3E%3C/defs%3E%3Ctitle id='title46'%3Eic_wlanRSSI_dual_01_Zeichenfläche 1%3C/title%3E%3Cpath class='a' d='m 10.092,17.361624 a 2.7,2.7 0 1 0 3.82,0 2.68,2.68 0 0 0 -3.82,0 z' id='path48' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3Cpath class='b' d='m 16.385112,14.223944 a 0.8,0.8 0 0 1 -0.55,1.34 0.73,0.73 0 0 1 -0.54,-0.23 4.71,4.71 0 0 0 -3.31,-1.31 4.61,4.61 0 0 0 -3.2799997,1.33 0.77,0.77 0 0 1 -1.09,0 0.77,0.77 0 0 1 0,-1.1 6.18,6.18 0 0 1 8.7399997,0 z m 7.37,-7.3200001 v 0 a 16.6,16.6 0 0 0 -15.5799997,-4.4 20.51,20.51 0 0 1 1.8599997,1.22 15.05,15.05 0 0 1 12.6,4.3 0.77,0.77 0 0 0 1.09,0 0.76,0.76 0 0 0 0,-1.12 z m -2.49,2.39 a 13,13 0 0 0 -9.19,-3.83 v 0 a 2.74,2.74 0 0 1 0.79,1.56 11.43,11.43 0 0 1 7.31,3.3500001 0.83,0.83 0 0 0 1.09,0 0.77,0.77 0 0 0 0,-1.0800001 z m -2.45,2.4600001 a 9.63,9.63 0 0 0 -6.37,-2.7900001 2.7,2.7 0 0 1 -0.38,0.47 l -1.23,1.1300001 a 8.13,8.13 0 0 1 6.88,2.28 0.75,0.75 0 0 0 0.55,0.23 0.78,0.78 0 0 0 0.55,-0.23 0.76,0.76 0 0 0 0,-1.08 z' id='path50' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_dual_01.svg */
  --dk-ic-29: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24.000001 24' version='1.1' id='svg124' sodipodi:docname='ic_wlanRSSI_dual_02.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata128'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_dual_02_Zeichenfläche 1%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='1920' inkscape:window-height='1137' id='namedview126' showgrid='false' inkscape:zoom='22.627417' inkscape:cx='32.572554' inkscape:cy='23.016126' inkscape:window-x='-8' inkscape:window-y='-8' inkscape:window-maximized='1' inkscape:current-layer='svg124' /%3E%3Cdefs id='defs116'%3E%3Cstyle id='style114'%3E.a{fill:%23006ec0;}.b{fill:%23b3b3b3;}%3C/style%3E%3C/defs%3E%3Ctitle id='title118'%3Eic_wlanRSSI_dual_02_Zeichenfläche 1%3C/title%3E%3Cpath class='a' d='m 16.397112,14.201624 a 0.8,0.8 0 0 1 -0.55,1.34 0.73,0.73 0 0 1 -0.54,-0.23 4.71,4.71 0 0 0 -3.31,-1.31 4.61,4.61 0 0 0 -3.2799997,1.33 0.77,0.77 0 0 1 -1.09,0 0.77,0.77 0 0 1 0,-1.1 6.18,6.18 0 0 1 8.7399997,0 z m -6.31,3.16 a 2.7,2.7 0 1 0 3.82,0 2.68,2.68 0 0 0 -3.82,0 z' id='path120' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3Cpath class='b' d='m 23.725,6.9099997 v 0 a 16.6,16.6 0 0 0 -15.55,-4.4 20.51,20.51 0 0 1 1.86,1.22 15.05,15.05 0 0 1 12.6,4.3000003 0.77,0.77 0 0 0 1.09,0 0.76,0.76 0 0 0 0,-1.1200003 z M 21.265,9.3 a 13,13 0 0 0 -9.19,-3.8300003 v 0 a 2.74,2.74 0 0 1 0.79,1.56 11.43,11.43 0 0 1 7.31,3.3500003 0.83,0.83 0 0 0 1.09,0 0.77,0.77 0 0 0 0,-1.08 z m -2.45,2.46 a 9.63,9.63 0 0 0 -6.37,-2.79 2.7,2.7 0 0 1 -0.38,0.47 l -1.23,1.13 a 8.13,8.13 0 0 1 6.88,2.28 0.75,0.75 0 0 0 0.55,0.23 0.78,0.78 0 0 0 0.55,-0.23 0.76,0.76 0 0 0 0,-1.08 z' id='path122' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_dual_02.svg */
  --dk-ic-30: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24 24' version='1.1' id='svg504' sodipodi:docname='ic_wlanRSSI_dual_03.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata508'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_dual_03_Zeichenfläche 1%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='1920' inkscape:window-height='1137' id='namedview506' showgrid='false' inkscape:zoom='33.37544' inkscape:cx='22.516415' inkscape:cy='14.880615' inkscape:window-x='1912' inkscape:window-y='-8' inkscape:window-maximized='1' inkscape:current-layer='svg504' /%3E%3Cdefs id='defs496'%3E%3Cstyle id='style494'%3E.a{fill:%23b3b3b3;}.b{fill:%23006ec0;}%3C/style%3E%3C/defs%3E%3Ctitle id='title498'%3Eic_wlanRSSI_dual_03_Zeichenfläche 1%3C/title%3E%3Cpath class='a' d='m 23.740112,6.88 v 0 A 16.6,16.6 0 0 0 8.1901123,2.48 20.51,20.51 0 0 1 10.050112,3.7 a 15.05,15.05 0 0 1 12.6,4.3 0.77,0.77 0 0 0 1.09,0 0.76,0.76 0 0 0 0,-1.12 z m -2.46,2.39 a 13,13 0 0 0 -9.19,-3.83 v 0 a 2.74,2.74 0 0 1 0.79,1.56 11.43,11.43 0 0 1 7.31,3.35 0.83,0.83 0 0 0 1.09,0 0.77,0.77 0 0 0 0,-1.08 z' id='path500' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3Cpath class='b' d='m 16.400112,14.201624 a 0.8,0.8 0 0 1 -0.55,1.34 0.73,0.73 0 0 1 -0.54,-0.23 4.71,4.71 0 0 0 -3.31,-1.31 4.61,4.61 0 0 0 -3.2799997,1.33 0.77,0.77 0 0 1 -1.09,0 0.77,0.77 0 0 1 0,-1.1 6.18,6.18 0 0 1 8.7399997,0 z m -6.31,3.16 a 2.7,2.7 0 1 0 3.82,0 2.68,2.68 0 0 0 -3.82,0 z m 8.74,-5.63 a 9.63,9.63 0 0 0 -6.37,-2.7900003 2.7,2.7 0 0 1 -0.38,0.47 l -1.23,1.1300003 a 8.13,8.13 0 0 1 6.88,2.28 0.75,0.75 0 0 0 0.55,0.23 0.78,0.78 0 0 0 0.55,-0.23 0.76,0.76 0 0 0 0,-1.08 z' id='path502' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_dual_03.svg */
  --dk-ic-31: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24 24' version='1.1' id='svg816' sodipodi:docname='ic_wlanRSSI_dual_04.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata820'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_dual_04%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='1920' inkscape:window-height='1137' id='namedview818' showgrid='false' inkscape:zoom='23.6' inkscape:cx='13.594062' inkscape:cy='14.074137' inkscape:window-x='-8' inkscape:window-y='-8' inkscape:window-maximized='1' inkscape:current-layer='svg816' /%3E%3Cdefs id='defs808'%3E%3Cstyle id='style806'%3E.a{fill:%23b3b3b3;}.b{fill:%23006ec0;}%3C/style%3E%3C/defs%3E%3Ctitle id='title810'%3Eic_wlanRSSI_dual_04%3C/title%3E%3Cpath class='a' d='m 23.740112,6.88 v 0 A 16.6,16.6 0 0 0 8.1901123,2.48 20.51,20.51 0 0 1 10.050112,3.7 a 15.05,15.05 0 0 1 12.6,4.3 0.77,0.77 0 0 0 1.09,0 0.76,0.76 0 0 0 0,-1.12 z' id='path812' inkscape:connector-curvature='0' style='fill:%23b3b3b3' /%3E%3Cpath class='b' d='m 16.400112,14.201624 a 0.8,0.8 0 0 1 -0.55,1.34 0.73,0.73 0 0 1 -0.54,-0.23 4.71,4.71 0 0 0 -3.31,-1.31 4.61,4.61 0 0 0 -3.2799997,1.33 0.77,0.77 0 0 1 -1.09,0 0.77,0.77 0 0 1 0,-1.1 6.18,6.18 0 0 1 8.7399997,0 z m -6.31,3.16 a 2.7,2.7 0 1 0 3.82,0 2.68,2.68 0 0 0 -3.82,0 z m 11.19,-8.0900003 a 13,13 0 0 0 -9.19,-3.83 v 0 a 2.74,2.74 0 0 1 0.79,1.56 11.43,11.43 0 0 1 7.31,3.3500003 0.83,0.83 0 0 0 1.09,0 0.77,0.77 0 0 0 0,-1.0800003 z m -2.45,2.4600003 a 9.63,9.63 0 0 0 -6.37,-2.7900003 2.7,2.7 0 0 1 -0.38,0.47 l -1.23,1.1300003 a 8.13,8.13 0 0 1 6.88,2.28 0.75,0.75 0 0 0 0.55,0.23 0.78,0.78 0 0 0 0.55,-0.23 0.76,0.76 0 0 0 0,-1.08 z' id='path814' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_dual_04.svg */
  --dk-ic-32: url("data:image/svg+xml,%3Csvg xmlns:dc='http://purl.org/dc/elements/1.1/' xmlns:cc='http://creativecommons.org/ns%23' xmlns:rdf='http://www.w3.org/1999/02/22-rdf-syntax-ns%23' xmlns:svg='http://www.w3.org/2000/svg' xmlns='http://www.w3.org/2000/svg' xmlns:sodipodi='http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd' xmlns:inkscape='http://www.inkscape.org/namespaces/inkscape' viewBox='0 0 24 24' version='1.1' id='svg992' sodipodi:docname='ic_wlanRSSI_dual_05.svg' width='24' height='24' inkscape:version='0.92.3 (2405546, 2018-03-11)'%3E%3Cmetadata id='metadata996'%3E%3Crdf:RDF%3E%3Ccc:Work rdf:about=''%3E%3Cdc:format%3Eimage/svg+xml%3C/dc:format%3E%3Cdc:type rdf:resource='http://purl.org/dc/dcmitype/StillImage' /%3E%3Cdc:title%3Eic_wlanRSSI_dual_05%3C/dc:title%3E%3C/cc:Work%3E%3C/rdf:RDF%3E%3C/metadata%3E%3Csodipodi:namedview pagecolor='%23ffffff' bordercolor='%23f3f2f1' borderopacity='1' objecttolerance='10' gridtolerance='10' guidetolerance='10' inkscape:pageopacity='0' inkscape:pageshadow='2' inkscape:window-width='1920' inkscape:window-height='1137' id='namedview994' showgrid='false' inkscape:zoom='23.6' inkscape:cx='20.455486' inkscape:cy='12.54821' inkscape:window-x='-8' inkscape:window-y='-8' inkscape:window-maximized='1' inkscape:current-layer='svg992' /%3E%3Cdefs id='defs986'%3E%3Cstyle id='style984'%3E.a{fill:%23006ec0;}%3C/style%3E%3C/defs%3E%3Ctitle id='title988'%3Eic_wlanRSSI_dual_05%3C/title%3E%3Cpath class='a' d='m 16.400112,14.201624 a 0.8,0.8 0 0 1 -0.55,1.34 0.73,0.73 0 0 1 -0.54,-0.23 4.71,4.71 0 0 0 -3.31,-1.31 4.61,4.61 0 0 0 -3.2799997,1.33 0.77,0.77 0 0 1 -1.09,0 0.77,0.77 0 0 1 0,-1.1 6.18,6.18 0 0 1 8.7399997,0 z m -6.31,3.16 a 2.7,2.7 0 1 0 3.82,0 2.68,2.68 0 0 0 -3.82,0 z m 13.65,-10.4800003 v 0 a 16.6,16.6 0 0 0 -15.5499997,-4.4 20.51,20.51 0 0 1 1.8599997,1.22 15.05,15.05 0 0 1 12.6,4.3 0.77,0.77 0 0 0 1.09,0 0.76,0.76 0 0 0 0,-1.12 z m -2.46,2.39 a 13,13 0 0 0 -9.19,-3.83 v 0 a 2.74,2.74 0 0 1 0.79,1.56 11.43,11.43 0 0 1 7.31,3.3500003 0.83,0.83 0 0 0 1.09,0 0.77,0.77 0 0 0 0,-1.0800003 z m -2.45,2.4600003 a 9.63,9.63 0 0 0 -6.37,-2.7900003 2.7,2.7 0 0 1 -0.38,0.47 l -1.23,1.1300003 a 8.13,8.13 0 0 1 6.88,2.28 0.75,0.75 0 0 0 0.55,0.23 0.78,0.78 0 0 0 0.55,-0.23 0.76,0.76 0 0 0 0,-1.08 z' id='path990' inkscape:connector-curvature='0' style='fill:%23006ec0' /%3E%3C/svg%3E"); /* assets/icons/ic_wlanRSSI_dual_05.svg */
  --dk-ic-33: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 9.35 8.39'%3E%3Cdefs%3E%3Cstyle%3E.cls-1{fill:none;}.cls-1,.cls-2{stroke:%23f3f2f1;stroke-miterlimit:10;}.cls-2{fill:%23d49622;stroke-width:0.75px;}.cls-3{fill:%23f3f2f1;opacity:0.2;}%3C/style%3E%3C/defs%3E%3Ctitle%3EElement 1%3C/title%3E%3Cg id='Ebene_2' data-name='Ebene 2'%3E%3Cg id='Ebene_1-2' data-name='Ebene 1'%3E%3Cg id='ic_guest_access'%3E%3Cpath class='cls-1' d='M4.83,4.48H4.48A1.42,1.42,0,0,1,3.16,3V2A1.42,1.42,0,0,1,4.48.5h.35A1.42,1.42,0,0,1,6.16,2V3A1.42,1.42,0,0,1,4.83,4.48Z'/%3E%3Crect class='cls-2' x='0.38' y='2.31' width='8.6' height='5.7' rx='1'/%3E%3Crect class='cls-3' x='6.74' y='2.65' width='1' height='5'/%3E%3Crect class='cls-3' x='1.54' y='2.65' width='1' height='5'/%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_suitcase.svg */
  --dk-ic-34: url("data:image/svg+xml,%3Csvg width='24px' height='24px' viewBox='0 0 24 24' version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Ctitle%3EEB2208F9-1969-4291-BF4B-AB73C3F4AF4A%3C/title%3E%3Cdesc%3ECreated with sketchtool.%3C/desc%3E%3Cg id='Geräteverwaltung' stroke='none' stroke-width='1' fill='none' fill-rule='evenodd'%3E%3Cg id='FD-301-–-Zustände-und-Fehlerzustände' transform='translate(-501.000000, -467.000000)' fill='%23f3f2f1'%3E%3Cg id='2.-Icons-/-1.-Global-/-battery-/-battery_40-10_24px' transform='translate(501.000000, 467.000000)'%3E%3Cpath d='M20,6 C20.5522847,6 21,6.44771525 21,7 L21,17 C21,17.5522847 20.5522847,18 20,18 L5.16,18 L5.15921739,14.7994783 L3,14.8 L3,9.2 L5.15921739,9.19943478 L5.16,6 L20,6 Z M20,7 L6.09877182,7 L6.09801137,10.0821137 L4,10.0826581 L4,13.9169697 L6.09801134,13.9164671 L6.09877188,17 L20,17 L20,7 Z M19,8 L19,16 L15,16 L15,8 L19,8 Z' id='Combined-Shape'%3E%3C/path%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_battery_medium.svg */
  --dk-ic-35: url("data:image/svg+xml,%3Csvg width='24px' height='24px' viewBox='0 0 24 24' version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Ctitle%3EF191C716-EEE2-4360-AFC0-7AAF9D65981A%3C/title%3E%3Cdesc%3ECreated with sketchtool.%3C/desc%3E%3Cg id='Geräteverwaltung' stroke='none' stroke-width='1' fill='none' fill-rule='evenodd'%3E%3Cg id='FD-301-–-Zustände-und-Fehlerzustände' transform='translate(-501.000000, -426.000000)' fill='%23f3f2f1'%3E%3Cg id='2.-Icons-/-1.-Global-/-battery-/-battery_70-40_24px' transform='translate(501.000000, 426.000000)'%3E%3Cpath d='M20,6 C20.5522847,6 21,6.44771525 21,7 L21,17 C21,17.5522847 20.5522847,18 20,18 L5.16,18 L5.15921739,14.7994783 L3,14.8 L3,9.2 L5.15921739,9.19943478 L5.16,6 L20,6 Z M20,7 L6.09877182,7 L6.09801137,10.0821137 L4,10.0826581 L4,13.9169697 L6.09801134,13.9164671 L6.09877188,17 L20,17 L20,7 Z M19,8 L19,16 L11,16 L11,8 L19,8 Z' id='Combined-Shape'%3E%3C/path%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_battery_high.svg */
  --dk-ic-36: url("data:image/svg+xml,%3Csvg width='24px' height='24px' viewBox='0 0 24 24' version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Ctitle%3EEC48F654-D812-440F-9EB9-148327AF7BBC%3C/title%3E%3Cdesc%3ECreated with sketchtool.%3C/desc%3E%3Cg id='Geräteverwaltung' stroke='none' stroke-width='1' fill='none' fill-rule='evenodd'%3E%3Cg id='FD-301-–-Zustände-und-Fehlerzustände' transform='translate(-501.000000, -385.000000)' fill='%23f3f2f1'%3E%3Cg id='2.-Icons-/-1.-Global-/-battery-/-battery_100-70_24px' transform='translate(501.000000, 385.000000)'%3E%3Cpath d='M20,6 C20.5522847,6 21,6.44771525 21,7 L21,17 C21,17.5522847 20.5522847,18 20,18 L5.16,18 L5.15921739,14.7994783 L3,14.8 L3,9.2 L5.15921739,9.19943478 L5.16,6 L20,6 Z M20,7 L6.09877182,7 L6.09801137,10.0821137 L4,10.0826581 L4,13.9169697 L6.09801134,13.9164671 L6.09877188,17 L20,17 L20,7 Z M19,8 L19,16 L7,16 L7,13 L5,13 L5,11 L7,11 L7,8 L19,8 Z' id='Combined-Shape'%3E%3C/path%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_battery_full.svg */
  --dk-ic-37: url("data:image/svg+xml,%3Csvg version='1.1' id='Ebene_2' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink' x='0px' y='0px' width='48.002px' height='48px' viewBox='0 0 48.002 48' enable-background='new 0 0 48.002 48' xml:space='preserve'%3E%3Cg%3E%3Cg%3E%3Cpath fill='%2354ADF2' d='M4.001,9.423v29.153h40V9.423H4.001z'/%3E%3C/g%3E%3Cpath fill='%23FFFFFF' stroke='%23f3f2f1' stroke-width='0.0483' stroke-miterlimit='10' d='M5.905,33.918c0,0,3.692-4.21,5.783-6.3 c1.657,1.916,5.253,6.429,5.253,6.429l12.913-8.685l3.59,3.274l8.652-4.42V36.67H5.905V33.918z'/%3E%3Cpath fill='%23FFCE31' d='M13.58,14.259c-0.145,0-0.32,0.017-0.476,0.029v-3.004h0.964v3.004 C13.912,14.276,13.737,14.259,13.58,14.259z M17.281,16.013l2.113-2.117l-0.678-0.691l-2.128,2.128 c0.135,0.099,0.249,0.212,0.352,0.332C17.069,15.775,17.184,15.894,17.281,16.013z M10.232,15.664 c0.103-0.12,0.216-0.233,0.35-0.332l-2.127-2.128l-0.678,0.692l2.122,2.117C9.996,15.894,10.104,15.775,10.232,15.664z M18.326,18.544c0.012,0.16,0.018,0.316,0.018,0.477c0,0.162-0.006,0.34-0.018,0.479h3v-0.955L18.326,18.544L18.326,18.544z M16.94,22.386c-0.103,0.113-0.217,0.223-0.352,0.317l2.128,2.137l0.678-0.696l-2.113-2.113 C17.184,22.15,17.069,22.269,16.94,22.386z M13.105,23.751v3.007h0.964v-3.007c-0.156,0.024-0.331,0.031-0.488,0.031 C13.436,23.783,13.26,23.776,13.105,23.751z M8.828,19.021c0-0.16,0.007-0.316,0.019-0.477H5.846v0.955h3.001 C8.835,19.361,8.828,19.183,8.828,19.021z M9.899,22.031l-2.122,2.113l0.678,0.696l2.127-2.137 c-0.134-0.095-0.247-0.204-0.35-0.317C10.104,22.269,9.996,22.15,9.899,22.031z M13.581,15.519c-1.929,0-3.495,1.562-3.495,3.502 c0,1.94,1.566,3.498,3.495,3.498c1.938,0,3.505-1.559,3.505-3.498C17.086,17.082,15.52,15.519,13.581,15.519z'/%3E%3C/g%3E%3C/svg%3E"); /* assets/elements/elem_picture.svg */
  --dk-ic-38: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='25' height='25' viewBox='0 0 25 25'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23292929' d='M10.5 0c2.895 0 5.515 1.156 7.412 3.02C19.822 4.895 21 7.488 21 10.35c0 1.768-.45 3.432-1.243 4.89l-.175.308h-.709l.002.101c0 .843-.341 1.605-.893 2.157-.343.343-.767.605-1.241.754.006.078.009.158.009.24 0 .841-.341 1.604-.893 2.156-.084.083-.172.162-.265.235.063.242.095.496.095.758 0 .842-.34 1.605-.893 2.157-.506.506-1.189.835-1.948.886l-.208.007H8.362c-.842 0-1.604-.341-2.156-.893s-.894-1.315-.894-2.157c0-.262.033-.516.095-.758-.092-.073-.18-.152-.264-.235-.552-.552-.893-1.315-.893-2.157 0-.08.003-.161.01-.24-.475-.148-.899-.41-1.242-.753-.552-.552-.893-1.314-.893-2.157l.003-.102h-.71C.517 14.02 0 12.246 0 10.352 0 7.49 1.178 4.896 3.088 3.02 4.985 1.156 7.605 0 10.5 0z' transform='translate(2)'/%3E%3Cpath fill='%23f3f2f1' d='M12.638 20.9c.58 0 1.05.47 1.05 1.05 0 .58-.47 1.05-1.05 1.05H8.362c-.58 0-1.05-.47-1.05-1.05 0-.58.47-1.05 1.05-1.05h4.276zm1.062-3.15c.58 0 1.05.47 1.05 1.05 0 .58-.47 1.05-1.05 1.05H7.3c-.58 0-1.05-.47-1.05-1.05 0-.58.47-1.05 1.05-1.05h6.4zm2.125-3.15c.58 0 1.05.47 1.05 1.05 0 .58-.47 1.05-1.05 1.05H5.175c-.58 0-1.05-.47-1.05-1.05 0-.58.47-1.05 1.05-1.05h10.65zM10.5 2c4.694 0 8.5 3.739 8.5 8.351 0 1.133-.23 2.213-.646 3.198H2.645C2.23 12.564 2 11.484 2 10.35 2 5.74 5.806 2 10.5 2zm0 1.05c-4.127 0-7.438 3.352-7.438 7.435 0 .69.094 1.365.277 2.014H17.66l.1-.392c.116-.527.177-1.07.177-1.622 0-4.083-3.311-7.435-7.438-7.435z' transform='translate(2)'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_lamp_whiteBg.svg */
  --dk-ic-39: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg transform='translate(1 1)'%3E%3Cpath fill='%23f3f2f1' d='M15.533 1C16.343 1 17 1.657 17 2.467v5.408c-.272 0-.536.036-.786.104V2.733c0-.405-.328-.733-.733-.733H7.519c-.371 0-.678.276-.727.634l-.006.1v16.533c0 .37.276.678.634.726l.099.007h7.962c.371 0 .678-.276.727-.634l.006-.1v-5.495c.25.068.514.104.786.104v-.001 5.66c0 .81-.657 1.466-1.467 1.466H7.467C6.657 21 6 20.343 6 19.533V2.467C6 1.657 6.657 1 7.467 1h8.066z'/%3E%3Crect width='9.429' height='18' x='6.786' y='2' fill='%23292929' rx='.733'/%3E%3Cpath fill='%23f3f2f1' d='M10.997.737L11 .803v20.394c0 .405-.328.733-.733.733-.022 0-.045 0-.067-.003l-9.533-.866C.289 21.026 0 20.71 0 20.33V1.67C0 1.29.29.974.667.94L10.2.072c.404-.037.76.26.797.664zM10.214 1L.786 2v18l9.428 1V1z'/%3E%3Cpath fill='%23292929' d='M0.786 2L10.214 1 10.214 21 0.786 20z'/%3E%3Cpath fill='%23f3f2f1' d='M5 1H6V21H5z'/%3E%3Cpath fill='%23f3f2f1' d='M5 6L6 6 6 17 5 17z' transform='rotate(90 5.5 11.5)'/%3E%3C/g%3E%3Cg fill='%23f3f2f1' transform='rotate(90 7.5 16)'%3E%3Cpath fill-rule='nonzero' d='M3.375.5c1.128 0 2.147.467 2.874 1.218l-.527.914C5.172 1.942 4.325 1.5 3.375 1.5s-1.798.442-2.347 1.132L.5 1.719C1.227.967 2.246.5 3.375.5z'/%3E%3Cpath fill-rule='nonzero' d='M3.375 2.5c.763 0 1.459.285 1.988.753l-.516.893c-.366-.397-.89-.646-1.472-.646s-1.107.249-1.472.646l-.516-.893c.53-.468 1.225-.753 1.988-.753z'/%3E%3Ccircle cx='3.375' cy='5.5' r='1'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_sensor_contact.svg */
  --dk-ic-40: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23f3f2f1' d='M18 14c.552 0 1 .448 1 1v6c0 .552-.448 1-1 1H8c-.552 0-1-.448-1-1v-3h6c.513 0 .936-.386.993-.883L14 17v-3h4z'/%3E%3Cpath fill='%23292929' d='M18 15v6H8v-3h5c.513 0 .936-.386.993-.883L14 17v-2h4z'/%3E%3Crect width='12' height='8' x='1' y='9' fill='%23f3f2f1' rx='1'/%3E%3Cpath fill='%23292929' d='M2 10H12V16H2z'/%3E%3Cg fill='%23f3f2f1' fill-rule='nonzero'%3E%3Cpath d='M6.617 0c2.554 0 4.879.982 6.617 2.59l-1.062 1.06C10.706 2.315 8.757 1.5 6.617 1.5c-2.14 0-4.088.814-5.554 2.15L0 2.59C1.738.981 4.063 0 6.617 0z' transform='translate(10 2)'/%3E%3Cpath d='M6.617 3c1.725 0 3.3.647 4.493 1.712l-1.063 1.063C9.127 4.981 7.928 4.5 6.617 4.5s-2.51.48-3.43 1.275L2.124 4.712C3.318 3.647 4.892 3 6.617 3zM6.617 6c.897 0 1.72.315 2.365.84l-1.07 1.07c-.366-.258-.813-.41-1.295-.41s-.928.152-1.295.41l-1.07-1.07C4.897 6.314 5.72 6 6.617 6z' transform='translate(10 2)'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_otherDevice.svg */
  --dk-ic-41: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='18' height='18' viewBox='0 0 18 18'%3E%3Cpath fill='%23f3f2f1' opacity='0.73' d='M9 0a9 9 0 1 1 0 18A9 9 0 0 1 9 0zm0 1.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z'/%3E%3C/svg%3E"); /* assets/icons/ic_radiobutton_outlined.svg */
  --dk-ic-42: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='18' height='18' viewBox='0 0 18 18'%3E%3Cg fill='%23f3f2f1' fill-rule='evenodd'%3E%3Cpath d='M9 0a9 9 0 1 1 0 18A9 9 0 0 1 9 0zm0 1.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z' opacity='.2'/%3E%3Ccircle cx='4.88' cy='4.88' r='4.88' opacity='.2' transform='translate(4.13 4.13)'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_radiobutton_filled_disabled.svg */
  --dk-ic-43: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='18' height='18' viewBox='0 0 18 18'%3E%3Cpath fill='%23f3f2f1' opacity='0.2' d='M9 0a9 9 0 1 1 0 18A9 9 0 0 1 9 0zm0 1.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z'/%3E%3C/svg%3E"); /* assets/icons/ic_radiobutton_outlined_disabled.svg */
  --dk-ic-44: url("data:image/svg+xml,%3Csvg width='18' height='18' viewBox='0 0 18 18' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M16 0a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V2a2 2 0 0 1 2-2h14zm-.5 1.5h-13a1 1 0 0 0-1 1v13a1 1 0 0 0 1 1h13a1 1 0 0 0 1-1v-13a1 1 0 0 0-1-1z' fill='%23f3f2f1' fill-rule='evenodd' fill-opacity='.73'/%3E%3C/svg%3E"); /* assets/icons/ic_checkbox_outlined.svg */
  --dk-ic-45: url("data:image/svg+xml,%3Csvg width='18' height='18' viewBox='0 0 18 18' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Crect width='18' height='18' rx='2' fill='%23f3f2f1' fill-opacity='.2'/%3E%3Cg fill='%23292929' fill-rule='nonzero'%3E%3Cpath d='m3.793 8.205 4.034 4.034a1.125 1.125 0 1 1-1.591 1.59L2.202 9.796a1.125 1.125 0 0 1 1.59-1.59z'/%3E%3Cpath d='M15.798 5.858 7.827 13.83a1.125 1.125 0 0 1-1.591-1.591l7.971-7.972a1.125 1.125 0 1 1 1.591 1.591z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_checkbox_filled_disabled.svg */
  --dk-ic-46: url("data:image/svg+xml,%3Csvg width='18' height='18' viewBox='0 0 18 18' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M16 0a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V2a2 2 0 0 1 2-2h14zm-.5 1.5h-13a1 1 0 0 0-1 1v13a1 1 0 0 0 1 1h13a1 1 0 0 0 1-1v-13a1 1 0 0 0-1-1z' fill='%23f3f2f1' fill-rule='evenodd' fill-opacity='.2'/%3E%3C/svg%3E"); /* assets/icons/ic_checkbox_outlined_disabled.svg */
  --dk-ic-47: url("data:image/svg+xml,%3Csvg width='18' height='18' viewBox='0 0 18 18' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath d='M16 0a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V2a2 2 0 0 1 2-2h14zm-.5 1.5h-13a1 1 0 0 0-1 1v13a1 1 0 0 0 1 1h13a1 1 0 0 0 1-1v-13a1 1 0 0 0-1-1z' fill='%23f3f2f1' fill-opacity='.73'/%3E%3Crect width='10.688' height='1.688' rx='.844' x='3.656' y='8.156' fill='%231577CF' fill-rule='nonzero'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_checkbox_indeterminate.svg */
  --dk-ic-48: url("data:image/svg+xml,%3Csvg width='18' height='18' viewBox='0 0 18 18' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='%23f3f2f1' fill-rule='evenodd' fill-opacity='.2'%3E%3Cpath d='M16 0a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V2a2 2 0 0 1 2-2h14zm-.5 1.5h-13a1 1 0 0 0-1 1v13a1 1 0 0 0 1 1h13a1 1 0 0 0 1-1v-13a1 1 0 0 0-1-1z'/%3E%3Crect width='10.688' height='1.688' rx='.844' x='3.656' y='8.156' fill-rule='nonzero'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_checkbox_indeterminate_disabled.svg */
  --dk-ic-49: url("data:image/svg+xml,%3Csvg width='20px' height='20px' viewBox='0 0 20 20' version='1.1' xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Ctitle%3E03E19525-10E0-4264-A0C9-34D6FB61208E%3C/title%3E%3Cdefs%3E%3Cpath d='M10,0 C4.48,0 0,4.48 0,10 C0,15.52 4.48,20 10,20 C15.52,20 20,15.52 20,10 C20,4.48 15.52,0 10,0 Z M10,18 C5.58,18 2,14.42 2,10 C2,5.58 5.58,2 10,2 C14.42,2 18,5.58 18,10 C18,14.42 14.42,18 10,18 Z' id='path-1'%3E%3C/path%3E%3C/defs%3E%3Cg id='Components' stroke='none' stroke-width='1' fill='none' fill-rule='evenodd'%3E%3Cg id='Android-/-Controls-/-Select-/-2.-Radio-Buttons-/-2.-Unselected-/-1.-Enabled'%3E%3Cmask id='mask-2' fill='%23292929'%3E%3Cuse xlink:href='%23path-1'%3E%3C/use%3E%3C/mask%3E%3Cuse id='icon/toggle/radio_button_unchecked_24px' fill='%23f3f2f1' xlink:href='%23path-1'%3E%3C/use%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_radio.svg */
  --dk-ic-50: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 21.62 16.94'%3E%3Cdefs%3E%3Cstyle%3E.cls-1{fill:%23c7e7ff;}.cls-2,.cls-4{fill:none;}.cls-2{stroke:%2371ab4b;}.cls-2,.cls-4,.cls-5{stroke-miterlimit:10;}.cls-3{fill:%2371ab4b;}.cls-4,.cls-5{stroke:%23f3f2f1;}.cls-5{fill:%23d49622;stroke-width:0.75px;}.cls-6{fill:%23f3f2f1;opacity:0.2;}%3C/style%3E%3C/defs%3E%3Ctitle%3EElement 3%3C/title%3E%3Cg id='Ebene_2' data-name='Ebene 2'%3E%3Cg id='Ebene_1-2' data-name='Ebene 1'%3E%3Ccircle class='cls-1' cx='7.56' cy='7.59' r='7.5'/%3E%3Cpath class='cls-2' d='M14.62,7.6a7.06,7.06,0,0,1-7,7.08h0a6.94,6.94,0,0,1-4.27-1.45A7.07,7.07,0,0,1,.54,8.32a5.79,5.79,0,0,1,0-.72,6.88,6.88,0,0,1,.61-2.88A7,7,0,0,1,2.8,2.36,7.24,7.24,0,0,1,4,1.48,7,7,0,0,1,7.45.5h.11a6.94,6.94,0,0,1,3.53,1,7,7,0,0,1,3.19,4A7.17,7.17,0,0,1,14.62,7.6Z'/%3E%3Cpath class='cls-3' d='M14.7,5.77c-.06,1.44-.87.92-1.17,1.37s-.47.09-.71.07-.36,0-.89-.12a2.88,2.88,0,0,1-.6-.15,1.6,1.6,0,0,1-.9-.53c-.42-.4-.4-.17-.7-.36s-.09.17.28.64a2,2,0,0,0,1.36.86c.47,0,.56.06.32.56s-.51.57-.47.83-1.49,1.35-1.38,2.18a2.62,2.62,0,0,1-.45,2,2,2,0,0,0-.41,1,4.61,4.61,0,0,1-.52.87,6.22,6.22,0,0,1-.86.06c0-.07,0-.15-.07-.24S6.87,13,6.72,12.69s.19-.52.19-.88,0-.39-.42-1,.21-.93-.13-1-.43-.18-.75-.26-1.09.35-1.36.22a4.92,4.92,0,0,1-.9-1.37c-.1-.24.6-1.44.58-1.83s.7-.61.83-.83.13,0,.32.09.4,0,.82-.19.5-.12.59,0-.07.23,0,.4.5,0,.69.16a1.26,1.26,0,0,0,.56.13l.11-.22a5.53,5.53,0,0,0,.91.2A1.29,1.29,0,0,0,9.45,6c.13-.17,0-.32-.27-.3s-.2,0-.54-.11a.42.42,0,0,1-.32-.43.8.8,0,0,0-.23-.11C8,5,7.92,4.91,7.94,5A2.07,2.07,0,0,1,8,5.45c0,.17-.08.27-.27.21s-.2-.51-.24-.68-.6-.3-.6-.3l.43.52-.21.29,0-.21-.69-.56-.75.21s-.36.52-.43.67-.55.06-.72,0,0-.74,0-.74l.2,0,.61.06a2.07,2.07,0,0,0-.17-.57,1.65,1.65,0,0,0-.11-.23.19.19,0,0,0,.19.06c.24-.07.27-.12.46-.39s.45-.24.62-.41.3.17.37.21a1.91,1.91,0,0,0,.76-.17A.89.89,0,0,0,7.87,3a.36.36,0,0,0-.06-.45c-.15-.19-.21-.08-.45.05s-.13.08-.17.56-.17.1-.3.15-.13-.14-.23-.44S6.44,3,6.22,3s-.2-.17-.14-.44.46-.27.71-.59a1.84,1.84,0,0,1,1.38-.47c.49,0,.71.74.71.74l.53-.29.43-.18,1.47-.65a7.41,7.41,0,0,1,3.38,4.18A2.72,2.72,0,0,1,14.7,5.77ZM3.76,1.13l.66.24.15,1.1L7.28,1,7.44.09A7.4,7.4,0,0,0,3.76,1.13Zm-1.25.93A7.3,7.3,0,0,0,.71,4.55a5.73,5.73,0,0,0,.85-.46c.95-.59.95-.22,1.54-.66C3.48,3.14,2.93,2.48,2.51,2.06Zm1,9c-.08-.43-1.25-.51-1.25-.51l-.51-.66L.1,8.36A7.49,7.49,0,0,0,3,13.56c.08-.38,0-.75.07-1.22.08-.81.44-.81.44-.81Z'/%3E%3Cg id='ic_guest_access'%3E%3Cpath class='cls-4' d='M17.1,13h-.35a1.42,1.42,0,0,1-1.32-1.5v-1a1.42,1.42,0,0,1,1.32-1.5h.35a1.42,1.42,0,0,1,1.33,1.5v1A1.42,1.42,0,0,1,17.1,13Z'/%3E%3Crect class='cls-5' x='12.65' y='10.86' width='8.6' height='5.7' rx='1'/%3E%3Crect class='cls-6' x='19.01' y='11.2' width='1' height='5'/%3E%3Crect class='cls-6' x='13.81' y='11.2' width='1' height='5'/%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_globe_suitcase.svg */
  --dk-ic-51: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 21.75 18.84'%3E%3Cdefs%3E%3Cstyle%3E.cls-1{fill:%23c7e7ff;}.cls-2,.cls-4{fill:none;}.cls-2{stroke:%2371ab4b;}.cls-2,.cls-4,.cls-5{stroke-miterlimit:10;}.cls-3{fill:%2371ab4b;}.cls-4,.cls-5{stroke:%23f3f2f1;}.cls-5{fill:%23d49622;stroke-width:0.75px;}.cls-6,.cls-8{fill:%23f3f2f1;}.cls-6{opacity:0.2;}.cls-7{fill:%23fff;}%3C/style%3E%3C/defs%3E%3Ctitle%3EElement 1%3C/title%3E%3Cg id='Ebene_2' data-name='Ebene 2'%3E%3Cg id='Ebene_1-2' data-name='Ebene 1'%3E%3Ccircle class='cls-1' cx='7.56' cy='9.49' r='7.5'/%3E%3Cpath class='cls-2' d='M14.62,9.49a7.06,7.06,0,0,1-7,7.09h0a6.94,6.94,0,0,1-4.27-1.45A7.07,7.07,0,0,1,.54,10.22a5.85,5.85,0,0,1,0-.73A7.13,7.13,0,0,1,2.8,4.26,7.24,7.24,0,0,1,4,3.38a6.93,6.93,0,0,1,3.47-1h.11a6.94,6.94,0,0,1,3.53,1,7,7,0,0,1,3.19,4A7.15,7.15,0,0,1,14.62,9.49Z'/%3E%3Cpath class='cls-3' d='M14.7,7.67c-.06,1.44-.87.92-1.17,1.37s-.47.09-.71.07-.36,0-.89-.12a2.88,2.88,0,0,1-.6-.15,1.6,1.6,0,0,1-.9-.53c-.42-.4-.4-.17-.7-.37s-.09.18.28.65a2,2,0,0,0,1.36.86c.47,0,.56.06.32.56s-.51.57-.47.83S9.73,12.19,9.84,13a2.59,2.59,0,0,1-.45,2,2,2,0,0,0-.41,1,4.94,4.94,0,0,1-.52.87A6.22,6.22,0,0,1,7.6,17c0-.07,0-.15-.07-.24s-.66-1.87-.81-2.16.19-.52.19-.88,0-.39-.42-1,.21-.93-.13-1-.43-.18-.75-.26-1.09.35-1.36.22a4.92,4.92,0,0,1-.9-1.37c-.1-.24.6-1.44.58-1.83s.7-.61.83-.83.13,0,.32.08.4,0,.82-.18.5-.12.59,0-.07.23,0,.4.5,0,.69.16a1.26,1.26,0,0,0,.56.13L7.9,8a5.53,5.53,0,0,0,.91.2,1.29,1.29,0,0,0,.64-.32c.13-.17,0-.32-.27-.31s-.2,0-.54-.1a.42.42,0,0,1-.32-.43A.8.8,0,0,0,8.09,7c-.11,0-.17-.15-.15,0A2.32,2.32,0,0,1,8,7.35c0,.17-.08.27-.27.21s-.2-.51-.24-.68-.6-.31-.6-.31l.43.52-.21.3,0-.21-.69-.56-.75.21s-.36.52-.43.67-.55.06-.72,0,0-.74,0-.74l.2,0,.61.06a2.07,2.07,0,0,0-.17-.57A1.65,1.65,0,0,0,5.15,6a.19.19,0,0,0,.19.06c.24-.07.27-.12.46-.39s.45-.24.62-.41.3.17.37.21a1.91,1.91,0,0,0,.76-.17.94.94,0,0,0,.32-.43.36.36,0,0,0-.06-.45c-.15-.19-.21-.09-.45,0s-.13.08-.17.55-.17.11-.3.16S6.76,5,6.66,4.73s-.22.11-.44.15-.2-.17-.14-.44.46-.27.71-.59a1.84,1.84,0,0,1,1.38-.47c.49,0,.71.74.71.74l.53-.29.43-.19L11.31,3a7.41,7.41,0,0,1,3.38,4.18A2.72,2.72,0,0,1,14.7,7.67ZM3.76,3l.66.24.15,1.1L7.28,2.9,7.44,2A7.4,7.4,0,0,0,3.76,3ZM2.51,4A7.3,7.3,0,0,0,.71,6.45,5.73,5.73,0,0,0,1.56,6c.95-.59.95-.22,1.54-.66C3.48,5,2.93,4.38,2.51,4Zm1,9c-.08-.43-1.25-.51-1.25-.51l-.51-.66L.1,10.26A7.49,7.49,0,0,0,3,15.46c.08-.38,0-.75.07-1.22.08-.81.44-.81.44-.81Z'/%3E%3Cg id='ic_guest_access'%3E%3Cpath class='cls-4' d='M17.1,14.93h-.35a1.42,1.42,0,0,1-1.32-1.5v-1A1.42,1.42,0,0,1,16.75,11h.35a1.42,1.42,0,0,1,1.33,1.5v1A1.42,1.42,0,0,1,17.1,14.93Z'/%3E%3Crect class='cls-5' x='12.65' y='12.76' width='8.6' height='5.7' rx='1'/%3E%3Crect class='cls-6' x='19.01' y='13.1' width='1' height='5'/%3E%3Crect class='cls-6' x='13.81' y='13.1' width='1' height='5'/%3E%3C/g%3E%3Cg id='owe_on' data-name='owe on'%3E%3Crect id='bgr' class='cls-7' x='12.15' width='9.6' height='10' rx='1.3'/%3E%3Cpath class='cls-8' d='M14.42,3.82a1.33,1.33,0,0,0-1.33,1.34v2.6A1.33,1.33,0,0,0,14.42,9.1h4.93a1.34,1.34,0,0,0,1.34-1.34V5.16a1.34,1.34,0,0,0-1.34-1.34Zm3.09,2.81V7.71a.21.21,0,0,1-.21.21h-.83a.21.21,0,0,1-.21-.21V6.63a1,1,0,1,1,1.61-.75A1,1,0,0,1,17.51,6.63Z'/%3E%3Cpath class='cls-4' d='M14.89,3.83v-1a1.59,1.59,0,0,1,1.67-1.5h.65a1.6,1.6,0,0,1,1.68,1.5v1'/%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_globe_suitcasePadlock.svg */
  --dk-ic-52: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 21.62 16.94' version='1.1'%3E%3Cdefs id='defs12'%3E%3Cstyle id='style10'%3E.cls-1{fill:%23c7e7ff;}.cls-2,.cls-4{fill:none;}.cls-2{stroke:%2371ab4b;}.cls-2,.cls-4,.cls-5{stroke-miterlimit:10;}.cls-3{fill:%2371ab4b;}.cls-4,.cls-5{stroke:%23f3f2f1;}.cls-5{fill:%23d49622;stroke-width:0.75px;}.cls-6{fill:%23f3f2f1;opacity:0.2;}%3C/style%3E%3ClinearGradient gradientUnits='userSpaceOnUse' gradientTransform='matrix(0.91,-0.41,-0.41,-0.91,53.4,-761.9)' y2='-675.45' x2='-359.44' y1='-686.42' x1='-359.3' id='Unbenannter_Verlauf_55'%3E%3Cstop id='stop41' stop-color='%2384ee7c' offset='0' /%3E%3Cstop id='stop43' stop-color='%237bcd44' offset='0.46' /%3E%3Cstop id='stop45' stop-color='%2371a351' offset='0.8' /%3E%3C/linearGradient%3E%3ClinearGradient gradientUnits='userSpaceOnUse' gradientTransform='rotate(47.97,5.4318111,4.0992409)' y2='6.51' x2='6.83' y1='1.68' x1='4.03' id='Unbenannter_Verlauf_101'%3E%3Cstop id='stop48' stop-opacity='0.7' stop-color='%23fff' offset='0' /%3E%3Cstop id='stop50' stop-opacity='0.1' stop-color='%23fff' offset='0.87' /%3E%3C/linearGradient%3E%3C/defs%3E%3Ctitle id='title14'%3EElement 3%3C/title%3E%3Cg id='layer1' style='display:inline'%3E%3Cg id='layer2'/%3E%3Cg data-name='Ebene 2' id='Ebene_2-3' transform='matrix(1.2465577,0,0,1.2465577,0.0690231,0.09054072)'%3E%3Cg data-name='Ebene 1' id='Ebene_1-2-6'%3E%3Cg id='ic_led_green'%3E%3Cpath id='path57' d='M 6,11.5 A 5.38,5.38 0 0 1 1,8.3 5.61,5.61 0 0 1 3.67,1 6,6 0 0 1 6,0.5 5.4,5.4 0 0 1 11,3.7 5.12,5.12 0 0 1 11.1,7.9 5.57,5.57 0 0 1 8.19,11 5.5,5.5 0 0 1 6,11.5 Z' class='cls-1' style='fill:url(%23Unbenannter_Verlauf_55);stroke:%237cb259;stroke-miterlimit:10' /%3E%3Cellipse id='ellipse59' transform='rotate(-47.97,5.4323364,4.0997626)' ry='2.73' rx='3.3199999' cy='4.0999999' cx='5.4299998' class='cls-2' style='fill:url(%23Unbenannter_Verlauf_101);stroke:none' /%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/g%3E%3Cg id='Ebene_2' data-name='Ebene 2'%3E%3Cg id='Ebene_1-2' data-name='Ebene 1'%3E%3Cg id='ic_guest_access'%3E%3Cpath class='cls-4' d='M17.1,13h-.35a1.42,1.42,0,0,1-1.32-1.5v-1a1.42,1.42,0,0,1,1.32-1.5h.35a1.42,1.42,0,0,1,1.33,1.5v1A1.42,1.42,0,0,1,17.1,13Z' id='path22' /%3E%3Crect class='cls-5' x='12.65' y='10.86' width='8.6' height='5.7' rx='1' id='rect24' /%3E%3Crect class='cls-6' x='19.01' y='11.2' width='1' height='5' id='rect26' /%3E%3Crect class='cls-6' x='13.81' y='11.2' width='1' height='5' id='rect28' /%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_led_green_suitcase.svg */
  --dk-ic-53: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 9.6 10'%3E%3Cdefs%3E%3Cstyle%3E.cls-1{fill:%23292929;}.cls-2{fill:%23f3f2f1;}.cls-3{fill:none;stroke:%23f3f2f1;stroke-miterlimit:10;}%3C/style%3E%3C/defs%3E%3Ctitle%3EElement 1%3C/title%3E%3Cg id='Ebene_2' data-name='Ebene 2'%3E%3Cg id='Ebene_1-2' data-name='Ebene 1'%3E%3Cg id='owe_on' data-name='owe on'%3E%3Crect id='bgr' class='cls-1' width='9.6' height='10' rx='1.3'/%3E%3Cpath class='cls-2' d='M2.27,3.82A1.34,1.34,0,0,0,.94,5.16v2.6A1.34,1.34,0,0,0,2.27,9.1H7.21A1.34,1.34,0,0,0,8.54,7.76V5.16A1.34,1.34,0,0,0,7.21,3.82ZM5.36,6.63V7.71a.21.21,0,0,1-.21.21H4.33a.21.21,0,0,1-.21-.21V6.63a1,1,0,0,1-.37-.75,1,1,0,0,1,2,0A1,1,0,0,1,5.36,6.63Z'/%3E%3Cpath class='cls-3' d='M2.74,3.83v-1a1.59,1.59,0,0,1,1.67-1.5h.66a1.59,1.59,0,0,1,1.67,1.5v1'/%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_padlock_badge_closed.svg */
  --dk-ic-54: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 20.49 18.81'%3E%3Cdefs%3E%3Cstyle%3E.cls-1{fill:none;}.cls-1,.cls-2{stroke:%23f3f2f1;stroke-miterlimit:10;}.cls-2{fill:%23d49622;stroke-width:0.75px;}.cls-3,.cls-5{fill:%23f3f2f1;}.cls-3{opacity:0.2;isolation:isolate;}.cls-4{fill:%23fff;}%3C/style%3E%3C/defs%3E%3Ctitle%3Eillu_onboarding_smart_home_Element 2%3C/title%3E%3Cg id='Ebene_2' data-name='Ebene 2'%3E%3Cg id='Ebene_1-2' data-name='Ebene 1'%3E%3Cg id='ic_guest_access' data-name='ic guest access'%3E%3Cpath class='cls-1' d='M9.65,8.69H8.92A3,3,0,0,1,6.17,5.56V3.48A3,3,0,0,1,8.92.5h.73a3,3,0,0,1,2.77,3.12V5.71A3,3,0,0,1,9.65,8.69Z'/%3E%3Crect class='cls-2' x='0.38' y='4.17' width='17.92' height='11.87' rx='2.08'/%3E%3Crect class='cls-3' x='13.63' y='4.88' width='2.08' height='10.42'/%3E%3Crect class='cls-3' x='2.79' y='4.88' width='2.08' height='10.42'/%3E%3C/g%3E%3Cpath id='bgr' class='cls-4' d='M14.07,12.47h2.77c.28,0,.51.31.51.69v3.95c0,.39-.23.7-.51.7H14.07c-.28,0-.51-.31-.51-.7V13.16C13.56,12.78,13.79,12.47,14.07,12.47Z'/%3E%3Cpath class='cls-5' d='M12.24,11.86a1.75,1.75,0,0,0-1.75,1.75h0V17a1.75,1.75,0,0,0,1.73,1.77h6.5A1.77,1.77,0,0,0,20.49,17h0V13.62a1.76,1.76,0,0,0-1.77-1.76H12.24Zm4.06,3.7V17a.27.27,0,0,1-.28.27H14.93a.27.27,0,0,1-.27-.27V15.56a1.29,1.29,0,1,1,1.64,0Z'/%3E%3Cpath class='cls-1' d='M12.85,11.87V10.56a2.1,2.1,0,0,1,2.2-2h.86a2.11,2.11,0,0,1,2.21,2v1.31'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_suitcasePadlock.svg */
  --dk-ic-55: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 15.89 14.8'%3E%3Cdefs%3E%3Cstyle%3E.cls-1{fill:%23c7e7ff;}.cls-2{fill:%2371ab4b;}.cls-3{fill:%23fff;}.cls-4{fill:%23f3f2f1;}%3C/style%3E%3C/defs%3E%3Cg id='Ebene_2' data-name='Ebene 2'%3E%3Cg id='Ebene_2-2' data-name='Ebene 2'%3E%3Cg id='ic_earth_speedometer_star'%3E%3Cpath class='cls-1' d='M8,14a7,7,0,1,1,7-7A7,7,0,0,1,8,14Z'/%3E%3Cpath class='cls-2' d='M14.48,5.42c-.06,1.25-.78.79-1,1.19s-.42.07-.64.06a3.45,3.45,0,0,1-.79-.1c-.47-.1-.37-.11-.54-.13a1.43,1.43,0,0,1-.8-.47c-.38-.35-.36-.14-.63-.32s-.08.15.25.56A1.78,1.78,0,0,0,11.5,7c.42,0,.5.06.28.49s-.45.5-.42.72S10,9.39,10.13,10.12a2.22,2.22,0,0,1-.41,1.73,1.69,1.69,0,0,0-.36.92,4.12,4.12,0,0,1-.47.75,5,5,0,0,1-.77,0,.42.42,0,0,0,0-.2c-.05-.07-.59-1.63-.73-1.89s.17-.45.17-.76,0-.34-.38-.86S7.32,9,7,9a4.67,4.67,0,0,1-.66-.23c-.29-.07-1,.3-1.22.19a3.84,3.84,0,0,1-.8-1.19c-.09-.21.53-1.26.51-1.59s.63-.54.74-.73.12,0,.29.08.36,0,.73-.17.46-.1.53,0-.06.2,0,.35.46,0,.63.13A1,1,0,0,0,8.25,6l.1-.19a4.59,4.59,0,0,0,.82.17,1.14,1.14,0,0,0,.57-.28c.12-.15,0-.28-.24-.26s-.18,0-.48-.09a.4.4,0,0,1-.29-.38.67.67,0,0,0-.21-.09c-.09,0-.15-.13-.13,0a2.32,2.32,0,0,1,.07.38c0,.14-.07.23-.24.18S8,5,8,4.8s-.54-.26-.54-.26L8,4.91l-.2.26V5l-.62-.5-.66.18s-.33.46-.39.59-.5.05-.65,0,0-.65,0-.65h.18l.54.06A1.8,1.8,0,0,0,6,4.18L6,4a.15.15,0,0,0,.16,0c.21-.06.25-.1.42-.34s.4-.2.55-.35.27.15.33.18a2,2,0,0,0,.68-.15A.84.84,0,0,0,8.37,3a.33.33,0,0,0-.06-.4c-.13-.16-.19-.07-.4,0s-.11.07-.15.48-.15.09-.27.13-.12-.11-.21-.38S7.09,3,6.89,3s-.18-.15-.12-.39.4-.23.63-.51a1.66,1.66,0,0,1,1.24-.41c.43,0,.63.64.63.64l.47-.25.39-.16,1.31-.56a6.48,6.48,0,0,1,3,3.64A2,2,0,0,1,14.48,5.42Zm-9.79-4,.59.21.13,1L7.84,1.26,8,.47a6.55,6.55,0,0,0-3.26.9Zm-1.12.81A6.35,6.35,0,0,0,2,4.35,5.89,5.89,0,0,0,2.72,4c.85-.51.85-.19,1.38-.58.34-.29-.15-.87-.53-1.24ZM4.43,10c-.07-.38-1.12-.44-1.12-.44L2.86,9,1.42,7.67A6.44,6.44,0,0,0,4,12.2a7.55,7.55,0,0,0,.07-1.06c.07-.71.4-.71.4-.71Z'/%3E%3Cpath class='cls-2' d='M8,14a7,7,0,1,1,7-7A7,7,0,0,1,8,14ZM8,.93A6.07,6.07,0,1,0,14,7h0A6.07,6.07,0,0,0,8,.93Z'/%3E%3Cpath class='cls-3' d='M15.89,12.54a7.33,7.33,0,0,1-.37,2.26H2a7,7,0,0,1-.37-2.26,4.63,4.63,0,0,1,0-.65,5.79,5.79,0,0,1,.26-1.39,7.15,7.15,0,0,1,14,2Z'/%3E%3Cpath class='cls-4' d='M13.12,7.86a5.85,5.85,0,0,0-2-1.28,5.91,5.91,0,0,0-2.45-.5,6.4,6.4,0,0,0-4,1.49,1.75,1.75,0,0,0-.24.23,3.37,3.37,0,0,1,1.09.5l.09-.07.26-.17a5.12,5.12,0,0,1,2.89-.88,5.19,5.19,0,0,1,1.94.37,5,5,0,0,1,1.63,1l1.17-.33A2.94,2.94,0,0,0,13.12,7.86Zm1.63,2.52-.85.85a4.91,4.91,0,0,1,.16,1.27,5.29,5.29,0,0,1-.32,1.8h1.12a6.3,6.3,0,0,0-.11-3.91Z'/%3E%3Cpath class='cls-4' d='M9.78,10.3l1.43,2.23,3.6-3.64Zm.48,1.82a2.06,2.06,0,0,0-.21-.48A1.64,1.64,0,0,0,9.12,11a1.84,1.84,0,0,0-.41-.05A1.4,1.4,0,0,0,8.3,11a1.59,1.59,0,0,0-1.11,1,1.27,1.27,0,0,0-.06.28,1.78,1.78,0,0,0,0,.65,1.45,1.45,0,0,0,.11.29,1.58,1.58,0,0,0,1.43.9,1.52,1.52,0,0,0,.42-.06,1.59,1.59,0,0,0,1.23-1.55,1.52,1.52,0,0,0-.06-.42Z'/%3E%3Ccircle class='cls-3' cx='3.5' cy='10.92' r='3.5'/%3E%3Cpolygon class='cls-4' points='3.5 7.71 4.45 9.63 6.56 9.93 5.03 11.43 5.39 13.53 3.5 12.54 1.61 13.53 1.97 11.43 0.44 9.93 2.55 9.63 3.5 7.71'/%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_earth_speedometer_star.svg */
  --dk-ic-56: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 15.8'%3E%3Cdefs%3E%3Cstyle%3E.cls-1{fill:%23c7e7ff;}.cls-2{fill:%2371ab4b;}.cls-3{fill:%23fff;}.cls-4{fill:%23f3f2f1;}%3C/style%3E%3C/defs%3E%3Cg id='Ebene_2' data-name='Ebene 2'%3E%3Cg id='Ebene_2-2' data-name='Ebene 2'%3E%3Cg id='ic_earth_speedometer_star_outlined'%3E%3Cpath class='cls-1' d='M8,15a7,7,0,1,1,7-7A7,7,0,0,1,8,15Z'/%3E%3Cpath class='cls-2' d='M8,1a7,7,0,1,0,7,7A7,7,0,0,0,8,1ZM4.12,12.66c0-.17,0-.34,0-.52.07-.71.4-.71.4-.71L4.48,11c-.07-.38-1.12-.44-1.12-.44L2.91,10l-.86-.79A6.08,6.08,0,0,1,2.71,5l.06,0c.85-.51.85-.19,1.38-.58.25-.21,0-.58-.22-.91A5.69,5.69,0,0,1,5.24,2.6l.09,0,.13,1L7.89,2.26l.05-.33H8a6,6,0,0,1,2.84.71l-.66.28-.39.16-.47.25s-.2-.64-.63-.64a1.66,1.66,0,0,0-1.24.41c-.23.28-.57.27-.63.51S6.74,4,6.94,4s.3-.39.39-.12.09.42.21.38.23.28.27-.13-.06-.36.15-.48.27-.21.4,0a.33.33,0,0,1,.06.4.84.84,0,0,1-.28.34,2,2,0,0,1-.68.15c-.06,0-.18-.33-.33-.18s-.38.11-.55.35-.21.28-.42.34A.15.15,0,0,1,6,5l0,.18a1.8,1.8,0,0,1,.15.5l-.54-.06H5.48s-.15.6,0,.65.59.13.65,0,.39-.59.39-.59l.66-.18L7.8,6v.17L8,5.91l-.48-.37s.51.11.54.26,0,.55.21.6.24,0,.24-.18a2.53,2.53,0,0,0-.07-.38c0-.13,0,0,.13,0a.67.67,0,0,1,.21.09.39.39,0,0,0,.29.38c.3.09.24.11.48.09s.36.11.24.26a1.14,1.14,0,0,1-.57.28,4.59,4.59,0,0,1-.82-.17L8.3,7a1,1,0,0,1-.49-.12c-.17-.13-.57,0-.63-.13s.07-.25,0-.35-.16-.17-.53,0-.56.25-.73.17-.18-.27-.29-.08-.76.4-.74.73-.6,1.38-.51,1.59A3.84,3.84,0,0,0,5.18,10c.22.11.93-.26,1.22-.19a4.67,4.67,0,0,0,.66.23c.31,0-.26.29.12.81s.38.55.38.86-.31.5-.17.76.45,1.17.63,1.64H8A6,6,0,0,1,4.12,12.66Zm5.19,1.26c0-.05.07-.09.1-.15a1.72,1.72,0,0,1,.36-.92,2.22,2.22,0,0,0,.41-1.73c-.1-.73,1.26-1.69,1.23-1.91s.2-.29.42-.72S12,8,11.55,8a1.78,1.78,0,0,1-1.17-.79c-.33-.41-.52-.74-.25-.56s.25,0,.63.32a1.43,1.43,0,0,0,.8.47c.17,0,.07,0,.54.13a3.45,3.45,0,0,0,.79.1c.22,0,.42.34.64-.06.1-.18.31-.19.5-.26a4.73,4.73,0,0,1,0,.65A6.07,6.07,0,0,1,9.31,13.92Z'/%3E%3Cpath class='cls-3' d='M16,8A8,8,0,0,0,0,8a7.89,7.89,0,0,0,.39,2.44,3.45,3.45,0,0,0,1.4,4.49A7.9,7.9,0,0,0,2,15.8H15.57a7.33,7.33,0,0,0,.37-2.26,7.09,7.09,0,0,0-.5-2.61A7.88,7.88,0,0,0,16,8ZM8.79,6.39a7.1,7.1,0,0,0-5,2.06l-.24,0a3.5,3.5,0,0,0-2.4,1,7,7,0,1,1,13.65.28A7.15,7.15,0,0,0,8.79,6.39Z'/%3E%3Cpath id='tacho' class='cls-4' d='M13.17,8.86a2.94,2.94,0,0,1,.33.36l-1.17.33a5.16,5.16,0,0,0-1.63-1,5.19,5.19,0,0,0-1.94-.37,5.12,5.12,0,0,0-2.89.88l-.17.11a3.77,3.77,0,0,0-1.07-.56l0,0A6.4,6.4,0,0,1,8.72,7.08a6.24,6.24,0,0,1,2.45.5A6,6,0,0,1,13.17,8.86Zm1.63,2.53h0l-.85.85a5,5,0,0,1,.16,1.27,5.21,5.21,0,0,1-.32,1.8h1.12A6.3,6.3,0,0,0,14.8,11.39Zm.06-1.5-3.6,3.64L9.83,11.3Zm-4.55,3.19a1.52,1.52,0,0,1,.06.42,1.59,1.59,0,0,1-1.23,1.55,1.52,1.52,0,0,1-.42.06,1.58,1.58,0,0,1-1.43-.9,1.45,1.45,0,0,1-.11-.29,1.78,1.78,0,0,1,0-.65A1.4,1.4,0,0,1,7.24,13a1.59,1.59,0,0,1,1.11-1,1.4,1.4,0,0,1,.41-.06,1.84,1.84,0,0,1,.41.05,1.64,1.64,0,0,1,.93.66,2.06,2.06,0,0,1,.21.48ZM2.6,10.63l-2.11.3L2,12.43l-.36,2.1,1.89-1,1.89,1-.36-2.1,1.53-1.5-2.11-.3-1-1.92Z'/%3E%3C/g%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_earth_speedometer_star_outlined.svg */
  --dk-ic-57: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink' width='24' height='24' viewBox='0 0 24 24'%3E%3Cdefs%3E%3Cpath id='s032u54f9a' d='M14 7L9 12 14 17z'/%3E%3C/defs%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cmask id='pj5loacfgb' fill='%23292929'%3E%3Cuse xlink:href='%23s032u54f9a'/%3E%3C/mask%3E%3Cg fill='%23f3f2f1' fill-opacity='.6' mask='url(%23pj5loacfgb)'%3E%3Cpath d='M0 0H24V24H0z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_triangle_left_padded.svg */
  --dk-ic-58: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='26' height='24' viewBox='0 0 26 24'%3E%3Cpath fill='%23f3f2f1' d='M21.709 8.541l-.992.128.521 3.983c-2.589-2.072-5.798-3.139-9.167-3.005-3.726.149-7.161 1.751-9.672 4.511l.739.674c2.33-2.561 5.517-4.047 8.973-4.186 3.201-.12 6.253.922 8.688 2.944l-4.364.251.059.999 5.996-.347-.781-5.952z'/%3E%3C/svg%3E"); /* assets/icons/ic_connection_over.svg */
  --dk-ic-59: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23292929' fill-rule='nonzero' d='M8 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' d='M8 0C3.582 0 0 3.582 0 8s3.582 8 8 8 8-3.582 8-8-3.582-8-8-8zm0 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' fill-rule='nonzero' d='M10.358 11.632V10.48H8.87V4H7.814c-.492.288-1.008.492-1.776.636v.888h1.416v4.956H5.75v1.152h4.608z'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wizard_progress_1_inactive.svg */
  --dk-ic-60: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23292929' fill-rule='nonzero' d='M8 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' d='M8 0C3.582 0 0 3.582 0 8s3.582 8 8 8 8-3.582 8-8-3.582-8-8-8zm0 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' fill-rule='nonzero' d='M10.458 11.776v-1.2H8.502c-.372 0-.876.036-1.284.072 1.584-1.584 2.88-2.892 2.88-4.32C10.098 4.924 9.138 4 7.674 4c-1.032 0-1.74.444-2.424 1.212l.756.744c.408-.444.888-.828 1.476-.828.804 0 1.248.492 1.248 1.296 0 1.14-1.356 2.532-3.444 4.476v.876h5.172z'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wizard_progress_2_inactive.svg */
  --dk-ic-61: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23292929' fill-rule='nonzero' d='M8 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' d='M8 0C3.582 0 0 3.582 0 8s3.582 8 8 8 8-3.582 8-8-3.582-8-8-8zm0 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' fill-rule='nonzero' d='M7.592 11.92c1.476 0 2.7-.816 2.7-2.208 0-1.008-.684-1.656-1.584-1.896v-.048c.828-.324 1.32-.9 1.32-1.752C10.028 4.732 9.02 4 7.556 4c-.924 0-1.656.384-2.316.96l.732.876c.468-.432.936-.708 1.524-.708.696 0 1.104.372 1.104.996 0 .696-.48 1.2-1.968 1.2v1.032c1.728 0 2.232.504 2.232 1.284 0 .708-.576 1.128-1.392 1.128-.756 0-1.344-.372-1.8-.828l-.672.9c.54.612 1.356 1.08 2.592 1.08z'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wizard_progress_3_inactive.svg */
  --dk-ic-62: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23292929' fill-rule='nonzero' d='M8 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' d='M8 0C3.582 0 0 3.582 0 8s3.582 8 8 8 8-3.582 8-8-3.582-8-8-8zm0 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' fill-rule='nonzero' d='M9.442 11.632V9.688h.948V8.584h-.948V4h-1.68L4.75 8.716v.972h3.36v1.944h1.332zM8.11 8.584H6.154L7.51 6.496c.216-.408.432-.792.624-1.188h.048c-.024.444-.072 1.152-.072 1.596v1.68z'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wizard_progress_4_inactive.svg */
  --dk-ic-63: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23292929' fill-rule='nonzero' d='M8 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' d='M8 0C3.582 0 0 3.582 0 8s3.582 8 8 8 8-3.582 8-8-3.582-8-8-8zm0 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' fill-rule='nonzero' d='M7.854 11.776c1.416 0 2.7-.96 2.7-2.628 0-1.644-1.092-2.388-2.4-2.388-.384 0-.672.084-.996.24l.168-1.8h2.868V4H6.09l-.228 3.768.672.432c.456-.3.732-.42 1.212-.42.828 0 1.38.504 1.38 1.404 0 .9-.6 1.44-1.452 1.44-.756 0-1.32-.384-1.776-.816l-.648.912c.564.564 1.368 1.056 2.604 1.056z'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wizard_progress_5_inactive.svg */
  --dk-ic-64: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23292929' fill-rule='nonzero' d='M8 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' d='M8 0C3.582 0 0 3.582 0 8s3.582 8 8 8 8-3.582 8-8-3.582-8-8-8zm0 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' fill-rule='nonzero' d='M7.772 11.92c1.32 0 2.412-.984 2.412-2.508 0-1.596-.912-2.364-2.22-2.364-.552 0-1.212.336-1.656.888.06-2.076.84-2.784 1.776-2.784.468 0 .936.252 1.224.576l.756-.864C9.608 4.384 8.936 4 8.012 4 6.44 4 5 5.236 5 8.188c0 2.58 1.284 3.732 2.772 3.732zm-.012-1.08c-.732 0-1.272-.564-1.416-1.896.384-.612.912-.876 1.356-.876.732 0 1.176.456 1.176 1.344 0 .924-.492 1.428-1.116 1.428z'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wizard_progress_6_inactive.svg */
  --dk-ic-65: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink' width='16' height='16' viewBox='0 0 16 16'%3E%3Cdefs%3E%3Ccircle id='prefix__a' cx='8' cy='8' r='8'/%3E%3C/defs%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cuse fill='%23292929' xlink:href='%23prefix__a'/%3E%3Cuse fill='%23f3f2f1' fill-opacity='.6' xlink:href='%23prefix__a'/%3E%3Cpath stroke='%23292929' stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M4.5 8.5L6.5 10.5 11.5 5.5'/%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wizard_progress_done_inactive.svg */
  --dk-ic-66: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23292929' fill-rule='nonzero' d='M8 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' d='M8 0C3.582 0 0 3.582 0 8s3.582 8 8 8 8-3.582 8-8-3.582-8-8-8zm0 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Ctext fill='%23f3f2f1' fill-opacity='.6' font-family='SourceSansPro-Semibold, Source Sans Pro' font-size='11' font-weight='500'%3E%3Ctspan x='5' y='11'%3Ea%3C/tspan%3E%3C/text%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wizard_progress_a_inactive.svg */
  --dk-ic-67: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cpath fill='%23292929' fill-rule='nonzero' d='M8 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Cpath fill='%23f3f2f1' fill-opacity='.6' d='M8 0C3.582 0 0 3.582 0 8s3.582 8 8 8 8-3.582 8-8-3.582-8-8-8zm0 1c3.866 0 7 3.134 7 7s-3.134 7-7 7-7-3.134-7-7 3.134-7 7-7z'/%3E%3Ctext fill='%23f3f2f1' fill-opacity='.6' font-family='SourceSansPro-Semibold, Source Sans Pro' font-size='11' font-weight='500'%3E%3Ctspan x='5' y='11'%3Eb%3C/tspan%3E%3C/text%3E%3C/g%3E%3C/svg%3E"); /* assets/icons/ic_wizard_progress_b_inactive.svg */
}

/* --- css/box.css --- */
:root .v-link{color:#4da6ff;}
:root .black--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .blue-arsenic--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .blue-cerulean--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-columbia--background{background-color:#20546e !important;}
:root .blue-cornflower--background{background-color:#2f5e82 !important;}
:root .blue-denim--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-fiord--text{color:#a9a9a9 !important; caret-color:#a9a9a9 !important;}
:root .blue-heather--background{background-color:#454545 !important; border-color:#606060 !important;}
:root .blue-kashmir--text{color:#a2a2a2 !important; caret-color:#a2a2a2 !important;}
:root .blue-lavender--background{background-color:#1a3358 !important; border-color:#284a79 !important;}
:root .blue-light-navy--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-link-water--background{background-color:#404040 !important; border-color:#595959 !important;}
:root .blue-navy--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-pattens--background{background-color:#2d2d2d !important; border-color:#424242 !important;}
:root .blue-prussian--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-smalt--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-solitude--background{background-color:#313131 !important; border-color:#454545 !important;}
:root .brown-burnt-sienna--background{background-color:#814a35 !important;}
:root .green-eucalyptus--text{color:#85ccae !important; caret-color:#85ccae !important;}
:root .green-forest--text{color:#86db76 !important; caret-color:#86db76 !important;}
:root .green-la-palma--text{color:#92cb86 !important; caret-color:#92cb86 !important;}
:root .green-medium-sea-green--text{color:#85cbaf !important; caret-color:#85cbaf !important;}
:root .green-pale--background{background-color:#457426 !important;}
:root .grey-arsenic--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-corduroy--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-black-squeeze--background{background-color:#2d2d2d !important; border-color:#424242 !important;}
:root .grey-black-white--background{background-color:#373737 !important; border-color:#4b4b4b !important;}
:root .grey-dim--text{color:#a7a7a7 !important; caret-color:#a7a7a7 !important;}
:root .grey-gainsboro--background{background-color:#343434 !important; border-color:#484848 !important;}
:root .grey-light--background{background-color:#3b3b3b !important; border-color:#515151 !important;}
:root .grey-light-black-white--background{background-color:#323232 !important; border-color:#464646 !important;}
:root .grey-light-snow-drift--background{background-color:#343434 !important; border-color:#474747 !important;}
:root .grey-nero--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-porcelain--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .grey-silver--background{background-color:#434343 !important; border-color:#5e5e5e !important;}
:root .grey-smoke--background{background-color:#303030 !important; border-color:#444444 !important;}
:root .grey-snow-drift--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .grey-very-light--background{background-color:#3f3f3f !important; border-color:#575757 !important;}
:root .grey-zircon--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .orange-outrageous--background{background-color:#8d3b29 !important;}
:root .red-free-speech--text{color:#f1707b !important; caret-color:#f1707b !important;}
:root .violet-lavender--background{background-color:#333333 !important; border-color:#345269 !important;}
:root .white--background{background-color:#292929 !important; border-color:#3f3f3f !important;}
:root .yellow-cream-brulee--background{background-color:#6d5820 !important;}
:root .yellow-dark-goldenrod--text{color:#e9c668 !important; caret-color:#e9c668 !important;}
:root .yellow-golden-poppy--text{color:#e9d167 !important; caret-color:#e9d167 !important;}
:root .yellow-light-narvik--background{background-color:#2e2e2e !important; border-color:#434343 !important;}
:root .yellow-narvik--background{background-color:#313131 !important; border-color:#454545 !important;}
:root .yellow-white-nectar--background{background-color:#4c4422 !important; border-color:#6b6034 !important;}
:root .charcoal_gray--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .quill_gray--background{background-color:#3d3d3d !important; border-color:#545454 !important;}
:root .science_blue--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .soft_blue--background{background-color:#2d5f82 !important;}
:root .sky--background{background-color:#2b516a !important;}
:root .baby_blue--background{background-color:#2a465a !important;}
:root .pale_sky_blue--background{background-color:#373737 !important; border-color:#4b4b4b !important;}
:root .sap_green--text{color:#add878 !important; caret-color:#add878 !important;}
:root .marigold--background{background-color:#8c6b29 !important;}
:root .purple--background{background-color:#443576 !important;}
:root .eggplant_dark--text{color:#a4a4a4 !important; caret-color:#a4a4a4 !important;}
:root .eggplant_dark-10--text{color:rgba(164, 164, 164, 0.10) !important; caret-color:rgba(164, 164, 164, 0.10) !important;}
:root .mustard--text{color:#e9c267 !important; caret-color:#e9c267 !important;}
:root .light_mustard--background{background-color:#795f2c !important;}
:root .bamboo--text{color:#e3a76e !important; caret-color:#e3a76e !important;}
:root .rouge--text{color:#da777b !important; caret-color:#da777b !important;}
:root .v-icon--chevron-left-black.v-icon::before{background-image:var(--dk-ic-1);}
:root .v-icon--chevron-right-black.v-icon::before{background-image:var(--dk-ic-2);}
:root .v-icon--chevron-up-black.v-icon::before{background-image:var(--dk-ic-3);}
:root .v-icon--chevron-down-black.v-icon::before{background-image:var(--dk-ic-4);}
:root .v-icon--brightness-low.v-icon::before{background-image:var(--dk-ic-5);}
:root .v-icon--brightness-high.v-icon::before{background-image:var(--dk-ic-6);}
:root .v-icon--dropdown.v-icon::before{background-image:var(--dk-ic-7);}
:root .v-icon--connected.v-icon::before{background-image:var(--dk-ic-8);}
:root .v-icon--connected-none.v-icon::before{background-image:var(--dk-ic-9);}
:root .v-icon--lock.v-icon::before{background-image:var(--dk-ic-10);}
:root .v-icon--eye.v-icon::before{background-image:var(--dk-ic-11);}
:root .v-icon--eye-slash.v-icon::before{background-image:var(--dk-ic-12);}
:root .v-icon--sort-decreasing.v-icon::before{background-image:var(--dk-ic-13);}
:root .v-icon--sort-increasing.v-icon::before{background-image:var(--dk-ic-14);}
:root .v-icon--sort-unselected.v-icon::before{background-image:var(--dk-ic-15);}
:root .v-icon--settings-black.v-icon::before{background-image:var(--dk-ic-16);}
:root .v-icon--timer-outline.v-icon::before{background-image:var(--dk-ic-17);}
:root .v-icon--copy.v-icon::before{color:#4da6ff;}
:root .v-icon--checkmark.v-icon::before{color:#4da6ff;}
:root .v-icon--voice-mail.v-icon::before{background-image:var(--dk-ic-18);}
:root .v-icon--qr_code.v-icon::before{background-image:var(--dk-ic-19);}
:root .v-icon--wlan.v-icon::before{background-image:var(--dk-ic-20);}
:root .v-icon--rssi-0.v-icon::before{background-image:var(--dk-ic-21);}
:root .v-icon--rssi-1.v-icon::before{background-image:var(--dk-ic-22);}
:root .v-icon--rssi-2.v-icon::before{background-image:var(--dk-ic-23);}
:root .v-icon--rssi-3.v-icon::before{background-image:var(--dk-ic-24);}
:root .v-icon--rssi-4.v-icon::before{background-image:var(--dk-ic-25);}
:root .v-icon--rssi-5.v-icon::before{background-image:var(--dk-ic-26);}
:root .v-icon--rssi-dbdc-0.v-icon::before{background-image:var(--dk-ic-27);}
:root .v-icon--rssi-dbdc-1.v-icon::before{background-image:var(--dk-ic-28);}
:root .v-icon--rssi-dbdc-2.v-icon::before{background-image:var(--dk-ic-29);}
:root .v-icon--rssi-dbdc-3.v-icon::before{background-image:var(--dk-ic-30);}
:root .v-icon--rssi-dbdc-4.v-icon::before{background-image:var(--dk-ic-31);}
:root .v-icon--rssi-dbdc-5.v-icon::before{background-image:var(--dk-ic-32);}
:root .v-icon--suitcase.v-icon::before{background-image:var(--dk-ic-33);}
:root .v-icon--battery-medium.v-icon::before{background-image:var(--dk-ic-34);}
:root .v-icon--battery-high.v-icon::before{background-image:var(--dk-ic-35);}
:root .v-icon--battery-full.v-icon::before{background-image:var(--dk-ic-36);}
:root .v-icon--picture.v-icon::before{background-image:var(--dk-ic-37);}
:root .v-icon--lamp-white-bg.v-icon::before{background-image:var(--dk-ic-38);}
:root .v-icon--sensor-contact.v-icon::before{background-image:var(--dk-ic-39);}
:root .v-icon--other-device.v-icon::before{background-image:var(--dk-ic-40);}
:root .v-icon--radio.v-icon::before{background-image:var(--dk-ic-41);}
:root .v-icon--radio.v-icon--checked.v-icon--disabled.v-icon::before{background-image:var(--dk-ic-42);}
:root .v-icon--radio.v-icon--disabled.v-icon:not(.v-icon--checked)::before{background-image:var(--dk-ic-43);}
:root .v-icon--check-box.v-icon::before{background-image:var(--dk-ic-44);}
:root .v-icon--check-box.v-icon--checked.v-icon--disabled.v-icon::before{background-image:var(--dk-ic-45);}
:root .v-icon--check-box.v-icon--disabled.v-icon:not(.v-icon--checked)::before{background-image:var(--dk-ic-46);}
:root .v-icon--check-box.v-icon::before{background-image:var(--dk-ic-44);}
:root .v-icon--check-box.v-icon--indeterminate.v-icon::before{background-image:var(--dk-ic-47);}
:root .v-icon--check-box.v-icon--disabled.v-icon::before{background-image:var(--dk-ic-46);}
:root .v-icon--check-box.v-icon--disabled.v-icon--checked.v-icon::before{background-image:var(--dk-ic-45);}
:root .v-icon--check-box.v-icon--disabled.v-icon--indeterminate.v-icon::before{background-image:var(--dk-ic-48);}
:root .v-icon--i-circle.v-icon--disabled.v-icon::before, :root .v-icon--link-internal.v-icon--disabled.v-icon::before, :root .v-icon--link-external.v-icon--disabled.v-icon::before, :root .v-icon--boost.v-icon--disabled.v-icon::before, :root .v-icon--placeholder.v-icon--disabled.v-icon::before, :root .v-icon--icecrystal.v-icon--disabled.v-icon::before, :root .v-icon--delete.v-icon--disabled.v-icon::before, :root .v-icon--delete-bucket.v-icon--disabled.v-icon::before, :root .v-icon--two_glasses.v-icon--disabled.v-icon::before, :root .v-icon--person_desk.v-icon--disabled.v-icon::before, :root .v-icon--musicnotes.v-icon--disabled.v-icon::before, :root .v-icon--controller.v-icon--disabled.v-icon::before, :root .v-icon--sun.v-icon--disabled.v-icon::before, :root .v-icon--shield.v-icon--disabled.v-icon::before, :root .v-icon--moon.v-icon--disabled.v-icon::before, :root .v-icon--bubble-square-exclamation.v-icon--disabled.v-icon::before, :root .v-icon--routine.v-icon--disabled.v-icon::before, :root .v-icon--template.v-icon--disabled.v-icon::before, :root .v-icon--tree.v-icon--disabled.v-icon::before, :root .v-icon--sofa.v-icon--disabled.v-icon::before, :root .v-icon--scenario.v-icon--disabled.v-icon::before, :root .v-icon--smarthome.v-icon--disabled.v-icon::before, :root .v-icon--generic_smarthome_device.v-icon--disabled.v-icon::before, :root .v-icon--plant.v-icon--disabled.v-icon::before, :root .v-icon--house-arrow-left.v-icon--disabled.v-icon::before, :root .v-icon--house-arrow-right.v-icon--disabled.v-icon::before, :root .v-icon--minus.v-icon--disabled.v-icon::before, :root .v-icon--plus.v-icon--disabled.v-icon::before, :root .v-icon--xmark.v-icon--disabled.v-icon::before, :root .v-icon--bin.v-icon--disabled.v-icon::before, :root .v-icon--check.v-icon--disabled.v-icon::before, :root .v-icon--lamp.v-icon--disabled.v-icon::before, :root .v-icon--thermostat.v-icon--disabled.v-icon::before, :root .v-icon--socket.v-icon--disabled.v-icon::before, :root .v-icon--lightbulb.v-icon--disabled.v-icon::before, :root .v-icon--vacation_schedule.v-icon--disabled.v-icon::before, :root .v-icon--bell.v-icon--disabled.v-icon::before, :root .v-icon--location_leave.v-icon--disabled.v-icon::before, :root .v-icon--location_enter.v-icon--disabled.v-icon::before, :root .v-icon--company_building_arrow_right.v-icon--disabled.v-icon::before, :root .v-icon--blind.v-icon--disabled.v-icon::before, :root .v-icon--button.v-icon--disabled.v-icon::before, :root .v-icon--sensor-movement.v-icon--disabled.v-icon::before, :root .v-icon--chevron_up.v-icon--disabled.v-icon::before, :root .v-icon--chevron_down.v-icon--disabled.v-icon::before, :root .v-icon--chevron_left.v-icon--disabled.v-icon::before, :root .v-icon--chevron_right.v-icon--disabled.v-icon::before, :root .v-icon--triangle_up.v-icon--disabled.v-icon::before, :root .v-icon--triangle_down.v-icon--disabled.v-icon::before, :root .v-icon--action-toggles.v-icon--disabled.v-icon::before, :root .v-icon--media-play.v-icon--disabled.v-icon::before{color:rgba(243, 242, 241, 0.30);}
:root .v-message-box{background-color:#292929;}
:root .v-message-box__title>span{color:#f3f2f1;}
:root .v-message-box__footer{background-color:#292929;}
:root .v-btn--primary:focus{border-color:#3f3f3f;}
:root .v-btn--primary.v-btn--disabled, :root .v-btn--primary:disabled{background-color:#2f2f2f !important; border-color:#434343 !important; color:rgba(243, 242, 241, 0.30) !important;}
:root .v-btn--secondary{color:#4da6ff;}
:root .v-btn--secondary:focus{border-color:#3f3f3f;}
:root .v-btn--secondary.v-btn--disabled, :root .v-btn--secondary:disabled{color:rgba(243, 242, 241, 0.30) !important;}
:root .v-btn--tertiary{color:#4da6ff;}
:root .v-btn--tertiary.v-btn--active, :root .v-btn--tertiary:active{color:#4da6ff;}
:root .v-btn--tertiary:focus{border-color:#3f3f3f;}
:root .v-btn--tertiary.v-btn--disabled, :root .v-btn--tertiary:disabled{color:rgba(243, 242, 241, 0.30) !important;}
:root .v-footer{background-color:#292929;}
:root .v-footer--sticky{background-color:rgba(41, 41, 41, 0.80);}
:root .v-text-field--is-disabled .v-input__prefix, :root .v-text-field--is-disabled .v-input__suffix{color:rgba(243, 242, 241, 0.40);}
:root .v-input input, :root .v-input textarea{color:#f3f2f1;}
:root .v-input .v-label{color:#f3f2f1;}
:root .v-input__prefix, :root .v-input__suffix{color:#4da6ff;}
:root .v-input--is-disabled .v-label{color:rgba(243, 242, 241, 0.80) !important;}
:root .v-input--is-disabled input, :root .v-input--is-disabled textarea{color:rgba(243, 242, 241, 0.40) !important;}
:root .v-label{color:#4da6ff;}
:root .v-messages{color:rgba(243, 242, 241, 0.80);}
:root .phone-method__code[data-v-8348e740]{border:1px solid #515151;}
:root .v-print-info[data-v-15bac5b5]{background-color:#292929;}
:root .v-print-info__body__section__area-one article .headline[data-v-c35b0bea]{color:#4da6ff;}
:root .v-print-info__body__section__area-two section .headline[data-v-c35b0bea]{color:#4da6ff;}
:root .v-print-info__body__section__two[data-v-2100aea2]{border:1px solid #444444;}
:root .v-print-info__body__section__two div p.credentials[data-v-2100aea2]{background-color:#2e2e2e;}
:root .v-card>.v-card__title{color:#f3f2f1;}
:root .teaser-overlay[data-v-80297ff8]{background-color:#292929;}
:root .blue-heather--background{background-color:#454545 !important; border-color:#606060 !important;}
:root .v-input--slider.v-input--is-disabled .v-slider__thumb{border:.3125rem solid #515151;}
:root .v-input--slider.v-input--is-disabled.v-input--is-dirty .v-slider__thumb{background-color:#3b3b3b;}
:root .v-input--slider:not(.v-input--is-dirty) .v-slider__thumb-balloon{background-color:#3b3b3b;}
:root .v-input--slider:not(.v-input--is-dirty) .v-slider__thumb{border:.1875rem solid #515151;}
:root .v-slider__track{background-color:#3b3b3b;}
:root .v-slider__tick:before{background-color:#292929;}
:root .v-select__selection{color:#f3f2f1;}
:root .v-select__selection--empty{color:rgba(243, 242, 241, 0.60);}
:root .v-select-list__select-all{border-bottom:1px solid #444444;}
:root .v-select-list__unselect{border-bottom:1px solid #444444;}
:root .v-select-list__unselect .v-list-item__title{color:rgba(243, 242, 241, 0.60);}
:root .v-select-list__group:not(:last-child){border-bottom:1px solid #444444;}
:root .v-select-list__group-header{color:#f3f2f1;}
:root .v-select-list-item{color:#f3f2f1;}
:root .v-select-list-item:not(.v-list-item--highlighted):hover, :root .v-select-list-item:not(.v-list-item--highlighted):active{background-color:#303030;}
:root .v-select-list-item--selectable.v-list-item--highlighted{background-color:#303030;}
:root .v-select-dialog{background-color:#292929;}
:root .v-menu__content{background-color:#292929;}
:root .v-list-item--link:hover, :root .v-list-item--link:active{background-color:#303030;}
:root .v-list-item__title{color:#f3f2f1;}
:root .v-list-item__note{color:rgba(243, 242, 241, 0.60);}
:root .v-list-group__header:not(.v-list__group__header--active):hover, :root .v-list-group__header:not(.v-list__group__header--active):active{background-color:#303030;}
:root .v-btn-group{background-color:#292929;}
:root .v-section{border-bottom:1px solid #515151;}
:root .v-color-circle__cell--active{stroke:#f3f2f1;}
:root .v-modal-view{background-color:#292929;}
:root .v-modal-view__header{background-color:rgba(41, 41, 41, 0.90);}
:root .v-modal-view__label{color:rgba(243, 242, 241, 0.73);}
:root .v-modal-view__footer{background-color:rgba(41, 41, 41, 0.90);}
:root .screen-control__layout-cell[data-v-41b40cf5]{background-color:#313131;}
:root .screen-control__layout-cell--selectable[data-v-41b40cf5]{background-color:#2c2c2c;}
:root .screen-control__layout-cell--new[data-v-41b40cf5]{background-color:#244156;}
:root .screen-control__layout-cell-emptyhint[data-v-41b40cf5]{color:rgba(243, 242, 241, 0.73);}
:root .screen-control__switch-double[data-v-41b40cf5]{color:rgba(243, 242, 241, 0.73);}
:root .screen-control__switch-all[data-v-41b40cf5]{color:rgba(243, 242, 241, 0.73);}
:root .button-control__temperature-screen-title--disabled[data-v-3685c939], :root .button-control__config-screen-title--disabled[data-v-3685c939]{color:rgba(243, 242, 241, 0.30);}
:root .button-control__screen-layer[data-v-3685c939]{background-color:#2d2d2d;}
:root .v-password-checker--short .v-password-checker__bar{background-color:#434343;}
:root .v-password-checker--medium .v-messages{color:#e9c668;}
:root .v-password-checker--strong .v-messages{color:#92cb86;}
:root .v-password-checker--extreme .v-messages{color:#86db76;}
:root:root{--color-text-bright:#fff;}
@media only screen and (max-width: 79.9375em){
html:root{background-color:#292929;}
:root .hideMenu main, :root main{border:0 solid #3f3f3f;}
:root .blueBarLogo{color:#4da6ff;}
}
:root .contextHelp fos-icon{color:#4da6ff;}
:root .menuArea{border-right:1px solid #515151; border-bottom:1px solid #515151;}
:root #userMenuBox .menu_part{border-top:1px solid #515151;}
:root .menu_item.icon_teaser{border-bottom:1px solid #515151;}
:root .submenu.open .menu_item:active, :root .menu_item:active{background-color:#3d3d3d;}
:root #userMenuBox.menu_item.disabled:active, :root #userMenuBox .menu_item.disabled{background-color:#2e2e2e;}
:root .menu_item.with_sub.selected{color:#f3f2f1;}
:root .myFritzApp input[type=button], :root .mainContent input[type=button], :root .mainContent input[type=submit], :root .mainContent input[type=reset], :root .mainContent button{color:#4da6ff;}
:root .mainContent button.icon.edit::before{color:#4da6ff;}
:root .mainContent button.icon.checkmark::before{color:#4da6ff;}
:root .mainContent button.icon.copy::before{color:#4da6ff;}
:root .mainContent button.icon.feedback::before{color:#4da6ff;}
:root .mainContent button.icon.delete::before{color:#4da6ff;}
:root .mainContent button.icon.eye::before{color:#4da6ff;}
:root .mainContent button.icon.book::before{color:#4da6ff;}
:root .mainContent button.icon.menu_blue::before{color:#4da6ff;}
:root .mainContent button.icon.icon_print::before{color:#4da6ff;}
:root .mainContent button.icon.close::before{color:#4da6ff;}
:root .mainContent input[type=checkbox], :root .mainContent input[type=radio]{border-color:#3f3f3f; background-color:#292929;}
:root .mainContent input[type=checkbox]{background-image:var(--dk-ic-44);}
:root .mainContent input[type=checkbox]:disabled{background-image:var(--dk-ic-44);}
:root .mainContent input[type=checkbox]:checked:disabled{background-image:var(--dk-ic-45);}
:root .mainContent input[type=radio]{background-image:var(--dk-ic-49);}
:root .mainContent a.link-as-button{color:#4da6ff;}
:root .ct-label{fill:rgba(243, 242, 241, 0.40); color:rgba(243, 242, 241, 0.40);}
:root .ct-grid{stroke:rgba(243, 242, 241, 0.20);}
:root .ct-series-a .ct-point, :root .ct-series-a .ct-line, :root .ct-series-a .ct-bar, :root .ct-series-a .ct-slice-donut{stroke:#e8686b;}
:root .ct-series-a .ct-slice-pie, :root .ct-series-a .ct-area{fill:#e8686b;}
:root .ct-series-d .ct-point, :root .ct-series-d .ct-line, :root .ct-series-d .ct-bar, :root .ct-series-d .ct-slice-donut{stroke:#e6b16a;}
:root .ct-series-d .ct-slice-pie, :root .ct-series-d .ct-area{fill:#e6b16a;}
:root .ct-series-e .ct-point, :root .ct-series-e .ct-line, :root .ct-series-e .ct-bar, :root .ct-series-e .ct-slice-donut{stroke:#f3f2f1;}
:root .ct-series-e .ct-slice-pie, :root .ct-series-e .ct-area{fill:#f3f2f1;}
:root .ct-series-f .ct-point, :root .ct-series-f .ct-line, :root .ct-series-f .ct-bar, :root .ct-series-f .ct-slice-donut{stroke:#a5cc85;}
:root .ct-series-f .ct-slice-pie, :root .ct-series-f .ct-area{fill:#a5cc85;}
:root .ct-series-g .ct-point, :root .ct-series-g .ct-line, :root .ct-series-g .ct-bar, :root .ct-series-g .ct-slice-donut{stroke:#6a90e6;}
:root .ct-series-g .ct-slice-pie, :root .ct-series-g .ct-area{fill:#6a90e6;}
:root .ct-series-h .ct-point, :root .ct-series-h .ct-line, :root .ct-series-h .ct-bar, :root .ct-series-h .ct-slice-donut{stroke:#c56ae7;}
:root .ct-series-h .ct-slice-pie, :root .ct-series-h .ct-area{fill:#c56ae7;}
:root .black--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .blue-arsenic--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .blue-cerulean--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-columbia--background{background-color:#20546e !important;}
:root .blue-cornflower--background{background-color:#2f5e82 !important;}
:root .blue-denim--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-fiord--text{color:#a9a9a9 !important; caret-color:#a9a9a9 !important;}
:root .blue-heather--background{background-color:#454545 !important; border-color:#606060 !important;}
:root .blue-kashmir--text{color:#a2a2a2 !important; caret-color:#a2a2a2 !important;}
:root .blue-lavender--background{background-color:#1a3358 !important; border-color:#284a79 !important;}
:root .blue-light-navy--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-link-water--background{background-color:#404040 !important; border-color:#595959 !important;}
:root .blue-navy--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-pattens--background{background-color:#2d2d2d !important; border-color:#424242 !important;}
:root .blue-prussian--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-smalt--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-solitude--background{background-color:#313131 !important; border-color:#454545 !important;}
:root .brown-burnt-sienna--background{background-color:#814a35 !important;}
:root .green-eucalyptus--text{color:#85ccae !important; caret-color:#85ccae !important;}
:root .green-forest--text{color:#86db76 !important; caret-color:#86db76 !important;}
:root .green-la-palma--text{color:#92cb86 !important; caret-color:#92cb86 !important;}
:root .green-medium-sea-green--text{color:#85cbaf !important; caret-color:#85cbaf !important;}
:root .green-pale--background{background-color:#457426 !important;}
:root .grey-arsenic--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-corduroy--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-black-squeeze--background{background-color:#2d2d2d !important; border-color:#424242 !important;}
:root .grey-black-white--background{background-color:#373737 !important; border-color:#4b4b4b !important;}
:root .grey-dim--text{color:#a7a7a7 !important; caret-color:#a7a7a7 !important;}
:root .grey-gainsboro--background{background-color:#343434 !important; border-color:#484848 !important;}
:root .grey-light--background{background-color:#3b3b3b !important; border-color:#515151 !important;}
:root .grey-light-black-white--background{background-color:#323232 !important; border-color:#464646 !important;}
:root .grey-light-snow-drift--background{background-color:#343434 !important; border-color:#474747 !important;}
:root .grey-nero--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-porcelain--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .grey-silver--background{background-color:#434343 !important; border-color:#5e5e5e !important;}
:root .grey-smoke--background{background-color:#303030 !important; border-color:#444444 !important;}
:root .grey-snow-drift--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .grey-very-light--background{background-color:#3f3f3f !important; border-color:#575757 !important;}
:root .grey-zircon--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .orange-outrageous--background{background-color:#8d3b29 !important;}
:root .red-free-speech--text{color:#f1707b !important; caret-color:#f1707b !important;}
:root .violet-lavender--background{background-color:#333333 !important; border-color:#345269 !important;}
:root .white--background{background-color:#292929 !important; border-color:#3f3f3f !important;}
:root .yellow-cream-brulee--background{background-color:#6d5820 !important;}
:root .yellow-dark-goldenrod--text{color:#e9c668 !important; caret-color:#e9c668 !important;}
:root .yellow-golden-poppy--text{color:#e9d167 !important; caret-color:#e9d167 !important;}
:root .yellow-light-narvik--background{background-color:#2e2e2e !important; border-color:#434343 !important;}
:root .yellow-narvik--background{background-color:#313131 !important; border-color:#454545 !important;}
:root .yellow-white-nectar--background{background-color:#4c4422 !important; border-color:#6b6034 !important;}
:root .charcoal_gray--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .quill_gray--background{background-color:#3d3d3d !important; border-color:#545454 !important;}
:root .science_blue--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .soft_blue--background{background-color:#2d5f82 !important;}
:root .sky--background{background-color:#2b516a !important;}
:root .baby_blue--background{background-color:#2a465a !important;}
:root .pale_sky_blue--background{background-color:#373737 !important; border-color:#4b4b4b !important;}
:root .sap_green--text{color:#add878 !important; caret-color:#add878 !important;}
:root .marigold--background{background-color:#8c6b29 !important;}
:root .purple--background{background-color:#443576 !important;}
:root .eggplant_dark--text{color:#a4a4a4 !important; caret-color:#a4a4a4 !important;}
:root .eggplant_dark-10--text{color:rgba(164, 164, 164, 0.10) !important; caret-color:rgba(164, 164, 164, 0.10) !important;}
:root .mustard--text{color:#e9c267 !important; caret-color:#e9c267 !important;}
:root .light_mustard--background{background-color:#795f2c !important;}
:root .bamboo--text{color:#e3a76e !important; caret-color:#e3a76e !important;}
:root .rouge--text{color:#da777b !important; caret-color:#da777b !important;}
:root .black--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .blue-arsenic--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .blue-cerulean--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-columbia--background{background-color:#20546e !important;}
:root .blue-cornflower--background{background-color:#2f5e82 !important;}
:root .blue-denim--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-fiord--text{color:#a9a9a9 !important; caret-color:#a9a9a9 !important;}
:root .blue-heather--background{background-color:#454545 !important; border-color:#606060 !important;}
:root .blue-kashmir--text{color:#a2a2a2 !important; caret-color:#a2a2a2 !important;}
:root .blue-lavender--background{background-color:#1a3358 !important; border-color:#284a79 !important;}
:root .blue-light-navy--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-link-water--background{background-color:#404040 !important; border-color:#595959 !important;}
:root .blue-navy--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-pattens--background{background-color:#2d2d2d !important; border-color:#424242 !important;}
:root .blue-prussian--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-smalt--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-solitude--background{background-color:#313131 !important; border-color:#454545 !important;}
:root .brown-burnt-sienna--background{background-color:#814a35 !important;}
:root .green-eucalyptus--text{color:#85ccae !important; caret-color:#85ccae !important;}
:root .green-forest--text{color:#86db76 !important; caret-color:#86db76 !important;}
:root .green-la-palma--text{color:#92cb86 !important; caret-color:#92cb86 !important;}
:root .green-medium-sea-green--text{color:#85cbaf !important; caret-color:#85cbaf !important;}
:root .green-pale--background{background-color:#457426 !important;}
:root .grey-arsenic--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-corduroy--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-black-squeeze--background{background-color:#2d2d2d !important; border-color:#424242 !important;}
:root .grey-black-white--background{background-color:#373737 !important; border-color:#4b4b4b !important;}
:root .grey-dim--text{color:#a7a7a7 !important; caret-color:#a7a7a7 !important;}
:root .grey-gainsboro--background{background-color:#343434 !important; border-color:#484848 !important;}
:root .grey-light--background{background-color:#3b3b3b !important; border-color:#515151 !important;}
:root .grey-light-black-white--background{background-color:#323232 !important; border-color:#464646 !important;}
:root .grey-light-snow-drift--background{background-color:#343434 !important; border-color:#474747 !important;}
:root .grey-nero--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-porcelain--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .grey-silver--background{background-color:#434343 !important; border-color:#5e5e5e !important;}
:root .grey-smoke--background{background-color:#303030 !important; border-color:#444444 !important;}
:root .grey-snow-drift--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .grey-very-light--background{background-color:#3f3f3f !important; border-color:#575757 !important;}
:root .grey-zircon--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .orange-outrageous--background{background-color:#8d3b29 !important;}
:root .red-free-speech--text{color:#f1707b !important; caret-color:#f1707b !important;}
:root .violet-lavender--background{background-color:#333333 !important; border-color:#345269 !important;}
:root .white--background{background-color:#292929 !important; border-color:#3f3f3f !important;}
:root .yellow-cream-brulee--background{background-color:#6d5820 !important;}
:root .yellow-dark-goldenrod--text{color:#e9c668 !important; caret-color:#e9c668 !important;}
:root .yellow-golden-poppy--text{color:#e9d167 !important; caret-color:#e9d167 !important;}
:root .yellow-light-narvik--background{background-color:#2e2e2e !important; border-color:#434343 !important;}
:root .yellow-narvik--background{background-color:#313131 !important; border-color:#454545 !important;}
:root .yellow-white-nectar--background{background-color:#4c4422 !important; border-color:#6b6034 !important;}
:root .charcoal_gray--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .quill_gray--background{background-color:#3d3d3d !important; border-color:#545454 !important;}
:root .science_blue--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .soft_blue--background{background-color:#2d5f82 !important;}
:root .sky--background{background-color:#2b516a !important;}
:root .baby_blue--background{background-color:#2a465a !important;}
:root .pale_sky_blue--background{background-color:#373737 !important; border-color:#4b4b4b !important;}
:root .sap_green--text{color:#add878 !important; caret-color:#add878 !important;}
:root .marigold--background{background-color:#8c6b29 !important;}
:root .purple--background{background-color:#443576 !important;}
:root .eggplant_dark--text{color:#a4a4a4 !important; caret-color:#a4a4a4 !important;}
:root .eggplant_dark-10--text{color:rgba(164, 164, 164, 0.10) !important; caret-color:rgba(164, 164, 164, 0.10) !important;}
:root .mustard--text{color:#e9c267 !important; caret-color:#e9c267 !important;}
:root .light_mustard--background{background-color:#795f2c !important;}
:root .bamboo--text{color:#e3a76e !important; caret-color:#e3a76e !important;}
:root .rouge--text{color:#da777b !important; caret-color:#da777b !important;}
:root .info--background{background-color:#2f5e82 !important;}
:root .secondary--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .success--text{color:#92cb86 !important; caret-color:#92cb86 !important;}
:root .vue-page a{color:#f3f2f1;}
:root .vue-page hr{background-color:#3b3b3b;}
:root .vue-page .warnMsg{color:#f1707b;}

/* --- css/rd/main.css --- */
:root .mainContent hr{border-top:1px solid #515151;}
:root .mainContent .disableNode a{color:#f3f2f1;}
:root .mainContent div.hint.strong{background-color:#303030;}
:root .mainContent .WarnMsg{color:#f1707b;}
:root .mainContent .cnt_char{color:#f3f2f1;}
:root .mainContent #uiViewHomeDiv{color:#f3f2f1;}
:root .mainContent #foot_menu_box{color:#4da6ff;}
:root .mainContent table{border:1px solid #5c5c5c; background-color:#292929;}
:root .mainContent .tborder{border:1px solid #5c5c5c;}
:root .mainContent tr.thead th:first-child:after{outline:1px solid #5c5c5c;}
:root .mainContent .table_no_border{background-color:#2d2d2d;}
:root .mainContent div.zebra>div:nth-child(2n){background-color:#292929;}
:root .mainContent table.OnlyHead th{background-color:#303030;}
:root .mainContent table.zebra tr:nth-child(odd) td, :root .mainContent table.zebra tr:nth-child(odd) th{background-color:#2d2d2d;}
:root .mainContent table.zebra tr:nth-child(2n) td, :root .mainContent table.zebra tr:nth-child(2n) th{background-color:#292929;}
:root .mainContent table.zebra_reverse tr:nth-child(odd) td, :root .mainContent table.zebra_reverse tr:nth-child(odd) th{background-color:#292929;}
:root .mainContent table.zebra_reverse tr:nth-child(2n) td, :root .mainContent table.zebra_reverse tr:nth-child(2n) th, :root .mainContent table.zebra tr.zebraOdd td, :root .mainContent table.zebra tr.zebraOdd th{background-color:#2d2d2d;}
:root .mainContent table.js_zebra tr.zebraOdd td, :root .mainContent table.js_zebra tr.zebraOdd th, :root .mainContent table.zebra_reverse tr.zebraOdd td, :root .mainContent table.zebra_reverse tr.zebraOdd th, :root .mainContent table.zebra tr.zebraEven td, :root .mainContent table.zebra tr.zebraEven th{background-color:#292929;}
:root .mainContent table.js_zebra tr.zebraEven td, :root .mainContent table.js_zebra tr.zebraEven th, :root .mainContent table.zebra_reverse tr.zebraEven td, :root .mainContent table.zebra_reverse tr.zebraEven th{background-color:#2d2d2d;}
:root .mainContent table.zebra tr.zebraOdd td.reverse, :root .mainContent table.zebra tr:nth-child(odd) td.reverse{background-color:#292929;}
:root .mainContent table.zebra tr.zebraEven td.reverse, :root .mainContent table.zebra tr:nth-child(2n) td.reverse{background-color:#2d2d2d;}
:root .mainContent tr.separator td span{background-color:#292929;}
:root .mainContent tr.separator td hr{background-color:#595959;}
:root .mainContent td.separator span{background-color:#292929;}
:root .mainContent td.separator hr{background-color:#595959;}
:root .mainContent table.js_zebra tr.tsep td{background-color:#333333;}
:root .mainContent .globe_green_guest, :root .mainContent .globe_online_guest{background-image:var(--dk-ic-50);}
:root .mainContent .globe_online_guest_owe{background-image:var(--dk-ic-51);}
:root .mainContent .led_green_guest{background-image:var(--dk-ic-52);}
:root .mainContent .wlan_rssi0{background-image:var(--dk-ic-21);}
:root .mainContent .wlan_rssi1{background-image:var(--dk-ic-22);}
:root .mainContent .wlan_rssi2{background-image:var(--dk-ic-23);}
:root .mainContent .wlan_rssi3{background-image:var(--dk-ic-24);}
:root .mainContent .wlan_rssi4{background-image:var(--dk-ic-25);}
:root .mainContent .wlan_rssi5{background-image:var(--dk-ic-26);}
:root .mainContent div.error input, :root .mainContent input.error, :root .mainContent select.error, :root .mainContent select:not(.select-wrapper).error, :root .mainContent span.error, :root .mainContent textarea.error{background-color:#551919;}
:root .mainContent input.change{background-color:#565622;}
:root .mainContent .select-wrapper .select-wrapper__select{background-image:var(--dk-ic-7); background-color:#292929;}
:root .mainContent .select-wrapper .select-wrapper__select:disabled{color:rgba(243, 242, 241, 0.40);}
:root .mainContent optgroup option{color:#f3f2f1;}
:root .mainContent hr{background-color:#595959;}
:root .mainContent #device_table{border:1px solid #5c5c5c; background-color:#303030;}
:root .mainContent .readOnlyField{color:#f3f2f1; border:1px solid #444444; background-color:#2e2e2e;}
:root .mainContent .CssPin{color:#4da6ff;}
:root .busycontainer{background-color:rgba(41, 41, 41, 0.70);}
:root .mainContent .flat_ddl{border:1px solid #5c5c5c; background-color:#292929;}
:root .mainContent .flat_ddl:hover{background-color:#303030;}
:root .mainContent #btn_form_foot, :root .mainContent .btn_form_foot{border-top:1px solid #515151; background-color:rgba(41, 41, 41, 0.80);}
:root .mainContent #btn_form_foot #uiWizCancelBtn button.normal, :root .mainContent .btn_form_foot #uiWizCancelBtn button.normal{background-color:#292929; border:1px solid #3f3f3f; color:#4da6ff;}
:root .mainContent #btn_form_foot #uiWizOtherBtns button.normal, :root .mainContent .btn_form_foot #uiWizOtherBtns button.normal{background-color:#2e2e2e; color:#4da6ff;}
:root .mainContent #btn_form_foot button.normal, :root .mainContent .btn_form_foot button.normal{background-color:#2e2e2e; border-color:#434343; color:#4da6ff;}
:root .mainContent #btn_form_foot #uiWizCancelBtn button.normal:hover, :root .mainContent .btn_form_foot #uiWizCancelBtn button.normal:hover{color:#78b9ff; border:1px solid #3f3f3f;}
:root .mainContent #btn_form_foot #uiWizOtherBtns button.normal:hover, :root .mainContent #btn_form_foot button.back_btn:hover, :root .mainContent .btn_form_foot #uiWizOtherBtns button.normal:hover, :root .mainContent .btn_form_foot button.back_btn:hover{color:#78b9ff; border:1px solid #434343;}
:root .mainContent #btn_form_foot #uiWizCancelBtn button.normal:active, :root .mainContent .btn_form_foot #uiWizCancelBtn button.normal:active{background-color:#292929;}
:root .mainContent #btn_form_foot #uiWizOtherBtns button.normal:active, :root .mainContent .btn_form_foot #uiWizOtherBtns button.normal:active{background-color:#2e2e2e; border-color:#434343;}
:root #uiMyFritzApp.myFritzApp{background-color:#2f2f2f;}
:root .buttonsarea button{color:#4da6ff;}
:root .flat_ddl{border:1px solid #5c5c5c; background-color:#292929;}
:root .flat_ddl:hover{background-color:#303030;}
:root .apply-overlay__content{background-color:rgba(41, 41, 41, 0.40);}

/* --- css/rd/flextable.css --- */
:root .flexTable{color:#a9a9a9; border:1px solid #595959;}
:root .flexTable .flexRow{background-color:#292929;}
:root .flexTable .flexTableHeader{background-color:#2d2d2d; border-bottom:1px solid #595959;}
:root .flexTable .flexGroupHeader{background-color:#333333;}
:root .flexTable .flexHead{color:#a9a9a9;}
:root .switcher .switch .slider{background-color:#3f3f3f;}
:root .switcher .switch .slider:before{background-color:#292929;}
:root .flexTable.zebra .flexGroup>.flexRow:nth-child(odd), :root .flexTable.zebra .flexTableBody>.flexRow:nth-child(2n), :root .flexTable.zebra_reverse .flexGroup>.flexRow:nth-child(2n), :root .flexTable.zebra_reverse .flexTableBody>.flexRow:nth-child(odd){background-color:#2d2d2d;}
:root .flexTable .dropdownMenu{background-color:#323232; border:1px solid #515151;}

/* --- css/rd/graphicalTimer.css --- */
:root .graphical-timer__container{background-color:#2d2d2d; border:1px solid #595959;}
:root .graphical-timer__msg-box{background-color:#2d2d2d; border:1px solid #597085;}
:root .graphical-timer__state-example{stroke:#f3f2f1;}
:root .graphical-timer__graph canvas, :root .graphical-timer__graph svg{stroke:#f3f2f1;}
:root .graphical-timer__state-button>label{background-color:#292929; border:1px solid #595959;}
:root .graphical-timer__state-button>input[type=radio]:checked+label{background-color:#333333;}
:root .graphical-timer-dialog .v-text-field__notched-outline__leading, :root .graphical-timer-dialog .v-text-field__notched-outline__trailing{background-color:#292929;}
:root .graphical-timer-dialog input[type=checkbox]:after, :root .graphical-timer-dialog input[type=radio]:after{background-color:#2d2d2d;}

/* --- css/rd/heatmap.css --- */
:root table.heatmap td.axis.y{border-right:1px solid #474747;}
:root table.heatmap tr.axis.x:not(.span){border-top:1px solid #474747;}
:root div.heatblock0{background-color:#23303b; background-color:#273541;}
:root div.heatblock1{background-color:#25323e; background-color:#394754; background-color:#3a4854;}
:root div.heatblock2{background-color:#243a4d;}
:root div.heatblock3{background-color:#294157;}
:root div.heatblock4{background-color:#2d4860;}

/* --- css/rd/icons.css --- */
:root i.led.guest:before{background-image:var(--dk-ic-52);}
:root i.rssi.rssi0:before{background-image:var(--dk-ic-21);}
:root i.rssi.rssi1:before{background-image:var(--dk-ic-22);}
:root i.rssi.rssi2:before{background-image:var(--dk-ic-23);}
:root i.rssi.rssi3:before{background-image:var(--dk-ic-24);}
:root i.rssi.rssi4:before{background-image:var(--dk-ic-25);}
:root i.rssi.rssi5:before{background-image:var(--dk-ic-26);}
:root i.rssi.guest:before{background-image:var(--dk-ic-33);}
:root i.rssi.owe:before{background-image:var(--dk-ic-53);}
:root i.rssi.dual.rssi0:before{background-image:var(--dk-ic-27);}
:root i.rssi.dual.rssi1:before{background-image:var(--dk-ic-28);}
:root i.rssi.dual.rssi2:before{background-image:var(--dk-ic-29);}
:root i.rssi.dual.rssi3:before{background-image:var(--dk-ic-30);}
:root i.rssi.dual.rssi4:before{background-image:var(--dk-ic-31);}
:root i.rssi.dual.rssi5:before{background-image:var(--dk-ic-32);}
:root i.guest:before{background-image:var(--dk-ic-33);}
:root i.guest_owe:before{background-image:var(--dk-ic-54);}
:root i.realtime:before{background-image:var(--dk-ic-55);}
:root i.realtime_outlined:before{background-image:var(--dk-ic-56);}
:root i.icon--eye:before{background-image:var(--dk-ic-11);}
:root i.icon--eye-slash:before{background-image:var(--dk-ic-12);}
:root i.chevron:before{background-image:var(--dk-ic-57);}
:root .mainContent a.launch{color:#4da6ff;}

/* --- css/rd/icons_special.css --- */
:root .globe_green_guest, :root .globe_online_guest{background-image:var(--dk-ic-50);}
:root .globe_online_guest_owe{background-image:var(--dk-ic-51);}
:root .connected_via{background-image:var(--dk-ic-58);}
:root .led_green_guest{background-image:var(--dk-ic-52);}
:root .wlan_rssi0{background-image:var(--dk-ic-21);}
:root .wlan_rssi1{background-image:var(--dk-ic-22);}
:root .wlan_rssi2{background-image:var(--dk-ic-23);}
:root .wlan_rssi4{background-image:var(--dk-ic-25);}
:root .wlan_rssi5{background-image:var(--dk-ic-26);}

/* --- css/rd/illustrations.css --- */
:root .illu--startcode-sealer{color:#f3f2f1;}
:root .illu--startcode-sealer>div.startcode-sealer__text:not(.startcode-sealer__text--marked){background-color:#484848;}
:root .illu--fiber-sticker-note>.sticker-note__header{color:#fff;}

/* --- css/rd/inetstat.css --- */
:root .qos_ds.ct-chart .ct-series.ct-series-c .ct-area{fill:#e9cb67;}
:root .ct-chart .ct-label.ct-vertical{color:#f3f2f1;}
:root .qos{background-color:#292929;}
:root .prio_color div.prio_0{background-color:#204f6d;}
:root .prio_color div.ds_color{background-color:#827926;}
:root .prio_color div.guest, :root .prio_color div.guest_color{background-color:#772c35;}

/* --- css/rd/lists.css --- */
:root .list .item{color:#afafaf;}

/* --- css/rd/selection_area.css --- */
:root .selectionArea .arrow{background-color:#292929; border:1rem solid #3f3f3f;}
:root .selectionArea .arrow:hover{background-color:#314e67;}

/* --- css/rd/singleside_old.css --- */
:root .selectable ::selection, :root input[type=password]::selection, :root input[type=text]::selection{background-color:#20536d;}
:root .selectable ::-moz-selection, :root input[type=password]::-moz-selection, :root input[type=text]::-moz-selection{background-color:#20536d;}
html:root{background-color:#313131;}
:root body{color:#f3f2f1;}
:root hr{border-top:1px solid #515151;}
:root .error_text, :root .ErrorMsg, :root .WarnMsg{color:#f1707b;}
@media (min-width:47.5em){
:root .page_content{background-color:#292929;}
:root input, :root label, :root select{color:#f3f2f1;}
:root #btn_form_foot button{color:#f3f2f1;}
}
@media (max-width:47.4375em){
html:root{background-color:#292929;}
:root input, :root label, :root select{color:#f3f2f1;}
:root #btn_form_foot button{color:#f3f2f1;}
}

/* --- css/rd/surf.css --- */
:root .active, :root .untaked{color:#f3f2f1;}
:root .act{background-color:#235877;}
:root .fill, :root .fillonly{background-color:#292929;}
:root div.leftright{border:1px solid #5c5c5c;}
:root div.leftright div.right{border:solid #5c5c5c;}
:root .label-border{stroke:#f3f2f1;}

/* --- css/rd/tabs.css --- */
@media (min-width:80em){
:root .onPageTabsBox:after{background-color:#404040; border-top:1px solid #595959;}
:root ul.onPageTabs li{background-color:#2e2e2e; border:1px solid #595959;}
:root ul.onPageTabs li.active{background-color:#292929; border-bottom:1px solid #3f3f3f; color:#f3f2f1;}
:root ul.onPageTabs li.active *{color:#f3f2f1;}
:root ul.onPageTabs li:hover{color:#f3f2f1;}
:root .onPageTabsBox.tabScroll>div:nth-child(2), :root .onPageTabsBox.tabScroll>div:nth-child(3){background-color:#3b3b3b;}
}
@media (max-width:79.9375em){
:root .onPageTabsBox{background-color:#2e2e2e;}
:root ul.onPageTabs li{background-color:#2e2e2e;}
:root ul.onPageTabs li.active, :root ul.onPageTabs li.active a{color:#f3f2f1;}
:root .onPageTabsBox.tabScroll>div:nth-child(2), :root .onPageTabsBox.tabScroll>div:nth-child(3){background-color:#3b3b3b;}
}

/* --- css/rd/topopath.css --- */
:root .mainContent .topology_legend{border:1px solid #606060;}

/* --- css/rd/wiz_progress_tracker.css --- */
:root div#btn_form_foot.wizard_footer div.footer_progress_tracker.disabled span.textlink, :root div.btn_form_foot.wizard_footer div.footer_progress_tracker.disabled span.textlink{color:rgba(243, 242, 241, 0.30);}
:root .wizProgressSteps>div.number:first-child{background-image:var(--dk-ic-59);}
:root .wizProgressSteps>div.number:nth-child(2){background-image:var(--dk-ic-60);}
:root .wizProgressSteps>div.number:nth-child(3){background-image:var(--dk-ic-61);}
:root .wizProgressSteps>div.number:nth-child(4){background-image:var(--dk-ic-62);}
:root .wizProgressSteps>div.number:nth-child(5){background-image:var(--dk-ic-63);}
:root .wizProgressSteps>div.number:nth-child(6){background-image:var(--dk-ic-64);}
:root .wizProgressSteps div.tick{background-image:var(--dk-ic-65);}
:root .wizProgressSteps>div.wizProgressSubSteps>div.number:first-child{background-image:var(--dk-ic-66);}
:root .wizProgressSteps>div.wizProgressSubSteps>div.number:nth-child(2){background-image:var(--dk-ic-67);}

/* --- css/rd/wlandevice_table.css --- */
:root i.rssiLabel:after{color:#a9a9a9;}

/* --- css/default/chart.css --- */
:root .ct-chart .ct-label.ct-horizontal, :root .ct-chart .ct-label.ct-vertical{color:#f3f2f1; fill:#f3f2f1;}
:root .ct-chart .ct-series.ct-series-b .ct-bar{stroke:#78afd8;}
:root .ct-grid.scalechange, :root .day .ct-grid.ct-extend.scalechange, :root .day .ct-grid.scalechange, :root .month .ct-grid.ct-extend.scalechange, :root .month .ct-grid.scalechange, :root .week .ct-grid.ct-extend.scalechange, :root .week .ct-grid.scalechange, :root .year .ct-grid.ct-extend.scalechange, :root .year .ct-grid.scalechange .ct-grid.ct-extend.scalechange{stroke:#4da6ff;}

/* --- css/default/chartistplugins.css --- */
:root .ct-chart .ct-legends .ct-label{fill:#f3f2f1;}
:root .ct-chart .ct-legends .ct-rect.ct-series-a{fill:#e8686b;}
:root .ct-chart .ct-legends .ct-rect.ct-series-d{fill:#f3f2f1;}
:root .ct-chart .ct-front .ct-rect{stroke:#f3f2f1;}
:root .ct-chart .ct-grid.ct-extend{stroke:#f3f2f1;}
:root .ct-chart .ct-label.ct-extend{fill:#f3f2f1;}

/* --- css/default/dsl_line_settings.css --- */
:root td.line div{color:#f3f2f1;}
@media (max-width:40.625em){
:root .smart_marker .range{background-color:#3f5468;}
}

/* --- css/default/fon_nr_config.css --- */
:root .mainContent table.ClassNumberSelectListTable{background-color:#2c2c2c;}
:root .mainContent .ClassNumberListTable, :root .mainContent .ClassSummaryListTable{background-color:#2c2c2c;}
:root .ClassHints{color:#4da6ff;}
:root .ClassHintsCentered{color:#4da6ff;}
:root .ClassEditMerkmaleTable{background-color:#2d2d2d;}
:root .ClassEditDectMerkmaleBusyDelayedTable{background-color:#2c2c2c;}
:root .ClassEditDectMerkmaleImage{background-color:#292929;}
:root .ClassEditKlingeltoeneTable{background-color:#2d2d2d;}

/* --- css/default/help.css --- */
:root #main_page_all_help{color:#f3f2f1;}

/* --- css/default/kids.css --- */
:root .bar span{border:1px solid #5c5c5c; background-color:#2c2c2c;}
:root .bar span span{background-color:#235877;}

/* --- css/default/tablesort.css --- */
:root table.movablerows tr.moving td{background-color:#363636;}

/* --- css/default/trunk.css --- */
:root .mainContent .disabled{color:#a6a6a6; background-color:#343434;}
:root .GrayBox, :root .WhiteBox{background-color:#2d2d2d;}
:root .WhiteBox{background-color:#292929;}
:root .mainContent .multi .container{border:1px solid #595959;}
:root .mainContent .multi .header, :root .mainContent .multi .row{border-bottom:1px solid #595959;}
:root .mainContent .multi .header, :root .mainContent .multi .row:nth-child(odd){background-color:#2d2d2d;}
:root .mainContent .fakeTextInput{background-color:#2d2d2d; color:#aaaaaa;}

/* --- css/default/wds.css --- */
:root .badchannel.highlight, :root .basis .badchannel.highlight{color:#f1707b;}

/* --- css/default/wizard.css --- */
:root .mainContent div#btn_form_foot.wizard_footer button.normal{color:#4da6ff;}
:root .mainContent div#btn_form_foot.wizard_footer button.normal.skip_btn{color:#4da6ff;}
:root .mainContent div#btn_form_foot.wizard_footer button:not(.icon):disabled{background-color:#383838; border:1px solid #4c4c4c;}

/* --- css/internet.css --- */
:root .groundbottom[data-v-c3e7e650]{background-color:rgba(64, 64, 64, 0.50);}
:root #cellBox .speed[data-v-c3e7e650]{color:#78b9ff;}
:root #uiFreqUp[data-v-c3e7e650], :root #uiFreqDown[data-v-c3e7e650]{border:solid .0625rem #515151; background-color:#292929;}
:root #uiFreqMiddle[data-v-c3e7e650]{border-top:1px solid #515151;}
:root #cellBox .speed[data-v-b419e9fe]{color:#78b9ff;}
:root #uiFreqUp[data-v-b419e9fe], :root #uiFreqDown[data-v-b419e9fe]{border:solid .0625rem #515151; background-color:#292929;}
:root #uiFreqMiddle[data-v-b419e9fe]{border-top:1px solid #515151;}

/* --- css/network.css --- */
:root .v-table{color:#a9a9a9; border:1px solid #595959;}
:root .v-table__row{background-color:#292929;}
:root .v-table__table-header{background-color:#2d2d2d; border-bottom:1px solid #595959;}
:root .v-table__group-header{background-color:#333333;}
:root .v-table__head{color:#a9a9a9;}
:root .v-table--zebra .v-table__body>.v-table__row:nth-child(even), :root .v-table--zebra .v-table__group>.v-table__row:nth-child(odd){background-color:#2d2d2d;}
:root .v-table-switch-menu{background-color:#323232; border:solid 1px #515151;}
:root .v-table-switch__slider{background-color:#3f3f3f;}
:root .v-table-switch__slider:before{background-color:#292929;}
:root .staticRouteTable__warning__alert[data-v-a2346690]{color:#f1707b;}
:root .staticRouteTableIPv6__warning__alert[data-v-04f02c42]{color:#f1707b;}

/* --- css/pushservice.css --- */
:root .v-table{color:#a9a9a9; border:1px solid #595959;}
:root .v-table__row{background-color:#292929;}
:root .v-table__table-header{background-color:#2d2d2d; border-bottom:1px solid #595959;}
:root .v-table__group-header{background-color:#333333;}
:root .v-table__head{color:#a9a9a9;}
:root .v-table--zebra .v-table__body>.v-table__row:nth-child(even), :root .v-table--zebra .v-table__group>.v-table__row:nth-child(odd){background-color:#2d2d2d;}
:root .v-table-switch-menu{background-color:#323232; border:solid 1px #515151;}
:root .v-table-switch__slider{background-color:#3f3f3f;}
:root .v-table-switch__slider:before{background-color:#292929;}
:root .black--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .blue-arsenic--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .blue-cerulean--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-columbia--background{background-color:#20546e !important;}
:root .blue-cornflower--background{background-color:#2f5e82 !important;}
:root .blue-denim--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-fiord--text{color:#a9a9a9 !important; caret-color:#a9a9a9 !important;}
:root .blue-heather--background{background-color:#454545 !important; border-color:#606060 !important;}
:root .blue-kashmir--text{color:#a2a2a2 !important; caret-color:#a2a2a2 !important;}
:root .blue-lavender--background{background-color:#1a3358 !important; border-color:#284a79 !important;}
:root .blue-light-navy--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-link-water--background{background-color:#404040 !important; border-color:#595959 !important;}
:root .blue-navy--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-pattens--background{background-color:#2d2d2d !important; border-color:#424242 !important;}
:root .blue-prussian--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-smalt--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .blue-solitude--background{background-color:#313131 !important; border-color:#454545 !important;}
:root .brown-burnt-sienna--background{background-color:#814a35 !important;}
:root .green-eucalyptus--text{color:#85ccae !important; caret-color:#85ccae !important;}
:root .green-forest--text{color:#86db76 !important; caret-color:#86db76 !important;}
:root .green-la-palma--text{color:#92cb86 !important; caret-color:#92cb86 !important;}
:root .green-medium-sea-green--text{color:#85cbaf !important; caret-color:#85cbaf !important;}
:root .green-pale--background{background-color:#457426 !important;}
:root .grey-arsenic--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-corduroy--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-black-squeeze--background{background-color:#2d2d2d !important; border-color:#424242 !important;}
:root .grey-black-white--background{background-color:#373737 !important; border-color:#4b4b4b !important;}
:root .grey-dim--text{color:#a7a7a7 !important; caret-color:#a7a7a7 !important;}
:root .grey-gainsboro--background{background-color:#343434 !important; border-color:#484848 !important;}
:root .grey-light--background{background-color:#3b3b3b !important; border-color:#515151 !important;}
:root .grey-light-black-white--background{background-color:#323232 !important; border-color:#464646 !important;}
:root .grey-light-snow-drift--background{background-color:#343434 !important; border-color:#474747 !important;}
:root .grey-nero--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .grey-porcelain--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .grey-silver--background{background-color:#434343 !important; border-color:#5e5e5e !important;}
:root .grey-smoke--background{background-color:#303030 !important; border-color:#444444 !important;}
:root .grey-snow-drift--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .grey-very-light--background{background-color:#3f3f3f !important; border-color:#575757 !important;}
:root .grey-zircon--background{background-color:#383838 !important; border-color:#4c4c4c !important;}
:root .orange-outrageous--background{background-color:#8d3b29 !important;}
:root .red-free-speech--text{color:#f1707b !important; caret-color:#f1707b !important;}
:root .violet-lavender--background{background-color:#333333 !important; border-color:#345269 !important;}
:root .white--background{background-color:#292929 !important; border-color:#3f3f3f !important;}
:root .yellow-cream-brulee--background{background-color:#6d5820 !important;}
:root .yellow-dark-goldenrod--text{color:#e9c668 !important; caret-color:#e9c668 !important;}
:root .yellow-golden-poppy--text{color:#e9d167 !important; caret-color:#e9d167 !important;}
:root .yellow-light-narvik--background{background-color:#2e2e2e !important; border-color:#434343 !important;}
:root .yellow-narvik--background{background-color:#313131 !important; border-color:#454545 !important;}
:root .yellow-white-nectar--background{background-color:#4c4422 !important; border-color:#6b6034 !important;}
:root .charcoal_gray--text{color:#f3f2f1 !important; caret-color:#f3f2f1 !important;}
:root .quill_gray--background{background-color:#3d3d3d !important; border-color:#545454 !important;}
:root .science_blue--text{color:#4da6ff !important; caret-color:#4da6ff !important;}
:root .soft_blue--background{background-color:#2d5f82 !important;}
:root .sky--background{background-color:#2b516a !important;}
:root .baby_blue--background{background-color:#2a465a !important;}
:root .pale_sky_blue--background{background-color:#373737 !important; border-color:#4b4b4b !important;}
:root .sap_green--text{color:#add878 !important; caret-color:#add878 !important;}
:root .marigold--background{background-color:#8c6b29 !important;}
:root .purple--background{background-color:#443576 !important;}
:root .eggplant_dark--text{color:#a4a4a4 !important; caret-color:#a4a4a4 !important;}
:root .eggplant_dark-10--text{color:rgba(164, 164, 164, 0.10) !important; caret-color:rgba(164, 164, 164, 0.10) !important;}
:root .mustard--text{color:#e9c267 !important; caret-color:#e9c267 !important;}
:root .light_mustard--background{background-color:#795f2c !important;}
:root .bamboo--text{color:#e3a76e !important; caret-color:#e3a76e !important;}
:root .rouge--text{color:#da777b !important; caret-color:#da777b !important;}

/* --- css/smarthome.css --- */
:root .v-grid-table{color:#a9a9a9;}
:root .v-grid-table--zebra>.v-grid-table__body>.v-grid-container:nth-child(even){background-color:#2d2d2d;}
:root .v-grid-table__header{background-color:#292929;}
:root .v-grid-table__empty{color:rgba(243, 242, 241, 0.60);}
:root .v-grid-container{background-color:#292929;}
:root .v-grid-item__label{color:rgba(243, 242, 241, 0.60);}
:root .v-tile__icons{color:rgba(243, 242, 241, 0.73);}
:root .v-tile__title{color:#f3f2f1;}
:root .v-tile__sub-title{color:#f3f2f1;}
:root .v-tile__body{color:rgba(243, 242, 241, 0.73);}
:root .v-tile--disabled .v-tile__title, :root .v-tile--disabled .v-tile__icons, :root .v-tile--disabled .v-tile__body{color:rgba(243, 242, 241, 0.30);}
:root .smarthome-devices__wizard-icon[data-v-0c9dc01b]{color:#4da6ff;}
:root .smarthome-devices__wizard-title[data-v-0c9dc01b]{color:#4da6ff;}
:root .smarthome-device__running-update[data-v-0c9dc01b], :root .smarthome-device__start-update[data-v-0c9dc01b]{color:#4da6ff;}
:root .v-table{color:#a9a9a9; border:1px solid #595959;}
:root .v-table__row{background-color:#292929;}
:root .v-table__table-header{background-color:#2d2d2d; border-bottom:1px solid #595959;}
:root .v-table__group-header{background-color:#333333;}
:root .v-table__head{color:#a9a9a9;}
:root .v-table--zebra .v-table__body>.v-table__row:nth-child(even), :root .v-table--zebra .v-table__group>.v-table__row:nth-child(odd){background-color:#2d2d2d;}
:root .v-table-switch-menu{background-color:#323232; border:solid 1px #515151;}
:root .v-table-switch__slider{background-color:#3f3f3f;}
:root .v-table-switch__slider:before{background-color:#292929;}
:root .v-input--is-disabled input[data-v-6df19957]{color:#f3f2f1 !important;}
:root .v-icon--checkmark[data-v-6df19957]::before{color:#4da6ff;}
:root .v-icon--copy[data-v-6df19957]::before{color:#4da6ff;}
:root b[data-v-57b227ed]{color:#f3f2f1;}
:root .scenario-wizard__description[data-v-57b227ed]{color:rgba(243, 242, 241, 0.73);}
:root .scenario-wizard__cost-hint[data-v-57b227ed]{color:rgba(243, 242, 241, 0.73);}
:root .scenario-wizard__footnote[data-v-57b227ed]{color:rgba(243, 242, 241, 0.73);}
:root .hint[data-v-57b227ed]{color:rgba(243, 242, 241, 0.73);}
:root .preset-wizard__action[data-v-060a59d4]{background-color:#2c2c2c;}
:root .description[data-v-060a59d4]{color:rgba(243, 242, 241, 0.73);}
:root .preset-wizard__action[data-v-d6cef1fc]{background-color:#2c2c2c;}
:root .description[data-v-d6cef1fc]{color:rgba(243, 242, 241, 0.73);}
:root .preset-wizard__action[data-v-660c50e5]{background-color:#2c2c2c;}
:root .description[data-v-660c50e5]{color:rgba(243, 242, 241, 0.73);}
:root .preset-wizard__action[data-v-4319392c]{background-color:#2c2c2c;}
:root .description[data-v-4319392c]{color:rgba(243, 242, 241, 0.73);}
:root .preset-wizard__action[data-v-27feeb92]{background-color:#2c2c2c;}
:root .description[data-v-27feeb92]{color:rgba(243, 242, 241, 0.73);}
:root .smarthome-organize__wizard-icon[data-v-595bd0da]{color:#4da6ff;}
:root .smarthome-organize__wizard-title[data-v-595bd0da]{color:#4da6ff;}
:root .smarthome-preset-automations__new-option[data-v-33163abe], :root .smarthome-preset-automations__active-option[data-v-33163abe]{background-color:#292929;}
:root .smarthome-scenario__name[data-v-33163abe], :root .smarthome-template__name[data-v-33163abe], :root .smarthome-routine__name[data-v-33163abe]{color:#f3f2f1;}
:root .smarthome-scenario__description[data-v-33163abe], :root .smarthome-scenario__no-edit[data-v-33163abe], :root .smarthome-template__description[data-v-33163abe], :root .smarthome-template__no-edit[data-v-33163abe], :root .smarthome-routine__description[data-v-33163abe], :root .smarthome-routine__no-edit[data-v-33163abe]{color:rgba(243, 242, 241, 0.73);}
:root .smarthome-empty[data-v-33163abe]{color:rgba(243, 242, 241, 0.45);}
:root .description[data-v-33163abe]{color:rgba(243, 242, 241, 0.73);}
:root #uiSmarthomeAppCard .sh-app-banner__text[data-v-33163abe]{color:rgba(243, 242, 241, 0.73);}
:root .v-switch__thumb{background-color:#383838;}
:root .v-input--is-disabled .v-switch--active>.v-switch__thumb{background-color:#3f4f2c;}
:root .smarthome-entities__entity-state[data-v-5f04ade8]{color:#f3f2f1;}
:root .smarthome-entities__next-change-value[data-v-5f04ade8]{color:rgba(243, 242, 241, 0.60);}
:root .smarthome-entities__hint[data-v-5f04ade8]{color:rgba(243, 242, 241, 0.60);}
:root .smarthome-entities__detail-hint[data-v-5f04ade8]{color:rgba(243, 242, 241, 0.60);}
:root .smarthome-entities__member-state[data-v-5f04ade8]{color:rgba(243, 242, 241, 0.60);}
:root .smarthome-scenario__control[data-v-5f04ade8], :root .smarthome-template__control[data-v-5f04ade8], :root .smarthome-routine__control[data-v-5f04ade8]{background-color:rgba(41, 41, 41, 0.90);}
:root .smarthome-scenario__activate[data-v-5f04ade8], :root .smarthome-template__activate[data-v-5f04ade8], :root .smarthome-routine__activate[data-v-5f04ade8]{color:#4da6ff;}
:root .smarthome-empty-entities[data-v-5f04ade8], :root .smarthome-empty-scenarios[data-v-5f04ade8], :root .smarthome-empty-templates[data-v-5f04ade8], :root .smarthome-empty-routines[data-v-5f04ade8]{color:rgba(243, 242, 241, 0.45);}
:root .hint[data-v-13de3a40]{color:rgba(243, 242, 241, 0.73);}
:root .if-then-head[data-v-68d7a380]{color:rgba(243, 242, 241, 0.73);}
:root .routine__index[data-v-68d7a380], :root .routine__icon[data-v-68d7a380]{color:#4da6ff;}
:root .routine__trigger_summary[data-v-68d7a380]{background-color:#2c2c2c;}
:root .routine__trigger_empty_condition[data-v-68d7a380]{border:2px dashed #595959; background-color:#292929;}
:root .hint[data-v-68d7a380]{color:rgba(243, 242, 241, 0.73);}
:root #uiSmarthomeAppCard .sh-app-banner__text[data-v-68d7a380]{color:rgba(243, 242, 241, 0.73);}

/* --- css/teaser.css --- */
:root .v-carousel__item-title{color:#f3f2f1;}
:root .v-dots__dot{background-color:#383838;}
@media (max-width: 79.9375em){
:root .empty-page{background-color:#292929;}
}
:root .teaser__content[data-v-d9e1e15a]{background-color:#292929;}
:root .teaser__indicators[data-v-d9e1e15a]{background-color:rgba(41, 41, 41, 0.90);}

/* --- components/CheckBox/check-box.css --- */
:root .check-box__control{background-image:var(--dk-ic-44);}
:root .check-box--indeterminate .check-box__control{background-image:var(--dk-ic-47);}
:root .check-box--disabled .check-box__input:checked+.check-box__control{background-image:var(--dk-ic-45) !important;}
:root .check-box--disabled:not(.check-box--indeterminate) .check-box__input:not(:checked)+.check-box__control{background-image:var(--dk-ic-46) !important;}
:root .check-box--disabled.check-box--indeterminate .check-box__control{background-image:var(--dk-ic-48) !important;}

/* --- components/ClientBridgeGraphic/client-bridge-graphic.css --- */
:root .client-bridge__node--info{background-color:#2d2d2d; border:1px solid #494949;}

/* --- components/ContentSwitch/content-switch-shadow.css --- */
:root .content-switch__control{color:#4da6ff;}

/* --- components/PageTabs/page-tabs.css --- */
:root .page-tabs__control{color:#4da6ff;}

/* --- components/PasswordCheckerInput/password-checker-input.css --- */
:root .password-checker__message--red{color:#f1707b;}

/* --- components/RadioButton/radio-button.css --- */
:root .radio-button__control{background-image:var(--dk-ic-41);}
:root .radio-button--disabled .radio-button__input:checked+.radio-button__control{background-image:var(--dk-ic-42) !important;}
:root .radio-button--disabled .radio-button__input:not(:checked)+.radio-button__control{background-image:var(--dk-ic-43) !important;}

/* --- components/RangeSlider/range-slider.css --- */
:root range-slider .range-slider__prefix, :root range-slider .range-slider__suffix{color:#f3f2f1;}
:root range-slider .range-slider__track{background-color:#454545;}
:root range-slider .range-slider__tick-label{color:#a9a9a9;}
:root range-slider .range-slider__tick-indicator--line{background-color:#454545;}
:root range-slider .range-slider__tick-indicator--circle{border:.125rem solid #606060; background-color:#292929;}

/* --- components/SecondaryButton/secondary-button.css --- */
:root .secondary-button{color:#4da6ff;}

/* --- components/TertiaryButton/tertiary-button.css --- */
:root .tertiary-button.tertiary-button{color:#4da6ff;}
:root .tertiary-button.tertiary-button:hover{color:#78b9ff;}
:root .tertiary-button.tertiary-button:active{color:#78b9ff;}

/* --- components/TextInput/text-input.css --- */
:root .text-input__message--error{color:#f1707b;}
:root .text-input.text-input--focused:not(.text-input--disabled):not(.text-input--readonly):not(.text-input--error) .text-input__label{color:#4da6ff;}
:root .text-input.text-input--error:not(.text-input--disabled):not(.text-input--readonly) .text-input__label{color:#f1707b;}

/* --- dect/dect_moni.css --- */
:root .selectionArea .objectsFrame .device{background-color:#314e67;}
:root .fBoxBasis{background-color:#314e67;}
:root .dectInfo table.zebra tr:nth-child(odd) td{background-color:#514619;}
:root .dectInfo table.zebra tr:nth-child(2n) td, :root .dectInfo table.zebra tr:nth-child(odd) td.reverse{background-color:#4a3e18;}
:root .dectInfo table.zebra tr:nth-child(2n) td.reverse{background-color:#514619;}
:root .middleArea .freqSlots{background-color:#303030; border:.0625rem solid #5c5c5c;}
:root .middleArea .freqSlots .sections .blocked, :root .middleArea .freqSlots .sections .normal{border-top:.03125rem solid #3f3f3f; border-right:.03125rem solid #3f3f3f;}

/* --- fon_devices/fax_overview.css --- */
:root .fax_btns .icon_eye{background-image:var(--dk-ic-11); background-color:#303030 !important;}

/* --- internet/myfritzAccount.css --- */
:root .mferror{background-color:#303030;}

/* --- internet/sms_send_msg.css --- */
:root #newMessage, :root #oldMessage{color:#f3f2f1;}
:root .mainContent div.numberDiv--disabled input{color:#f3f2f1 !important;}

/* --- internet/spectrum.css --- */
:root .white{background-color:#292929;}
:root .turquoise{background-color:#417676;}
:root .ct-snr.ct-chart .ct-series.ct-series-d .ct-line{stroke:#d9ab78;}
:root .ct-bits.ct-chart .ct-series.ct-series-c .ct-line{stroke:#7294de;}
:root .ct-bits.ct-chart .ct-series.ct-series-c .ct-area{fill:#7294de;}
:root .ct-bits.ct-chart .ct-series.ct-series-b .ct-line{stroke:#d9ab78;}
:root .ct-chart .ct-label.ct-horizontal, :root .ct-chart .ct-label.ct-horizontal.ct-end, :root .ct-chart .ct-label.ct-vertical, :root .ct-chart .ct-label.ct-vertical.ct-start{color:#f3f2f1; fill:#f3f2f1;}

/* --- internet/stats_graph.css --- */
:root .ct-chart .ct-series.ct-series-b .ct-bar{stroke:#78d89a;}
:root .ct-chart .ct-grid.ct-extend.scalechange, :root .ct-chart .ct-grid.scalechange{stroke:#4da6ff;}
:root .ct-chart .ct-label.ct-horizontal, :root .ct-chart .ct-label.ct-vertical{color:#f3f2f1; fill:#f3f2f1;}

/* --- net/plc_tonemaps.css --- */
:root .plc-spectrum-chart .ct-grid{stroke:rgba(243, 242, 241, 0.60);}
:root .bg-translucent-white{background-color:rgba(41, 41, 41, 0.75);}

/* --- system/cfgtakeover_edit.css --- */
:root span.addtext{border:1px solid #5c5c5c;}

/* --- system/energy.css --- */
:root progress[value]{border:1px solid #5c5c5c;}
:root progress[class=act]::-webkit-progress-value{background-color:#235877;}
:root progress[class=act]::-webkit-progress-bar, :root progress[class=cum]::-webkit-progress-bar{background-color:#292929;}
:root progress[class=act]::-moz-progress-bar{background-color:#235877;}
:root progress[class=cum]{color:#74b9dc;}
:root .act, :root .cum{background-color:#292929;}
:root .flexTable .flexTableHeader{background-color:#292929 !important;}

/* --- system/led_display.css --- */
:root #content .formular label.label_slider_dark{color:#a4bd93;}

/* --- system/push_list.css --- */
:root #uiPushlist .header{background-color:#2d2d2d; color:#a9a9a9;}
:root #uiPushlist>tr.header{border-top:1rem solid #3f3f3f;}
:root #content #uiPushlist tr{border-bottom:1rem solid #3f3f3f;}
:root #uiPushlist tr th:first-child{background-color:#2d2d2d; color:#a9a9a9;}
:root #uiPushlist tr.separator{background-color:#333333;}
:root #uiPushlist tr.separator td{background-color:#333333;}
:root #content button.plusedit{background-color:#2d2d2d;}

/* --- system/security.css --- */
:root .white{background-color:#292929;}

/* --- system/syslog.css --- */
:root .scroll_area{background-color:#292929; border:1px solid #5c5c5c;}
:root .scroll_area a:nth-child(2n), :root .scroll_area div.noHelp:nth-child(2n){background-color:#2d2d2d;}
:root .scroll_area a div.date, :root .scroll_area a div.time, :root .scroll_area div.noHelp div.date, :root .scroll_area div.noHelp div.time{color:#f3f2f1;}

/* --- wizards/wizardcontainer.css --- */
:root .mainContent .cards button.normal{color:#4da6ff;}
:root .mainContent div#btn_form_foot.wizard_footer button, :root .mainContent div#btn_form_foot.wizard_footer button.normal{background-color:#2e2e2e; color:#4da6ff;}
:root .mainContent div#btn_form_foot.wizard_footer button:not(.icon):disabled{background-color:#383838; border:1px solid #4c4c4c;}
:root div.wait p.HintsCentered{color:#4da6ff;}
:root div.wlanSettingsBox{border:1px solid #595959;}
:root .mainContent div.wlansymbol{background-image:var(--dk-ic-26);}
:root .mainContent div.inactive{color:#f3f2f1;}
:root .mainContent .phoneDevTypePhoneRingtest .query{color:#4da6ff;}
:root .mainContent div.cardsBlock div.card{border:1px solid #4e4e4e;}
:root .info_tooltip{border:1px solid #434343; background-color:#2d2d2d;}

/* --- wlan/adopted_wlan_channel.css --- */
:root .ct-chart .ct-label.ct-horizontal .label_elem.border_left{border-left:1px solid #555555;}
:root .ct-chart .ct-label.ct-horizontal .label_elem.border_right{border-right:1px solid #555555;}
:root .ct-chart .ct-label.ct-horizontal .label_elem .freq{background-color:#292929; color:rgba(243, 242, 241, 0.40);}
:root .ct-chart .ct-label.ct-horizontal .uplinkChannelSymbol{background-color:#292929;}
:root .ct-chart .ct-label.ct-horizontal .label_elem .inUse{color:rgba(243, 242, 241, 0.40);}

/* --- wlan/guest_access.css --- */
:root .photocontainer>.photo{background-color:#292929;}

/* --- wlan/wlan_channel.css --- */
:root .ct-chart .ct-label.ct-horizontal .label_elem.border_left{border-left:1px solid #555555;}
:root .ct-chart .ct-label.ct-horizontal .label_elem.border_right{border-right:1px solid #555555;}
:root .ct-chart .ct-label.ct-horizontal .label_elem .freq{background-color:#292929; color:rgba(243, 242, 241, 0.40);}
:root .ct-chart .ct-label.ct-horizontal .uplinkChannelSymbol{background-color:#292929;}
:root .ct-chart .ct-label.ct-horizontal .label_elem .inUse{color:rgba(243, 242, 241, 0.40);}

/* --- js3/css/js3-main.css --- */
:root a{color:#4da6ff;}
:root .home-list__header-box{color:#fff;}
:root .form-field.form-field--error, :root .form-field.form-field--error .form-field{--form-field-color:#f1707b;}
:root .form-field__error{color:#f1707b;}
:root .online-monitor-tooltip{background-color:#292929; border:1px solid #4d4d4d;}
:root .online-monitor-tooltip__title{color:rgba(243, 242, 241, 0.73);}
:root .text-block__container.text-block__container--success{color:#a5dc72;}
:root .topology__master-middle-container{color:#fff;}
:root .usb-overview-status-led__subtitle{color:#f1707b;}
:root .js3-accordion-item__header{color:#4da6ff;}
:root .js3-accordion-item__header:focus{border:1px solid #3f3f3f;}
:root .js3-button{--button-text-color:#4da6ff;}
:root .js3-button.js3-button--back, :root .js3-button.js3-button--primary{--button-text-color:#fff;}
:root .js3-button.js3-button--tertiary{--button-text-color:#4da6ff;}
:root .js3-button.js3-button--tertiary.js3-button--hovered{--button-text-color:#78b9ff;}
:root .js3-button.js3-button--tertiary.js3-button--pressed{--button-text-color:#78b9ff;}
:root .js3-button.js3-button--critical.js3-button--primary{--button-text-color:#fff;}
:root .js3-button-group__tab.js3-button-group__tab--active{color:#fff;}
:root .js3-button-group__scroll-button{color:#4da6ff;}
:root .js3-collapsable__link:hover{color:#4da6ff;}
:root .js3-help-link{color:#4da6ff;}
:root .js3-hintbox.js3-hintbox--priority-high{--hint-font-color:#f1707b;}
:root .js3-input-checkbox.js3-input-checkbox--error, :root .js3-input-radio.js3-input-radio--error{--checkbox-text-color:#f1707b;}
:root .js3-input-checkbox.js3-input-checkbox--checked, :root .js3-input-radio.js3-input-radio--checked{--checkbox-icon-color:#fff;}
:root .js3-input-checkbox.js3-input-checkbox--indeterminate{--checkbox-icon-color:#4da6ff;}
:root .js3-input-file__message.js3-input-file__message--error{color:#f1707b;}
:root .js3-input__password-bar.js3-input__password-bar--state-invalid+.js3-input__message.js3-input__message--password{color:#f1707b;}
:root .js3-input__select-option.js3-input__select-option--selected{--input-text-color:#fff;}
:root .js3-tabs__scroll-button{color:#4da6ff;}
:root .js3-tile.js3-tile--info{--tile-label-slot-color:#4da6ff;}
:root .js3-tile.js3-tile--info.js3-tile--focused, :root .js3-tile.js3-tile--info.js3-tile--hovered, :root .js3-tile.js3-tile--info.js3-tile--pressed{--tile-label-slot-color:#78b9ff;}
:root .js3-tile.js3-tile--icon.js3-tile--checked{--tile-label-slot-color:#4da6ff;}
:root .js3-tile.js3-tile--info.js3-tile--hovered{--tile-label-slot-color:#78b9ff;}
:root .js3-topology-node__tooltip-container--visible{background-color:#292929;}
:root .wctbl caption{color:#fff;}
:root .js3-timer{--timer-text-color:#f3f2f1;}
:root .js3-timer__state{--timer-state-color:#f3f2f1;}
:root .js3-timer__state-input:checked+.js3-timer__state-label{--timer-state-color:#4da6ff;}
:root .js3-timer__state .js3-timer__state-example{stroke:#f3f2f1;}
:root .js3-timer__tooltip{color:#fff;}
:root .js3-timer__graph .js3-timer__cursor, :root .js3-timer__graph .js3-timer__overlay{stroke:#f3f2f1;}
:root .js3-icon-select{--button-text-color:#4da6ff;}
:root .js3-icon-select-dialog__icon-container:hover{--button-text-color:#4da6ff;}
:root .js3-icon-select-dialog__icon-container--active{--button-text-color:#4da6ff;}

/* =====================================================================
   3. CURATED RULES (from custom-dark(2).css, selectors boosted)
   ===================================================================== */
/* =====================================================================
   2. DOCUMENT / APPLICATION BACKGROUNDS
   ===================================================================== */
html:root,
:root body {
    background-color: #292929;
    color: #f3f2f1;
}

:root #myStuff,
:root #content,
:root #js3ContentBox {
    background-color: #292929;
    color: #f3f2f1;
}

/* JS3 page header uses white surface tokens in js3-main.css */
:root .js3-page-header {
    background-color: #292929;
    color: #f3f2f1;
}

/* =====================================================================
   3. JS3 COMPONENTS — selectors verified in component stylesheets
   ===================================================================== */
/* PageTabs/page-tabs.css */
:root page-tabs {
    background-color: var(--white-100);
    color: var(--color-text);
    border-bottom-color: var(--charcoal-gray-45);
}

:root .page-tabs__control {
    background-color: var(--white-95);
}

:root .page-tabs__tab {
    background-color: var(--charcoal-gray-8);
    color: var(--color-text);
}

:root .page-tabs__tab:not(.page-tabs__tab--active):hover {
    background-color: var(--charcoal-gray-12);
}

:root .page-tabs__tab:not(.page-tabs__tab--active):active {
    background-color: var(--charcoal-gray-16);
}

:root .page-tabs__tab--active {
    background-color: var(--white-100);
    color: var(--color-text);
}

/* ContentSwitch/content-switch-shadow.css */
:root .content-switch__control {
    background-color: var(--white-95);
}

/* TextInput/text-input.css */
:root .text-input__box {
    background-color: var(--white-100);
    border-color: var(--charcoal-gray-45);
}

:root .text-input__prefix,
:root .text-input__suffix {
    background-color: var(--charcoal-gray-8);
}

:root .text-input__label,
:root .text-input__input {
    color: var(--charcoal-gray-100);
}

/* InfoBox/info-box.css */
:root info-box {
    color: var(--color-text);
}

/* MainButtons/main-buttons.css */
:root main-buttons {
    background-color: var(--white-90);
    border-top-color: var(--charcoal-gray-20);
}

:root .main-buttons__button-wrapper {
    background-color: var(--white-100);
}

/* Popover/popover.css */
:root fos-popover {
    background-color: var(--charcoal-gray-tints-5-tint);
    border-color: var(--charcoal-gray-8);
    color: var(--color-text);
}

/* Keep primary actions blue and text white.
   Neutral secondary/tertiary surfaces are dark. */
:root .primary-button {
    color: #ffffff;
}

:root .secondary-button {
    background-color: #263b50;
    color: #78b9ff;
    border-color: #40566b;
}

:root .secondary-button:hover {
    background-color: #304b64;
}

:root .tertiary-button {
    color: var(--blue-100);
}

/* JS3 native controls */
:root #js3ContentBox input:not([type="checkbox"]):not([type="radio"]),
:root #js3ContentBox select,
:root #js3ContentBox textarea {
    color-scheme: dark;
    background-color: #2f2f2f;
    color: #f3f2f1;
    border-color: #606060;
}

:root #js3ContentBox input::placeholder,
:root #js3ContentBox textarea::placeholder {
    color: #aeaeae;
}

:root #js3ContentBox input:disabled,
:root #js3ContentBox select:disabled,
:root #js3ContentBox textarea:disabled {
    color: #aeaeae;
}

/* =====================================================================
   4. CLASSIC INTERFACE — selectors verified in css/rd/main.css
   ===================================================================== */
:root .mainContent {
    color-scheme: dark;
    background-color: #292929;
    color: #f3f2f1;
}

/* Main tables */
:root .mainContent table {
    background-color: #292929;
    color: #f3f2f1;
    border-color: #4f4f4f;
}

:root .mainContent table th,
:root .mainContent table td {
    color: #f3f2f1;
    border-color: #4f4f4f;
}

:root .mainContent .table_no_border {
    background-color: #2f2f2f;
}

:root .mainContent div.zebra > div:nth-child(2n) {
    background-color: #2f2f2f;
}

:root .mainContent table.OnlyHead th {
    background-color: #333333;
    color: #f3f2f1;
}

/* Alternating table rows */
:root .mainContent table.zebra tr:nth-child(odd) td,
:root .mainContent table.js_zebra tr:nth-child(odd) td,
:root .mainContent table.zebra_reverse tr:nth-child(even) td {
    background-color: #2f2f2f;
    color: #f3f2f1;
}

:root .mainContent table.zebra tr:nth-child(even) td,
:root .mainContent table.js_zebra tr:nth-child(even) td,
:root .mainContent table.zebra_reverse tr:nth-child(odd) td {
    background-color: #292929;
    color: #f3f2f1;
}

/* Hints and information panels */
:root .mainContent div.hint.strong {
    background-color: #333333;
    color: #f3f2f1;
}

:root .mainContent .infoBlock {
    background-color: #2f2f2f;
    border-color: #4f4f4f;
    color: #f3f2f1;
}

:root .mainContent #device_table {
    background-color: #333333;
    color: #f3f2f1;
}

:root .mainContent .readOnlyField {
    color: #f3f2f1;
    background-color: #2f2f2f;
    border-color: #4f4f4f;
}

/* Classic forms */
:root .mainContent input:not([type="checkbox"]):not([type="radio"]),
:root .mainContent select,
:root .mainContent textarea,
:root .mainContent .select-wrapper .select-wrapper__select,
:root .mainContent .flat_ddl {
    color: #f3f2f1;
    background-color: #2f2f2f;
    border-color: #606060;
}

:root .mainContent input:disabled,
:root .mainContent select:disabled,
:root .mainContent textarea:disabled {
    color: #aeaeae;
    background-color: #282828;
}

:root .mainContent optgroup,
:root .mainContent optgroup option {
    color: #f3f2f1;
    background-color: #2f2f2f;
}

:root .mainContent .flat_ddl:hover {
    background-color: #3f3f3f;
}

/* Classic text and links */
:root .mainContent .cnt_char,
:root .mainContent #uiViewHomeDiv,
:root .mainContent #foot_menu_box,
:root .mainContent .CssPin {
    color: #d2d2d2;
}

:root .mainContent a {
    color: #4da6ff;
}

:root .mainContent a:hover {
    color: #78b9ff;
}

:root .mainContent .disableNode a {
    color: #939393;
}

/* Preserve AVM blue primary actions */
:root .mainContent button.internalLinkButton,
:root .mainContent #btn_form_foot button.recommended,
:root .mainContent .btn_form_foot button.recommended {
    background-color: #006ec0;
    color: #ffffff;
}

/* Neutral wizard/cancel buttons */
:root .mainContent #btn_form_foot #uiWizCancelBtn button.normal,
:root .mainContent .btn_form_foot #uiWizCancelBtn button.normal {
    background-color: #2f2f2f;
    border-color: #606060;
    color: #f3f2f1;
}

:root .mainContent #btn_form_foot #uiWizCancelBtn button.normal:hover,
:root .mainContent .btn_form_foot #uiWizCancelBtn button.normal:hover {
    background-color: #3f3f3f;
    border-color: #4da6ff;
    color: #ffffff;
}

/* =====================================================================
   5. PAGE-SPECIFIC FIXES — hardcoded neutral surfaces in usr/www/all
   These avoid recolouring charts, SVGs and semantic status indicators.
   ===================================================================== */
/* WLAN channel pages: chart canvas remains transparent/dark;
   chart series colours and labels are retained. */
:root #content .ct-chart .ct-label {
    color: #b3b3b3;
    fill: #b3b3b3;
}

:root #content .ct-chart .ct-grid {
    stroke: rgba(243, 242, 241, .16);
}

/* System log's scrollable text area */
:root .mainContent .scroll_area {
    background-color: #292929;
    color: #f3f2f1;
    border-color: #4f4f4f;
}

/* Legacy tabs */
:root .mainContent .internal_tab,
:root .mainContent .onPageTabsBox,
:root .mainContent .onPageTabs li {
    background-color: #2f2f2f;
    color: #f3f2f1;
    border-color: #4f4f4f;
}

:root .mainContent .onPageTabs li.active,
:root .mainContent .internal_tab.active {
    background-color: #292929;
    color: #ffffff;
}

/* Wizard information tooltip */
:root .mainContent .info_tooltip {
    background-color: #333333;
    color: #f3f2f1;
    border-color: #4f4f4f;
}

/* =====================================================================
   6. ACCESSIBILITY / FOCUS
   ===================================================================== */
:root hr {
    border-color: #4f4f4f;
}

:root :focus-visible {
    outline-color: #4da6ff;
}

/* Disabled controls remain legible */
:root :disabled {
    opacity: .78;
}

/* Intentionally not globally overridden:
   - AVM blue palette and primary buttons
   - red/orange/yellow/green status and warning states
   - chart series colours
   - SVG fills/strokes and icon artwork
   - images, diagrams and illustrations
*/
/* =====================================================================
   7. ADDITIONAL LEGACY PAGE SURFACES
   Selectors checked against the supplied usr/www/all CSS files.
   ===================================================================== */
/* Navigation surfaces observed in the classic WebGUI */
:root .borderColorFix {
    background-color: #2f2f2f;
    border-color: #4f4f4f;
}

/* Flex tables (css/rd/flextable.css) */
:root .flexTable .flexRow {
    background-color: #292929;
    color: #f3f2f1;
    border-color: #4f4f4f;
}

:root .flexTable .flexTableHeader {
    background-color: #333333;
    color: #f3f2f1;
    border-color: #4f4f4f;
}

:root .flexTable.zebra .flexGroup > .flexRow:nth-child(odd),
:root .flexTable.zebra .flexTableBody > .flexRow:nth-child(2n),
:root .flexTable.zebra_reverse .flexGroup > .flexRow:nth-child(2n),
:root .flexTable.zebra_reverse .flexTableBody > .flexRow:nth-child(odd) {
    background-color: #2f2f2f;
}

/* Classic tab bars (css/rd/tabs.css) */
:root ul.onPageTabs li {
    background-color: #2f2f2f;
    color: #4da6ff;
    border-color: #4f4f4f;
}

:root ul.onPageTabs li.active {
    background-color: #292929;
    color: #f3f2f1;
    border-color: #4f4f4f;
    border-bottom-color: #292929;
}

:root .onPageTabsBox {
    background-color: #2f2f2f;
    border-color: #4f4f4f;
}

:root .internal_tab {
    background-color: #292929;
    border-color: #4f4f4f;
}

:root .internal_tab li.active {
    background-color: #292929;
    color: #f3f2f1;
}

/* QoS configuration panel (css/rd/inetstat.css) */
:root .qos {
    background-color: #2f2f2f;
    color: #f3f2f1;
    border-color: #747474;
}

/* Older single-page dialogs / content views */
:root .page_content {
    background-color: #292929;
    color: #f3f2f1;
}

/* Legacy utility fill classes */
:root .fill,
:root .fillonly {
    background-color: #2f2f2f;
}

/* Graphical timer surfaces */
:root .graphical-timer__container {
    background-color: #2f2f2f;
    color: #f3f2f1;
    border-color: #4f4f4f;
}

:root .graphical-timer__msg-box {
    background-color: #333333;
    color: #f3f2f1;
    border-color: #747474;
}

:root .graphical-timer__state-button > label {
    background-color: #2f2f2f;
    color: #f3f2f1;
    border-color: #606060;
}

:root .graphical-timer-dialog .v-text-field__notched-outline__leading,
:root .graphical-timer-dialog .v-text-field__notched-outline__trailing {
    background-color: #2f2f2f;
}

/* System log zebra rows: selector is defined in system/syslog.css */
:root .mainContent .scroll_area a:nth-child(2n),
:root .mainContent .scroll_area div.noHelp:nth-child(2n) {
    background-color: #2f2f2f;
}

/* WLAN channel labels have their own white label backplates */
:root .ct-chart .ct-label.ct-horizontal .label_elem .freq,
:root .ct-chart .ct-label.ct-horizontal .uplinkChannelSymbol {
    background-color: #292929;
    color: #b3b3b3;
}

/* Smart Home tables and cards (css/smarthome.css) */
:root .v-grid-table__header,
:root .v-table__table-header {
    background-color: #333333;
    color: #f3f2f1;
    border-color: #4f4f4f;
}

:root .v-grid-container,
:root .v-table__row {
    background-color: #292929;
    color: #f3f2f1;
}

:root .v-grid-table--zebra > .v-grid-table__body > .v-grid-container:nth-child(even),
:root .v-table--zebra .v-table__body > .v-table__row:nth-child(even),
:root .v-table--zebra .v-table__group > .v-table__row:nth-child(odd) {
    background-color: #2f2f2f;
}

:root .preset-wizard__action,
:root .routine__trigger_summary {
    background-color: #333333;
    color: #f3f2f1;
}

:root .smarthome-preset-automations__new-option,
:root .smarthome-preset-automations__active-option {
    background-color: #2f2f2f;
    color: #f3f2f1;
}

:root .routine__trigger_empty_condition {
    background-color: #292929;
    border-color: #747474;
}

/* Guest WLAN photo placeholder: retain the image itself */
:root .photocontainer > .photo {
    background-color: #2f2f2f;
    border-color: #747474;
}

/* Preserve the white switch thumb; it is an intentional control affordance. */
/* =====================================================================
   4. EXTRA FIXES (hand-written)
   ===================================================================== */

/* --- 4.1 White text that sits on coloured surfaces ------------------
   --white-100 is remapped to a dark surface, so anything that used it as
   *text on blue/red/green* was forced back to real white by the generator.
   These cover the remaining button-state cases. */
:root .js3-button.js3-button--primary,
:root .js3-button.js3-button--back,
:root .js3-button.js3-button--critical.js3-button--primary {
    --button-text-color: #fff;
}

/* Disabled JS3 buttons: neutral dark instead of a light-grey pill */
:root .js3-button.js3-button--disabled,
:root .js3-button.js3-button--hovered.js3-button--disabled,
:root .js3-button.js3-button--pressed.js3-button--disabled {
    --button-text-color: rgba(243, 242, 241, .35);
    --button-bg-color: #333333;
}

:root .js3-button.js3-button--tertiary.js3-button--disabled,
:root .js3-button.js3-button--tertiary.js3-button--processing {
    --button-text-color: rgba(243, 242, 241, .35);
}
:root .js3-button.js3-button--tertiary.js3-button--pressed {
    --button-text-color: #99ccff;
}

/* --- 4.2 JS3 switch: keep a light thumb (control affordance) -------- */
:root .js3-input-switch:not(.js3-input-switch--checked) {
    --input-point-background-color: #f3f2f1;
}
:root .js3-input-switch.js3-input-switch--disabled:not(.js3-input-switch--checked) {
    --input-point-background-color: #878787;
}
:root .js3-input-switch.js3-input-switch--checked {
    --input-point-background-color: var(--green-100);
}

/* --- 4.3 Gradients that fade to a (formerly white) surface ---------- */
:root .wctbl .wctbl__footer:after {
    background: linear-gradient(180deg, rgba(41, 41, 41, 0), rgba(41, 41, 41, .9) 10%);
}
:root div.heatNoData {
    background: repeating-linear-gradient(45deg, #2f2f2f, #2f2f2f 3px, #373737 0, #373737 6px);
}
:root .js3-time-scale__time-mark {
    background-color: #f3f2f1;
}

/* Remaining light gradients found by the coverage audit */
:root .js3-input__small-label {
    background-image: linear-gradient(0deg, rgba(41, 41, 41, 0) 42%, #292929 43%, #292929 55%, rgba(41, 41, 41, 0) 56%);
}
:root .ready_adsl .connectionLine,
:root .ready_adsl_scnd .secondC {
    background-image: linear-gradient(to top, #2a5078 0%, #1d3347 55%, #2a5078 129%);
}
:root #uiFreqMiddle {
    background-image: repeating-linear-gradient(45deg, #292929 0%, #292929 5%, #373737 5%, #373737 10%, #292929 10%);
}
:root .slider .training {
    background-image: linear-gradient(to right, #292929 0%, #424242 50%, #292929 100%);
}
:root .ct-chart .ct-label.ct-horizontal .label_elem .started {
    background: url(/assets/animations/anim_dotsBar_gray.gif), #292929;
}

/* Blue header bar: logo and links must stay white on AVM blue */
:root #blueBarBox a,
:root #blueBarBox .blueBarLogo,
:root #blueBarBox .logoArea {
    color: #fff;
}

/* --- 4.4 Plain JS3 links get a readable blue ------------------------ */
:root #js3ContentBox a:not([class]) {
    color: #4da6ff;
}
:root #js3ContentBox a:not([class]):hover {
    color: #78b9ff;
}

/* --- 4.5 Native UI polish ------------------------------------------- */
:root ::selection {
    background: rgba(85, 184, 242, .35);
    color: #fff;
}
:root input:-webkit-autofill,
:root input:-webkit-autofill:hover,
:root input:-webkit-autofill:focus,
:root select:-webkit-autofill,
:root textarea:-webkit-autofill {
    -webkit-box-shadow: 0 0 0 1000px #2f2f2f inset !important;
    -webkit-text-fill-color: #f3f2f1 !important;
    caret-color: #f3f2f1;
}
:root ::placeholder {
    color: #979797;
    opacity: 1;
}
:root option,
:root optgroup {
    background-color: #2f2f2f;
    color: #f3f2f1;
}
:root input[type="range"],
:root input[type="checkbox"],
:root input[type="radio"],
:root progress,
:root meter {
    color-scheme: dark;
}
/* --- 4.6 Checkbox fix ------------------------------------------- */
:root .mainContent input[type="radio"]:checked {
    background-image: url("/assets/icons/ic_radio_checked.svg");
}

:root .mainContent input[type="checkbox"]:checked {
    background-image: url("/assets/icons/ic_checkbox_checked.svg");
}


/* =====================================================================
   5. FLUENT 2 LAYER  (look & feel of LazuliKao/luci-theme-fluent)
   Neutral grey surfaces (no blue cast), Fluent brand blue as the accent,
   4/8 px radii, Fluent elevation shadows, 2 px accent underline on tabs,
   thin scrollbars, Segoe UI font stack.  Values come from the theme's
   DESIGN.md (dark: primary #4da6ff, bg #1b1b1b, card #2d2d2d-ish,
   text #f3f2f1, secondary #a0a0a0, stroke #404040).
   ===================================================================== */
:root {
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

    scrollbar-width: thin;
    scrollbar-color: #6b6b6b transparent;
}

/* Page gutter is the darkest layer; content surfaces stay #292929. */
html:root {
    background-color: var(--fluent-bg);
}

:root body,
:root input,
:root select,
:root textarea {
    font-family: var(--fluent-font);
}

:root body {
    -webkit-font-smoothing: antialiased;
}

:root ::selection {
    background: rgba(77, 166, 255, .40);
    color: #fff;
}

:root :focus-visible {
    outline: 2px solid var(--fluent-primary);
    outline-offset: 1px;
}

:root a:hover,
:root .mainContent a:hover,
:root #js3ContentBox a:not([class]):hover {
    color: var(--fluent-primary-hover);
}

/* --- Controls: 4 px radius ------------------------------------------ */
:root .mainContent input:not([type="checkbox"]):not([type="radio"]),
:root .mainContent select,
:root .mainContent textarea,
:root .mainContent .select-wrapper .select-wrapper__select,
:root .mainContent .flat_ddl,
:root .mainContent .readOnlyField,
:root .mainContent button,
:root .mainContent a.link-as-button,
:root #js3ContentBox input:not([type="checkbox"]):not([type="radio"]),
:root #js3ContentBox select,
:root #js3ContentBox textarea,
:root .v-btn,
:root .primary-button,
:root .secondary-button,
:root .tertiary-button,
:root .text-input__box {
    border-radius: var(--fluent-radius-md);
}

/* Fluent text fields: hairline stroke, 2 px accent line on the bottom when focused */
:root .mainContent input:not([type="checkbox"]):not([type="radio"]):focus,
:root .mainContent select:focus,
:root .mainContent textarea:focus,
:root .mainContent .select-wrapper .select-wrapper__select:focus,
:root #js3ContentBox input:not([type="checkbox"]):not([type="radio"]):focus,
:root #js3ContentBox select:focus,
:root #js3ContentBox textarea:focus {
    outline: none;
    border-color: var(--fluent-stroke-strong);
    border-bottom-color: var(--fluent-primary);
    box-shadow: 0 1px 0 0 var(--fluent-primary);
}

:root .mainContent input:not([type="checkbox"]):not([type="radio"]):not(:disabled):hover,
:root .mainContent select:not(:disabled):hover,
:root .mainContent textarea:not(:disabled):hover {
    border-color: var(--fluent-stroke-strong);
}

:root .mainContent button:not(.icon):not(:disabled):hover {
    border-color: var(--fluent-stroke-strong);
}

/* --- Surfaces: 8 px radius ------------------------------------------ */
:root .mainContent div.hint.strong,
:root .mainContent .infoBlock,
:root .mainContent #device_table,
:root .mainContent .scroll_area,
:root .flexTable,
:root .v-table,
:root .qos,
:root .graphical-timer__container,
:root .graphical-timer__msg-box,
:root .client-bridge__node--info {
    border-radius: var(--fluent-radius-lg);
}

/* --- Overlays: 8 px radius + elevation 16 ---------------------------- */
:root .v-message-box,
:root .v-menu__content,
:root .v-select-dialog,
:root fos-popover,
:root .online-monitor-tooltip,
:root .mainContent .info_tooltip,
:root .flexTable .dropdownMenu,
:root .v-table-switch-menu,
:root .js3-topology-node__tooltip-container--visible {
    border-radius: var(--fluent-radius-lg);
    box-shadow: var(--fluent-shadow-16);
}

:root .mainContent .info_tooltip,
:root .mainContent div.hint.strong {
    box-shadow: var(--fluent-shadow-2);
}

/* --- Navigation: accent indicator on the selected item ---------------- */
:root .menu_item:hover {
    background-color: var(--fluent-card-hover);
}

:root .menu_item.selected,
:root .menu_item.with_sub.selected {
    box-shadow: inset 3px 0 0 var(--fluent-primary);
    font-weight: 600;
}

/* --- Tabs: Fluent TabList (2 px brand underline on the active tab) ----- */
:root ul.onPageTabs li,
:root .page-tabs__tab {
    border-radius: var(--fluent-radius-md) var(--fluent-radius-md) 0 0;
}

:root ul.onPageTabs li.active,
:root .page-tabs__tab--active {
    box-shadow: inset 0 -2px 0 var(--fluent-primary);
}

/* --- Tables: row hover (zebra rows carry high-specificity backgrounds) -- */
:root .mainContent table.zebra tr:not(.thead):hover td,
:root .mainContent table.js_zebra tr:not(.thead):hover td,
:root .mainContent table.zebra_reverse tr:not(.thead):hover td {
    background-color: var(--fluent-card-hover) !important;
}

:root .flexTable .flexRow:hover,
:root .v-table__row:hover,
:root .v-grid-container:hover {
    background-color: var(--fluent-card-hover);
}

/* --- Motion (Fluent "fast" / easy-ease), honours reduced-motion -------- */
@media (prefers-reduced-motion: no-preference) {
    :root .mainContent button,
    :root .mainContent input,
    :root .mainContent select,
    :root .mainContent textarea,
    :root .menu_item,
    :root ul.onPageTabs li,
    :root .page-tabs__tab {
        transition: background-color var(--fluent-duration-fast) var(--fluent-easing),
                    border-color var(--fluent-duration-fast) var(--fluent-easing),
                    box-shadow var(--fluent-duration-fast) var(--fluent-easing),
                    color var(--fluent-duration-fast) var(--fluent-easing);
    }
}

/* =====================================================================
   6. FLUENT 2 LAYER, PART 2  (fixes + more Fluent behaviour)
   ===================================================================== */

/* 6.1 Links inside section headings sit on the blue tab -> keep them white.
   (".mainContent a" above makes every link Fluent blue, which is unreadable
   on the blue "Calls" / "Home Network Devices" tabs.) */
:root .mainContent :is(h1, h2, h3, h4, h5, h6) a,
:root .mainContent :is(h1, h2, h3, h4, h5, h6) a:hover,
:root .mainContent [class*="head" i] > a,
:root .mainContent [class*="head" i] > a:hover {
    color: #fff;
}

/* Fluent section tabs: softly rounded top corners */
:root .mainContent :is(h1, h2, h3, h4) {
    border-top-left-radius: var(--fluent-radius-md);
    border-top-right-radius: var(--fluent-radius-md);
}

/* 6.2 Navigation (Fluent NavigationView): subtle fill + accent bar instead
   of a solid blue block, rounded hover/selected items */
:root .menuArea .menu_item {
    border-radius: var(--fluent-radius-md);
}

:root .menuArea .menu_item:not(.selected):not(.disabled):hover {
    background-color: rgba(255, 255, 255, .06);
}

:root .menuArea .menu_item.selected:not(.with_sub) {
    background-color: var(--fluent-card-hover) !important;
    color: #fff;
    box-shadow: inset 3px 0 0 var(--fluent-primary);
}

/* 6.3 Acrylic: translucent bars and overlays blur what is behind them */
:root .mainContent #btn_form_foot,
:root .mainContent .btn_form_foot,
:root .v-footer--sticky,
:root .v-modal-view__header,
:root .v-modal-view__footer,
:root main-buttons {
    -webkit-backdrop-filter: blur(12px) saturate(1.2);
    backdrop-filter: blur(12px) saturate(1.2);
}

:root .busycontainer,
:root .apply-overlay__content {
    -webkit-backdrop-filter: blur(6px);
    backdrop-filter: blur(6px);
}

/* 6.4 Small details */
:root {
    accent-color: var(--fluent-primary);
}

:root .mainContent a {
    text-underline-offset: 2px;
}

:root .mainContent button.recommended:hover,
:root .mainContent button.internalLinkButton:hover {
    filter: brightness(1.12);
}

:root .mainContent button.recommended:active,
:root .mainContent button.internalLinkButton:active {
    filter: brightness(.92);
}

CSS

if ! grep -Fq 'custom-dark.css' "$CONTENT"; then
    OLD='<link rel="stylesheet" type="text/css" href="/css/rd/main.css">'
    NEW="${OLD}
    <link rel=\"stylesheet\" type=\"text/css\" href=\"/custom-dark.css\">"

    count=$(grep -F -o -- "$OLD" "$CONTENT" | wc -l)
    if [ "$count" -ne 1 ]; then
        echo2 "unexpected main.css reference count: $count"
        exit 1
    fi

    OLD="$OLD" NEW="$NEW" perl -0pi \
        -e 's/\Q$ENV{OLD}\E/$ENV{NEW}/' "$CONTENT" || exit 1
fi

if ! grep -Fq 'custom-dark.css' "$CONTENT" || [ ! -s "$THEME" ]; then
    echo2 "dark theme installation verification failed"
    exit 1
fi

echo1 "installed custom-dark.css"
