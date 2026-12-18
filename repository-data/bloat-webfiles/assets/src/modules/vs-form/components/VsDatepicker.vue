<template>
    <div
        class="vs-datepicker form-control date-wrapper"
        :data-id="id"
    >
        <div class="container">
            <div class="row p-1">
                <div :class="['vs-datepicker__input col-12', !includeTime ? 'col-md-6' : singleDay === 'multi_day' ? 'col-md-3' : 'col-md-4']">
                    <label :for="`${id}-startdate`">
                        <template v-if="singleDay === 'single_day'">{{ labels.singleDate }}</template>
                        <template v-else>{{ labels.startDate }}</template>
                    </label>
                    <BFormDatepicker
                        class="mb-2"
                        close-button
                        :date-format-options="{ day: '2-digit', month: '2-digit', year: 'numeric' }"
                        :id="`${id}-startdate`"
                        locale="en-GB"
                        :min="startMinDate"
                        :max="startMaxDate"
                        :placeholder="startDatePlaceholder"
                        start-weekday="1"
                        v-model="startDate"
                        @input="startDateChanged"
                    />
                </div>

                <div
                    :class="['vs-datepicker__input col-12', !includeTime ? 'col-md-6' : singleDay === 'multi_day' ? 'col-md-3' : 'col-md-4']"
                    v-if="singleDay === 'multi_day'"
                >
                    <label :for="`${id}-enddate`">{{ labels.endDate }}</label>
                    <BFormDatepicker
                        class="mb-2"
                        close-button
                        :date-format-options="{ day: '2-digit', month: '2-digit', year: 'numeric' }"
                        :id="`${id}-enddate`"
                        locale="en-GB"
                        :min="endMinDate"
                        :max="endMaxDate"
                        :placeholder="labels.endDatePlaceholder"
                        start-weekday="1"
                        v-model="endDate"
                        @input="endDateChanged"
                    />
                </div>

                <div
                    :class="['vs-datepicker__input col-12', singleDay === 'multi_day' ? 'col-md-3' : 'col-md-4']"
                    v-if="includeTime"
                >
                    <label :for="`${id}-starttime`">{{ labels.startTime }}</label>
                    <BFormTimepicker
                        :id="`${id}-starttime`"
                        locale="en"
                        minutes-step="15"
                        :name="`${id}-starttime`"
                        v-model="startTime"
                        placeholder="Start time"
                    />
                </div>

                <div
                    :class="['vs-datepicker__input col-12', singleDay === 'multi_day' ? 'col-md-3' : 'col-md-4']"
                    v-if="includeTime"
                >
                    <label :for="`${id}-endtime`">{{ labels.endTime }}</label>
                    <BFormTimepicker
                        :id="`${id}-endtime`"
                        locale="en"
                        minutes-step="15"
                        :name="`${id}-endtime`"
                        v-model="endTime"
                        placeholder="End time"
                    />
                </div>
            </div>

            <div class="row p-1">
                <div class="vs-datepicker__input vs-datepicker__input--second-row col-12">
                    <div>
                        <BFormCheckbox
                            :id="`${id}-singleday-check`"
                            :name="`${id}-singleday-check`"
                            unchecked-value="multi_day"
                            v-model="singleDay"
                            value="single_day"
                            @change="reset(false)"
                            v-if="includeEndDate"
                        >
                            {{ labels.singleDateCheckbox }}
                        </BFormCheckbox>
                    </div>

                    <div>
                        <BButton
                            class="vs-datepicker__reset text-right"
                            :aria-label="labels.reset"
                            @click="reset"
                            :id="`${id}-reset`"
                        >
                            {{ resetLabel }}
                        </BButton>
                    </div>
                </div>
            </div>
        </div>

        <div class="vs-datepicker__hidden-input">
            <input
                type="hidden"
                v-model="formatDate"
                :name="name"
                :id="id"
                hidden
                aria-hidden="true"
            />
        </div>
    </div>
</template>

<script>
import { BButton, BFormCheckbox, BFormDatepicker, BFormTimepicker } from 'bootstrap-vue';

