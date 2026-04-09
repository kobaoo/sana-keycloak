<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=true; section>
    <#if section = "header">
        <h1 class="auth-title">Восстановление пароля</h1>
        <p class="auth-subtitle">Введите новый пароль.</p>
    <#elseif section = "form">
        <form id="kc-passwd-update-form" action="${url.loginAction}" method="post">

            <div class="form-group">
                <label for="username">Почта</label>
                <input type="text"
                       id="username"
                       name="username"
                       value="${username!''}"
                       readonly
                       class="readonly" />
            </div>

            <div class="form-group">
                <label for="password-new">Пароль</label>
                <input type="password"
                       id="password-new"
                       name="password-new"
                       autofocus
                       autocomplete="new-password"
                       placeholder="Введите ваш новый пароль"
                       class="<#if message?has_content && message.type == 'error'>has-error</#if>" />
            </div>

            <div class="form-group">
                <label for="password-confirm">Повторите пароль</label>
                <input type="password"
                       id="password-confirm"
                       name="password-confirm"
                       autocomplete="new-password"
                       placeholder="Повторите ваш пароль"
                       class="<#if message?has_content && message.type == 'error'>has-error</#if>" />
                <#if message?has_content && message.type == 'error'>
                    <div class="error-message">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                        ${kcSanitize(message.summary)?no_esc}
                    </div>
                </#if>
            </div>

            <button type="submit" class="btn-primary">Восстановить</button>
        </form>
    </#if>
</@layout.registrationLayout>
