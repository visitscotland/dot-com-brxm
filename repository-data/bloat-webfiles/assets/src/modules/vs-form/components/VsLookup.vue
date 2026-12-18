<template>
    <div>
        <input
            type="text"
            :name="name"
            :id="id"
            :class="inputClasses"
            :required="required"
            @input="checkValidPostcode"
            v-model="postcode"
            maxlength="10"
        />
        <label
            for="selectpostcode"
            class="label ref font-weight-bold pick-address-label"
            v-if="addresses.length > 0"
        >
            Please select your address
        </label>

        <select
            :class="['form-control required address-dropdown', isValid === true ? 'valid' : isValid === false ? 'invalid' : '']"
            v-if="addresses.length > 0"
            v-model="selectedAddress"
            @blur="addressSelected"
            id="selectpostcode"
        >
            <option
                disabled
                value
                selected
            >
                Select Address
            </option>
            <option
                :value="address"
                v-for="(address, index) in addresses"
                :key="index"
            >
                {{ address.line1 }} {{ address.line2 }}
            </option>
        </select>
        <span
            v-if="isValid"
            class="error-icon address-icon tick-icon no-print"
        />
        <span
            v-else-if="isValid === false"
            class="error-icon alert-icon no-print"
        />
    </div>
</template>

<script>
import { Client, lookupPostcode } from '@ideal-postcodes/core-browser';

export default {
    props: {
        id: {
            type: String,
            default: '',
        },
        name: {
            type: String,
            default: '',
        },
        classes: {
            type: String,
            default: '',
        },
        required: {
            type: Boolean,
        },
        apiKey: {
            type: String,
            default: '',
        },
    },
    data() {
        return {
            regex: /^(([gG][iI][rR] {0,}0[aA]{2})|((([a-pr-uwyzA-PR-UWYZ][a-hk-yA-HK-Y]?[0-9][0-9]?)|(([a-pr-uwyzA-PR-UWYZ][0-9][a-hjkstuwA-HJKSTUW])|([a-pr-uwyzA-PR-UWYZ][a-hk-yA-HK-Y][0-9][abehmnprv-yABEHMNPRV-Y]))) {0,}[0-9][abd-hjlnp-uw-zABD-HJLNP-UW-Z]{2}))$/g,
            postcode: '',
            searching: false,
            addresses: [],
            selectedAddress: '',
            client: {},
            inputClasses: [],
            isValid: undefined,
        };
    },
    mounted() {
        this.client = new Client({ api_key: this.apiKey });

        this.inputClasses = this.classes.length === 0 ? [] : this.classes.split(' ');
    },
    methods: {
        addressSelected() {
            if (this.selectedAddress) {
                this.isValid = true;
                this.$emit('selected-address', this.selectedAddress, '.', 'address-dropdown', this.id);
            } else {
                this.isValid = false;
            }
        },
        checkValidPostcode() {
            if (this.regex.test(this.postcode)) {
                this.searching = true;
                this.lookupPostcode();
            }
        },
        async lookupPostcode() {
            // Check if postcode field is valid.
            if (this.$el.closest('div.eforms-field')) {
                this.$el.closest('div.eforms-field').classList.add('eforms-field--valid');
            }

            // Get addresses at postcode.
            try {
                const postcodeAddresses = await lookupPostcode({
                    client: this.client,
                    postcode: this.postcode,
                });

                this.addresses = postcodeAddresses.map((address) => ({
                    postcode: address.postcode,
                    town: address.post_town,
                    thoroughfare: address.thoroughfare,
                    line1: address.line_1,
                    line2: address.line_2,
                    line3: address.line_3,
                    county: address.county,
                }));
            } catch (error) {
                console.error(error);
            }
        },
    },
};
</script>

<style lang="scss" scoped>
@import '../../../styles/global/variables/_vs-colors';

.pick-address {
    select {
        border-color: #ced4da;

        &.valid {
            border-color: vs-colors(green);
        }

        &.invalid {
            border-color: vs-colors(dark-red);
        }
    }

    .error-icon {
        display: block;

        &.alert-icon {
            background: url(../../images/icons/alert.svg) no-repeat;
        }
    }
}
</style>
