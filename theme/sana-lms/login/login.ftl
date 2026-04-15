<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=true; section>
    <#if section = "header">
        <h1 class="auth-title">Вход</h1>
        <p class="auth-subtitle">Получите доступ к обучению Sana LMS.</p>
    <#elseif section = "form">
        <form id="kc-form-login" onsubmit="login.disabled = true; return true;" action="${url.loginAction}" method="post">

            <div class="form-group">
                <label for="username">Почта</label>
                <input id="username"
                       name="username"
                       value="${(login.username!'')}"
                       type="text"
                       autofocus
                       autocomplete="off"
                       placeholder="Введите вашу почту"
                       class="<#if message?has_content && message.type == 'error'>has-error</#if>" />
            </div>

            <div class="form-group">
                <label for="password">Пароль</label>
                <input id="password"
                       name="password"
                       type="password"
                       autocomplete="off"
                       placeholder="Введите ваш пароль"
                       class="<#if message?has_content && message.type == 'error'>has-error</#if>" />
                <#if message?has_content && message.type == 'error'>
                    <div class="error-message">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                        Неправильная почта или пароль. Попробуйте снова.
                    </div>
                </#if>
            </div>

            <#if realm.resetPasswordAllowed>
                <a href="${url.loginResetCredentialsUrl}" class="forgot-password">Забыли пароль?</a>
            </#if>

            <#assign isLockedOut = message?has_content && message.type == 'error' && (message.summary?contains('Попытки исчерпаны') || message.summary?contains('Account is temporarily disabled'))>
            <button type="submit" name="login" id="kc-login" class="btn-primary" <#if isLockedOut>disabled style="opacity: 0.5; cursor: not-allowed;"</#if>>Войти</button>
            
            <div style="text-align: center; margin-top: 24px; font-size: 14px;">
                <span style="color: var(--text-muted);">У вас еще нет аккаунта?</span>
                <#if realm.password && realm.registrationAllowed && !registrationDisabled??>
                    <a href="${url.registrationUrl}" style="color: var(--link-color); font-weight: 500; text-decoration: none; margin-left: 4px;">Зарегистрируйтесь</a>
                </#if>
            </div>
        </form>
    </#if>
</@layout.registrationLayout>
