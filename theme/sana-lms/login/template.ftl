<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sana LMS</title>
    <#if properties.styles?has_content>
        <#list properties.styles?split(' ') as style>
            <link href="${url.resourcesPath}/${style}" rel="stylesheet" />
        </#list>
    </#if>
</head>
<body class="${bodyClass}">

<header class="header">
    <div class="header-logo">Sana LMS</div>
    <#if realm.internationalizationEnabled?? && locale?? && locale.supported?has_content && locale.supported?size gt 1>
        <div class="header-lang">
            <#list locale.supported as l>
                <a href="${l.url}">${l.label}</a>
            </#list>
        </div>
    </#if>
</header>

<main class="main-container">

    <#if displayMessage && message?has_content && (message.type != 'warning' || !isAppInitiatedAction??)>
        <div class="toaster <#if message.type == 'error'>error<#elseif message.type == 'success'>success<#else>info</#if>">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
            <div>
                <div class="toaster-title"><#if message.type == 'error'>Ошибка<#elseif message.type == 'success'>Успех<#else>Уведомление</#if></div>
                <div class="toaster-desc">${kcSanitize(message.summary)?no_esc}</div>
            </div>
            <button class="toaster-close" onclick="this.parentElement.style.display='none'">&times;</button>
        </div>
    </#if>

    <div class="auth-card">
        <#nested "header">
        <#nested "form">
    </div>

</main>

</body>
</html>
</#macro>
