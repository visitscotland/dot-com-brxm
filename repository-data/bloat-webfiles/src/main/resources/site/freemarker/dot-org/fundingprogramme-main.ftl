<#include "../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.FundingProgramme" -->

<#assign closedForApps = false>

<#if document??>
    <div class="funding-programme" data-test="funding-programme">
		<#if document.introduction?? && document.introduction?has_content>
			<div class="funding-programme__intro py-lg">
				<div class="container">
					<div class="row">
						<div class="col-12 col-lg-7">
							<h2 class="funding-programme__title">
								${label("funding", "intro.heading")}
							</h2>
							<p class="funding-programme__text">
								${document.introduction}
							</p>
						</div>
					</div>
				</div>
			</div>
		</#if>

		<div class="funding-programme__details background-tartan py-lg">
			<div class="container">
				<div class="cards cards--x2">
					<div class="card card--funding-programme text-center has-edit-button <#if !document.download?? && !document.download?has_content>full-length</#if>" >
						<div class="card__static">
							<div class="card__static__content">
								<h4 class="card__static__content__title">
									${label("funding", "deadline.heading")}
								</h4>

								<div class="card__static__content__deadline">
									<#if document.allYearRound>
										<span class="md-text">${label("funding", "all.year.round")}</span>
									<#elseif document.deadlineBlocks?? && document.deadlineBlocks?has_content>
                                        <#if document.validDeadlineDates?? && (document.validDeadlineDates?size > 0)>
                                            <#assign item = document.validDeadlineDates?first>
                                        </#if>
										<#if item??>
											<#assign hour><@fmt.formatDate value=item.time pattern="HH:mm" /></#assign>
											<#assign day><@fmt.formatDate value=item.time pattern="d" /></#assign>
											<#assign monthYear><@fmt.formatDate value=item.time pattern="MMMM y" /></#assign>
											<#assign datetime><@fmt.formatDate value=item.time pattern="YYYY-MM-dd HH:mm:ss"/></#assign>
											<time datetime="${datetime}">
												<#if hour != "00:00">
													<span class="lg-text">
														${hour}
													</span>
													on
												</#if>
												<span class="lg-text" data-single-date="${day}">
													${day}
												</span>

												${monthYear}
											</time>
										<#else>
											<#assign closedForApps = true>
											<span class="closed-for-apps">${label("funding", "closed.for.applications")}</span>
										</#if>
									<#else>
										<#assign closedForApps = true>
										<span class="closed-for-apps">${label("funding", "closed.for.applications")}</span>
									</#if>
								</div>

								<#if document.appinfo??>
									<p class="card__static__content__description">
										${document.appinfo}
									</p>
								</#if>
							</div>
						</div>
					</div>

					<#if document.download?? && document.download?has_content>
						<div class="card card--funding-programme text-center has-edit-button">
							<div class="card__static">
								<div class="card__static__content">
									<h4 class="card__static__content__title">
										${label("funding", "download.heading")}
									</h4>

									<img width="120" height="135" class="card__static__content__img" loading="lazy" src="<@hst.webfile path="/assets/dist/images/icons/download-doc-icon.svg"/>" alt="Download Document Icon" />

									<#if document.downloadinfo??>
										<p class="card__static__content__description">
											${document.downloadinfo}
										</p>
									</#if>

									<div class="justify-content-lg-center">
										<#assign downloadURL><@hst.link hippobean=document.download.file /></#assign>
										<#if document.download.file.asset.length gt 1500000>
											<#assign filesize>${document.download.file.asset.lengthMB?round}Mb</#assign>
										<#else/>
											<#assign filesize>${document.download.file.asset.lengthKB?round}Kb</#assign>
										</#if>

										<a class="button button--icon-right" href="${downloadURL}" data-test="download-button">Download (${filesize})<i class="icon icon-download"></i></a>
									</div>
								</div>
							</div>
						</div>
					</#if>
				</div>
			</div>
		</div>

		<#if document.stepByStep?? && document.stepByStep?has_content>
			<div class="funding-programme__apply py-lg">
				<div class="container">
					<div class="row">
						<div class="col-12 col-lg-8">
							<div class="step-by-step">
								<h2 class="funding-programme__title mb-5">
									${label("funding", "apply.heading")}
								</h2>

								<@documentStepByStepItem stepByStepItems=document.stepByStep/>

								<#if document.applicationLink?? && document.applicationLink?has_content>
									<div class="link-to-apply mt-5">
										<#if closedForApps>
											<p class="link-to-apply__text">Applications are closed until further notice</p>
										<#else>
											<@documentCtaButton button=document.applicationLink />
										</#if>
									</div>
								</#if>
							</div>
						</div>
					</div>
				</div>
			</div>
		</#if>

		<#if document.contact?? && document.contact?has_content>
			<div class="funding-programme__contact py-lg <#if document.stepByStep?has_content>gray<#else>white</#if>">
				<div class="container mb-4">
					<div class="row">
						<div class="col-12 col-lg-7">
							<h2 class="funding-programme__title">
								${label("funding", "contacts.heading")}
							</h2>
							<#if document.contactIntro?? && document.contactIntro?has_content>
								<p class="funding-programme__text">
									${document.contactIntro}
								</p>
							</#if>
						</div>
					</div>
				</div>
				<@pageContact document = document.contact />
			</div>
		</#if>
    </div>

	<@pageRelatedDocuments relatedDocuments = document.relatedDocuments />
	<@pageMetaData document=document templateType="article"/>

<#elseif editMode>
  	<@editModeLabel title="External Links Component" />
</#if>
