<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=true; section>
    <#if section = "header">
        <h1 class="auth-title">Восстановление пароля</h1>
        <p class="auth-subtitle">Укажите почту, чтобы мы могли отправить ссылку на восстановление.</p>
    <#elseif section = "form">
        <form id="kc-reset-password-form" action="${url.loginAction}" method="post">

            <div class="form-group">
                <label for="username">Почта</label>
                <input type="text"
                       id="username"
                       name="username"
                       autofocus
                       value="${(auth.attemptedUsername!'')}"
                       placeholder="Введите вашу почту"
                       class="<#if message?has_content && message.type == 'error'>has-error</#if>" />
            </div>

            <button type="submit" class="btn-primary">Восстановить</button>
        </form>
    </#if>
</@layout.registrationLayout>
