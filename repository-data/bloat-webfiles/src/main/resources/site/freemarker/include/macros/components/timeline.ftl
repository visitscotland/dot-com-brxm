<#macro documentTimeline document wrapperClass>
    <@requireModule key="vs-timeline" script="true" style="true" />

    <div class="vs-timeline__wrapper">
        <nav class="vs-timeline__nav" data-position="sticky" aria-label="Timeline navigation">
            <ul>
                <#list document.timelineDecadeBlocks as decadeBlock>
                    <#assign decadeTitle=decadeBlock.document.title?replace('[^a-zA-Z0-9]', '', 'r')>
                    <li><a data-scroll data-decadeLink href="#${decadeTitle}"> ${decadeBlock.document.title}</a></li>
                </#list>
            </ul>
        </nav>

        <@documentTimelineDecade document=document.timelineDecadeBlocks wrapperClass="background-auto" />
    </div>
</#macro>
