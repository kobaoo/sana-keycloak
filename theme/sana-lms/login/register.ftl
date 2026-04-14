<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=true; section>
    <#if section = "header">
        <h1 class="auth-title">Регистрация</h1>
        <p class="auth-subtitle">Получите доступ к обучению Sana LMS.</p>
    <#elseif section = "form">
        <form id="kc-register-form" action="${url.registrationAction}" method="post" onsubmit="document.getElementById('username').value = document.getElementById('email').value; document.getElementById('password-confirm').value = document.getElementById('password').value; return true;">
            <input type="hidden" id="username" name="username" />
            <input type="hidden" id="password-confirm" name="password-confirm" />

            <div class="form-group">
                <label for="firstName">Имя <span class="required-mark">*</span></label>
                <input type="text"
                       id="firstName"
                       name="firstName"
                       value="${(register.formData.firstName!'')}"
                       autocomplete="given-name"
                       placeholder="Введите ваше имя"
                       required
                       class="<#if messagesPerField?? && messagesPerField.existsError('firstName')>has-error</#if>" />
                <#if messagesPerField?? && messagesPerField.existsError('firstName')>
                    <div class="error-message">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                        ${kcSanitize(messagesPerField.get('firstName'))?no_esc}
                    </div>
                </#if>
            </div>

            <div class="form-group">
                <label for="lastName">Фамилия <span class="required-mark">*</span></label>
                <input type="text"
                       id="lastName"
                       name="lastName"
                       value="${(register.formData.lastName!'')}"
                       autocomplete="family-name"
                       placeholder="Введите вашу фамилию"
                       required
                       class="<#if messagesPerField?? && messagesPerField.existsError('lastName')>has-error</#if>" />
                <#if messagesPerField?? && messagesPerField.existsError('lastName')>
                    <div class="error-message">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                        ${kcSanitize(messagesPerField.get('lastName'))?no_esc}
                    </div>
                </#if>
            </div>

            <div class="form-group">
                <label for="email">Почта <span class="required-mark">*</span></label>
                <input type="email"
                       id="email"
                       name="email"
                       value="${(register.formData.email!'')}"
                       autocomplete="email"
                       placeholder="Введите вашу почту"
                       required
                       class="<#if messagesPerField?? && messagesPerField.existsError('email')>has-error</#if>" />
                <#if messagesPerField?? && messagesPerField.existsError('email')>
                    <div class="error-message">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                        ${kcSanitize(messagesPerField.get('email'))?no_esc}
                    </div>
                </#if>
            </div>

            <div class="form-group">
                <label for="password">Пароль <span class="required-mark">*</span></label>
                <input type="password"
                       id="password"
                       name="password"
                       autocomplete="new-password"
                       placeholder="Придумайте пароль"
                       required
                       class="<#if messagesPerField?? && messagesPerField.existsError('password')>has-error<#elseif message?has_content && message.type == 'error'>has-error</#if>" />
                <#if messagesPerField?? && messagesPerField.existsError('password')>
                    <div class="error-message">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                        ${kcSanitize(messagesPerField.get('password'))?no_esc}
                    </div>
                <#elseif message?has_content && message.type == 'error'>
                    <div class="error-message">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                        ${kcSanitize(message.summary)?no_esc}
                    </div>
                </#if>
            </div>

            <button type="submit" class="btn-primary">Зарегистрироваться</button>
            
            <div style="text-align: center; margin-top: 24px; font-size: 14px;">
                <span style="color: var(--text-muted);">У вас уже есть аккаунт?</span>
                <a href="${url.loginUrl}" style="color: var(--link-color); font-weight: 500; text-decoration: none; margin-left: 4px;">Вход</a>
            </div>
        </form>
    </#if>
</@layout.registrationLayout>
