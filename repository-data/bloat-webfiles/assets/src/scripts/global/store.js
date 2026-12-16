export default {
    state: {
        newsletterModalVisible: false,
        downloadModalVisible: false,
    },
    toggleNewsletterModal() {
        this.state.newsletterModalVisible = !this.state.newsletterModalVisible;
    },
    toggleDownloadModal() {
        this.state.downloadModalVisible = !this.state.downloadModalVisible;
    },
};
