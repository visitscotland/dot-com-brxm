<template>
    <div
        class="vs-form"
        data-test="vs-form"
    >
        <slot />
    </div>
</template>

<style lang="scss">
// global
@import '~bootstrap/scss/functions';
@import '~bootstrap/scss/variables';
@import '~bootstrap/scss/mixins';
@import '../../styles/global/variables/vs-colors';
@import '../../styles/global/variables/vs-font-size';
@import '../../styles/global/placeholders/card-style';

// module
@import './scss/captcha';
@import './scss/eforms';
@import './scss/eforms-buttons';
@import './scss/eforms-error-messages';
@import './scss/eforms-field';
@import './scss/eforms-field-check';
@import './scss/eforms-field-radio';
@import './scss/eforms-field-other';
@import './scss/eforms-fieldgroup';
@import './scss/eforms-pagetab';
@import './scss/eforms-error-list';
@import './scss/eforms-print';
@import './scss/eforms-review-feature';
</style>
