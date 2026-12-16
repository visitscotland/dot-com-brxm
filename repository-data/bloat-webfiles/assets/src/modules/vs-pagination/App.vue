<template>
    <div class="vs-pagination">
        <BPagination
            v-model="currentPage"
            :total-rows="rows"
            :per-page="perPage"
            align="center"
            first-number
            last-number
            @change="handleChange"
        >
            <template #prev-text>
                <i class="icon icon-arrow-left" /><span class="responsive-label">{{ labels.previous }}</span>
            </template>
            <template #next-text>
                <span class="responsive-label">{{ labels.next }}</span><i class="icon icon-arrow-right" />
            </template>
        </BPagination>
    </div>
</template>

<script>
import { BPagination } from 'bootstrap-vue';

export default {
    name: 'VsPagination',
    components: {
        BPagination,
    },
    props: {
        perPage: {
            type: String,
            required: true,
            default: '0',
        },
        rows: {
            type: String,
            required: true,
            default: '0',
        },
        totalPages: {
            type: String,
            required: true,
            default: '0',
        },
        labels: {
            type: Object,
            required: true,
            default: undefined,
        },
    },
    data() {
        return {
            currentPage: 1,
        };
    },
    methods: {
        // Emit event to parent to update paginated content.
        handleChange(pageNum) {
            this.$emit('change', pageNum);
        },
    },
};
</script>

/**
   Styles can be found in /styles/base/_pagination.scss as
   which is also used by the pagination.ftl macro.
 */