export default {
    components: {
        BButton,
        BFormCheckbox,
        BFormDatepicker,
        BFormTimepicker,
    },
    props: {
        labels: {
            type: Object,
            required: true,
        },
        id: {
            type: String,
            required: true,
        },
        name: {
            type: String,
            required: true,
        },
        classes: {
            type: String,
            default: '',
        },
        includeTime: {
            type: Boolean,
            default: false,
        },
        includeEndDate: {
            type: Boolean,
            default: true,
        },
        validationType: {
            type: String,
            default: '',
        },
    },
    data() {
        const today = this.getCurrentDate();

        return {
            today,
            startDate: '',
            startDatePlaceholder: '',
            startMaxDate: '',
            startMinDate: today,
            endDate: '',
            endMaxDate: '',
            endMinDate: today,
            singleDay: 'multi_day',
            startTime: '',
            endTime: '',
            resetLabel: '',
            resetDateLabel: 'Reset date',
        };
    },
    computed: {
        // Format selected dates and times into JSON.
        formatDate() {
            const start = this.startDate;
            // Set the end date to equal the start date if a single day event.
            const end = this.singleDay === 'single_day' ? this.startDate : this.endDate;
            const startTime = this.startTime.slice(0, -3);
            const endTime = this.endTime.slice(0, -3);

            this.$emit('selected-date', '#', this.name);

            if (start || end || startTime || endTime) {
                return JSON.stringify({
                    start,
                    end,
                    startTime,
                    endTime,
                });
            }
            return JSON.stringify({});
        },
    },
    watch: {
        formatDate() {
            this.$emit('trigger-change', this.name);
        },
    },
    mounted() {
        // Set initial placeholder for start date input.
        this.startDatePlaceholder = this.labels.startDatePlaceholder;

        // Set reset button label.
        this.resetLabel = this.includeTime ? this.labels.resetText : this.resetDateLabel;

        this.singleDay = this.includeEndDate ? 'multi_day' : 'single_day';

        this.setDateRestrictions();
    },
    methods: {
        setDateRestrictions() {
            // Change the min and max dates if the validation type for a current or past date.
            if (this.validationType === 'Current or Past Date') {
                this.startMaxDate = this.today;
                this.startMinDate = '';
                this.endMaxDate = this.today;
                this.endMinDate = '';
            }
        },
        startDateChanged() {
            // Set the minimum end date to be on or after the start date.
            this.endMinDate = this.startDate;

            // If a single day event then set the end date be the same as the start date.
            if (this.singleDay === 'single_day') {
                this.endDate = this.startDate;
            }
        },
        endDateChanged() {
            // Set the maximum start date to be on or before the end date.
            this.startMaxDate = this.endDate;
        },
        reset(resetAll = true) {
            // Don't reset the start date when switch between single and multi day event.
            if (resetAll) {
                this.startDate = '';
                this.endMinDate = this.startMinDate;
            }

            // Set all other values to empty.
            this.startMaxDate = '';
            this.startTime = '';
            this.endDate = '';
            this.endTime = '';
        },
        getCurrentDate() {
            const now = new Date();
            const year = now.getFullYear();
            let month = now.getMonth() + 1;
            let day = now.getDate();

            month = month < 10 ? `0${month}` : month;
            day = day < 10 ? `0${day}` : day;

            return `${year}-${month}-${day}`;
        },
    },
};
</script>

<style lang="scss" scoped>
@import '~bootstrap/scss/functions';
@import '~bootstrap/scss/variables';
@import '~bootstrap/scss/mixins';
@import '../../../styles/global/variables/_vs-colors';

.vs-datepicker {
    height: auto;

    ::v-deep .b-form-datepicker {
        label.form-control {
            padding-left: 0;
        }
    }

    ::v-deep .b-calendar-grid {
        &-body {
            .bg-light[aria-disabled='true'] {
                background-color: vs-colors(gray-xlight) !important;
                cursor: not-allowed;
            }

            .bt-light,
            .btn-outline-light:hover {
                background-color: vs-colors(pink) !important;
                color: vs-colors(white) !important;
            }

            .btn-light:focus,
            .btn-light.focus {
                box-shadow: 0 0 0 0.2rem rgba(vs-colors(pink), 0.5);
            }

            .btn-light,
            .btn-light:not(:disabled):not(.disabled):active,
            .btn-light:not(:disabled):not(.disabled).active,
            .show > .btn-light.dropdown-toggle,
            .btn-primary:not(:disabled):not(.disabled):active,
            .btn-primary:not(:disabled):not(.disabled).active,
            .show > .btn-primary.dropdown-toggle {
                background-color: vs-colors(pink) !important;
            }
        }

        &-help {
            background-color: transparent !important;
        }
    }

    ::v-deep .b-calendar .b-calendar-nav .btn {
        color: vs-colors(pink);

        &:hover,
        &:focus {
            background-color: vs-colors(pink);
            color: vs-colors(white);
        }

        &.disabled {
            background-color: vs-colors(gray-xlight) !important;
            color: vs-colors(gray-mid) !important;
            cursor: not-allowed;
            pointer-events: initial;
        }
    }

    ::v-deep .b-calendar-footer,
    ::v-deep .b-time-footer {
        .btn {
            background-color: vs-colors(pink);
            border-color: vs-colors(pink);
            border-radius: 1000px;
            color: vs-colors(white);

            &:hover,
            &:focus {
                background-color: vs-colors(pink-dark);
                border-color: vs-colors(pink-dark);
            }
        }
    }

    &__input--second-row {
        display: flex;
        justify-content: space-between;
    }

    @include media-breakpoint-up(lg) {
        &__input {
            padding-right: 6px;
            padding-left: 6px;
        }
    }

    @media (max-width: 374px) {
        &__input {
            padding: 0;
        }
    }

    &__reset {
        background-color: transparent;
        border: 0;
        color: vs-colors(pink);
        padding: 0;

        &:active {
            background-color: transparent !important;
            border: 0 !important;
        }

        &:active,
        &:focus,
        &:hover {
            color: vs-colors(purple) !important;
            text-decoration: underline;
        }
    }
}

.eforms-field--valid .vs-datepicker ::v-deep .form-control {
    border-color: #ced4da !important;
}

// Adjust padding when used within a field group.
.eforms-fieldgroup .vs-datepicker {
    @media (max-width: 1399px) {
        ::v-deep .b-form-datepicker,
        ::v-deep .b-form-timepicker {
            .btn {
                padding-left: 0.5rem;
                padding-right: 0.5rem;
            }

            label.form-control {
                padding-right: 0;
            }
        }
    }

    @media (max-width: 1199px) and (min-width: 992px) {
        &.form-control.date-wrapper {
            padding-left: 0;
            padding-right: 0;
        }
    }
}
</style>
