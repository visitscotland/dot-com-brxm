<template>
    <div class="ugc">
        <div
            id="stry-wrapper"
            v-show="cookieManagerLoaded && requiredCookiesAllowed"
        />
        <div
            class="iframe-fallback"
            v-if="!(cookieManagerLoaded && requiredCookiesAllowed)"
        >
            <i class="icon icon-warning" />
            <div class="iframe-fallback__message text-center">
                <p>Embed not working due to cookies settings</p>
                <button
                    @click="showCookieSettings"
                    @keydown.prevent.enter="showCookieSettings"
                >
                    Manage Cookie Settings
                </button>
            </div>
        </div>
    </div>
</template>

<script>
export default {
    name: 'VsUGC',
    props: {
        storystreamWrapper: {
            default: '',
            type: String,
        },
        storystreamApp: {
            default: '',
            type: String,
        },
    },
    data() {
        return {
            requiredCookies: [0, 1, 2],
            requiredCookiesAllowed: false,
            cookieManagerLoaded: false,
            scriptLoaded: false,
        };
    },
    mounted() {
        window.addEventListener('cookieManagerLoaded', () => {
            this.managerLoaded();
        });

        window.addEventListener('cookiesUpdated', () => {
            this.cookiesUpdated();
        });
    },
    methods: {
        showCookieSettings() {
            if (typeof CookieControl !== 'undefined') {
                // eslint-disable-next-line no-undef
                CookieControl.open();
            }
        },
        managerLoaded() {
            this.cookieManagerLoaded = true;
        },
        cookiesUpdated() {
            let allowed = false;

            if (typeof CookieControl !== 'undefined') {
                allowed = this.requiredCookies.every(
                    // eslint-disable-next-line no-undef
                    (category) => CookieControl && CookieControl.getCategoryConsent(category) !== false,
                );
            }

            if (allowed && !this.scriptLoaded) {
                const script = document.createElement('script');
                script.src = `https://apps.storystream.ai/app/js/${this.storystreamApp}.js`;
                document.head.appendChild(script);

                this.scriptLoaded = true;
            }

            this.requiredCookiesAllowed = allowed;
        },
    },
};
</script>

<style lang="scss" scoped>
.vs-ugc {
    display: flex;
}
</style>
