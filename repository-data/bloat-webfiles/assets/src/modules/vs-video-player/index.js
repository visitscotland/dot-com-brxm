import Vue from 'vue';
import VsVideoPlayer from './App.vue';

// Register the video player component globally to be included in other components.
window.VsVideoPlayer = VsVideoPlayer;

document.querySelectorAll('vs-video-player').forEach((el) => {
    // eslint-disable-next-line no-new
    new Vue({
        el,
        components: {
            VsVideoPlayer,
        },
    });
});
